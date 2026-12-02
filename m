Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223917;
	b=joHPlmFEXECOqGM5UdFiu9fS65OqxDNtOE57UUomCpz8LMyoQPasHW1qeHmOizMdXXXk
	 xVPsdin8FcPoDD7Yiqfgj/qY0pV8M8SbbwrPNzkF+ea4uDjM9HWnLWdrY273xUFcpm9Io
	 Z4mLILdicVTowtOCKkalMxQboClZOcZRAtWXE8uzxAbgisCDOtR3w+jrGWahHtfpVx4WD
	 /Vmx4bTafwnLWwgKfYqS+kAmY8c/1geESqBwg3pkNvwuaagbDvo6FNV0yP8bOI0UUZVDO
	 GeL7SzJzdfEoHxrTcbD8fEmk4mwXqdFreQ/pB9Ust0QupxEKTSPWmVByJv4OS5/Z5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
	b=FrJcT+nJNv+R9XchUYBrVzyU6Us3pOgSjjIpZa0EoY/X//u9hFMv5Yooh9MToKT7j7VG
	 acTQE7I0mkjzTENzYrYjTEtLcJlVwkOuL7w7fdUjLPF0U6kmRK2KmAluDPwjHYW2CnHPk
	 /mYu/m58m7pbQEvoaaWyXYD9OELXwF58DzxSKCYTHEtJONrPby35ws0+sftb/y7zrZ5FB
	 fxQlzDn0bVRDOBTr6Sz4MtID+2z87NA8Q3skO62FfitrUscILgymAVhdI0zmEkruY5Zr7
	 o+Zp6pCdLP/XAvmaPDuHcTJ64bFeQNvETez61wi2iwjIwQ7vGQaDq1BNPe3aDReiObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIxVARxz;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF83606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF83606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIxVARxz
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10103601f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223915; x=1796828715; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=aIxVARxzzxH6d3SLLv3d8gTkrBTKJ13eOR8KhqxmQjudypB3C2hJ18PpGsQYvWftAg
         aUQAFLeLOw+8SyIqrj83KJaQ9FXFHbssXnO2/fvw1bgzMK2HesMHJIn73fhaOQowbvEn
         XrSylXfw1n8MYdtd4ZVzyQZW8wKSLd4pp7HXrS0uPzDmhjQr2BIlKtgJ9qDoLuusboTg
         396Qsaonf4UplBGBZOf/bPjJbYMxtUj6teAYo3VqqNXFrQaajcZGuAhzDyGo4dikFM38
         N3l6C6w1cn+oQa4058Sd/VZikWBZNc60s2J+IMSakLeWjXcuKv0rNel+deHlv668TFTn
         oaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223915; x=1796828715;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=mIA9QB+Z/8x+gdOJ6v/0gZYOAeLLI7WuJ/bt4HrpmAe9sHFrixhb1vvltXDCAzGW0x
         KhcBILldddC1+KzPTo+Pm7Ft6HfMTYzta0s8ZTJUqGyoezg5QgPtc8Zg/qenR2zv3MkK
         flibdSTvoMpw64xEIZ0W3bYj4/UGMGqe/UoXhtEAcoJ/a9elIjxQ1q440fBdYHBsKsnQ
         BFqOkxyJfiuM9oy0hsrwB44mHtvuRlEG+fQR3dsPk9MxrJbh6QKDqlP0nP3GV3oZS+iq
         uiytNed+/ZiJy7yIHeKsHYsD8wMCx6tThiQCSrZuk+Za0xugJ8mY8KCgpbB1GNkTs7mW
         wxjA==
X-Forwarded-Encrypted: i=1; AL+hErF+UmHx6CRiuqOZxr8npSl0x/b+FoSLthzkZIMSKtvyvuUTRpmeEfgw81qGRGjmcvTYpRVOTxC3Tdk9Z9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yhdAopSh0eV9/l1Ml1wbLPlNcgGmvOkiPcyWyYS4ckcQfs5bO
	8xfH7tUackcq5BCo5jsfmDqmeFF/ZV0C99qDFzrkk0g0zdIb4nKG/nGr
X-Gm-Gg: AZFdTZcdCpR85I07PEZI51PKzgG9D7FasAHj7sdwfCe06kaumUTSpF8t0lGl7op39mf
	hEs0odwfTHX6H4H/EQexR/y+stcjLw4Ct4+544QDEP8L6F9Xv4MPmAasU7D31RUaWBu1uqLsT2f
	SE5mZZTmHIAsTqu5BNI+RjJZ5a10YJvgPMFFl4wIRPvHLarSbU/ozo432whOv/cgLI2fqInXMUF
	LRPjVCQs29WglYRzwUvtDi6BVpQW1UTfxf07tgHGJ/PXDPoahVZNgbUgbY2PNzECgpdR+I5U5m7
	XP+HgnWpcFyynjoXZcCiLr7Cl1J1mXvu1m9yD1fzaMOld7w0h8A44R+BMAn2mixhhfDB0s2tv2l
	Q0V+YSvusqwlQYOeBkmutwvaW/+PWWPhD03KdxqI8Km3y0m6sKLfg+3KFd137bzzveD/qebsgKE
	s9mrWbVw9K+vvyuiFlx3lgLiD6J13b0x8XS51Cz/BANOXE59BupMas7lv5weEwGzE2QhqsTfItz
	lYgZIPpFOhuTscoljb5f2c+CldwOcF7EZ0zZ523cCh581PNFIMmskpdppTuAIWI57BKmUmm2QHp
	w7pQSmEN/QdDFreVIao7y/QbIZpW8w92DI6MthGFiCYlR2eaonnItVYaSCwrr0q6Nsx9w4jIB7P
	bgS36ZLgcoIa9p6y2nfnaHufXGRtEL8Fo5alR4l1oV6DpUukqfoOxjM5HPifDPWnDsA==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr79847205f8f.28.1796223915179;
        Wed, 02 Dec 2026 07:05:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm77762945f8f.10.2026.12.02.07.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:05:14 -0800 (PST)
Date: Wed, 2 Dec 2026 18:05:11 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axAzp_ANsU0bbCqv@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>

On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Add a hardware-accelerated function for color imageblit and dispatch
> imageblit operations to the monochrome or color implementation based
> on the source image depth.
> 
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> ---

This feels like an AI fix where the prompt is find a TODO and implement
the code...  We're not accepting AI code in staging.

regards,
dan carpenter

