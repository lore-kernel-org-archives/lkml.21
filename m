Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937781;
	b=wE4hWbgs/TY9WLgNiAwjYpeDQILZ6sSzEeR5FR+IrLqgMlAu+ZGXtwN9imtjXMZBOcJ9
	 HwjGnB075a85z63sGUTmkIZn92NNkJ/hZqXLQaiwjyjR7HyAwyNYSkSKj0Jzei88hFGjk
	 V9bL171sM2pr61VkkChKWmMdrtqwLf599ImPx/vT0euUap3j3RHu/ddYhZh9BXXy77616
	 YEYnVMDdcCgNfxistm6xI5GvZCCEIWo/DoP+4+zyE5/4MOXy+XA+sMjk65D+SUKiBvlNA
	 V/a4xRBNrWTyPuzGfKJsQcKZb/W3E79eJuxRoMN8fDH6DQsBPJB4Jk+gXk2QqNwmv+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
	b=I3lQ9h5a/59jnF/8JB33XhKfpj6kRspPWeWFholyfFwqMHN5kdvfk3WByCt3ZN91Am8o
	 jKCgJLOHWuh/iG4QNj5vEzn6xhg6D4kgpIKXMAP7w0oOAq3eOA1xkwG1r7FLiD3joRZdL
	 CXnLvqdnARnd8xSZwqTbVVL81Z8K6SSgGLtfvz4KWBiOpTPhfEVHFEmgPaF5VUw71lOch
	 /tpJWdRHj5p4zZkhE1G8firwoobm5wKqet3x1MM2TqyzxNYSdn9dnG2uBCbPY/w57G0wx
	 i7tE6Cl4Sa15Nk0prxe76hx0Jhq16xVaKouw/JtQnIRCc5yYgkS/95mpsJieHYRdHtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6FC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so16561a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937779; cv=none;
        d=google.com; s=arc-20260327;
        b=dnmDHzr3DLNm42UnEcEt9DLN7VWuOngOpdbds+thjmlJrDHNJ81yt3vToQp0k4zh4b
         rnbJB8bFRNT4EwMVGzdSxv1L9jtvaMH/k2x74Yux8hj3347+e78izh/mowFBSbDcxG7v
         bkttCi+AqCRRGZ0X0tYh/DGBqvgE1e/71j6CNd6xgrAsqL31bqcczwz08CoKshkVtSTS
         alQ72oYVM9SUU1c8AGxs+Ts3vp6JiqKMhI/xjx/ihasA569xBVLoWajOB/WX1ne5InYF
         Du+oFL59v62AW0t1tSlc5yjEQm875ZsxKHVcDebLEfMaUy37yQPFaHu6XVAPWRczqbC0
         x1Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        fh=D6P/7k+XWEAyFw90J1lgsIcC044LtzyIYYtKUSzEwbk=;
        b=jwlFCJrCJl69S4BnVwOYeOPL3DYdiRZ4YIC8FUpm8Nu04YOdC/8W9x7ojPELgue/H6
         4bAm+xzwRz5WRVQKew8q325Dfm6hBd2/E7yEhbG1CFTudWRpXGYDmgpcspLXIYWwyXWE
         gRBxvq280ad5UZCDgReiSNWu1YsMcm3YLGZd01gzujp/T0oxQAZdl5AyZ3BsYv/ldAqN
         J2CXa5GsOtCgc330hBe5lvr/x/ka88sKjBKtZH67mVHoboMpWU8slQ5nASe9/DuxZAil
         gMr/Cq8pj9mCVYzjLVXRmVJUYuGB11ATb96u61rYHt4A1EctIo6/f4bLStgbyYvAy2Re
         iyqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937779; x=1797542579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=JNqdfcSNkop08cJPXdQ4TOAF/f3cZ6iTtx9D8cuPWnWTO8cAaxcOVtThynYn/9LJpI
         ENFlPo8uNQYYav2arQ3EmeEjZgt+WTI99vFoqLvaejgcbnobP8u70/toy2Gp57UJ3QgR
         m1aadx+R11hPtpX3goxpPu/6B5pAeeVi45WThytG1P2PxppoL74qaoE7P1wzWL91rO1H
         81PT07RG/UgrubmPi1OFFL+5tVfjlrSFuyiyvHeQJGViijEnEwlZcMRlU3gQE9xtEXPe
         re/4R1Jc4zHIF48iZBOawfvnxpYiDa/TBwh6yKb8S4gzJhIv/93HlNCImRzwoP/IWrM/
         5JTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937779; x=1797542579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=OYmkX1ZZwcnx/e7S2GvklCClhN8QFuHwcVv0VHy3Yfq9rNXjHYVDioaUxbim6SLGLh
         b4QHvkluekc/s99x491XU+w0KYJVO+EqyAmHfJTWLLKMHqgwGbge457KyigvsjzLaxmN
         ERSr0dEU+6gUCKnSyBxIuKFgi/DIUgFE68FjHF1eHuH54PxKLhC+GscafCIC/1ztgFdb
         ZCgOerdm5dqLl2Dn63BYZZ3ip2BacY8RxF9n6hzJvdTaloCGj4wzBqh5OTp3n2oy5DO1
         H9HW7Jhe2yq2DZKlcgZ1Oclv2fycpTa0KPVDMyjsT8gSJ6hs+WVB+0PGz3ALri5SR50j
         WQwQ==
