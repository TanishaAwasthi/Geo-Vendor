package geovendor.beans;

public class Location {
public String lattitude,longitude;

public Location() {
	super();
	// TODO Auto-generated constructor stub
}

public Location(String lattitude, String longitude) {
	super();
	this.lattitude = lattitude;
	this.longitude = longitude;
}

public String getLattitude() {
	return lattitude;
}

public void setLattitude(String lattitude) {
	this.lattitude = lattitude;
}

public String getLongitude() {
	return longitude;
}

public void setLongitude(String longitude) {
	this.longitude = longitude;
}

}
