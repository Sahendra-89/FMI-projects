/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package Connect;
import java.net.*;
import java.io.*;

/**
 *
 * @author dell pc
 */
public class SmsSender 
{
 public static String user,key,message,senderid,accusage,entityid,tempid,retval="";
 public SmsSender()
 {
     user = System.getenv("SMS_USER") != null ? System.getenv("SMS_USER") : "";
     key = System.getenv("SMS_KEY") != null ? System.getenv("SMS_KEY") : "";
     message="Thanks for enquiry we will contact you soon. -Bulk SMS";
     senderid="UPDSMS";
     accusage="1";
     entityid = System.getenv("SMS_ENTITY_ID") != null ? System.getenv("SMS_ENTITY_ID") : "";
     tempid = System.getenv("SMS_TEMP_ID") != null ? System.getenv("SMS_TEMP_ID") : "";
     
 }
 public boolean sendSms(String mobile)
 {
     try
     {
  String smsurl="http://sms.bulkssms.com/submitsms.jsp";
  String data=URLEncoder.encode("user", "UTF-8")+"="+URLEncoder.encode(user, "UTF-8");
  data +="&"+URLEncoder.encode("key", "UTF-8")+"="+URLEncoder.encode(key, "UTF-8");
  data +="&"+URLEncoder.encode("mobile", "UTF-8")+"="+URLEncoder.encode(mobile, "UTF-8");
  data +="&"+URLEncoder.encode("message", "UTF-8")+"="+URLEncoder.encode(message, "UTF-8");
  data +="&"+URLEncoder.encode("senderid", "UTF-8")+"="+URLEncoder.encode(senderid, "UTF-8");
  data +="&"+URLEncoder.encode("accusage", "UTF-8")+"="+URLEncoder.encode(accusage, "UTF-8");
  data +="&"+URLEncoder.encode("entityid", "UTF-8")+"="+URLEncoder.encode(entityid, "UTF-8");
  data +="&"+URLEncoder.encode("tempid", "UTF-8")+"="+URLEncoder.encode(tempid, "UTF-8");
  URL url=new URL(smsurl);
  URLConnection con=url.openConnection();
  con.setDoOutput(true);
  //Push the Message
  OutputStreamWriter wr=new OutputStreamWriter(con.getOutputStream());
  wr.write(data);
  wr.flush();
  //Get the response
  BufferedReader rd=new BufferedReader(new InputStreamReader(con.getInputStream()));
  String line;
  while((line=rd.readLine())!=null)
  {
      retval+=line;
  }
  wr.close();
  rd.close();
  return true;
     }
     catch(Exception ex)
     {
         return false;
     }
}
}