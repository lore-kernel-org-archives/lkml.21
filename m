Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797615329;
	b=WIwqxHFBDHhacRzOBx292T0AsvjuTzIfd4cfVI4noL+rdU6bH6g8Ca9OvUJHokjfgAOL
	 WSevJjBMj3l0kOBHbx9DISsyrJnycLgUN9FF3ed0LQjnLf3Ep08a+RfzU2LoMed08fETU
	 TFJGTY0qOSzIkJgthKpW7Kh3VxVITh/JPPoM445n9syGTizEfEYZf8bAH02lUZLSehm6J
	 A2tW5rV5g9usxhfLblzemwgsFv6SUhZgM8stqi8DFc2WGjfyy/+2c8uXrhCJR/ZvBboDO
	 aI9GdXzM5zbSOg5Bj+miwIQxwkRa55ODaL5k9/aEied8w0KZtYqH3bzaibHEP/RXL6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
	b=z7/T6shKk45r+hTO+2Ah/1MDhqcmdFnAjSvPquKAE+8/gOZ/4nsiyh2h6zanmaVplH0q
	 ckyLSXV6OZ76Nz2h/IunHGMeUEANrmwtX8dolQ2r3sMQQPdqCgg1Nq3grP+st5pUxt+vl
	 12c4QwKuGhgFu04psb3IDvYZkjm1WyhSLjKgmvq5BPNOzyUjisaI+95/ftSiGbhPs6S13
	 MadxhRQBdFUdEjkpBg42++nR7lBJvtyoXxfa+PKaflOSJ8MYAZoIqiGnLCm4ZamQYEClY
	 E0w7CR7SxWKQafh3KzreHayM93YEh/AVReVSB6neMxqfAgif6kF8YcjRiS0f0tQR1gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMgFUM26;
	arc=fail smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ECF606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ECF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMgFUM26
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b028238edfso3153281fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615327; cv=none;
        d=google.com; s=arc-20260327;
        b=S8ckEvvfj5cWD1vKWqijHa0rslXK9P5W0MZu8NpPmjyz2lwSeWOLX3VSxRs1i23jgZ
         uIbKL2Gj/29gPLQnR7TLVDd47KxRQ+auraauw6fWFZAfW5yGfdG+At82K14axhWDsl+T
         ekdFEMPGeego8CN/x/ESKPFRLbhlieVr7QbRG844JA6ggBY+iYOQVR/muKOlMpQhiyBa
         4RboeRPEs+ExRbw4a1WlKRo82ZToc/kxQlohPEkfLbv1nwNqiLinm9hpZgsbk/cLHCm3
         RPdOOYvFCGKh5R+P9YVLFUs1SCNvXA6O4pM+LXKQlAiuQTZDDuDJE7hyUDVpoI6u2vM8
         0Wmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        fh=IhkyUl6pC5i4mVw8UN/8ZQw+7KoCj2N9oY7FY6S9hKU=;
        b=jw9P0igyFEPpriajmM0nglKzANH37636xkMd7ogpPof2EXHO3ZLLr5pJUaN34m0FlE
         epcdwgSoXrRlKZYdnQJ+jrdKQin/RAN2qZHIZWoMG3ZYfK3LFTKLaOpRe2F6V4rTw5w8
         UlUFDyKaSsZr+n4LPi+gZc42NPETlAtVSLnO1ULiVA7kcmA1nFA65t5Sr+yB3BnGQvNy
         IYp/mFRueR48pSPTNymY4uQmL1l2kCq4ovXSj+tV5lG8E1UJCLE0sfFtzIVOw/pPWVT5
         j2BdOvXDM0XSFzqoVtwiJnt64k2UR+rShCzAFfQ2kCrClM5PJSLudBZA6dKT+oFOLlf6
         xn7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615327; x=1798220127; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=YMgFUM26+6PTxkNyLSSFtuhd8VShPId+0NVkH3K0F2k1t18CUaPw5sB+dmpmxtfeWe
         f+xxLsbCO9T5I5TSZAMPTIJ0uJMUzNye9YavY9Dw3kwhqIdZB32AaZg/fLhC0aBh/3jf
         86X/g0Hw1cKcOAvJd4S3UaL/6JeBJOtbJ3GJYBrRtT8FCVDomeBhfK2aCtBLglvks/jm
         z1OLcEs29rUo2Z9F5Dmfr59u84FeEt2eZHGCtEESVUyItyEjk9840cDfdsKCSTKGzLY6
         IjaqOd6oRjVz7ZxRQH2BqjruV/4a4xiW4Fl4EZdgYNLuiLhYEG+HQ558DWQr8Mm5xx0x
         H9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615327; x=1798220127;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=ysYzqEFcsbrOrA1VOpixay/23Er3HiIn1JBd0R673k2J7FapFNZ9irZFb44CPP7BRz
         MWZDOdZaQQygR6g/VDo9F42DmF7EsXhMnJGUcOhlerqys+54Km7fq/wpu7LoBIhE89F4
         VewwhQy5EyWULHX1M6NYKBKux+Ph6xe5OQhvM9vxokO7LKqlB8KnhvIeAOJF8ZaFJIUs
         76XK6K65lsycP+xU8wjXitj2LUnJcJffSZ73aj4Vq8Fm5PpO2W0e7ayNI5KyT4p/uTV0
         6pGKANd4scCWIAEyq6CGTUdSMNIkvkUuZqSuPrDwve3tisTT19cdZzvkP5CCk8qri2YD
         eAxg==
