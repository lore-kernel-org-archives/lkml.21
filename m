Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400270;
	b=SqjSqjRiXsxjfLPySuBPZgM8+2j0HO7n0wJD3xHpmp4Trq5CokjFJFFRX4BjSI6FbULF
	 cEvfHVvH6kwZHmzHPkrGiRQQucYL9Qm1ieig0S68CHCo4/56k1KnUTjOzerDpuQbJ6XdZ
	 o2KMj8tttTtiYJaHuNrTzftmtdM1uaP1psHcmoRA28FHfUPFBya5JisiWFRmB3gJaANiE
	 btqBYpXnXfD6numZCScxAtQZKb0Ov8cAvQXq8SAGjfMJEtxTf9v67ZzmmF8vrq9IWSqYV
	 aadkX9KGlV1JPEiWQcbcltnjS9M32Em09N7iKNHtTMXgTbGnMiYlTd1R9OiGx5kS8Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
	b=rh9Hpc9aQ4UeOPtrw63e7slPnbkWIhRTGjwe8uUuQrKr3a3RWdrVwawg5xCXivJNhdP6
	 mHGnlX2cbJ+cHhMISe1YrkBD8k2/IUsTYHjqnKJEGhh9oagsGW5lGuBpX6qyMA0czlpPq
	 tDIj1m0nwI0ZZtH8hI9dA29X3uqIq41m/u0Kl6c3Z4h01Hanp42wBC3OvXvYULqANoisN
	 lBNt4yizfsd6Y+S0cdq57tVjrb4s0zw+PQzCmCzVfJvdVcgsJ4sqyz+cW5eZ7uyZZ3of6
	 Wkk4zSyTcUntjHZg6W5JhQKyTInmyH3y5gR26n2ydVCnWeFJsWhdcRcker9nGP4pklQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="utASojQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1E9606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1E9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utASojQ/
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e7e4b493so8595716d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:04:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400269; cv=none;
        d=google.com; s=arc-20260327;
        b=NIbl3gKR0WCqnZndDpXHpPj6LyBHlFd7i+V6KNi7/GJT7NdGfMaOWKRVxg/vMIMPA3
         zoO40R4GqUtVV9i8Ye5B9lUvB/QdS6/Thpt47tLQATXHRckUTumN4R9rQuIPhfBLxrVZ
         i/hlPx6VzlywUbawAOKApgEEqOPJRkaC0P54ogpFz2WHNsYcwP+fc+mBSXVCyX7HDHpp
         KTketuoQAjbkCXOlNsBYe/eOfpgV2levRmM14yXEtAquOWDUuHSA2VmmxGBlnzkccXKi
         dVI/2r34hXJzQYHQaROahlLQNHdTY5BwsGyZq3zJP8IE3KGLLoM+aPaX0BmTjcm/E4mv
         b/+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        fh=IOrg2SLu/bF17fYCGEzWJ2hXui3SyHf/nSeP9iPh+bI=;
        b=O5yw6TGK+u46Yr/aE1kLUrM9+qbzEQgJqPQ2SI+Qv2sZV+HbQxaVzmXZMsD9Ux/8l6
         MOjqENmx7780Yn5QWwhS3sNTNLe7P1renz4siNySItmGdTMXVP5WEwy5H4UN6EjQYoGC
         PI1ZNGc5YlhiGvyrwtiuuFYUew0ty7WRj64UkBLEixcNN0GznDG2/gkZFFFlcNU80CeQ
         tfJODlwn0QPTmGr4h/ynLddL7AqSxlOWAuai2lqIGEQz6T4Xp7GQVu9i/Z1JYP6gcY/5
         coI0il/QSLY0SZaHVnRFku8utP2QeVIQk2YQuYx3vR4RMiI60VVKaO1WFQXd01wOMnQ0
         Pmwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400269; x=1797005069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        b=utASojQ/EQDXQYtD8ay69hT9DkHXZ4DU2k1pwB75oPxJmG6VzjTSHzT2lJb0m1tLl6
         +P32Zvv8p5uj3N43wD+SvoGmXaBCXUMWfn5QOMFc1lYedOFd3QWB6FV+x9tSHJOeP/6r
         y5Mk1nszAGKXu+/Yh5kFJ1uz19QwiUCorlItaX4OBz91OQyCvqDitwC5MLTCzXdt0dbH
         E1guhAKh9x7hjsVx91IbkXbe53mF5C0lSKEWWkyiL4Mx53c7BcIYSTad4l34fGK1iRFH
         08bggFnEJ3IjYFwRXSZoFTgrLGu9KQfiwgRC06fKv05Fpr2qctLB76cwfd0v89d7Z5Ku
         0TJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400269; x=1797005069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        b=UqXPVodLdvayKwVopPRHaBZiCMo7CRb3QG/AWfnZaaOqOzIBNqLz4DS/u3SGdhJXp6
         fTrnUrFqONnC8NQZLcabp1aZSVcMVHXi8h+ZzWgpYjJDCVIcDR67Jqajcgml8ZqcNp9S
         wWC5Io5F6iACRkXpWCdDOvWmeUoEFWSc2efBC1KRThuVxpI3jp4tqIuR3OwRAW+wzpVF
         hjMSBDbGMeeI1wuPvs4Q26OMXyxJqJGW6JyCqdUqGYCXKWXjnQF0n9FwJODU5PPCLzqI
         RmtOLualPDMvMqbe7H1KWnE52E1dkJw6zZWof8Sv+Qsbqaa2FfZV4E+RGU4CvlsFDIV0
         VFeQ==
