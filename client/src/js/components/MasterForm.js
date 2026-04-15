import React, { Component } from 'react';
import { Input, Button, Icon } from 'react-materialize';
import '../../styles/component-styles/UserForm.css';

class MerchantForm extends Component {
  constructor(props){
    super(props);
    this.state = {
      storeName: '',
      storeAddress: '',
      storePhone: '',
      city: '',
      zip: '',
      st: '',
      category: '',
      amount: '',
      date: '',
      productName: '',
      status: '',
    }
  }
  
  handleChange(event){
    const state = this.state;
    state[event.target.name] = event.target.value;
    this.setState(this.state);
  }

  handleMerchant(event){
    event.preventDefault();

    var form = JSON.stringify({
      merchant: {
        store_name: event.target[0].value,
        store_address: event.target[1].value,
        store_phone : event.target[2].value,
        zipcode : event.target[4].value,
        city : event.target[3].value,
        state : event.target[5].value,
      },
      location: {
        city : event.target[3].value,
        zipcode : event.target[4].value,
        state : event.target[5].value,
      },
      category: {
        name: event.target[6].value
      },
      transaction: {
        amount: event.target[7].value,
        date: event.target[8].value
      },
      product: {
        name: event.target[9].value
      }
    });
    var sentData = {
      method:'POST',
      mode: 'cors',
      body: form,
      headers: {
        "Access-Control-Allow-Headers": "Origin, Content-Type, Accept",
        "Access-Control-Allow-Origin": "*",
        "Content-Type": "application/json"
      }
    }
    fetch('http://127.0.0.1:3001/api/createAll', sentData).then(response => {
      return response.json()
    }).then(res=>{
      console.log(res)
      if(res){
        this.setState({'status':'success'})
        this.props.isFinished('success')
      }
    })
  }

  render() {
    return (
      <form onSubmit={this.handleMerchant.bind(this)}>
        <div className="inputForm">    

          
          <h4>Informations sur le Commerçant</h4>
          <br></br>
          {/* Merchant */} 
          <Input label="Nom du magasin" type="text" value={this.props.storeName} onChange={this.handleChange.bind(this)} />
          <Input label="Adresse du magasin" type="text" value={this.props.storeAddress} onChange={this.handleChange.bind(this)} />
          <Input label="Numéro de téléphone" type="text" value={this.props.storePhone} onChange={this.handleChange.bind(this)} />
          
          <br></br>
          <h4>Informations sur l’emplacement</h4>
          <br></br>
          {/* Location */} 
          <div className="location"> 
            <Input label="Ville" type="text" value={this.props.city} onChange={this.handleChange.bind(this)} />
            <Input label="Code postal" type="text" value={this.props.zip} onChange={this.handleChange.bind(this)} />
            <Input label="Région" data-length={2} type="text" value={this.props.st} onChange={this.handleChange.bind(this)} />
          </div>

          <br></br>
          <h4> Informations sur la catégorie</h4>
          <br></br>
          {/* Category */} 
          <Input label="Département/Catégorie du commerçant" type="text" value={this.props.category} onChange={this.handleChange.bind(this)} />

          <br></br>
          <h4>Informations sur la transaction</h4>
          <br></br>
          {/* Transaction */} 
          <Input label="Montant" type="text" value={this.props.amount} onChange={this.handleChange.bind(this)} />
          <Input label="Date" type="text" value={this.props.date} onChange={this.handleChange.bind(this)} />
          

          {/* Product */} 
          <Input label="Nom du produit" type="text" value={this.props.productName} onChange={this.handleChange.bind(this)} />
        
          <Button type="Valider" waves='light'>Submit<Icon left>done</Icon></Button>
        </div>
      </form>
    )
  }
}

export default MerchantForm;
