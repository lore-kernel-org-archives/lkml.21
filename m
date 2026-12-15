Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363656;
	b=mgB+fLazUwTO097wcZgvxGwVmjXom3AkjODfKebuimavrVeqNI7p8hi0NflFV/gYOR1Q
	 gf5csADIXjR0yqqWtpZw7L5BAZDu5v8Vll+UwerXYE+EjBJHLlheTz1RZtSGQFkxB7PjO
	 rzvw20I9PnB118qkmhW/LVaHIYt3sGa9onH4sPHk4WAziqeLW2XA9Od4oF2sxcglrKA08
	 6VtHkZUBUe2ZWaFsQaxUZ5LuUikVS2SqIA6rZdu9DkTUPsG8NkEy36RFqrC2sGYE6173w
	 lsdFMVUH1MwSwrCNflCaP+y4KmqmAm4Dw+PvDdOG7RBKGBm+Guwxc3c8E988q9JnGpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
	b=l8kVvWZo0r1bXbzRmPIy9iu6uZgcF/NGaYO91Yk3TTce1xdVkxWm/ANcNQn1kRARMt7o
	 yQ+C7kj77X8MbOz/7L9gIotyjk39ODcYlJcIIz6/ABrtodAHEvW+i++8x8fwjB6NamyFx
	 ggFw7Ssrkcaly35wiASwyJcqY6fgS+WOddMS6D5QZiiUjJFubOyX55lxYZ/mnyEtrl4AT
	 YXPxu0+Y12zdpJDtN9NBFnMv/iO+qM5Q9o1LI6T+vgZxoIB0pqXvlsNJp+cXOVXqMf+kU
	 hocuYuWdBlpJ6B3QRLmGqkRdQJShi3BN2eGTIwt1+Nc+RMbUBkFKhcRQErVQ6PRAmXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVh4Kmoe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCDF606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCDF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVh4Kmoe
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so1332721fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363654; cv=none;
        d=google.com; s=arc-20260327;
        b=YqAK3iZ2WLbL+AGXRTktNCj5eR3fZPd9nd7tLOVrqXsKdM+J7kRNHGIssqeIOSdK07
         dbt7AO94tJmZkgkcT+PKsnO4iM2ocKy0WfdeL3q6JYvFEhA1Mi+hz2FIPcenLr4SMIKj
         CsroZ779rsrpnjBEY8SiqMo6ocQPGqnKO6OXcO2ieSb8DjUwK0mwuwamBJLXU3AoOOlb
         D3AWKe8M0nFmcvKCoCfMvekuXNWm8KcATrxhPDeDEPGY2uCEOvJ2Me1Wv6WDcJwwlM87
         Y7eJhvMqwWH5Ok7TyaNBa+LzX0RD7bp0t8szB1fl4AdUQq6MjvJ8p8qMMe8ogfN/WFpr
         TOKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        fh=Z14AeotxQd/VBML3qhzflFlLq/EiP0WyZxznMU/GS3M=;
        b=NU2M8o/r97XrN4q5ZOG2UqLIQ2exRTIWrHwsx/5Qrid3rqHo5drN9/GM1nJPCiNLPf
         XxWf1kI429bG2nwFiIhzQKY/rqkinv98sEsp+nSBPEJjmP/EWb0kr9aFDAwF+P8Pt6XN
         dPhegoq988Csgu6vOaE3FYraTwXfd2fTAhqkGH2FpBBP3O5UXkLmMkjTtA97nbJuyjx/
         B3VgfTJJTRgVDw9Uw5zMTVVeKtzDF50w2+OrFTZJJszsFMy3vh2GwdXMYDT3HJuqSraj
         ua6t+6TCBv+vnleIGu8D3IcUxX0qmDKuQrqmRaTOz22f4ruRxKkltYX9WKDHbfchZgLs
         OsHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363654; x=1797968454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        b=aVh4Kmoe2XMYzLFnY1fPJ1enzSeY3nIsXCy8PgRdeVU6l5r0bMOck5CWQCI9SM+k4r
         suR6zWQmr6sa6WOD4gBQJ46Ui8osJ919NqkcGat6fZzr410ONPe8p005s5hCRXKbVmOt
         qh3y3+Ney4fsuhr1/x1V2lzALVE8Sk1/7kkcK6IoindVRaHcf9TmU9QTnPMJLsooKD4/
         wpfqlWqOUAtFqGY2HoDyg/W5SdAhcftjGV8QzPILIm3RH/Uw4KmQb8HqfK5+uDf0Q+ST
         CGG4j2BVbyeGH3dRDM8ULav6Mp1TCUtEMBmdrJ9XDImqEtlESh1c8YYpm+rpxbbSNeyi
         p34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363654; x=1797968454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        b=sF/aPX5w4SLvkskfq5iizGtqyxn9y/oZOwksLZk5uUe5N57LrSyw809Y6uwN1vsFgg
         WelDlLWBXMUvlOPdhlyHZ2fise/rPo2hbI9rf6AGL9svTl1G3qOYce0k6sD9XuNs2+yJ
         50LCHTRqIP9g5wTg0zhglpS/ryc5P7gTNJBkpQjV//+m5xPYdWDCuEfg87Ofniyth1q1
         ihndBfPpcg5+RqYrkr6na6oiD8Uo2inreHRsiIZ4VrHqvbajq27EjD28Y2QCN8SGf1zw
         5LEQVpZ59LzVC9B5/y/VRKJSmRT0fklfZfEaOlMx+/Alkae9fwIDZ0ZRjCTzGy9YZnUC
         4s/A==
