Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162319;
	b=detNIE99D6fU2t5ZTl462kKnA8wVoN+Aam0HvmgQjXFq5sC0UP3T4pKzvBDK2OB9LG0V
	 cX2sbkZ65OhmVCONqj1U617RDlVQk/SsqSK6G2RQ3TrIDFRqD9Wpks9ZAorMho98Y1SFE
	 Wv9n7FuomAJD2lMBSKf9fqPXP98qx6K9CCgQ7Ds8fNm2ugyvNPZwsNu81gIxz5Nnauwk7
	 u47YPNtLpkr7AUPzWZALFLAcYyFGoGU5glr7QF6ahkv8YAfyeBg7z1KUNwW6XdaKZSVGF
	 HRZ0mVMmvLuevVUuWNtBsPShjw0UJAN5GHbTi+rGnakinVGxK5nrhWMXKuUHEtU8unA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
	b=muUv1eKyS2pO47E01aYZehxsWAl5jlyp9FofIEL0sVxTUi/6MKq2Z8bYZ3LmOziB3gZC
	 6q0H1Hsu2KM4gavavC1HxYh27QNfOKLyKcwN56DIwaMVNLxVVVj2dFhGlPzgKswZ0h1+p
	 /UScrMKT8ZOqGK9/oxRRCpC1lSbLV8shH/LzcO/k9P4aCjWAJ0XZDVUd0lpfE8ubYY2lq
	 6+YJ5eo1/RQuhYgax3m+diCDifJNv4onHOUNi8aGLGr4uKn9Td573SYkGcmJ5VvGMfJW/
	 Q2lI+3/AkK0P+IfcMD3XIUN2FhqNIfuBrIam30sIn3jwp2RFKDC/sFK9XNqt/ewp9kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0E5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so5842536c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162318; cv=none;
        d=google.com; s=arc-20260327;
        b=K0HeBpFTgd2hnwbsmN1/S3mdDvoAYaotstTm5D1g4q0tPM30B3SKjuOC/vIpaxCjvs
         OfI76GuZKz3h786ThEwvTlocJD9HcatrkN9YMcG6lJXQvJJUm+LF/3C8fVMGkIItHcoN
         IX8aIzm3AQizVdEZH6W0keT/OdJjUa2Xniw/i16cUbm6vfkDrSd1ttIZr+k5PDh35oK3
         +tirxGBSdGRrDEPD8xCQXmp7ASSQ/M84SGG6V14dFobKiyiCGMibeD1RLfKYadO3vyUl
         HT6nagdyVyAOHaXQ4Io6TVXj/y1QucJqJT4DEEaLssrif7XXrhrdAG5U9fgwFArHgcWG
         5WJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        fh=kQzWHUtIajnc86Hw+To23wvEt+VKHAG88j98dDfGQHk=;
        b=jvs3DB7tG3MRieZzgR6SnoEXZc1435WhOLL/oOlK9gcem11AV+Z+Xrkk4P3Vcilr4K
         xpt0BvQVOWCoecVpXeHgPe3Bfi+Ib4ztjurlx+SqWs65slRVWvjQPIBoZJjc5A0HTXmr
         fMZ/+eYk//Ha+oVqi5MJwwDotKmkzWKN/NPUJQJsJvv2mVFq+wAUpMWzxP005SDsHd6s
         46ujLZxF2xrkbhOqTxK0cCa1F3x+HgvVYJZ+UBPKxgSUkB+xpz1ngzuOc3fAiwizmuPg
         3QkkakhFCYrd8jpIq04fqiAq0Fn+GbM+7OgmY6E+Ey6fUMi1PolpTXCadeCuXsaZnDq+
         IIAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162318; x=1796767118; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=H9Zz51v7/SzhE0uccB5DUSgGmFM7ElSt+Essc1EP4P3hntwySxcO6lx2lPzqq8hc66
         z+1Jlj2Hil67e+IhdbKbMO/vZ29jKIIhTT4xmQw+IT/hziqzMGYOSLMD9t4b4O3wOIi1
         JcyIcCZPfGz50nku0MYMj6Mo8J6fdTRAAyhQg8hc43FeTTOqMEoGmha6l2SPJMorHgws
         TvvT48J6oKUE+QSp0IQXvJHGBLjjld6Gc4MyUkM/v9QYCv0nensZ7y17MDTg9lq0aENM
         8inDXwoDa0kvwfOBgOi8y0YWgKbf22cfWaC4Ra8kpHE4EmXjikZ4KOb4Ov+ZaWxOcnOp
         RQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162318; x=1796767118;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=cSBFTa/2j2ryVvyn44GLxIoNfjLFWhZNYnC164gNsD5oROkOFWmI9o8zeAWr9p4fuO
         C2NdX++1oodG/iSVwmhc7b9DAmIqDyUKyvaJAZLe6hEm0gvWVYmqUIcJsUiwwQTEBU1p
         QXA91bSAu4KoupFYv0fX7bu2l01mPkl+MrWs4Pisfc8PcBXXSeLxuCOpK3pEv6Mt9t27
         yJawuKt1DidLxdewBn0X6fUY5bI4Gf4UVmH9EyzFlnNij1+uuwpMka/A+HNSdeksLkjw
         nCndo93bNfyC7QLuWkd6wnJhWQRLOm1JxdiRpKwBlM1tmu5iL7o1Ra+jr96yZ9kmyjaS
         yAiw==
