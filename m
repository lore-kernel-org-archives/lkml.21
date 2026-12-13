Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166639;
	b=25XUDY5CYA8iCNbC1QUynYtJodF1/mqZvF2kYGcvcEzWuRDvIOo7qkylyVLLd5aAs7nn
	 jWu+hzFY99mV2MbhBNYXWf0IRFV07NZBDoncki0XVo1HcGybytSdx60HO1ugTt0x19nc/
	 MtLOV39h+KvqULzbxtH0kNvOlMOCXShtU0YASv4LQcvONgrj3X1JEy3CQ2faUxdP8GBkz
	 vHYNEjqUfeOx8IsWHi5vP/Pvidqz9LrHhDOFEgP4ulBtriYvy46XQoJZFnAxFXc+diBNX
	 bBYvDzrrH22qSNoH1kafb2+0G7leTa7qf5SH3kpOUnDxS2TsujHbptaHW5GsUgDQCOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
	b=lCgTlkYqWsvjhzWX9tVWdYgIzSR/JAFkacxvY+EL3UY8L+9Yx3/a1vLfYaecj40n1vaP
	 Eel0CgvKjpnV+mGZKZKl4ndRRUvoO+4M+2hZCZ45oquIYS48CZif/d9s2tbJJla9B8GCq
	 I3CDds9aDZhtiw3wOiGYoeFuZSaDtkFBISup3mL53ifn0vQKMLfnYv7YqnqlBhNJ0R5pS
	 dMO6XYhulJjgEUFd0JDw6ZXEm27zTy4vKUq4Hqy4YigzAEKyMrlbJgaQTmxgWPnCfn5Z7
	 GGLjIUR1506A7KswAHy8kI3csKexYjMLysLi/oNko6qlbDiAVzNqiydjcvZ78ehEYZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ie08sid3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB66B606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB66B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ie08sid3
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04f61282dso12555635ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166638; cv=none;
        d=google.com; s=arc-20260327;
        b=cnO+xmw9jiTaXrm7cwb1Ugicjpn9G99H6btTjczFgZC1QNZEmtLqGhckBTcZYafCZ0
         NT+cDHl1DimKVFR8EEAeW6JfB3zLDEVQ+gAZ36N+Uo0SQQEnXsP3HL6ESVDye+nelKKm
         MBy4WHkpXx3QEn5KKSw19ltovPOltKEL99LLRWaGpk27AvhOMEuKIyXGJOQBqZzMLRKj
         Q5VPTzFgP2HzKiYLyEThkZ3afCnClWg8L34a8tT8YoCdx8C83RAjiqOHQKHElkNWZEzb
         3dXQ5EZboO/hr/ZJZ3je7mJCT5h7JZS/smDghw9ObN/r4ZXf2GdUd3CsBIJhp8vYz2Js
         eL5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        fh=p0skdqVv8cJywAAdCXBmACawmWAHvq1FuCp//HsBa2g=;
        b=WWvmYH2K64j507mtdoezuSJIMdHEzuIM2XPeezwbZZpPSA6pGPFzQaGTApvuA/vGdj
         VbK4Gy7z8LyLwUc72Kpm39KL87tfKzxcMADk0QOsq01Ct3OQzoy911atOaLtSP25w111
         IH5Y2FMd+My152J7NjEiQNgAi/Ell8t/MewofDBZvCDhDwllHCJtHL55urtAU9zQWXip
         KNSL9p4Z0d1qn/zv/V2mjgzRT0SIXNGp0nsfb5MB1DltDsA8/JhMymtmziLK6cWE8u15
         gggt4X65kpe6t47n+/B5YIvXOYZbaXU8HcWMCHlsU+sd11uoWEeboDukh49rn+bcFxdg
         bc9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166638; x=1797771438; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        b=Ie08sid3+TIo85xTCr9hlxmNjX0yQFq3gqHerEIDW3QBcD83M9BNDtAOAIZXlsfv4f
         54kNcrk2h5tal3PUsnxG/m/GZcXgBlvFPlQMFP5jTyjDlxbnTJHMUHFbeJbt/yPZ5JZl
         PQVYFNWh+GaM2xsN4dBstyQ4cjsivGN7FtHMvgeN/n7La297Tw10sqC3KrhJuP4UxAkE
         49/UCnvT1pO1xMexK3TvkMFFw7/3rzET0KsRHSTCHDT2wKkDUFY7LbNWoky40EwyXysd
         mSn8CYM+L6nDXYEx7hAj22hnyRRaNfB0H8jwaaqR6o2znXf/FBm8+TuF331SbCmCsZB7
         EDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166638; x=1797771438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ChbQ+gGram2ZukWLs4OqlH8iHPkdJNeGpBSfmLzIsY=;
        b=peeGU4SVNs6Gd47f4iqUs6U2M9xFrh3wtaamgLPN8Qf+9IvFOYK1NbaTEBftRY7qXy
         ZyBm18rAL0SnE3b73j02ECQaCkbI4r1AUF/vUT+dJiQ5uMXeRS0IUDSVxKUJ2SIeoKBl
         96Y8EgsJ1jgO/BfkiRgD2xgc02RbI8XlYQpSOzJcVHKtSRceHU2+sEGpBymOoos8e47Z
         WlvylgpmGnJ/mt49NbQg1iDumrdJXNlChnHlkTpSL3iO9OmOYi0Ef9+L72bmGMS7RcZ9
         b8VaqcE4/RS2AuSsm7iu2U8MqiIvtxrqRa5pSaTI4Lyhp9Awi0wcLkgwuWRyS84rCyjc
         5mBw==