X-Forwarded-Encrypted: i=1; AL+hErHR7TEHUc6X1O49Moa3cT0V1OcaUQ5hS5OXhcCxOAiKZ8N92CH5YPn1YybDrGDRuRNLh8VZkxK7//+qWqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ji+d3AzBbLCX/Mgzh6I5BAp3REauzNPiARb4NLF8jlO5fEA5
	uEzgqieKC0VmdxsRmXNqu1lhLJmRC+T1fS6fPChs/XcjvU5E2fubpzQIqJXtueJ5R9eyRrFlihw
	f9y0RTK3y8bxeVl96PfmdWp8XxoZH5S05gFBB
X-Gm-Gg: AZFdTZdNhGZiXtJCLvdNoetqUQnZEwlX+cUlf99T23r45xn67iUhyYOxb8XjpNM1V+v
	/uaebQCZBbnZyZRJ0NRUL0FlfFGAv98LDrfd8Vj2FsH2hpQD+yQIsoUPnMuG1eUdRvmDof6B5fc
	LXHhP0zu/hoX8PjWuRXeDYghwniB4TBh2KMVKXQd+DWR2kaAlZS/BVqrp6XOykR+l0x0XT2LjZv
	w/NUhTMX41mOAQq2LDJKSOctb9MJqpr0+QNVt7vTT2ELr+d0bbCIr243TfV5yF9S2qmOqj/MnHD
	a8H5QZBtifSQ3GH7TFVYsRZfhv4ruHWzO2wCcX2PYY4LyD+YQMK41HjUpu8Y4jzkDO/5EhqBjQR
	xBUFwvMLrs3YVNyXMx5pSNmSeJtvxklkkNjw/GsCc3tp58gD5fQ/Jq3zkggdY7NjC1/piJuAbYs
	WagKyTa+T2WnbC3U1iKA1E22j0dU8fKEki7b01Iicxjg==
X-Received: by 2002:a05:6512:3a94:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c55ad94ba8mr1797502e87.2.1797615327315; Fri, 18 Dec 2026
 09:35:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207060320.56248-1-chenyou910331@gmail.com> <ayHiqiWa-ruEQOgZ@vbox>
In-Reply-To: <ayHiqiWa-ruEQOgZ@vbox>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:35:15 +0800
X-Gm-Features: Aa3M54oAyQlGTFQ7F5sQjnT_N-wrYspF_HH3AXz5iRukSYeYSHQj5SSs5_tcTuo
Message-ID: <CAKspUhKNGUeKeOESnBojwkn35FMd4BizZCWuzU=j4a7QihBfkA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "inochiama@gmail.com" <inochiama@gmail.com>, 
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026, Thinh Nguyen wrote:
> No, but please address Sashiko's review (only skip for USB_DR_MODE_OTG),
> and let's wait for Inochi's series to land first.

Thanks for checking. In v3 I will only skip for USB_DR_MODE_OTG and
test a host-only build as well. I will send it once Inochi's series is
applied.

Thanks,
Chen-Yu
