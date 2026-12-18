Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621318;
	b=HvWLQrUcm3ziubw4RtQrPBfDKFyoBL+3M/rln9Rk9nk6NfWVhAtidfx2vrLKIjm3SZSD
	 E78oJxYiQXqbV+n6a1L1FtavrIL02yY8ogZ3VmyZ+8yCIKVleU6xLmOfIcFj07tFrQRM1
	 vYcAOXDphj5zSTt1cMkggCYmDNvsiHou196F7Gq9+Sa2sevGM9bvIr6MvnNi6ck2XtKjc
	 oDvyr4IOcsClWqx3FU68Sn5n2+K2IKEjQrCXzdHtu+Wcm2j3cPWYbhtUTwlJJvDbL8JeP
	 mg9jmqlZN63qKI/r4cSZGwDWueL/Nw2kNfBIxVbHXr+s05QBPvCgFqWtLY2nLlA7OjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
	b=sN8WA68qFlBw0IDH+ZG/sK+9GZ+SWB9E3ZcJ1w/10K1Ya8RCsvyHVOo85FE/4zdd6S2W
	 26GBpk/wSAR2otbHcml3P/yH7M8xEvOtikg0GsGR5fgaJEOP8W2OxLtjZFBygsEmXfjJL
	 2pR2dVUYGVOgjH0Lt6OtsP4Ebw847CsVmDiRVt321M4JelelqC2IUiTWFklfckoS0aLxz
	 PlgApqhfd+WMKRznAkVbE95nm/OqTrjQW+2cc7wZR1AtX7P1CLl9OjRt7b8IcLoQRcG9R
	 fHJNhzeQceSYXjBKZLTGsMozqM9j8DqwCetbp7WWNsl1+XRvPSNRBXExEpUIPpviwLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AFK7YUTy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C923606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C923606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AFK7YUTy
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56036ab118dso12677181cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621317; cv=none;
        d=google.com; s=arc-20260327;
        b=OUyzB9rM8S4CZDaLwwVT8wyOwnJYxwiU07bt59Dp11B8Gf1OCx4GuPJQvO1ETK7TTh
         uxreyvmFkmqfcP6p8RFFeFH8FY2TgmyJ322KRVQUmclutOS2KLsiatyAT7GdmsqSEn/Z
         VpL0Vzi1ka7dVrpsFeHZAJuVSW9tGFx5T+CalFfrFxfiGt1KaH2lOlpme7tgJMAfzJ0f
         xX7Wv8O78hCNYvQ8iS5gqg42sTT4yQfHyIKlKmqfsU/NndQ88CNJjFz/hBk4uVOY12E1
         macNyUPc8u6FgnBYPwjU5wDmVHsrVQJG57MMNugiGM5mlxvkJcUZ5EkRPVMZksZSalSV
         BjYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        fh=phjVHDPnUKGCW0nJ144X2uIqx4Tdrc2JFrvpDLaD8kw=;
        b=SuuJmgk0+kS4Thv/u7nPZW0mlhcLtO1bIeSVlBm+Y0cdhSzmp/MItg/xJhm5souId4
         0VpqUQ/ZqN2hXAt6hSDSTeDvNjBqjzFXOesFyJcUN9A1bru/1Mx4yNF5U2Qxg5QkPQkt
         FT4w/B9wZ9O4jrGPL7yXmqtQq4Uqn9QTIV+l4l1VxNR3IkvOaFb5DIS91795alN3Fr8P
         5Du+qQEmXxWDk6y+qMeZe4vcfN8zuvjfVgUe43QmE22NTyLHZg/8R/l9DX4EAdMC8uKB
         WTfUBfQKIFlTjBEW05fFU6tFxsfNEzIs7+Gt9fY6DwCyAx2QEkkfFeiKkfIfkFOAPMUc
         b31Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621317; x=1798226117; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=AFK7YUTyxx3afv+RKgIuwmxqWJ2DwkxdDXfb/ubXMBW5q9U9nu9OIBIyiElUJgt0TX
         xhpueBPXPhsY8D+UyDiSI81OHvxKJYdEz54ZqWAPLwTj9eHmAWQkRJPXkJ7hjEC8/aYZ
         dZhhGgGkDVDXOBFvqaroUGCygkeQwW6U0t6SLN1QFRrNdBYCy6aPs2aF9unRUJnPqmVx
         4bHhby8q0Chpl9//Gd/8AmFOZwgZnqaiE8cERdPmPNqdgYS9ilBfMiNDl2pE5gzblqfZ
         scVXiwZ1H8V9YcjUAmQVcTfFU45XuJdD5fjuCMjp2LLHx5EN/FZJgZeBq6zlwwaL8/Ad
         13Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621317; x=1798226117;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=IiILvc0zvlYc3PdYx/y1lJt6HRuBLR/VUUO2aN0/b6XdjrwzCUUwcGltjg1VE+yAhV
         7lPpoO09cXcOyxs5m66BmxXL4EC194dv8sFyR1k7Bylpaje024zUZvMuPdhqecfM98Br
         YXXoReJwHwx4UEdma/20HMViTM9/nXQAHg0TzPKogDOaBIdbL162rZWklzL4wewTvs6a
         PNBP8hsq4urhfdfMzBINy5qG0aZrIczYYKRPpMuLECpkWp2su6HLY3FXF0il7grO/08u
         r/mnhV9WWNGTOtO4SH+cNAi3FmA/9vY4ato63OwzXgnY2qA8KYYdNG5PNmfxdPdjIWQS
         2GaQ==
