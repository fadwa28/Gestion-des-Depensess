import React, { Component } from 'react';
import { Footer } from 'react-materialize';

import '../../styles/component-styles/Footer.css';

class FooterModule extends Component {
  render() {
    return (
   	  <Footer copyrights="@copyright 2025 Copyright"
	      moreLinks={
		      <a className="grey-text text-lighten-4 right" href="#!">Developpée par Fadwa Es-sahli et  Kamba Sidoine Brenda </a>
	      }
	      links={
		      <ul>
			      <li><a className="grey-text text-lighten-3" href="https://web.facebook.com/hightech.edu/">Facebook</a></li>
			      <li><a className="grey-text text-lighten-3" href="https://www.instagram.com/ecolehightech/">Instagram</a></li>
			      <li><a className="grey-text text-lighten-3" href="https://www.linkedin.com/school/ecole-high-tech/">Linkedin</a></li>
		      </ul>
	      }
	      className='teal'>
	  	    <h5 className="white-text">High-Tech !</h5>
  		    <span className="grey-text text-lighten-4">Fondée en 1986, l’école High-Tech est une école d’enseignement supérieur en ingénierie et en management. l’école High-Tech propose une formation de qualité, associant tant les étudiants des pays d’Afrique Sub-Saharienne que marocains pour en faire les talents de demain aux besoins du marché de travail

</span>
      </Footer> 
    );
  }
}

export default FooterModule;
