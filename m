Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355421;
	b=EVH2PBCTZ42r/936qJ9h365Oulsn8DYNc9rCHc1oDM3l8SxhXOE5pqGYKPzV6XARbM30
	 GPSt6KYEn+osi4QUAT7+mFQPwtnyzWS7E1AHhvMcl39KhME3gdDisyeBufYuMPva+pJer
	 M53Neqm5Uuig0fvaCYYDkT0x4O5L6wikQ8Q90AtARQ8cFrFhBtJn1T4Bf+oSJkTWlUlER
	 KpAcD6D74eGpRYcauSvA4RwHIfsY8peOEDaIXpQzhWk3F1Ff8QSyCXt5pmd45FBrosSby
	 kO+FCs0yULYYuAhuUM0Jz8VnYKYB3qJ14YIbW+1aCHIJQ3c1SOHROZqYDxAIpopFbTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
	b=PxYLITKtU70b7QmyN40HOfWzjgs1czvCmColii3buPLsjGH8+w/6aC1lCG0Ou9fywpDW
	 piPYofKGvbGLVm9gkgYiNrQPHxSEHR/oPyCxwsx/jYIOYr4cVg5iiElpge6Ay0Xcp/jUw
	 4zfdsh49onQEKexRNE6uobLGO4qaKMR2S4lzKQkwkCy/E58ebXjTMI3+hpTRAk8HEd6+t
	 Iffjj3fKHGw0Wxw5xzZdXZavIKUgXRX2O+yzRsWcy3qa9ZDCykc9RDbhHDFxc9xqw10hZ
	 twHg5Qe0DoIOfV/KAaJjpMd5Qtv1GPkEYjphxiErWtHyMPr/fipkRmGMFZTFACQb4Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqxmOs9F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD04606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqxmOs9F
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0464dd6b6so3916015ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355420; cv=none;
        d=google.com; s=arc-20260327;
        b=OQt/Le6ZuifzAEezjK5Ci4Eznb8ICQTYLNHFOneDmAh0ZKZX0V+kkOucMFdQByPdq9
         TbAnrmLTREMNwpbuKZsr0KPddE4DYTMDr5xSsaFj7kNxm51JXlA0xbw9/ztmCSN5cbT2
         M9+AuWclI/w4h9ffgeUgLnKPnb5p0hgj+wx6KfMOOIox4+t37j5cM6zW0RrRG0qkphZM
         a4WvOND38g0J96bN4jISxyk2h/pE9cxC90HiTt0JqhYJFAPBW0qd4t92vj9AQzSA4sua
         6/LYUBubkK/2WUcgbJSPrI2RN15C/N1WFSkU6KgjWT+uV2ljPIQG/0L5X4YLaSkf2v4Z
         VNvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        fh=vqK/cRsNqN8NPA/exquBMPTgdMMVuAPYhy+g2ZawsCA=;
        b=jvcG0M/Gu9P4s1tjzBphREyhrIz5vMlhyCG5TP4OVeCIjPFDTWANXRgtTSGFH6uMZ7
         t3ovsvdo0MOTfLdLUaE2A/h4BQHgCqSqdgZSuXFLZS1OSof2eCFB3f/p29NGLmsBqNvA
         cnAldnLzSiBYT24ZZRQTkv+0j2KETHhdIk1xcgO2NUCNRjR84OgQVbZXBdFhe7Aop5yD
         SoPQ9+0XxUr2gRJwaMpsmyrMiVJdWLJYAe9Se6PpVGrDGq1UvPmwj/PakCfoI8trVyGd
         ZrY0O9JLnFBxxjUYrn+dJ9k6zpWPanrRT0rTqGuEGx5DPKsY0wC/lhbfZOmh33Xj+sTy
         d4ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355420; x=1796960220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        b=HqxmOs9FJ8cuq+phGMW45Ct56Mm4d9QZsctkYXMI726ZAF761KjyRHbQElkxRrbQjv
         /yQ3THuhoRb0IxVMI+SgRb/QCi3ds2rrpD3y5ndPaL/HBGOOt/x651idDvVh6mVV0C/S
         nPmIAK5WBo8/9M8wfj3qsXACrWjiEQadNutbyG9DUosx/rjMdrwuyVhveIRVULNY/KTL
         /0xGwAIGC3A1TD5AFf47R5e53jTsgXvC/9B9wELyZ8tgSi0+3goTsDq3PMXc7sKKkUm3
         PloM5PCkIRfSFH0AHvEzEP6ocI68yXufC9O4Y+7CYHlasERGVO4YFzTDxjCaIvf9qUi1
         631A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355420; x=1796960220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        b=XiePo1t8Nv+k5jKCwdTJ5AmPT9W0yF1FZWIqPx0cFOw+O3OJp7Z65AZuxHqfk9hHsp
         JrBUg5MtNSMu9471QrB4MyclCsBoKL9+20iEf8vMfZp865CQIcGv/SRcwp/JRnjrMD3f
         Zpnj2w6J4bBPyKjFLSYe0wORd3rCB3kxCkP/6HVwlRGrx3odMvF+eZSkfdmJJ8iNqnwF
         QOEmSwFMyTJ8P33BEw+LnvLvkRvU7CKG19mEFu4vddDGTe7yX+dFZ2/Rt0qrFDuNrr9F
         QcyvSMDLFiXbA4ZbB4tKP9LMr3GiImSfbMEtOl8R3dTZQEuc9VMr9nEyYVlRmSwk3G3n
         KJTg==