X-Forwarded-Encrypted: i=1; AL+hErE/YL16Em9V5gl05tIXKyz4g1hfuGs9lTMVra4AjQdASHXmJmcAkKzGrl/OgUvwS00jDrrSiOGJtuXO4f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3CQu5Y7lzkhy4pWk8R78n3/t9BYUT96FgK6VWb62jpschX2nG
	AIgIRIE+ON2za3/2yN0yLK3cgBsFgGi6PaLw8aEbRkJy0vfnE0DJ1LZyz2Npq80t7GxbQgKZZZU
	w2OfIVU2i341FxB2JPWsD8bYNcH2eVVjUhUth
X-Gm-Gg: AZFdTZeKiETYEaQb25XAsFVZE13YsbfHz2Kage406r8RerwfoQsH6W9U/eTRbe6Fa7L
	fXxLczfvoT1iaD37gLbtU1rkgG97SYs+Yf1+1CHQNKzUmGOPDqdFmotWswQ8oxwX3DErOeZkrLZ
	WjYFRthW5MV6DOpFEi7rz04rqOXKMJ3j0fGl7KeUiadi82P5SX7ZiWZ5cQkMm7hg0Wop1LohZK2
	8Y2F7+49bGBFWAZeNT7zOApsAAF1eaFRwCuynzz9u9eULaeFmbA6BeuXXV9z88d4ESvflcOpk2l
	1kJB1jKCXgflMJLCx8QgY4l+QGll7mRiI6vDr+0ElunVx5de9vBoKfHXPUHX6l+uVxNNg2We6wT
	007T7pEpbh17Zd2+b3gRRSk5GdmzO8fOBUu0zPXPG5AHo/zObzeKtazS91JTF0XdH4eXQhLRgtx
	+I6ZXS0kzlGxMLp+Tb4iEyqaobTwqqTydXfrTc96U1cf4FB5Jvm6lWTjSs74nebENZD5Dtl2lAW
	cJ8A12nEUgDAwWekdcW/740f/ctEyhNJzP0GYria/IYG0Gq96IccmHoXfN3BvHmG1RITBi7
X-Received: by 2002:a05:6512:159d:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c54bfe37ecmr68730e87.4.1797363653938; Tue, 15 Dec 2026
 11:40:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201224526.GA2131629@ax162>
In-Reply-To: <20261201224526.GA2131629@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 20:40:42 +0100
X-Gm-Features: Aa3M54o2g8X_OllAE2vYcL5KNCjM66an-0IWcXD12j0KCP-BpR9_AurpOdDODIw
Message-ID: <CANiq72ktdcWVO52_rUpgiLC+P28hQ0ZRrx5tFSJ3yLJtJpzemw@mail.gmail.com>
Subject: Re: Prebuilt LLVM 23.1.7 uploaded
To: Nathan Chancellor <nathan@kernel.org>
Cc: llvm@lists.linux.dev, linux-kernel@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:45=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> I have built and uploaded LLVM 23.1.7 to
> https://mirrors.edge.kernel.org/pub/tools/llvm/.
>
> If there are any issues found, please let us know via email or
> https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
> opportunity to get them fixed in main and backported before the 23.x
> series is no longer supported.

I noticed the .8 release announcement and recalled I didn't send this
.7 one, but I have been testing it since then -- it has been working
well, as usual! :)

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
