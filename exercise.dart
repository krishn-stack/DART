/* Develop a program to calculate the shipping cost based on the destination zone and the weight of the package.
Calculate the shipping cost according to the following rules:

If destination zone is 'XYZ', the shipping cost is $5 per kilogram.
If destination zone is 'ABC', the shipping cost is $7 per kilogram.
If destination zone is 'PQR', the shipping cost is $10 per kilogram.
If destination zone is not 'XYZ', 'ABC', or 'PQR', display error message.
*/

void main(){
  String destinationZone = 'ABC';
  double weightInKg = 6;
  double shippingCost = 0;
  
  switch(destinationZone){
    case 'XYZ': shippingCost = weightInKg * 5;
    case 'ABC': shippingCost = weightInKg * 7;
    case 'PQR': shippingCost = weightInKg * 10;
    default: print('Invalid Zone!! Zone does not exist!!');
  }
  
  if(shippingCost!=0)
    print('Shipping Cost for ${destinationZone}: ${shippingCost}');
}