X-Forwarded-Encrypted: i=1; AL+hErG1tHTrFRenCeOHJmmQQ/xKLMcdTT3Wn7AzDWjXpRG+ZcK7U+ENvsfTyKskZLf0o9Mk9xbra4qX8qZ7cCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8yBbYBMG4Q6/nSls6GltAvbk25lXpKmJkJ7a0GfUfQNWyZ1nJ
	S123A212O83T0ClRvsjLNYgILb01kRiHgKj+3wpXHuDW9ch9nbE5Qw+benSUxqSJEHXmygqgKFf
	p7oP9SX2v3IUwpOi+buyVF2hIscYUwcenbd6H
X-Gm-Gg: AZFdTZdIr+xaeA0DNlbjyiI8Ck7Lio5VPaL75XpJgfcV2psLuHoUox74l19dIguT7gP
	ssiFu7JgYkaV9aJfZ4KLESVZeg6hEL7KkO4//X605Ha540QFkmqrpIfFYPK1oysFsQ+cyiBP+Fd
	jT4OpUwk1QPSF2BrMi/8ck2yQkMX+yQ6NGVyGUWBiRqi3Ex1UPTr8BONvGI7onJUjbnmAeJblOH
	ueUgueaUtQUY4+T5Fv8Lwk3HpGbnaUHPQ7d85UpD7W2RESzBg0sq+IHkUGoFjwJwSH86VW0fepo
	lwR+Ra4QRiDEYqCiJ33r4kgkX0lmh1GuE/OUPRXxCGSl15YVVNVXys70b1okck++82CcxJPd4qg
	NcxI9P0JkDv489z6kcbcMke7DI34RYVc3I9avTwvHduE8PkQQr92p0pa5L4O52sX64otIbtRptp
	i/pPl2dgLy7q/D5k/zkw6NqSoUBNkn/0qDxQA6HsolOsgVMrtB
X-Received: by 2002:a17:902:ea06:b0:2ef:dff3:47e7 with SMTP id
 d9443c01a7336-2f1ba18571bmr6708835ad.33.1796355419897; Thu, 03 Dec 2026
 19:36:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <917be214-573d-4166-9f6a-ab52d932b59d@amd.com>
In-Reply-To: <917be214-573d-4166-9f6a-ab52d932b59d@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:36:47 +0700
X-Gm-Features: Aa3M54ooSKJE5DhsAvvcnWCe2JEajvXojKQJqhQFSnYfy2c4KJWg_LfnTGe5_ic
Message-ID: <CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com>
Subject: Re: [PATCH 0/5] ASoC: amd: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > This series converts AMD DMA drivers to use devm_pm_runtime_enable()
> > instead of pm_runtime_enable(), allowing the explicit remove callbacks
> > to be removed.
> >
> > Compile-tested only.
> Use devm_pm_runtime_enable() in AMD DMA drivers to
> automatically disable runtime PM when the devices are removed.
>
> This allows removing their remove callbacks.

Thanks, I'll use this wording for the cover letter in v2.

v2 will also address the Sashiko review comments: runtime PM is now
enabled before the IRQ and component are registered, and the raven and
vangogh drivers restore ACP_EXTERNAL_INTR_ENB in probe.
