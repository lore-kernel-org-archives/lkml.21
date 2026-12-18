Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576980;
	b=sdkaSSjYzKsqh2+q3IOnZRMYDUQc7Qwt3ztE/a8KSeyNarvjQDuzDgth1mR+RoXH9WOq
	 wpYoUre6nSW0hPAXV9bDbgKOWWt5xKMikjM1BRNmd/N0nBtSsHRRCRLCASSL5msmOFOnR
	 OFAMnO5mUnkyrsXIzEwuBfF0NV04yJnNe64yt24X//1nekG8eQEIdM9PvQAxIREOvZNnP
	 qi8KcTU0Jkz9TkGRddL6CNKAcQcYavkZj7TCqFrD1kWQrgHx3H+ogE2n2PuNDSWkyxrN1
	 kU9VRcYN2k2IztGxCXnV15DlHmoBtyyVfx8MmKMbAupoHph+4u46Op9guFaSDF6Mcog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
	b=JW7CfOxfqRxURXEUb6ns+RtAEuEiddy7R4hTAzlDf7Nn5BY0vFYJQrRcQPdkprPRRs9k
	 ECzXw6dc3dQy0POW0qxJR2nV+kjQHmV+h7T9rmH/M7CDQhuo1kJQKHBGRcmCJGomD5CZJ
	 4R/CIIs2jNgPl/I3WhQMc8RzCrgO8DycNlOFUZ9/zzOWySr47nZ3/Wq/E2Z3vZ9JdYo5O
	 dOAgtsocS0JPpbpDv6B08S8pgkfMVzcqvfqusHaD2ySjgQv89eWMA2gcV0NyYZSwsRhw+
	 XZYAf9PMbAS8E82+cSkVrkozjVCoP0YU1A/ekfhz7ExTkA9ImSYFVXr7ibPduWjtGOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPrUkXeh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AB8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPrUkXeh
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53644b28706so18750311cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576979; cv=none;
        d=google.com; s=arc-20260327;
        b=DPoKhEjfxf6zpZzAu4GDRNyR9dfVFplX/D//DmikO3i4XhOyM5iW3Ef+LCzvWJz9ey
         3eHhS7VglZrKxbCEo/rgIqGN0bzkm48o6URIrssctJdIBic+xYgM1Ff0Shd2+EYV4X65
         vbrR0FnPPUQ8mTfehhmptRou3jMdtPaQ2VNFfYM2KJpNX2SYTiIbsHAB8CjDtJpuniCQ
         jliB4d4KiweeaU1j7cvCR5h5ivc2IF2ePNjcbe3Aaw3mHrZofamRQiIaK5IWzgPIQJMQ
         0a4ymjMjZvYs2h3ON/u+md2aFYWO/6pC8RL7DDgXc1yj+apv2ggXXlGkQ1Ggc3IRp6/c
         h/uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        fh=9pmwIu2hAKxNT25UoImKpdjR7sX+1djt91X4RFJIYNM=;
        b=krSO4WBP9lQQiYGjE+YsmtZZ8GC98UeLMVU6Yo1J35eqOD0iruqd1mv9VMMpbomhKp
         2iMXRGoj4xaJhFSmygMLmOVMffjwaYCxK3lBjPMYYMNViadMPFIqNE1aJJ/oxl4cPY0W
         6EUC1fMos6LKGfIOPWiO/A6p5IHkECdFl+p0ezrpVAyvgnpyVTbTv48iRbDhjRivTqF8
         LDCyTNdVJPTb6mzboVtzpt6aavsTzjWCIE/yRllCKfwhP6HagUE8jtWP79AkoiUtU6Lm
         PcajoSmvzcRFPgNM5HF3zF9PRGfatI/eTm9qLKhdBupJ/VX4AOu57z+1vGcEaHjoaa3K
         EjbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576979; x=1798181779; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=yPrUkXehUxR62IHdkTOOdGgF34r2VBNikX1cphMd9ihigtPv4QDnpviFRanqfXjZKi
         /4Cydmsdv2PGZaV0MtQuuOi4Bi9MYofXKmhF2hEmWVALPZaagGasEZycD4lUBy3u/u5W
         L5bTXaRh1oZoUD0l373XUwsEcslgiv3FbS4s/dLGJ/0Oau0tt1UnRZo2yFaGBYTNABmw
         bueaAiJuwlCTCsblpMZHKnj3iaIb0ymcwLExLYnPlqwVds4p2l14bmv8/eOxfvw6c1VZ
         G1N6Dv0/1qj/lxcYbNrNzKcrLJGzuIadPugLmAVI44bj7c56OqEECe2czPrSACGZjWlg
         +eHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576979; x=1798181779;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=qKcQDWMTm+q9zzEpfniUTlxDBBg9hqqmhriUBqoFSwQn1C1+3xJK3HslyYtLj9FeVH
         oI/uxKS8H0rIL43E8W6g1N06qy+VefG8TlW+OS9JwI7GQbTU7sYepIpr1S3MKfIlgpxb
         PYWibiwmy4vJ65YwWMyICeHDuN2/E6ZW8yPsruu3ErGbNASSygTl9BhxQgYirXY55sgN
         JdSM7fxtsUxN/s/IYga2mei3w9mTgwPnedUa1PXWDSFG4S03jU4kZ01gY1gjqX5Cwdxx
         7sb1Qk/2/v9FPBGu7Je4Ak35eVSEoD4qs1YBT2r8jHdqwMOv+90oIZJgNN45xi7bnz+L
         gILg==
