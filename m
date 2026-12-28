Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490995;
	b=xm8QX0gxmpEeo40Nn9Q/Gx7Va+0LD/BKwm9fWMTzx0I34iW83NRkBTkIrChZtU/fhedF
	 jQQGGHOoSj4X6P1IrxVfNORN4ohx4ZTCIH1WxzntLJViTS8YDHGGdkgT4JEsQMFrVIlkE
	 BgweuOsksXvmajWR/o5hy33FeaNGv1SEtyI3NMvnLePJnx9cWAwR+oGENX8zRA/qjzkGt
	 Qnm0b5UNYPN1t0N6cPJ9scUO8Bk3+K3e4aT7Nz5gjFN8Z0nrYbx5QlZ1fEkWmU726TpRx
	 uKKM4LJ8BFYEuQk1dQPOIW6LPajKajFdJUQHZyBxQ0OhMPeVnTeVWYjizYhhZC8qU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
	b=1ZUQexONV3xgnoxWQIRcjZkIUtXT8ussKWyQE0G5E+OUuBYld8XM00eCZqC2oMIrIGiT
	 Dc/MtoKcX9aCBCOgGLJPAz2mcCaF24vEFHWww8jiNMvfLjj7122UpxWPSGnv7N5JSRtSx
	 FKRFH1cGaGY8IM6qtxYYFHJ9lJsZbPsjVjyIuFgVgd9J9y50SSo9u4JnXcuV7o9xUf39/
	 aGkii2EFsHqWxINoWRB8UbFA07BOY73qqlVpWsviFtaHs0yi2TnrxjrgA7++4HXVyJ0E8
	 T7wDslviFPbXNQBuXEtgg1kkCmNlTle99aywMHVq60WO2tuGemueGcF9zfIdWLEZsRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HOVJJcbw;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD426606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD426606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HOVJJcbw
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so8938964a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798490992; x=1799095792; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
        b=HOVJJcbwlBigacc9cYIk4n76Ee2mqY/05CdRcWUsUTvQy+Rx6M6qPpTJevtaHoWtRC
         JKCVgh/gUbrDPhbC96JTngh0dbSdpK6vurS8geEt9ex7Fg1efkl5Mr38Co/RGhYrYwjK
         YFSVRtnvkiehdMaL3vbRQWaDyGmVjM87tHo8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490992; x=1799095792;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
        b=ln6QdMuoRK36Cw/vFN32j+t3+z11lHqpl6yE9DMwynpwU/I8l/YScT6GjbWiM1zZk2
         Gg/2O1ci07weIS5/4qCGfHeJBEIfgg/zSeu4S5M4LIPK7mJ6YoDzotvdbyDMWyQLDNqW
         IWv9WYWTByIIHFDjhKS0nf5eMYkpQkvZYU2pH6m7jaEyszJRQ15yLKDGXGUyAmftuP54
         nB6ylPDJ6FSYfvm+GRzNEeCtKCaj6TKsyiDEVjDI9bYuYBoWwos0nXPTz7uUzDV2hc4Z
         FI5Uv/gyQq9qH6p4SUS5P6bQrbYxYjWYRMbqQrU42iikZ4VSBS0OhcNjLCjtYsetbufy
         BInA==
X-Forwarded-Encrypted: i=1; AL+hErEV+f76bWDkdjbFMpozug6KrQ4zegNg6bYlmZPIocarVYC/pISB6a7WtZDB3kpHM0clGvwO3WduRsaOSCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQyVFgjiGpnKH98SVZefhfXJVXn5sZ8qGwR792y0QG+Gx6N5WB
	0NJ3sTMhT1a9waM49P+DUbFpQxelylX4s6vp14iJKcJl+ELvuu6rbvLbHTvVAhavAMSr5Qx4hq7
	JJl4hGIA=
X-Gm-Gg: AZFdTZeSxLF57AI3mT4vglJ5nVbC3Se2jMWW4fFmzMgCRkap0PyX93MRun0gC1Wd4kD
	xf1KyKyqX1dCUODBWdpKopkqYait/8NE6o1ffGSmZzAoFxi04SwYhi7RKmDIHpfsla9lBHp3Cjx
	17KjlsHbgwhWL+RjRb8rTVmQ/mMA5eQiXA+WOXKg0OF5LFjjL9NFfUORuRza4+0mw0dfDTl+rzc
	AbR+s6g1Rs0WyFC1SKPdBoj27qSDG2r11ZH+0Owv+qp8Ett8MFX5KaHgUJrxwxqvIn4OqiBRqZG
	lkk5ql3a7UzimxVxL1xm13Cgsd8mXf5s/bsmwGYqN3IBZzWTmLdUjhbi3ARw8G7n9sB0WR9fOB1
	PH+JK0zOjO+swW6sEiV4xel9IWfkRV7u3o/Uz5tR8JBFTrKOf35HyU2ukwhyeWfwulVMgZh/ndD
	h3IRBRfyNkxUrI9eWP0niKycnnA9EI/CmEnSLAL3Xw2rn/u8WvNP/Via4YodOVsXRfY27i5hLa8
	fB9QeUv2qM5RfixxzygVQ8iCQ7LkJAR/u5P4/n7+ZDYBv9c9gcQ22uT7CBn3oidv6wHsmZKQ5na
	gk2J9l/Sq/rNdvZB4lPzQU5seGmbw+wfysOK3zNQ1+TromUxnyXcjhwoKKwaMqwlp/pHsc1gFQ4
	Y8MVyjO9SdttvXvHHThnkCM37
X-Received: by 2002:a05:6402:4594:b0:6da:43af:14a0 with SMTP id 4fb4d7f45d1cf-6da43af210dmr3801975a12.10.1798490992348;
        Mon, 28 Dec 2026 12:49:52 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d45a397229sm5580929a12.14.2026.12.28.12.49.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:49:52 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566eb60272so881527566b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:49:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGxVHSv+RdSy1xjwFeVKtfc/ju8szTDhFNu+ffXG0fwcubvPtmAz4RWAzaNKHSMZXT50hVr4DUViLVYJs=@vger.kernel.org
X-Received: by 2002:a17:907:9408:b0:c56:397a:cbdd with SMTP id
 a640c23a62f3a-c59ea805172mr1391872366b.23.1798490991832; Mon, 28 Dec 2026
 12:49:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
In-Reply-To: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 28 Dec 2026 12:49:34 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
X-Gm-Features: Aa3M54rRcj563cxATNrXSdFUfhoT3HC7m96--hjKDDoYfJ7tiSYQIDAvzoQQGHo
Message-ID: <CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
Subject: Re: [GIT PULL] SCSI updates for the 7.4+ merge window
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-scsi <linux-scsi@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 26 Dec 2026 at 08:51, James Bottomley
<James.Bottomley@hansenpartnership.com> wrote:
>
> John Garry (29):
>       libmultipath: Add initial framework

So I've merged this, but lib/Kconfig seems broken:

+config LIBMULTIPATH
+       bool "MULTIPATH BLOCK DRIVER LIBRARY"
+       depends on BLOCK
+       help
+         If you say yes here then you get a multipath lib for block drivers

why is it screaming? Why does it have a question or a help text at all?

This should be purely something that any multipath users would ask for
with "select", no?

Anyway, I merged it as-is, but I would expect this to be fixed.

                Linus
