Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998196;
	b=GdBS4v9CWUbKS4GcD2ldfyAQ85IRGZvO5f1r+tlSjcCQ96PUDAo+8J7dOIlhz/R2aTkQ
	 ovOAQYkUXN2gl4tdHgeMtKatZephsGeyQautOt6h5JtKegSftufqcJ5+DQ5/KE3Z4iTQP
	 KgUMLntc10K418aUH3k7gdteyWzzenh260tuh19gdJNT1u7b46QXL1kdccRSf+oNZ3r/p
	 ZrQQvsVP20D1uuzJb2moOdOc/l7hR7Fciv+gc7ypJ8bXF+bSmzXvAMCDrThi0LJlL/Byo
	 G953YYJyN0UJvFwIGz7dr4Hq+bd/iSxteEuI8WQR9D3ryGLVTTgJ92ZPIsvL/5gRRHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
	b=zNGSevaoAgW9/mGtkmfO2wcnnQ8qxLFGt9kccJHjqFzgmQpaoPJ8qmRdU2D6tZl+PgfE
	 siw+8mGf+Kg/esyOgrx6gOqfdGidNAOQs0QkjkiPPL3LjlCGegSkbL9OAdxnlXnoCmMpo
	 IkF7Sv3vey9j1Hyh1m7cSoYgU46h9HwG0ARIjRW1wbmzOKZN3TeISvqLegEFmC0WBXA8J
	 g1qrJTbYoSP4deP5m06klrV7YoOUYwtYiLBxfyYcyO3iXswZ/NFF48YNypc/fxDjNMk8V
	 AnbTd2sF8bLuHO56ysTA8UJZX9Cl/ZIU2z2UReKzDccf2RXDLIFf4qs0fNqsZTUXVNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35390606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35390606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so2331418c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998194; cv=none;
        d=google.com; s=arc-20260327;
        b=WECqSJx9n8Sit07qk013tQr34kjx9EScAhr83vEDYVAJQkZp3bqgXGCLVrcCsk/6D6
         yd5LrBhcRpiOKjtBfJUW/p4NP361VLFhh78bMKsUFljSbxtq5rKQqo9osi98wsGyGlmm
         9NovGfhB2MWJLD/WIDX20rL3TQoYkYO7ZZjf5i5PE6uCCAOEiE3sdJ1wuSJEy3GZWoWT
         PjuJPTZ0Pydsp2pBLBDYPlP7H48GJrUwNeECGIBAx42NKXLn7YZciQA+qQcKHOUmsKwm
         41jBzk6WMuY4bx3h/QnVbCAPLF1Hc7NI31rY/aFxDYdf910zIVHK607oOXIGL+OY+a7d
         cmBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        fh=xfy6/yy0yGOXt2W6Ig9xXMhpGXMwgXNI5uIvmIN+ybI=;
        b=dzoCf86z8ap5ZRT9nr227uVDjiOQ1ncAdq16eR0IWsoNmUcPZgiP2oJ0ahTcOcMclg
         ujkd7cH2b46UlpCPDq1ZBXCjqrzHiUnXOg4J7rW/DcP2GSX3s0cm9NvEs4WtcfA0EdBl
         CZou9BnyGC9ABQZ5/o+F3LZK3WrnKf1O7PHaH88ajpu6yMvbYIPVlUwb7fO/Pk47KuRS
         PLjRk5Wzyb8MucEw10r/a40k6v00teJkCcBU2gsbHzQltoP+f+NDsW0qOeSEP3x5dLo2
         NoWS0n6cxsE0q9HtqpdB2JsbBj1bs/gO7WKDosDx5mxKtnuKTn8YqjZuacwj24PgNabQ
         rLJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796998194; x=1797602994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=WX2SNIqSZrMJig1q73Vqbvs2lbYT96G7ShZ9bIVvVCmgTqB/Qn+Rs19L9caOF5/VaI
         zxXpL3dgeVJxdPr8xfbqOTki6fbO78xv3nsbHkMpbtFCBkK1bgPHSE3jf52Hu6jtN7PU
         9YTyv6FybttxvlsN/u4uvlL7RFcbvvxBim3N0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998194; x=1797602994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=u7Tex8799fDZxLxXkfVb1FQLmhWvKAQG0Zqo/SQ/gykzsJ9Oz9nca5ZD/ego19Kl7x
         00iEGYbI1DR6Uy5CAOBC2nrHwo/cVjnPsRcPR4zHu+GsWyqPdma5M19io/AVgNmjT+E3
         s6ZELVruMgPpDUUI7LflB4EHyHFfr4ZLhxrAFuzaeRJGEbr+3pPrgbtBy6YbPE9H48NV
         82BrpmTyireZeNws4bBj5K/NIyNfgOVVZrdGNcCWg1ms8mB2Wi7veRCsgsCcHuGBpUwy
         4iL2vfQ+hNskCni4Rglp3XVBJisslTj5tzC+xz9OT/VKJ/twXHzk6Jx8M8AasqDW6wI4
         mYGA==
