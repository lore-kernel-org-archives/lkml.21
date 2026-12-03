Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329825;
	b=2hNNxRabFH4M9xW/yNxLatPrfog6tFxwX4kkXjNy7hSQI4lvNzHbnCdUeYjPJWJEXV6o
	 yQA2Ih4Hl1uYGMs3BmHycgvynCqlhyyqhCrpcTphkM79bCaFGH8z1ey2Mkgh6RQqpsiM/
	 LwS4k4NNTsgbp95nwcUh1oVw5dzMjKDS0lwVuOIHnS8AW+ahpNGNzsA6Im3OpmTo9tvat
	 0+NQrCSulagUMGubqqIXbf2BaeWDPGJk+4Z52aJoBULv4oVfA/4cDQp4LULrzwOOlJEyC
	 8OZUg6FPNZCyWDTkh9axBHzJ23QkRH29Yz19fbl0o9hAdZw87prFD9jHUt07ZwwS+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
	b=AFh2aa/FO26gLCIKXyUwpfNRZDJPPjl9DUI+Um7P2tTnX3+s0KPqNbk5pqBLZruglNYU
	 2JvY9WDZVg39XJu+fqonNOi1gicU9b7XnarzGvMmR5lktRw7ONkC3Lp2V6KqVPXjHO3ah
	 PizMk8uCmRjChKn6JS4AELwk+49PHmBYf6tvWd0XOLMetk7RtgMVmkZ8cB2JKMD0YXpFf
	 wH/lNSHv5gjpun+t+xEl/vsmshnVwrimH0GXwU7cPBPWlL5ObmUNWlaGbIaA6EGv8AZdu
	 UIqc0jqmA18zS3b+epT2LvsGYcKmGCEPyHbqZDjPVtooUqQsWLBhWguUW81+zqK8Jqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="VDlRo/2u";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF5C606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VDlRo/2u
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51d158acc6so56925866b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796329823; x=1796934623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
        b=VDlRo/2urFv9dWPpfs6+yX5U1Q9fUB8n3w36dxrDGqv91cUnx7I2TP29mhUHBy1uxV
         1XiUL8ZiODnsAe2TLGP10DiPf7SrALQmWs/paFASk5Q6GTxO6XhQiLZ/7vwXPbQl37/F
         bJCi0l83ATNHOIi9UnHmMVFr37VbQxh/rgdZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329823; x=1796934623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
        b=tGy/m8Ri9wDYmlFiSHNGsWQ0MHZIttsESu2YgXFdsW/gdGh2y1HTDQvEfy3eIeLr8A
         9E+GueZHPzIasM7MIFnZVHIm2L3jrjV8BJlqrITVX1Qu9wkX7p6GY+rNc7BGmzbaomQC
         8s40oh82jeeAtKX78S4PFsCS4Po1/utvwEBM8kqvegSfV+ScB7Rp+U4V4/raz6fm6XHf
         2idM2FhF2sFOquoGrw/b1jYeQ4EDjLK5QP+Wp2DYNi7ae6cYoxmiX/MScvvs3iYXL6Zb
         mU3hlnHzpyRkDA1dfX0hDBVYux6Al3cLfLjrVSqaepbsbg2E1U/F6vPUIbD1XTJWckzd
         eI5Q==
X-Forwarded-Encrypted: i=1; AL+hErExvzvqkWqyIVzSy7yOyKZpNiiX8EcyPZ6bUJac52w7mGXblejcvdeYsQk4F8zf4UIdHPS2e1qo1Mo1QA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z89Lar/Ig8NMAg/t5D6SdIqjcQ6DG19VXVv2scqY1U8ClqlaK8r
	mSoYzdT9Lf7WZCrdLoRRT1QP9lY/imjTdH2jrxboObFWtKzY/p045FHl82T+QbspeAz8SI6Rhwm
	2/fV4TYo=
X-Gm-Gg: AZFdTZca41o6TM+mwuMMMQLIU2RnVTJ+Lv62JZPLcCcyYs1mxuQJ/zCjwKKYivHlEan
	Pn2yjnnEnm4OShY4IrVkNZsFjFi/S0VFLIZMA3zHQhrjxvKSkfYAmtoZhoeCnQNIUEAfqBNQl23
	whkT31GvKM4bBFfHGS7Hsy7yKkm/fyFXhv8Hh4JewekPFdqseeSGSWOEzXQ35jnNjFVM7OXIO4a
	dVXQ0rJ2LwirQfxMAOdFI4ZuH3mBQivMx5+MLaYibu0kIBBnEhN9cyiQT5gAa2AeevfrADKzmzH
	+KJA5ApA9RvBPPh5fyYxn5YR+BMtStk/hmg1meHOHx55wYJic0E5grdIPxp/jO18zunrcABAG4Q
	+0rk22x8nSOnPboE+AA8jEhKbA4rt+lOmEE06WPDdCQrVLCggLX8HW5UZb4pDVx15hE0XirgNP8
	TyJVIdrGC7W10wR3OapEkQZnpgy7TCLI/cLzMNbElwYK7IstTIF6irLECRxSEf1z97NaxYltrkd
	2q0MZOkBKjaHJ/VNxJSnClkEqr8Wi0bciubl24KtZc8N7LEAq19k3VHFgdcnzCawXO8gJEtS0YL
	ywoDuAcFXHBWdrLkeEcKKyKrbf0xoB99B5+Hs/JXT+V9BNHaWG8XAK9MuDq0VHnp2uA1IbKXSVe
	1Fg==
X-Received: by 2002:a17:907:a892:b0:c51:5589:355f with SMTP id a640c23a62f3a-c515589b2e2mr3839419766b.5.1796329822894;
        Thu, 03 Dec 2026 12:30:22 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380acfsm21579466b.27.2026.12.03.12.30.22
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:30:22 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d158acc6so56922566b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:30:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFwd6/jj43NmB4TYqbYfDF+EKWTnB3GmCsG1uUdMUkd/gdv6ZduSSmBb+yutMEfm1RoW0OgR6w38Tvktks=@vger.kernel.org
X-Received: by 2002:a17:907:3ea7:b0:c52:4e14:8b56 with SMTP id
 a640c23a62f3a-c524e148cdemr246181666b.36.1796329822086; Thu, 03 Dec 2026
 12:30:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net>
In-Reply-To: <20261203192223.1259240-1-mic@digikod.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 3 Dec 2026 12:30:05 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
X-Gm-Features: Aa3M54rLUJqBCMvgt4eUypQ2VyQQkqnG8LIm5SzeVSrOUmWWxfuqO62H4K7oxso
Message-ID: <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Christian Brauner <brauner@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 3 Dec 2026 at 11:22, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> wro=
te:
>
> Please pull these changes for v7.4-rc6 .

No.

I'm not taking some random new core signal flag like this for some
random security module. That's against the whole point of having a
security layer.

What makes landlock so special here, and why would it need special
flags in the signal structure?

And I see another pointless "Link:" that points to the same
information that is in the commit message, but none of the discussion
that resulted in reviews etc. This is garbage, and I need explanations
for why some security module is so special that it wants to modify the
signal flags.

               Linus
