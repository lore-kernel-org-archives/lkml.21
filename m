Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615237;
	b=W3wLPg7hdR5H5LyeFGsDp0VbNbfydzjUX2wPq/lMhAkqCKcLv07yuPhoY92t3/hd2lua
	 IqDonK3ISNDBaDaFYLn8tAOzk+J44Db3RUw7b17uFrTnmcWa5LiBC723HXRpZxsw5S/6x
	 Fn8vLuAnPtltmKhuxZpjBr8S6ukNOlNirYlqglISsWnXmU1j3fGk1CSmcPyMlb9qslxKe
	 iVJu4dWUhFMcD1WOXNmkzAo9RPNwN5UO3pG8kEdrQpli+TQo06zzA3SJpOPYPxX6X8JCX
	 fx/ubciQOfZlrvr302PXHHZ9OvWM9GiCJqkw1J8wd+2yNCf10JLDD520m4/ZkpTtQXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
	b=V6kIvncA4+Ra0MYTuK3f3ReSKdFDeLYOK4DucUKQU2fe8okxWWyGqImGHYJI5CBOHpdJ
	 KztNkxV4YCiFFgrsxGWxgT51UsiZlHUOhK3thqpAobluxaRvuqPJVejTsPudPe99L7IE2
	 L1hQvHDWxfZdYjJLcvA7xpUr9xcHLVLOwpo0S5J2temzf9a0Fbwv1U/DaoANEsnk+Bukv
	 RD3g8W/455ceFf3576/gQmvyGcHao/HeeZ9rfvDdPISECtsUy1JhD4Dk3YOJheX9qEdqa
	 78M87gkUylOKDSs4IwdSRUnH0vzP3p4oLmIo8hpfxGB883RS9YwSEihA97KOxKZhfJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+DL+aRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5893606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5893606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+DL+aRY
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b025eca586so1856681fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615235; cv=none;
        d=google.com; s=arc-20260327;
        b=YWhe/NJTv/Ss7Lm6SI4gEMAMJjqpjSQzP1mF7ph2oZ4p1Ci5nTfGpKeNACADD4hwto
         WQlrmp+dPQ5m8EA5z4dqXFKRFpOmdt2XpbqaAP7vzWofV7PW4aTIwxesUOpp5Ozv09uK
         dwfSChmrYXgmSU2iQp38ebYfkTjZtFl/01V52HU6NbaXg7cqbHYq3ThOBf5BgDgcbKMj
         Eq7gCMHB+MNADX5pHGTkCkKCTprSVxe95ypcrVlE6bJiRK3zvXrBiOmjZOvAh81t/O5Q
         zgYRWAsjlFZPuzzhKg+UPGX6p7RSntZxbcmAsW9z+QWmVIQm0eYjTbcWwvt4WNeXLtUF
         fwOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        fh=U0JfKgBTVgVyvM/fntL1O0S9XOs47GQ/VFvpYP3k7Zw=;
        b=a6JscLUipk1+rKki10hTsZw6fnXLk9I/lmMPg6FOwb14bPk2CtSRoIVTL7sCxdcm1p
         cWXZZbWXVwLz2gTfFqDe7VebANXM0UN1Do1D/GpbNE8Z2Bzv11JYMjydSch0GXdSqH/1
         Rbx9OlIGEC2XfRJ5sqblcheGzLrxsRGyrt3bI67TBJcZccH+/EYbaWqtAPRi/oxVJc05
         HWVrHSy7xKiGY/dUyEMCHN9hjx4GIekpXxa8ovzgEmQ+n1VT6qbMrQwY+bM1iQ0O4hwY
         Z/toKkSoeyrt2pzsLVFqlrpriSlEnfx1/tai2DFl/NOTr5jTyzMUMQZWonZhXCy2b4ih
         E46A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615235; x=1798220035; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=Z+DL+aRYrqD+KBUGOXF+jLeDOKeB0jPWbJ3lxKxVVn5zq2TMJvpmxyGf3WlHOas64E
         azUZigYmmhBrAYSLW6e0ad19ECPYEeb76YYYK0cr3ak4AIqk8+svOKy/nluNCIIy2h4D
         QHHOygLojU0KI2s+FBs6FARTWZkN/ZXluG5DzRMR1ZLq9lF32Y53hiC669sAYEQrKceA
         THig7xaM58PsCMbkP8IEUeYYNX949+PLNvE5zas/am0q4BgSJCn6wK41aY/0CTXq1j/z
         Bu8fl7fAtWv7lNwlxK0WOV1SBEywIfuHmZZVIXVQtX8wsCT4iQA4MBH2jni01dwhfiVH
         f1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615235; x=1798220035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=SjE+73m+ezqYtPSAfchXmTOw7pRDx/IjPMNi73HpBt8lne7T1lOGBKGt9ouFCX6EL4
         xLt59hgBiGgYWlclO0lxUNNAt/hlUpxfYdckeDI6jwHECofE75fqq6Lo2k9jfrBOfsYO
         4CP9JLcSVC1TijduXYesQUi+BY91vqkjL+CokIq5Cr6nMbj/3jupNimOC8Z4yt5sCk95
         jVILrB/hQoAynEkeKsrGEo/tMbto08jYiU5+FstUAMjzxDwb48Fo0h+hh2bVfwVFqsfE
         o4tyQAV+d0t7ZIOS7ONKFPZgoOncSS0SWC6mDjaMcvI5TPdTVyIcjWfLuCs87X7TgO30
         40eQ==
