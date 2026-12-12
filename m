Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037610;
	b=xJ+9mr9bPpmSTGr0zJ8CrjgoMr9e4kV34m9Y2PmhxX2w0qr4aQkHR73UPE4oxRrXMrqi
	 qJwid1rqrGNQt3ZJsbjizuOnhA01xt3Wc16l5VJvuhGrXyhqMhXnOKZ+2nc5g43BmdEzE
	 NEhM4+zqVEV/RRS9sZ/IgLXIQyzBdvHEup3u4ruAyULs10EpROa3iveQHkgasnYwcqTIV
	 okdZ6Mhqr97PpWVKPLrRS5asOXxAhksJD7u8d83zgys/UV5ZDjrQ5M6D77eJaXlRHm/ME
	 tiBifFDOAoz9wRH2f9TiQNuMXa6ZuXU5VKygkQcv/ehj10wp0UQDApsxyBYSSIe6chg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
	b=woKYc7LcQE4Nwy1WkRvvMDGiezDgosqqU0AwgxDej8VrnMi1QdeKg1KPUbyg413nkBl0
	 xYQPRvsvvdXDP98n9WciQu+4L4/28R2YADSN0c1HkSLrupg4uuYbEW7jqJcNMu74ulB3n
	 e+GSJ4q5NyagGt9FyldCHZzFY+Y3lZ8WUGT5xt1yhn2vUizMeBrksilmHHiS1sOqrRxRk
	 QxFKV47x8bI8PxSGln1Uh3LmGlkv6iuiQgrwr2meacE4evunqohCDnsm172lkVEnKx9vj
	 Pj1U00au4HhobuJyuaC60XV/boRHhtv6BUEfbzBT7YhyBjB42wRN0DiHQy1Fc9K6l3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0iQfoYg;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A942C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A942C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0iQfoYg
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1299566b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037609; x=1797642409; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=e0iQfoYgnplARUuSrGKXEXIsmgcNgOYNGETg3YPi+J8es2m9ib1Op6ehf9DGQ7nGqz
         XFaChvR8GjQFDebOPSbhRF/gdmzbhJn+5ovq2X/BC6p2SukIcHuHcU3WhKBlBnyEZnvv
         3Gp0AXGLIMQJwfoFAxnZkO7L5r7atS2+hKb0xEwv+HWAcFW96/F/+MtEYSrrhJwf+5PM
         nuAzI7/+FyYIATLqKJEaeW7+X/0fu3rnSDg+gU9dX6l2Whk/elWLpQlqnW45tc6r+sHE
         iHtXNIdw7yjEN6jF2gcwCDH6s2OTwPjDHw+2lfaOsLw061F3gK9NmLyRitq5GLLJoCgh
         k2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037609; x=1797642409;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=2X0lUcCnF+jzpgH408Esf4+i0JW8naxfoimOB5VCFx1DVDs1RYzJwK6xexzpYkvALt
         1Rsxn5s+le82WBc8Kcd/XNJqed6fr2mROLt5AFWPIugBKpQ1Cs4stz/577x5VB2KcATY
         mnZ/fsXkA+v1QBWzcZIeSw5kXMbY5hTfsbBWP4+CGkHSGpPRFrO415xntF1bZFCjeD3v
         QqD9knCvI2lf2IdLQIBq3lsSSxqjPLralBSiizN77Pt0chellGGpSqKohQbFUDonma2B
         yRUFNP3B0NFAHnxHV5r07SEFTWsdv6lz6nzUetGIehLAIGPr1wjqQnDgABlquM6sngXO
         milQ==
X-Forwarded-Encrypted: i=1; AL+hErG8EB3i9Ysq8ZQ7o+JJ9VDJwdPRqIyPDtnusgjfPtVyyQinMPBVZEe4YFALzEYAFRzPVDKGV89tiuQgAdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBavr4WIVtOrdZP3/Ifo/wP5OYa6sf6EgDBdGALbrXY+8Mbe7E
	SaoxXAn/PauUdP8WCew257Ajnw8rT3ab76hXvKjT6jIn2Q55MnsYfpc3
X-Gm-Gg: AZFdTZcTsLT8L51A8yhRd7njFT4O/Up7+WEq1ce7uHSbI62oDiMtWPcR1bdhnHIOQH5
	bo+lTCSMrPqtSKvUmRxliSLvHtZBjJOJBLeIDPwJ2HQ2V/GyDh4K24PjYkGPwXZPpFlrcWozlSV
	YJdgHmFF6pY+NBO1r4vWUArJRlzvM0iiLR312mVFVX0Lwc8dfsmAPW1sczy00KOxE/oLRQskZI5
	/j3BcfHiv8O2BPMUfo+oCgCNkwaRJPB+sfBa/JptuSRRAWZa69nY3xBFwey/v7qFYixaLgjcDXX
	DC+2KHQR+W48ByW3B8b5SDHhMcw5GQ+Z0eiPkqKsN2kLME1+c9VVrh+E9d+TOAWLKR0iwo+Mxlv
	Hi82ygdgQ45hpVowbOOXnu3VYbqPqaEQWN/46Z0fGKC/qbJTw1zxdpCf+gtOJhWxemO3rKTqu03
	UFVfxDl95aBqDihjuFzAgf6Av7l5fybbaD1maQImyztcFUimXXW2jBo46CQ7VPXb0bdO368C+K2
	cz+9jlgqJWPKELPowGQnwuskv3CK0cJLeJuL1UiX0i6mjZ/T38Uj6aUQnhQxtKwBp5c/1N+Sojt
	YEp/iN5ZS3y07v2SyGYcPDBKdaDp6ehlbi5Pp4PWoWptkBgfbWwNR1B8O9kJmMR7JeS2Xkkp9rH
	guuvKZ1nU8AHup3dgmqaNigM05MOacXLp0L5rBSDU4pcPo65ZpS3Ix7rQSFaY
X-Received: by 2002:a17:90b:55cf:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b8ba420f89mr3645585a91.2.1797037608998;
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm5740862a91.4.2026.12.11.17.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, Chen-Yu Tsai <wenst@chromium.org>,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: mt6358: fix MT6366 VDRAM2 vosel_mask
In-Reply-To: <20261125234822.94684-1-iasnezhkov@gmail.com>
References: <20261125234822.94684-1-iasnezhkov@gmail.com>
 <CAGXv+5FgDoHPGcSHqMvGKb1R+2me0_JPr3xq_twbw-n693KNHg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:06:43 +0900
Message-ID: <179703760344.238.6076611581715604021@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Mark,

Gentle ping on this one-line fix for MT6366 VDRAM2 vosel_mask, which has
Chen-Yu Tsai's Reviewed-by. Please let me know if anything else is needed.

Best,
Ilia
