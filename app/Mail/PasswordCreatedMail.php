<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class PasswordCreatedMail extends Mailable
{
    use Queueable, SerializesModels;

    public $userName;
    public $userEmail;
    public $password;
    public $role;

    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($userName, $userEmail, $password, $role)
    {
        $this->userName = $userName;
        $this->userEmail = $userEmail;
        $this->password = $password;
        $this->role = $role;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->subject('Vos identifiants de connexion - EduManager')
                    ->view('emails.password_created');
    }
}
