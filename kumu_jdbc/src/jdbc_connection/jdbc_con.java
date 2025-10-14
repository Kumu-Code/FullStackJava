package jdbc_connection;
import java.sql.*;

public class jdbc_con {

	public static void main(String[] args) throws SQLException, ClassNotFoundException {
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kumudham","root","root");
		
		PreparedStatement ins=con.prepareStatement("insert into emp values(?,?,?)");
		ins.setInt(1, 6);
		ins.setString(2, "Lorean");
		ins.setInt(3, 20000);
		ins.executeUpdate();
		
		PreparedStatement upd=con.prepareStatement("update emp set e_name=? where e_id=?");
		upd.setString(1, "Taylor");
		upd.setInt(2, 3);
		upd.executeUpdate();
		
		PreparedStatement del=con.prepareStatement("delete from emp where e_id=?");
		del.setInt(1, 6);
		del.executeUpdate();
	
		Statement state=con.createStatement();
		ResultSet res=state.executeQuery("select * from emp");
		System.out.println("E_id"+"\t"+"E_name"+"\t"+"Sal");
		System.out.println();
		
		while (res.next()) {
			System.out.println(res.getInt(1)+"\t"+res.getString(2)+"\t"+res.getInt(3));
		}
	}

}