X-Forwarded-Encrypted: i=1; AL+hErFf0SBBpPixskkkD7aetCoMMf1NoNCS8WB0qWf5MSvj1+AZGJbjvy6G7bT3MvDjAdQtDeT9rRhfVlMea8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv41W2mv8U7uZvOLur9I+NQRx8koSTIRGIJZqcSmsEtntMi6UK
	j14xo/pjy9iltzPLE6bnIpi8XT+COVSJIbWaZMnnxpOmH3qFOViqWRFI97/RmIcRygxPGiSjYXo
	vf6M77lnN+DgUnN/WB3dApAwiWQoLccY=
X-Gm-Gg: AZFdTZfvazQ+lVeD+bCI3xEyRS2jFMJJqqOmDaiIGVMCWs6c/SZWNHxqOBfS0KZld9L
	hF2oKpo0ncASBTli/UZOz9qq40YzXzgcKpHS79mi6jGyIJ5ySzHNlRg1sqdOQSvb7AEGDniAHXf
	u9y3L3bQ6LF17Ti6KdTR4WgrxPH5lfmcHrWEfEazqXL+cAybMIYLZCl0AgdOvW79pOZ2hUr2ODy
	b1iEJEaErFCUH5Khwm0TRjdaPdN4u8COJD9puPRA6xGm16fxsOkM/CJ8+m12kftxEnzErZBPvc7
	rlAuu5FjFsvpxDIkce4JKgpd8/oojMIsbPK+hhVQtU3zCxLr8Nw8oP6rvdU/fhtVzZ7allOHJ3I
	ihI1vTuv0/IYdIxahUOsncQtr3mJq75/2sLv6WxvKXJghklTV3wyVhsh2nxCoZAF+tnQ5EMomTS
	4/5dmpYdQGHQJcQsK/1amM6NMqYGM=
X-Received: by 2002:a17:903:2ac3:b0:2ed:101c:480a with SMTP id
 d9443c01a7336-2f4a92d96f0mr26731205ad.37.1797166637894; Sun, 13 Dec 2026
 04:57:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260521133326.2465264-1-kees@kernel.org> <20261004104741.51238-1-anshumantewari123@gmail.com>
 <20261203031550.49186-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20261203031550.49186-1-pengpeng@iscas.ac.cn>
From: Anshuman Tewari <anshumantewari123@gmail.com>
Date: Sun, 13 Dec 2026 18:27:06 +0530
X-Gm-Features: Aa3M54pktytbKaelisr0gjqy8HmAB57ugthCvBNEiywvld5pvE9fQtyRHmVNCgw
Message-ID: <CAJqi8k+Ab0ipxtBxL5e9K+MFqMzF_16tvtvuUA-gQAvMsAdKhw@mail.gmail.com>
Subject: Re: [PATCH 01/11] params: bound array element output to the caller's
 page buffer
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: kees@kernel.org, linux-kernel@vger.kernel.org, 
	linux-modules@vger.kernel.org, petr.pavlu@suse.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the explanation, Pengpeng, that makes sense.

On Thu, 3 Dec 2026 at 08:45, Pengpeng Hou <pengpeng@iscas.ac.cn> wrote:
>
> Hi Anshuman and Kees,
>
> I'd prefer not to publish a partial element as if it were a complete
> one. Staging each element first lets us check that the separator and
> the whole element fit before changing the output. I'd coordinate that
> choice with Kees's series rather than submit a second version of the
> same bounds fix independently.
>
> Thanks,
> Pengpeng
>
