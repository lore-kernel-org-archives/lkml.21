Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562528;
	b=VwYyEiEIhfR1jMaMUxLV4xSOVcZsyMm0FZknPBMafg7s0AyTsGgG9zJK4OGwG1ghoU9X
	 9vKCyxYmAPDvk+QrpIg+ZMIbALo2SLnuT+8ViVhVvTb+s9I9ZufdDJQqU710TUYpZ30/Z
	 njglHZKf2nueQG35FYfUNf/5XObAC3bvbvbicc0a33UN7swDhpJ7PdjROV3/Nyr2mFRHG
	 KZfTVuZLwva3ygLmtdaqUcMiG+euRv/pk/cjnyJ5FneaOY0EXXwfWaQ8EUZh1i2W6Hk5B
	 98ICiwAQNToHU4aacbTRKMmUImu0fbSubyPj92Sh4dEW8/NlzBNzM2jYzpkFEKvI1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
	b=SmhvvDruBEVBDqjw1SFUDNTh7zbt+VB0Sz6pdSt/gIv/46XVGUAywnR8YxasyquLMC7Y
	 eun7xWsLOOogBIpzf9kFgprkKTZG3BwM/bXIf/FAHF8oA94nj/HWFTDfKJK/gLtjbJWht
	 D8Zv+6Zo0hGHwiPyeKOdpklDg2bpnu6SzAvIFtIBLgJ4UHOATd8lQF/WTeIUDQhYAfihp
	 dwVklnTsUPPpdGxDqDAE5PGjkCfkCgm3ty4NchQhWeJ9vAWaXYmeyFTv+eaApNl1tN13E
	 Nte96a1RvgA5+Muy2sl7SjF15woFzt92Qrg5IJuukP1UMwCBjBED8ju8uxtbvr39cpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2WSc3aL;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0622606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0622606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2WSc3aL
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dfc4d5104so3669826eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562527; x=1799167327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
        b=X2WSc3aL/cKwPr7usw2TYikTjPYJXURloJ4sZST9mc0m5A4E1rtEybDUq7U5sxXivN
         XKPcZGOB3HjevgevGI2UnagbJ8atwxvKQWef/fsmAkBto68gUQhM2yRQ5bMAuwzpJ/kh
         lJuWTKaD//Sk4i40ncLidsMcMQMND70zC1vYMAcoaHQ9kPqQhHLmJVBf9hjIZwrhEVLC
         cZHq4YInbpf5Tkxuv3FuxVifHfbB+5RRb7OIc2IBV8jgosSIr2T1Nx1/TG/4bWZs1ngy
         ojM36C/kdECdfDAz+Go3D1LBBbPX+S0Bg2eLRRhvh3HOA0g+C/tJk39ZNPMsSFAjMPB3
         3B+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562527; x=1799167327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
        b=PKRR4Ecx0d4hv6OKODow1tmqSp4aoFkVrnT7mAkOVuTcTHQJ9n0mRlmGIHXKk0Ct1+
         3fYY9HEiFlugKdYP6T/VAYYHFLrc6RrZFajhytrQyAw4NN1X5aOb5atgg9zC2z13BpRZ
         Z0WhrNV77qWjvObK5xevdj8eLzMlJoPOjiaxLiMgXpkZCSyJbGUNeTxvU/w04oSEpuo0
         uSu2F0vMCN/FGZPtZdT6YCLlYlAUIpl0Cxzzjz4BHTJyVomy5WjJJvcLcaADgMu6YADN
         gL54YrwU0ivDkfbguO+1j+789HUk5k8V1zuTGhpqfeEDPWbOw291ZYi+ydwxwj0X3JBe
         KkpA==
X-Forwarded-Encrypted: i=1; AL+hErHNGjd5T1FCNRFUGaysrhE+dCQpz4OJ2qOkNzea04rO8Svw5GMMDfq1h4qDVbNEyu0t8vvsiEzPqjqky0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7BWAuFlzMaLoWDYYyKOFoG0HqJmLVnYSLNrq2zT16xeoQ7/Kh
	bAWqlKujTTMoD0AgRNlP3W70Hp/zSk+v10ZSw8wVPAZ7Fx2iqQFSZmFc
X-Gm-Gg: AZFdTZdUNeIRSdhZfCoDgi32JibQJcd8HC39vOTJV9qz0sk022oBkWg10HjGM/2SwK1
	vQsv/7hW5Zi2uy9ZXBzVdWFEKmMwKFZU1L9s0nIBCHYwdlw30tCm11uptv0bII08AqarBvjQbN3
	cst3LKSeIyJ96L3KBiUffiM2PjSMlgmri/H80XKIHo7gWdtY7NKJgTMnwr6KBKtMDGX5ToAqbT8
	v08yF0GoL/4oq+o3FT6TIsTM6BCjd2EmbZ2mS/ycGenXyNh8PMtcdey20uMgLWAASuYPzPL15rJ
	fGVTZVWq5RwkG1cTByNOaEVymDizbT+HZsx0BSXdo6X57xNn75uBBj5aJBxT36lZvCMrtqKEn6Y
	2p5elnQWCWd8yeqWhbqMidtjrFatXNrnXGXsbLu0pFQYZD44x/jN4Y9afxY+1ePkIvUMYPXo9R9
	c1/mW/fllNgSIwrf+AygEe4+rpFz8DW0CrDpoZ1+BbZBXqSM7tn1LyuyrpTk0NAUKgAfMFAr1jn
	jZjkA2kPQlH2vJpZho/hKa8q3v8dHIFGv2ZyR/1RPhN/+ZeGKNJypZwR1qkGdVq4S8P0Z/uFxA8
	CLi4+cPfAgOBeBZEJHGzOkVPc5X2D0F/qqwEg5Eh7nTLvZL83AnYeQBtDdXF6B30eTdM/APQd66
	sEnGliAPbFo1/VGzvIMIAloFSLay5LdyUBZf8aSYOj85EM4/JhXhIcTuJyR+IkYycLZja
X-Received: by 2002:a05:6820:1891:b0:72f:a9e0:bbd0 with SMTP id 006d021491bc7-73ac695fcc5mr19246027eaf.48.1798562526652;
        Tue, 29 Dec 2026 08:42:06 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net. [69.141.67.19])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm9056835fac.1.2026.12.29.08.42.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 08:42:06 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com,
	dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 29 Dec 2026 11:42:02 -0500
Message-ID: <20261229164202.56328-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
References: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sidharth,

Thanks again for retesting v3.

I've posted v4, which addresses the issue Sashiko reported
with vblank acquisition when the CRTC is disabled.

If you have time, I'd appreciate another round of testing.

v4: https://lore.kernel.org/r/20261229163921.55589-1-tipreaditya@gmail.com/

Thanks,
Aditya