X-Forwarded-Encrypted: i=1; AL+hErH5fnPDf9+hkr6blP1uG04wsz+tutkpyfvlFBYIkC7slYUGG6uUelbb3YvoOuXhZ8aW3lQVS0DiTJS5L+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKh9UladTTkkszWfDVThUbuSYkg+KcZ47jc42ZQOTWQCEUxdR
	KzhuSBzI5Q+H9veUMth7ciefeP+sS5eORKolLwutWrV3n5E8eDrp7WGoL7BWDZG4tb1SfzCpdPm
	xfFqXUme297LGx0gLcXjGPpb0cJ7V6LO5ZEx/DV3k
X-Gm-Gg: AZFdTZe++GYZfGLwT+zADrH+KOx0aJyFRXAsSuvaMfNJpRGGpReRleGGwZjMlSpAE4b
	qXC8+rHOqZhv9eDThmAgFDMZPs2BVewKNBnrwS7kBQqr3k2pKL5uWTpdD/tBOjPNUZewmZTD+LC
	zyRkckStZ6/TNs/GLSO82qsEYM9cVw7ChxZImbCf6otIpAroDl8wRSi7d5RoDKBPGFO5JfmwCEU
	z6QWQ3mF5fqWWAkbrkLzSfOIV363DWcFboQgDw4qifzsKGI82xELx+OsZkRhMEvVvObSniheo4d
	TMIW4tDcJ8IaMHTW9u6MsQnn9S4cvJdvsTDW/Tg6992RTJKItrs2XhB7glrvsggFE+i9LmLATp8
	oXGPH1CTqKKU4SubOiiTn4oegcxV/RBTmHNal4itMKF0HHMxmCEhpyPqcx0cVGT3gv5IzbMFWek
	0zyGSD6nbl56z3Iih3hQZm8ht7kD/EJk8=
X-Received: by 2002:a05:622a:451:b0:560:247e:af5e with SMTP id
 d75a77b69052e-560669312f1mr17773781cf.24.1797621314595; Fri, 18 Dec 2026
 11:15:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:13 -0800
In-Reply-To: <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:13 -0800
X-Gm-Features: Aa3M54p8TVhNk4OPaOPOtqrShiLYsCZ4eNuhYlVq1Oq8Rl0mI1frc5Ytc1VEOmM
Message-ID: <CAC0gqY48oBk0mMCA0wqaROZQUztPTAD7q4Vo4xKo4DpH0AWVLg@mail.gmail.com>
Subject: Re: [PATCH v8 01/42] drm/vkms: Move lock to vkms_config
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:50 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  * @crtcs: List of CRTCs configured for the device
>  * @encoders: List of encoders configured for the device
>  * @connectors: List of connectors configured for the device
> + * @lock: Protects the whole configuration (lists and item fields) against
> + *        concurrent access from the configfs, debugfs and DRM paths

The mechanical move of the mutex looks right on its own, though if we
switch to the snapshot-at-enable model discussed on the cover letter, this
patch can be dropped and the lock can stay in vkms_configfs_device.

Nit: the kerneldoc here says @lock protects debugfs paths too, whereas
patch 03 switches debugfs to RCU without taking @lock.

Thanks,
Mark
