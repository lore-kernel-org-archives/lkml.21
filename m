Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320921;
	b=Ku675u5tY5/F52Z+gbqzBKi4bHiXiKUHUsgds/ANFNDkg0owU2L9XBe5O+X7GpFhzHYB
	 ipaLcEGxbUwyHxqUYpHtnXTLMETMFcZobaHeInfcrmNirNXkLSQwQyAjDbRtujgKVLBBA
	 U9ufpCIdl1J32rUXC7nZInkLjVEIks6LMu4+BWfuvwUdknZqib/r93qgNJZWB9riYIyNS
	 X7B7pr2jDNIauZWmvz0mzrAVqQmpwLyWvs0CGmr4STeELygoqD95pn2uBrF/uQkNoiCv4
	 7IBbq+y4NWX82gRtjzUTgP+f20q9Ww/OEdVsFmz5g6CXmB9KCE4f7a3jVv/kzlXNrAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
	b=OCwMuzFxaYN1kTX9f4k/R5x8JGOsgqqY9rYxth+ox+Je6uldgwsQ13kCEc3os27cZJW6
	 M21+tErAJ1XLze9REh17uP5v+wpaA3pQRzSrWMu20Rs+CzigdBP4VwFzem23Xv26lY50K
	 taprnL+DoFyQFnbqOXostNPH6KCRDfs0cp53gJXcx3BiehZkzduv89hrZsbWh+igy7gRM
	 RVPXUgwU3o6r9ni5PCG0bdtPtAyfSZbsWCQh7jrSRPDLsUZAG3cTP51pIAuaoPDjP3VZP
	 nM5n3SvfLEgR2rJxUnfhfLlqJWJECprHA6PghOAVBtz7vKCbsG2N5knlaBnkPb9+p5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IudOrov+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205D0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IudOrov+
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5981c4834so463047b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:02:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796320920; cv=none;
        d=google.com; s=arc-20260327;
        b=TcZO/NOXiZpPdH3sigC6kRYtJh8g0wLz9Gs5YEhCzd6KS8fx+do+FePdDPwXUeoDig
         DRW0VLXF/5jzZbvnQhCG3xsTbJ1zP7cdK0+Rxnv7p5lcJ6JewytA/zOglvCUNRm2H6E8
         ySJIAROPqPvyV9kBq7shZyGvjgdkSQxakZFvw0GG+I2i+THSqceX9SGoWFOqX6Ad00NX
         iAcFWfeMOwKpqAtUOR+fC2j1hUw/orRBkPkwBLjkAwkp5KtYOBgsC9+QGDEPGgpDg1A7
         dDuc5FhZDLLc8QtENzYSfOLgBvviiRWOfTXi05Qwn0xnFiy4YLME6MOtM22W3TE/ey5w
         5rlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        fh=lohzk1iYgoZSY4wPaXGS8AaHQ1w4+HG62ZpqYUTiT8o=;
        b=SXpzNpt4rH52inKYh5xO9TuAOHJFH5TwgXc7eio3CdLT1U5eBCwb/+C7khm/INSEhp
         /kRoOx04UFE+eSs1F4nQ2E4GHwrYxfajVaDxbvzEL3KF7l9aOkr1VGh1dxZBnBLaC6LI
         oM2cVz0U9903cbUE5E/rYuxWjfNkrVX/q5qflEzKcSa490/JGbQa+wex3TLFLMW0oo+G
         Gha3cFjWYUpKKQuGPPRVV88zRBUv3UmqPxOAa/UDypa7NOuigrqQasgTg4icczxxkbkj
         ghPPSZpvNzplfF3bW7QObyK8szSOf9HaCR/O9SEsUHq8ecpC0Eb2Ug3tE20dKoVphkkj
         ELkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320920; x=1796925720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=IudOrov+I0LLghl8kR8dlFDpmay+FakKTcDcnh4DiaWO+ZpSoq0pz6eKIgE0VChXA0
         MUa1zCyJ1xEAs4SeV6yuH3kdBGBq9jr6fs6sIinC8xwcMjZ60l0uNB9bspEnQN9ew6+Z
         8KeawPLQhSxelGh0uT8u675HxlcEfWKiBqmFMK4VawRaT4QOG3hJkmVeRGcfJiLKxbSM
         /jzLbqF7z5RiP1kn+btZMwBS+Anj8L5Ui5Lo2ErEHKYvzj3LJH6+P359GSypOIzuytPn
         JTHN+WU7BHMGXfAjsox3q2In5SDQLQqcCF4HBRpPjjMRi5pv2J5VD1X3D1T3K3pVHmU+
         VUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320920; x=1796925720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=Em1SantU76mgd0zn+j7gaX1mr6uATMOAA+DNXfMfDV2QvGI/72uJ5Zk4tr9RpwBweE
         Ehle/YV6dl1YrOhfiu8HvkXLqBrVHN8bjV5SUxUrjirpp5X3YAgz3WN5H3cT4ECFpuQ3
         pR8Cy3/MGyB/rYxK7anLqhRV9Rg8JxrqbK2O4tbE6jkWcMqZR5M2+32OFb9frnlqH/O4
         MtyoLEPOtYcL0deCPL/2wkGqD2Z4Pi2BTwySFBcXg1k1CxxdJokcGEnTdXtObmYM1+ci
         xirZOSH1Dx6ax2JgwWgeNuJ6KpXG5Ftl9P3ddeJfhtb/4/xyYv1WksSO8xEP8ZSHIUfb
         hofA==