X-Forwarded-Encrypted: i=1; AL+hErFHYUTA7j8NBUeFmb/sVA0uUsc+fTEfYMD0vzOeF0Q8Mba5TCaDq8svkcxhliRtoSHOAKRdRd+nl0hPGxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U87MURS5tjqLL+r5CRMRyqb1ItzpYwmMp5afRJAiX2OyOtQmH
	V3nPqbuYx4oF6bwW8LUKajlHGJLTQ64MGkxacb/2zFeUoir0qsRxRiVESLJwTlNUup6HQX193D0
	PhcK76VflMp3h3iKpxpQ1jaOwKaXLHHTrT4KF/1vkU9LtC7LZtOSs6LxyO0Oq
X-Gm-Gg: AZFdTZfg/Sizpnt9Gr1Ub/ChK97zBD6HPakvg70mY5t4ffrFd48EAjTnXZLUlOmIlA2
	0gZVrUSJfCqyFuZ5u/uQlF4dGM30PSUGlTEtPaCDh0Ji04oeTTHobE4yD8eMO3xStLTLLYm8UmD
	t+kofJ9i/8KZI2JuplMmN6TalWGEr+iyUvCDTCp53GVUtBPPYpzfZ2Cs3zDgHFshiS73wV7rjlA
	xMVCMwtf9Cr75oITWU7G1wMusa7ePm1KWUFtG4cwZ8aDEbzpvUmT+Yb+8IlRB5RP9qvEaFLq01c
	1E03B9gwjMWx+uH1E0zcYVQk/r+/w3yuiZV//kZXoGTHrPeOpImgAVViYifB5j69JUqjcb3xpEr
	CHg9XZN9VyXeHN10mCkYInrvwM+aoEBm+IcZOrFuJ5/ClmHP7rj27aTtarIHZ9xPpEdugLg1Jx9
	ZOj51j
X-Received: by 2002:a05:7022:1703:b0:1a7:216d:157c with SMTP id
 a92af1059eb24-1b614f23791mr2540825c88.34.1796998193967; Fri, 11 Dec 2026
 06:09:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 23:09:42 +0900
X-Gm-Features: Aa3M54rl0B_KmjLCV537AxXsrguCC1Y6OCHzzGYN0G6zX6Sh9ydrt8s3gH8jZdc
Message-ID: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Russell King <linux@armlinux.org.uk>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

On Fri, 11 Dec 2026 at 22:58, Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
> been idle since January, so I am reposting it with the review
> addressed.

Thanks for doing this!

> I am working on the mainline support of the SigmaStar
> SSD202D boards, like the Industio Purple Pi R1.

I'm not sure what parts of the SSD202D you are using but it's (I
think) fully reverse engineered now including the DDR init so you
don't need any blobs.
Maybe we can work out the bits you need and split them out of the >700
commit monster branch I have and send them first?

Cheers,

Daniel
