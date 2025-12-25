import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ChangeAddressScreen extends StatefulWidget {
  const ChangeAddressScreen({super.key});

  @override
  State<ChangeAddressScreen> createState() => _ChangeAddressScreenState();
}

class _ChangeAddressScreenState extends State<ChangeAddressScreen> {
  GoogleMapController? mapController;
  final TextEditingController txtSearchLocation = TextEditingController();
  Marker? _origin;
  Marker? _destiantion;

  final currentLocation = const LatLng(13.745708841344099, 100.53893155401266);

  static const CameraPosition initialCameraPositon = CameraPosition(
    bearing: 192.8334901395799,
    target: LatLng(13.745708841344099, 100.53893155401266),
    zoom: 15,
  );

  void addMarker(LatLng position) {
    if (_origin == null || (_origin != null && _destiantion != null)) {
      setState(() {
        _origin = Marker(
          markerId: const MarkerId('origin-id'),
          infoWindow: const InfoWindow(title: 'Origin'),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
          position: position,
          onTap: () {
            zoomToMarker(position);
          },
        );
        _destiantion = null;
      });
    } else {
      setState(() {
        _destiantion = Marker(
          markerId: const MarkerId('destination-id'),
          infoWindow: const InfoWindow(title: 'Destination'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          position: position,
          onTap: () {
            zoomToMarker(position);
          },
        );
      });
    }
  }

  void zoomToMarker(LatLng position) {
    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 16,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    addMarker(currentLocation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context),
      body: GoogleMap(
        mapType: MapType.normal,
        compassEnabled: false,
        zoomControlsEnabled: false,
        initialCameraPosition: initialCameraPositon,
        markers: {
          if (_origin != null) _origin!,
          if (_destiantion != null) _destiantion!,
        },
        onLongPress: addMarker,
        // gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
        //   Factory<PanGestureRecognizer>(() => PanGestureRecognizer()),
        //   Factory<ScaleGestureRecognizer>(() => ScaleGestureRecognizer()),
        //   Factory<TapGestureRecognizer>(() => TapGestureRecognizer()),
        // },
        onMapCreated: (controller) {
          mapController = controller;
        },
      ),
      floatingActionButton: buildFloatingBtm(),
      bottomNavigationBar: buildBottomAppBar(),
    );
  }

  AppBar buildAppbar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.white,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Image.asset(
          'assets/images/btn_back.png',
          height: 20,
          width: 20,
        ),
      ),
      title: Text(
        'Change Address',
        style: TextStyle(
          color: AppColor.primaryText,
          fontSize: 22,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget buildFloatingBtm() {
    return FloatingActionButton(
      backgroundColor: AppColor.white,
      onPressed: () {
        mapController?.animateCamera(
            CameraUpdate.newCameraPosition(initialCameraPositon));
      },
      child: Image.asset(
        'assets/images/location-pin.png',
        height: 30,
        width: 30,
        fit: BoxFit.contain,
        color: AppColor.primary,
      ),
    );
  }

  Widget buildBottomAppBar() {
    return BottomAppBar(
      height: 145,
      color: AppColor.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RoundedTextfield(
            controller: txtSearchLocation,
            keyboardType: TextInputType.text,
            hintText: 'Search Address',
            prefixIcon: Container(
              width: 30,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/search.png',
                width: 20,
                height: 20,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              children: [
                SizedBox(
                  height: 35,
                  child: Image.asset(
                    'assets/images/fav_icon.png',
                    height: 35,
                    width: 35,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Choose a saved place',
                    style: TextStyle(
                        color: AppColor.primaryText,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(
                  height: 35,
                  child: IconButton(
                    onPressed: () {},
                    icon: Image.asset(
                      'assets/images/btn_next.png',
                      width: 20,
                      height: 20,
                      color: AppColor.primaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