X-Forwarded-Encrypted: i=1; AL+hErFK7vuuxiSurlk9Tfz3xaakdylwGAuU/95LuQVRLYGb8m/e6ZC4Yy9MrHG8oVTFcRY6sV0DCPNgwoVLW9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF80EWBab+0/0otDI3Un+Hz7vBkvHJCgcoXX7LgH9CCV85mLKdi
	cs7yDs5YIRbu/N/9LBPPZRyuyT3Oppcek2C34sLn80yJlihOmjd0wTy9cJp6FQ2CbCnInDQ/TgH
	FX4ymORAlUO/XPgzXAMdkLMIfU+CFYq8=
X-Gm-Gg: AZFdTZffL1vGNsqPnUOuMx2pOTx0uGqGZoiWpqZHoxgo+EziWiigxC3ouQbt0BZ6zf4
	vdLmS8KADKJVG5ZhjtT5HmjGO/+E993CB3Jxa9Gm47rMDNdvIIhT5TADaOYPmArfKERRlZgF1Ff
	h9ps+glQ2BCP2hjjvsRVAixTmTpw9jy79L1rwrOtFzrykDknNp7AXssryLN9+pGyrndFRVcISKe
	cvWI8SQ88WQOKTeszXyIvipsKaDCBgcrrasP61f9OPK64tFnZwJeOETQyLbUv1cMr9F2NgY1qy7
	uX2e+rTXOSb9LCwVoROmIf7f6yUAtZhYDWUO7nLW/UbUDdGo8oXt8c6HShLsRdB+WDKPMJP4M/d
	R+lCMxGM+8fdl9FMuNDTSTevJa3QI1WF5oQofZje60piZFBSgBKC+XwtBbZqqqgLpzQPQJriIP8
	8OuR1QFm8k5xSLoJa2+1PBe8kvnnq1Q29xHM2bxzmnBQ==
X-Received: by 2002:a05:6512:3b94:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c55ac4f6e4mr1840082e87.2.1797615234580; Fri, 18 Dec 2026
 09:33:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205130225.341741-1-vadim@yuzi.co>
In-Reply-To: <20261205130225.341741-1-vadim@yuzi.co>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:33:43 +0800
X-Gm-Features: Aa3M54puQPoD6Z2zrOmv1YyuExwm_OEY8mm3pANqyoc-TDc7PWstpDqCmxkoIHU
Message-ID: <CAKspUhLtEVZEYwJosKGnm1j0MvpGfaDtQLDE0hpRs2vr_hBtYA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
To: Vadim Yuzifovich <vadim@yuzi.co>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, inochiama@gmail.com, 
	sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 05, 2026, Vadim Yuzifovich wrote:
> v4 has not been run there; Chen-Yu, a run of v4 would be welcome.

Since patch 1 will be split for the next version, I will run that one
on the Duo 256M with the same setup as v2, plus v3 patch 3, and reply
with the results.

I am short on time in the next few weeks, so that will probably not be
before late January. Please do not wait for me; I will test whatever
version is current by then.

Regards,
Chen-Yu