X-Forwarded-Encrypted: i=1; AL+hErEHhvur9M+H9x3j5lPVKEHQEG77lKoyuDYDfHpOLpbKi4/pRUGpmAuwsq2XF7Nv6Y3zSySSZ2Wfazho83g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vFlezZKWaOP7YkiR3CK0DvynOzsgpLYQZn1byAAnCY70loz1G
	+H/J9mn7MhfQtvcCjbsGLZ2LgmpF8yP3MJrwZs5sK8vTdTxldLD9kEZCMoobInezW6557rfXqnS
	2SCqMx0ecvPdOF1ctWmkY3jInbP1LFLI=
X-Gm-Gg: AZFdTZdpH8fmLIGOHLHX8Q0b3B/4vdvUTes/1JtpkCvYp5Y7VcS067l32QIRdkFvzhY
	KGZn/sA3E3HSFZPj++hTKgMnbL6U6WLxX/9gSBZx8RfH11qcJsWg0ywGlsOXZ/wI2Paqq0j/TNx
	oumvfCH3bjwb6v1bHq+zQJn5i0ixzFjLwtMtdfeMi862D4dTCrSpT1uzdfZ4RHpwVmf4lOA31Nf
	lqM+Dp2zv4K1N06HEew2kknc5+wc8oEIvI+WxviAU4DR5nC1eVyrjAuzJH7LsjZDZ3pw+5iBRdZ
	23T4PkslX26w0d1/r++NPs3/v+UDzQhRLFhGFWtG96dvLxYPIw/ZdqfI99bvEcvye3GOsh+iUua
	5fSlGalgnXNowsZWWnFTgIu5h/R6KLFneLOca
X-Received: by 2002:a05:7022:1586:b0:199:e38c:29a0 with SMTP id
 a92af1059eb24-1b55690e6e8mr42491962c88.31.1796162317666; Tue, 01 Dec 2026
 13:58:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com> <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
In-Reply-To: <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:58:26 -0300
X-Gm-Features: Aa3M54rvZpejminaLwQtlXHw_QKlCTKG980rkP3rBytc4N1iBxnH6JUCCOiwUOg
Message-ID: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Hi Marco,

Thanks for testing it on the AMD model, and for all the details.

On Sat, 28 Nov 2026 at 18:46, Marco Giunta wrote:
> Could you check by cycling through *all* brightness levels and presets
> with evtest? If so, the other seven codes still reach userspace as
> KEY_UNKNOWN on your machine as well with the current patch 1.

You're right. I went through all levels and all six effects with evtest
on "Ideapad extra buttons", next to c197's report 5: the code is the new
state, the same going up and down, and it's exactly your table (0x18,
0x19, 0x1a, 0x26 for levels 0/3/6/9, 0x20..0x25 for effects 1..6). My
three codes were just where those presses landed.

Ilpo has already applied patch 1 as it was, so I'll send the other seven
(0x18, 0x20, 0x22..0x26) as a small follow-up patch on top of it, with
you in Cc. David: if your series moves the keymap first, it's the same
lines in wmi-fn-keys.c, and I'll rebase.

> One opcode reported in these repos that your driver doesn't use is 0xd1,
> which is called "compatibility". I have checked that on my 16AFR10H it
> returns 0, while on my tester's Y9000P it returns 1, so indeed it seems
> like the right tool for the job. Could you confirm that it returns 0
> on your 16IAX10H too, before relying on it?

It returns 0 here, on every read, both as a 5-byte request like the
driver sends and as a full 960-byte one, and reading it changes nothing
(brightness and effect read the same before and after). v4 reads it in
probe: if it isn't 0 the driver registers no LED and the keyboard works
as before. I can only test the 0 case, so a test on the Y9000P would be
very welcome if your tester has time.

> "legion::kbd_backlight" uses a vendor/product name as the devicename,
> which Documentation/leds/leds-class.rst describes as deprecated;
> ":kbd_backlight" is the documented form, and my suggestion going
> forward.

Agreed, v4 uses ":kbd_backlight".

> About Rong's suggestion to serialize legion_brightness_{set,get}() and
> legion_raw_event() with kbd->lock: if I'm not mistaken, kbd->lock is
> a mutex and raw_event runs in interrupt context, so it can't be taken
> there.

Thanks for catching that. v4 follows Rong's answer to you: the mutex in
set and get, an atomic level shared with raw_event.

v4, with you in Cc:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

Thanks,
Ciro