X-Forwarded-Encrypted: i=1; AL+hErFzzZnbwffj21Yi2bKd6LP8krqRk6pkQi+0wLEFXTFrkhP0TSwP19FjW9NRJAbIMbTcCcWbI13Qp4al/hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB73/GAJ3WujLhKNp6mZrB2d3A109idFXYFtK2KpoHUAkGNIIH
	D4nYUdbFf+dzVxbrLxdJpyvbIt7IqXO6bT8Omv57eC+VfxnH5PKhlQ2aRIlw1lwXE/JJcQee4qt
	nv8GO7leqOU5cu1Fx5XC+mRK3fhKx85Y=
X-Gm-Gg: AZFdTZe8qhoyiJkrlNQD7nUr4PUaDUqalDjvktSSOhpbEmI0MrHt+7PgLu2smz3VkDi
	4SFQdKNSe0fPvWE7djRze6cO1DmcH4hhVJwY2dvyLUOQCo6tlQbPhfGZc0SYoTCahhb9lxL06t7
	GzcFSj/r66wJ53Zl84tTJF+NdRtJp/9raw9RJq94cunhzLJciBI12ZtvLf+Dlwl8j1fs7CJL3VI
	V2P5r2Eh77z95FxbCYpr8oa+hMscLNT/YdOza/hOlq4vLzE6Tl6xNEGuxJ/w0BPRb1pmxMdg/ac
	jCfaA8QC1pFS/02sIrKOOmKI7fF5u63w9/b3/xKOsWlAKmGH94OTIgpy6hnU65prVbFCD2oD6Mf
	28bIbnLbCISsPztArVTLg1619Z/szkdiam1jfjAQxrnMVw/QuGZpcj+CHCtLXxNmitXErtI6FOa
	+f5VtvTt4g563kQFKGyz6dODFdXBMd9AVlaibEYWJlW0j2TGcTD6k8RILEFGexZ0fsf5W0XyrJ
X-Received: by 2002:ac8:598b:0:b0:560:4178:1bbb with SMTP id
 d75a77b69052e-56050a5162amr80158771cf.51.1797576979382; Thu, 17 Dec 2026
 22:56:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
From: =?UTF-8?B?44Gt44KA?= <nemu1.2500.o.o@gmail.com>
Date: Fri, 18 Dec 2026 15:56:08 +0900
X-Gm-Features: Aa3M54pTJ02w9SlrPPaRbAgT368IEX2Fw6SMbltvlOwz0ta7J0waBq1IIoS6adA
Message-ID: <CAPYgxok6APzxfzh7k0cV7g7i_TgrBLE42XxeXJ+L1x2ZnziJrA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
To: nemu1.2500.o.o@gmail.com
Cc: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Please ignore this patch, it is wrong. Sashiko pointed out that
sorting the tables makes the wrong entries of pins 108 to 110
reachable, so pin 110 would then write to 0xc60 instead of 0xd60.

v2 fixes these entries first and then sorts the tables. It also fixes
the same entries in the MT2701 driver:
https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com

Sorry for the noise.
