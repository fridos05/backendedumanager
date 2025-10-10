<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class EnseignantRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
     public function rules()
    {
        return [
           'prenom'=>"required",	
            'nom_famille'=>"required",
            'courriel'=>"required|email",
            'telephone'=>"nullable|string",
            'mode_paiement'=>"required",
            'salaire'=>"required|integer|min:0"	
        ];
    }
public function message(){
    return [
        'prenom.required'=>"Le prenom est requis",

    ];
}

}



