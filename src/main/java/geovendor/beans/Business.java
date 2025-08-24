package geovendor.beans;

public class Business {

	public String email, bcategory,  bname,  bdescription,  bcategory2,
			 bdescription2,  bphone, baddress,  bgst,business_icon;
	private String location_long,location_lat;

	public String getLocation_long() {
		return location_long;
	}

	public void setLocation_long(String location_long) {
		this.location_long = location_long;
	}

	public String getLocation_lat() {
		return location_lat;
	}

	public void setLocation_lat(String location_lat) {
		this.location_lat = location_lat;
	}

	public Business(String email, String bcategory, String bname, String bdescription, String bcategory2,
			String bdescription2, String bphone, String baddress, String bgst,String business_icon) {
		super();
		this.email = email;
		this.bcategory = bcategory;
		this.bname = bname;
		this.bdescription = bdescription;
		this.bcategory2 = bcategory2;
		this.bdescription2 = bdescription2;
		this.bphone = bphone;
		this.baddress = baddress;
		this.bgst = bgst;
		this.business_icon = business_icon;
	}

	public Business() {
		super();
		// TODO Auto-generated constructor stub
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getBcategory() {
		return bcategory;
	}

	public void setBcategory(String bcategory) {
		this.bcategory = bcategory;
	}

	public String getBname() {
		return bname;
	}

	public void setBname(String bname) {
		this.bname = bname;
	}

	public String getBdescription() {
		return bdescription;
	}

	public void setBdescription(String bdescription) {
		this.bdescription = bdescription;
	}

	public String getBcategory2() {
		return bcategory2;
	}

	public void setBcategory2(String bcategory2) {
		this.bcategory2 = bcategory2;
	}

	public String getBdescription2() {
		return bdescription2;
	}

	public void setBdescription2(String bdescription2) {
		this.bdescription2 = bdescription2;
	}

	public String getBphone() {
		return bphone;
	}

	public void setBphone(String bphone) {
		this.bphone = bphone;
	}

	public String getBaddress() {
		return baddress;
	}

	public void setBaddress(String baddress) {
		this.baddress = baddress;
	}

	public String getBgst() {
		return bgst;
	}

	public void setBgst(String bgst) {
		this.bgst = bgst;
	}

	public String getBusiness_icon() {
		return business_icon;
	}

	public void setBusiness_icon(String business_icon) {
		this.business_icon = business_icon;
	}



	}