X-Forwarded-Encrypted: i=1; AL+hErFUUaxAPUVYpYC3GueXx3aFf/pyHwweYVoVfyETsqCT1ZCTGcQ4zX7wdkSVBvtsvjjSsEzFNGJtGCjlvOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEstYtOO/EkOwsW7FB5JVQTBINLQEyUogzBXIl2rVGlP2FqgJR5
	l2qvwPxG+b7VmWKDi0PjWX74eT1iDYFl2K/5ehrnAUijVBieU6irZYhd/2Wwlq60xYzh3iHEkeD
	79gBq+2Mhbso/KxB1WQrz0p2P0WW7Z/3TxxQg
X-Gm-Gg: AZFdTZebkj5/sMPgTUDbix+FG1gDDYVbtF0DrIMoun0Y7g9Kfm45BA6tmq/7KpNyFjr
	RpGF4FyWg2ib1NWsJSvnwoKBPKRCncA2e9akdx+ajS5x+q3Y0SkYv2axt/KrnwhtNGCVfFZxlwQ
	xfTNjwKQWPHgnTgm/nUndlS73DvxMXmKXLqDxjiGxi0ZUbDEaB6Z+2EdzpDRe21bnqh98aWeKjh
	oBZhPLA3vAvxkyGWTKhH/P6M4Yhh6kuncQ7I7Qd5S+AMrlYLKmUfwe84U//cHdYizNSiDPFRVo+
	UVuBIDGdDZqLBfB+WFxpoyLFodGnZW1AyuGEkkTnnRbmSOyUf9DKrYPEeW54cpNI0UdkaIqdww6
	089mnsE22JasRdACmZ14BAndBAzNid1dUi872
X-Received: by 2002:a05:6214:3014:b0:921:167f:b6d with SMTP id
 6a1803df08f44-921e269d133mr38528486d6.26.1796400269024; Fri, 04 Dec 2026
 08:04:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org> <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
 <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org> <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
 <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com>
In-Reply-To: <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Fri, 4 Dec 2026 10:04:17 -0600
X-Gm-Features: Aa3M54qqSLQ-IWDjuffGZ9JBo3J-KYam7gikOEmlwaqciV2m_lYt6HgjtywVsys
Message-ID: <CAPufuhZFPh3=Kwb8sxo=csbEYHjRR-gOnDg8SrHz1rvR1eJn7g@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	Finn Thain <fthain@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Fri, Dec 4, 2026 at 2:02=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68k=
.org> wrote:
> While Coldfire systems using U-Boot might support loading
> zstd-compressed kernel images, most other boot loaders don't support
> it yet.

Looks pretty obvious for projects like U-Boot.

Best regards,
Artem




>
> Hi Artem
>
> On Fri, Dec 4, 2026, at 02:16, Artem Novak wrote:
> > On Thu, Dec 3, 2026 at 7:00=E2=80=AFPM Finn Thain <fthain@linux-m68k.or=
g> wrote:
> >> If this is intended for CONFIG_VIRT then it's hard to see much benefit=
.
> >
> > FYI, this isn't intended for CONFIG_VIRT just for clarification;
> > I was considering it as an additional compression option for m68k
> > kernel images in general.
>

> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
