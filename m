Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798083940;
	b=iKvHlM4rhFt2s98t3xcHW4iL6WG1twXF1uTB9j86kiYpYDT7ZfPWyJrGEzlGPc9bRfj3
	 z4LMKRGiNeHWOq2G6nD4hYa3MqSS6OJkZGNTT730LfOG4vLdf2G2/1hByw3a/AvxoRcGR
	 dXdxQCR9I6AqLsSHLEXsbVqBtZowIJUk3udvcoluivXUYFfeO8/UpE+B8H/BeanA1V1uG
	 pxDq+2J+PPKP6DXDeVMWMWARlPH5DSp0NjcYh2dr7XkoFcFgPdw0OJM2bkyr72+a5rTrf
	 7WoHSEKd7qLmSIC6XHUhcNLrD2c1XQ/LwOVKGGd8au63pwPymGVR4lLxThG2skjjWeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
	b=Bfl7zHhZzyH7wsWOEUU237BBkaPPHE21Lk4Lj/XCCIsIZea+0c/sWEgAIhyuiXEkRlFQ
	 py5OIUhaLS6yvDobkzQJu5NZ1vvCSwqq+uhFgAIkW2uSXEI4igfK2ymPmU27rNqsxwDEp
	 Kh5oCegoK5s/iL8ogxHFyoM/k8fZaJ1YT3pc64ZiGoPAKruu602V2KkJd5Prm94KQltht
	 BaYzscchlMSFTiSFqMGx75twrnwVH365jCeOcYiTt096IBRq6Crq8QAdNlnSQKZx4Q7b/
	 K0c0kUAxN0tDFAyzwEzII50AvlNM03PD5jtiGK3Qkxp8b4rMAN9dt4t7gO3SxwMbS+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa2uRjVf;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3233D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3233D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa2uRjVf
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso383874a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083938; cv=none;
        d=google.com; s=arc-20260327;
        b=loxDTETUjKiDvlkNpZyLey0fuu5Jc2wggCFzBF1mJ6ckXbS7DL4ogdp6Ti8Q/w1F8h
         ZBI4gl4AXEYdAeqLBONuXqN84kRHVjAUYjhSaOFArlO6frM6yjBskcUm0FeWErIzKGvg
         J8KLT+K7/zYQhMeKexRTCZPHSwzTgGwIPZAFgrApBFfSB3Rp+9a5Uni9TOre0BSwY3De
         C+JrjwwAu/CQdWmawtgIOCd5bDIPEsnRuV/Gc88gEXKP15B24QMnTTr8S6yUXBwzGf4j
         7yHyN8cR2HWoLz1lKeB3TdvEFUT00FrodA2yq4N+1vjAAW9mirLbfapC/RMiW432P7wx
         SlFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        fh=HwwolGkDZmTm5+rXbOfR2lY443YcJaQr6rTBtNgCfec=;
        b=U0WFE/shNi6739YJWpXVrzfWooi4KIsBy5sqUrUrY3ZodJwBtlVr8Nag3GltChB68D
         brLWq5gHg3w8nTFy+a6o4rC4Q0jlKIA3b82bHF97sqHoMrRv5xQyRuAA6rfASbOx84M1
         BlDtj5jxdEWvMF48P+IityNXlvpajMBgPnbq2jo5vny8QEXnBb7IAwMYmTYS85O4HCuU
         4mKoiahtWY+GxTD+ra+tw0m8Oo6JFPCvJF4SN+VRyMJA+112CxxvjBRX9QdVa0WP+U00
         LkZadU8RPgxNh3ks6qwVu4Hj3Dul23rcyTqyKW42OmXJmoQbN5INUFjz1Oir+Be5TOsf
         P7Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083938; x=1798688738; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=aa2uRjVfXybhR6hoM/L9LZgm57rckrdQZ6Hx/BnL6pZcy+xTFtC9+mUS1GbMBx61YK
         aLgtG808R6nd5EBNaygNWh7FBhDx0OVQv1a3iAHTtL9gpMF2mEWq9PuljkA2sYrQRu8w
         GxvStfVoqJfyPdjfzDKvERdSGPsleGRTQ1Ez4N12Zw85cF3VgINK9+zv1gpvStIxirjZ
         hBO9Mhv9A/GBr+VkYOi4Xz2ti1jnvQv7tlpWgwd8D6N+iMsL3tb5Mxc+IvNJLxZJz/YY
         m3pEy6RJythiDQirR3mrJthNuON6ENakl+PxJGr7gDAaelr5CzGjd87aWhMmgxtbU/Yg
         ioJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083938; x=1798688738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=EP+o8qqf8d91v/ENfAiAxjqKKkzBS8bWKHyTb5nX8Jbb4pzp1y463rq/PlAyvTrcHQ
         EXla0fBJhhcS5vZRspFBcvgfNf9O7uPJPa6s5B2zjU1jQsKXyvUkJmxY75XSuL7PFLcP
         fS7Vlqm8JP20OOT9Xk5Gdqvd0Bbavl1Ji5EJGFg+OCpcpZu5ncmcHtaIJ+PODc0BU6Ua
         3kFjxmSU7VUHTNYN7Mqp/WrSdAheHsf+M7yKw2+iszibw9QS43ZCoUK1U4PBOK87+ZR7
         Wfk2Gpa6grs414YsKGwA6PLpl9S6H+HjN3pCUIYQSEU2iBHybJWuz9QeuyvHsiRRyaQL
         pLFA==
