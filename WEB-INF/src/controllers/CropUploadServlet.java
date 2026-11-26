package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.FileItem;
import models.*;
import java.util.List;
import java.util.Iterator;
import java.util.ArrayList;

public class CropUploadServlet extends HttpServlet{
	public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		HttpSession session = request.getSession();
		int token=0;
		String[] arr = new String[8];
		int i=0;
		
		
		User user = (User)session.getAttribute("user");
		String nextPage = "";
		if(user!=null){
			
		
			if(ServletFileUpload.isMultipartContent(request)){
				DiskFileItemFactory	factory = new DiskFileItemFactory();
				ServletFileUpload sfu = new ServletFileUpload(factory);

				
				List<FileItem> fileItems = null;
				Iterator<FileItem> itr = null;
				try{
					fileItems = sfu.parseRequest(request);
					itr = fileItems.iterator();
				}catch(FileUploadException e){
					nextPage = "crop_fetch.do";
					System.out.println(" FileUploadException");
					request.getRequestDispatcher(nextPage).forward(request,response);
					System.out.println(" FileUploadException than page should be forwarded");
				}
				catch(NullPointerException e){
					nextPage = "crop_fetch.do";
					System.out.println(" NullPointerException");
					request.getRequestDispatcher(nextPage).forward(request,response);
				}
				while(itr.hasNext()){
					FileItem fileItem = itr.next();

					if(fileItem.isFormField()){
						
						arr[i] = fileItem.getString();
						if(i==7){
							token = Integer.parseInt(fileItem.getString());
							//System.out.println(token+" is token from request");
							//System.out.println(session.getAttribute("tkn") +" is token from session");
							int sessionToken = 0;
							if(session.getAttribute("tkn")!=null){
								sessionToken = (int)session.getAttribute("tkn");
							}
							if(session.getAttribute("tkn")!=null&&sessionToken==token){
								//System.out.println(" is resubmited");
								nextPage = "farmerProfile.jsp";
								break;
							}else if(session.getAttribute("tkn")!=null||session.getAttribute("tkn")==null){
								if(sessionToken==token-1){
									//System.out.println(" no resubmission");
								}
								if(session.getAttribute("tkn")!=null){				
								session.removeAttribute("tkn");
								session.setAttribute("tkn",token);
								}
								else{
									session.setAttribute("tkn",token);
									
								}
							}
							
							//String nextPage = "index.jsp";
						}
						
						i++;
					}
					else {
						// add commodity in db //////////
						Commodity comm = new Commodity();
						comm.addCommodity(arr[1],new Category(Integer.parseInt(arr[0])),Integer.parseInt(arr[5]),Integer.parseInt(arr[3]),0,Integer.parseInt(arr[4]),arr[6],user);
						
						// add commodity pic in db ////////////
						String picFolder = getServletContext().getRealPath("/WEB-INF/uploads/"+user.getEmail());
						session.setAttribute("picFolder",picFolder);
						Commodity commId = comm.getCommodityByUserId(user.getUserId());
						CommodityPics.add(commId,picFolder+"\\"+fileItem.getName(),1);
						File file = new File(picFolder,fileItem.getName());
						try{
							fileItem.write(file);
							
							
						}catch (Exception e){
							e.printStackTrace();
						}					
					}
				}
				if(nextPage!="farmerProfile.jsp"){
					nextPage="crop_fetch.do";	
				}
			}
			//nextPage="crop_success.do";	
		}else{
			nextPage = "sessionOut.jsp";
		}
		//System.out.println(nextPage+" is next page");
		token++;
		request.setAttribute("token",Integer.toString(token));
		//System.out.println(request.getAttribute("token") + "is updated token");
		request.getRequestDispatcher(nextPage).forward(request,response);
	}
}