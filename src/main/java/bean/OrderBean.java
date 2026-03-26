package bean;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Iterator;

public class OrderBean {

	private String orderid;
	private String username;
	private String orderdate;
	private String orderstate;
	private String address;
	private String receivename;
	private String tele;
	private String zipcode;
	private String paymode;
	public String getOrderstate() {
		return orderstate;
	}
	public void setOrderstate(String orderstate) {
		this.orderstate = orderstate;
	}
	public String getOrderid() {
		return orderid;
	}
	public void setOrderid(String orderid) {
		this.orderid = orderid;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getOrderdate() {
		return orderdate;
	}
	public void setOrderdate(String orderdate) {
		this.orderdate = orderdate;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getReceivename() {
		return receivename;
	}
	public void setReceivename(String receivename) {
		this.receivename = receivename;
	}
	public String getTele() {
		return tele;
	}
	public void setTele(String tele) {
		this.tele = tele;
	}
	public String getZipcode() {
		return zipcode;
	}
	public void setZipcode(String zipcode) {
		this.zipcode = zipcode;
	}
	public String getPaymode() {
		return paymode;
	}
	public void setPaymode(String paymode) {
		this.paymode = paymode;
	}
	public boolean add(ArrayList cart)
	{
		boolean mark=false;
		StringBuffer newsql=new StringBuffer();
		newsql.append("inter into ordertable value ('");
		newsql.append(orderid);
		newsql.append("','");
		newsql.append(username);
		newsql.append("','");
		newsql.append(orderdate);
		newsql.append("','");
		newsql.append(orderstate);
		newsql.append("','");
		newsql.append(address);
		newsql.append("','");
		newsql.append(receivename);
		newsql.append("','");
		newsql.append(tele);
		newsql.append("','");
		newsql.append(zipcode);
		newsql.append("','");
		newsql.append(paymode);
		newsql.append("')");
		//���ݿ�׼������
		DB db=new DB();
		Connection conn=db.createConn();
		Statement stmt=null;
		Iterator icart=cart.iterator();
		try{
			conn.setAutoCommit(false);  
			stmt=conn.createStatement();
			stmt.executeUpdate(newsql.toString());
			while(icart.hasNext())
			{
				ItemBean temp=(ItemBean)icart.next();
				String cid=temp.getGoods().getCid();
				int quantity=temp.getQuantity();

				newsql.append("inter into orderlist value ('");
				newsql.append(orderid);
				newsql.append("','");
				newsql.append(cid);
				newsql.append("','");
				newsql.append(quantity);
				newsql.append("')'");
				
				
				
			}
			//stmt.executeUpdate(sql2);
			conn.commit();
			      conn.close();
			      mark=true;
			 }catch(SQLException e){
			try{
				conn.rollback();
			}catch(SQLException ee){
				ee.printStackTrace();
			    }
				e.printStackTrace();
			}
		
		return mark;
	}
	
	
	
	
}