X-Forwarded-Encrypted: i=1; AL+hErHzBn2OpdMwsKYI3CJILx1DLPUrlVAeVozrTe4uE9bhQIClErl3/DolOpGIoUCQoYz0dbL4fbJSy6Rhvxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBcL4YDLBDIuIN+LPyG9XsKyYLu2N0lXMxhFirzkRfWd7iqzc7
	BL9RTaowXQtnWoMRS9yp880LNjFppV3Aoce9/iJVCnCH2bpx6r/NVhq32/SuOwPWr5NIxrWUij8
	2Dh3wp3cd4OwX4pk2FBF/WZmB4RUPSA8=
X-Gm-Gg: AZFdTZcNLBEmxaNHP4+RZw7EWEVcrt9uwFVKBq9pIgDNrOQ1VQCCID7JMUWy1F68eE1
	TS5ugIAlNOXXJqi+AFt0xDIZydltKoWy1bA1GfRugXkbTiwnf4mWrTV6WGmzfJT/+YeRQTS5ZDh
	Gy9Dng4Agc53T6MOcYXYNitx0UrA3e4pvYigNkK5N33XHKyoExtqhtFgcEYkskzuPjeHQn2sufn
	ny1KmBYfzPsuiXgt2jTTOHh3YwUazIlwHQl8noCPDis9u4yZtwXl1OAxN+TDpT2vgbFf7KkpsGT
	UGuWd4IWrz/Sp/qheyDEwYX3Qr6uwTxbuT2ppgZbCpZgVqjiMaubx4DfbRQMc7oy20QyA5v1fmv
	B1qkO39FN4rWvenSsG5LKeFmh5MHzisdNtBu7gGIKjc5LMnk8n7viiXaKi9IkCaUgSrztF9KXMM
	7yHzOY6t+9oMX5AShX4w==
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr4811301a12.1.1798083937951; Wed, 23 Dec 2026
 19:45:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
In-Reply-To: <ayv7V6zJ4fMbToWq@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 11:45:25 +0800
X-Gm-Features: Aa3M54rurr894B-XTDe9dPlPauAj21FPcUa5FlveJyt_JWgwAXdMZgw5oZNwJr4
Message-ID: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mani,

On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > + bool legacy_mismatch;
>
> How about 'type_mismatch' or something more descriptive?

The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
so that the existing DTS do not need any change.

This is also what leads to the mismatch case: a new DTS that uses the
PHY_TYPE_CPHY cell without setting phy-type.

I would prefer to keep "legacy" in the name, so that anyone reading
only the driver can tell the mismatch comes from mixing the old and
new forms, and switch to the new form by setting phy-type and the
direction.

How about legacy_type_mismatch? It keeps both meanings: the mismatch
comes from the old cell, and it is a type mismatch.

[1] https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com

Thanks,
Jason