X-Forwarded-Encrypted: i=1; AL+hErGdmfn7D27c0xbkCTmNqu995Ztl5d8OL8SEuKVRBYIC88lioZ+FFT440wjGOO8qndS7tVVYElQuv4+X9MU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ulKfQWNaNGEWUPUX2AHSu7hi/IZZevj6u1k2uHdycU7teCFqN
	f1xeVUnvqX9uutEmIgx6Lhdnsn1XvPBlP3rYLeKICvvmOqAZaN2XvWgWzRLRFkhIeqsfmqi91qf
	UOutE74ICqumN/QW9SHlf/TTXWo0Trdg=
X-Gm-Gg: AZFdTZdLyUbNyFBaByaihIiY0JW9XvsJMxEr+3ldkarfsxMiUIdw3YyLK1dUhCHEX8s
	ssan0bvjdr/ilRw5cZitwZMyczOoJRaN7lV0XiFsEbtoa66Q9pwpotmvQFs5wuqlT7DIP04BKRb
	HXp6cbkbo7QKO6Zn4by6yc4jA8jyMTfnQaMGsVaErybILfjA2P571fPWkdgbpV7jCce78oF682+
	T7WsOjDd7LljeeWA4/o2VDCtqS/3lX03FA7FMlfM13nYPTTEJkbnCVYVu94FpHSvdWet27LJs1A
	6aQmYBZ9jOFzC5UCERVypcYN44fMatNPzuK4GNgos5ZliGc+IYdIHG8wc3O8w3+RxzSsZJtYAvW
	jw5lo/rOcYJJMhttkyqhrYU9nPH1ARe/XNw4ssJ47ypwhpw/VlHDQQRl8TvdzYlsP81dunAZEdC
	BDVPFeXALEA/yZcodonO4Z4c5ShhyCpokhqXALtaiD493ux63HfWvfKXPF
X-Received: by 2002:a05:690c:a410:20b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b5658b5565mr99970247b3.43.1796320920126; Thu, 03 Dec 2026
 10:02:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org>
In-Reply-To: <20261203175322.4123696-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:01:48 -0500
X-Gm-Features: Aa3M54pgRh4XRm2-4ZC0_G0FuuX2QosBiADDUOYtR3fsJylcdc0jd2horfOU4i0
Message-ID: <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrote:
> >Can you give some more context so I can try enabling it in our CI to
> >avoid committing new code with this problem. (No need to respin just
> >want a lead to enable this sort of errors in our CI).
>
> It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends on
> that and defaults to y, and drivers/bluetooth and net/bluetooth already
> have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unless
> CONFIG_WERROR is set.

By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
I enable CONFIG_WERROR so I assume this is just checking for new
errors in which case we need some sort of history to compare to.

> --
> Thanks,
> Sasha



--=20
Luiz Augusto von Dentz