X-Forwarded-Encrypted: i=1; AL+hErFumb7s/6NqpL7rWB5X50ylbLdarHe8BVIWM+RAT7E9iUPKKTG+CE+smXkXhAb2zuLxM8iK/KQ6kUFPvDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uENIG1+VO3gLSGS7yOLfUdx4mKgfAa36s3ClPSmjwHo10o9b6Cx
	+uMSK9MMQEcIz6Li2X/uQX/2II+GMb1BBA7cDaxichKa/DjM+aq/wlh/mNLin5yAdP/wRwt5kPv
	7RNkfTOwbZn97xUGPpbZMbMPkRcJmsYU=
X-Gm-Gg: AZFdTZc5cYxPqQUHZ7TRlP4mfHMp+O2oGZrJZbOKabs2KzKBYDQtb22bpJpcwF92178
	jTGSjskaooT/io/9HKKx8j6nAqjekJOlxtJw5dTdAtQ/4BWzdM6k1dHoucQUamP+c0UAwZj1k8x
	F/oZPMdb/ivo5ZlaJBKe/oVAweFU3CRpbtftCYvhnuli/zhfwjcO5WFw+dhbR3w/Nx0tz594ZHe
	5ygI9O0JMqE9JrCgn0Gi+iDMHAOL9Dh/O83jbXPetTeO1eySFlr0c7/8TgrQqgTK6S1rGkd8wel
	pVrWSiTDQ4OhpNILPNNBsqyXmCw5jzP0VW8wBEjDqVRFco2uXgO9f1Qj9TQFNWboxo6gUoSLxQ/
	ER52G0Bk1625Zuw6gUlLrt/Lmdv+LSGIz6HwSEBQJxVBsmpZ10YYXwj5xFtBY0gwUPwA0K/I=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr32471166b.1.1796937778893; Thu, 10 Dec 2026
 13:22:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com> <20261210-healthy-tricky-loris-fdc2fc@quoll>
In-Reply-To: <20261210-healthy-tricky-loris-fdc2fc@quoll>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:52:47 +0530
X-Gm-Features: Aa3M54rr6JgCdDCPHfF24ISwPrIjrglE_vb1-f6Zex7Hyep4nQSUlKzi6eT3YfA
Message-ID: <CAOWyW_74rf_Bju4+sxUfCKwY63U761GC1tN4qFFmbpq6Ezs6pg@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
	Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-omap@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 2:44=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 02:45:12AM +0530, Bhargav Joshi wrote:
> > +      - description: Incostartec board variants based on TI OMAP3630
> > +        items:
> > +          - enum:
> > +              - incostartec,omap3-lilly-dbb056
> > +          - const: incostartec,omap3-lilly-a83x
> > +          - const: ti,omap3630
> > +          - const: ti,omap3
> > +
> >        - description: TI AM35 SoC based platforms
> >          items:
> >            - enum:
> > -              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-=
T3517
>
> This should be separate change with its own explanation.
I will split the patch with explanation and send the revision shortly.

Thanks,
bhargav
>
> > +              - compulab,omap3-cm-t3517
> >                - teejet,mt_ventoux
> >                - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSE=
VM3517)
> >                - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TM=
DSEVM3517)
> >            - const: ti,am3517
> >            - const: ti,omap3
> >
> > +      - description: Compulab board variants based on TI AM35
> > +        items:
> > +          - enum:
> > +              - compulab,omap3-sbc-t3517
> > +          - const: compulab,omap3-cm-t3517
>
> Best regards,
> Krzysztof
>
