use Illuminate\Foundation\Auth\AuthenticatesUsers;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use anhskohbo\NoCaptcha\NoCaptcha;

class LoginController extends Controller
{
    use AuthenticatesUsers;

    protected $captcha;

    public function __construct(NoCaptcha $captcha)
    {
        $this->middleware('guest')->except('logout');
        $this->captcha = $captcha;
    }

    protected function validateLogin(Request $request)
    {
        $request->validate([
            $this->username() => 'required|string',
            'password' => 'required|string',
            'g-recaptcha-response' => [$this->captcha, 'required']
        ]);
    }

    protected function sendFailedLoginResponse(Request $request)
    {
        throw ValidationException::withMessages([
            $this->username() => [trans('auth.failed')],
            'g-recaptcha-response' => ['Captcha validation failed.'],
        ]);
    }
}
