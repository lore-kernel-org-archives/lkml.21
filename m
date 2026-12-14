Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207177;
	b=rQ8E73aa/J/AGv6CaTjilsd5gylAONelPQG+8vXnP5gBIhR4L3Vw3l4T/Iw+9jbtkWF/
	 CPGftmTdpyLndyMIlXz/j3FBcEtH9io5yYX5yanEwqFwZJDb5ylN2x4dpV+PAtfLySTx4
	 usmWtQIrglataK4papHxErNJDHSRedTF/44yNeZpFPXRicBMbFrJiDzStpRbxcF2mNL4+
	 oDLpOlYDNvDFXWJff8ToM0wkDK7uDLCp6AGlNPk1V3Cy6twh/RnKex+0w8HMk65rRAdkR
	 e/Bjfby2vawTO2vks7DcOFfzQS0GvscRvAla4s8olbuJ2pKwwWDCTPR1qhG6ZU8t/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
	b=J4g0ic8wYDWNGCsTQVBRI4OYus6W6nvVn11KkvOEBkyELAmtTb/xyjcbZpV0JwuKPMEf
	 6CjndkK4fcNcUMx//KTTO9jDT43LrmqOI/Xz6CoqG3vkvGrnMDliOrK1kxYOTnFI/EpFs
	 iMHfEFT5KNIdWHpv8IUdQZff36lu4lYDNuV+Vn0P6/LSudC799j80Csbbdk1HcWcD6B4z
	 SttoLuOcSjTxUMJUMVdgRYXZ7zmCr9zlqu3rUxMOV0hAVTDlTh9xju/c9QFr2C8/ASNGu
	 wpfkVkmS/5qmfD9X3ANdX0tvmcTVUu4bk13p9TQPTNTIg0QfC8CcfBHsx88poIlkV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fwCo3O9K;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46925606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46925606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fwCo3O9K
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so3906453eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797207176; x=1797811976; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
        b=fwCo3O9K9QkNelwHJVfCLeZj/V1uIh8ZcMnF1WkhomTMEkk7uUD7+FERvFPgoirdNO
         DRLvxwgnqvP9K3iKrJkp6m/gknJgYwvIuFpt05JYTVLiRB4Op9vqag/5ZhSRodj0P6kv
         ysWZyRpo5EXx9zLNdofPJwt7mxQ++nLCGglCv34HSDmA/4yefnLWdTtqJ4rUB/k6vGkB
         xVS8ZVtlpGUjvZP/gu5EXCwg+Ii8SAW2Mvxd68ar0b2zyhVzEJxf+rSQR5Pry1NHSppz
         fj8gLxwREKQUEf9OeVJcdj/zmLwW1h1SB+pilZp9ofFN9F56l6F48ZEaVAQ3cYvsYNaF
         3QBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207176; x=1797811976;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
        b=xTAbPFFn5zQNZBHpeMwtsP89QoCnRqdRK+0J5qkdwDeC6O8Fw5SXpc5+9V3jhHd1Fx
         401RLIBXJ7vPXgY2ly9WRVtu21koQxFumIF3qbxTo4VP0eSDL9vrfVppzqhDW/LzYv52
         QDUl2fidtgJSXDpMu3uMzISM4x7+ruhumJ/oe8YdOtKqVHH8H06Z0qCo+q1ND814fnHr
         qjAHZVPLaAndC216lgzq7Q5ufR6qcdVKqnTj/VSkNSiAbr/jXUAGV1d861LkVyJOSQ5a
         cqSGH/M9rujiqc8JRFIehzC+qKHkgWSsxYfr0Vq2TaP4wtOZSvMFEhW7Ljuto3r4djb1
         oT3g==
X-Forwarded-Encrypted: i=1; AL+hErEA5Hvn1Th9Vuy5j4RE9/rHRBhAf/MiPcC64EPz8yGFAQbKCB7WLJQIgPCuCUGP+ls8RCvmsV5cE4Czlls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfpBdndyqSYhDIXt04i4eqSlNHRXMhiYrvGEJJmtjrElY32KoQ
	iEKqBgAGVxx2GA8fKEpAWst/RYyI+hugvgXwArpoqxzFHHvWwJcx4YL6DQh5BDJqGnQ=
X-Gm-Gg: AZFdTZfjGHHkNZXQsxPn1rSO4BAbhTeyBvDTFU2y0x4+f1BDST45wwR7yc02tgdot9v
	xs3K0Y4RpuBFTUjnHTZXqYJ9I/Qcr0xvekrIDLejAZOvuT7IGl94/mO/6qTqgklPZHdrpDM9cLZ
	xQV+jhyoyNiL+AjqLhvu2T5spdSFYEFLECCBUoNTKZO1cFWXdnTAEx3POmikGq0bSxsHoKl6H+i
	gUHDGp7NfxXYd5zkuOO3iF1HEx6k7/GKMqAs6N/DExgHnsWdqadR/rUXew6LlOLS8xYiOGn/6ZT
	8Q2s5ZjUpMArB4EJa70lLpp/vdP+a9DfpJcFby78I/MBUdg8+ho9mLmgbI269cGM3Ee2vT1ZHzY
	gomGeQnE054PJ/lK3RWUc53gbMVMmQLigl2af7+qSm5xayR2uI74bR3JDo2eU7wVUaTYR44+hAd
	vznrpxt6lMwCTnIklp1uYJRtCEZBnoii4fOXwgno0wvN43GopQY2xnmv+yPQar+3zf2ij8JUYx0
	i/vkOnhwtDKGUZbd5hTg8MECmJEjZxuNX6ZTD+EX9Gau+Et9Z3kC9zLYvgOujorC2wUIYftxEOP
	T9hf8iKeaYQO3za6KGoRreJtsabOUncwFwrE1IFW4Ri1eLkLoXKuKGi6TaTdHBV2T9lCvg==
X-Received: by 2002:a05:7300:80c7:b0:382:c1cf:163b with SMTP id 5a478bee46e88-389f641ba15mr5995383eec.32.1797207176306;
        Sun, 13 Dec 2026 16:12:56 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm21384584eec.5.2026.12.13.16.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:12:55 -0800 (PST)
Date: Mon, 14 Dec 2026 11:12:53 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arien Judge <arien.judge@morsemicro.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: fix multicast filter count truncation and
 allocation overflow
Message-ID: <stfy5i2rshw7qujw2xn4qiaipf3lnxyzuflndtppqmezjyvtrn@3bvmhwin6svz>
References: <20261130103245.1383760-1-zihengw03@163.com>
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
In-Reply-To: <20261130103245.1383760-1-zihengw03@163.com>

> Found by LLM-assisted static analysis. Compile-tested on x86_64 with
> CONFIG_MM81X=m; no hardware test.

Could remove this from commit message, though could probably keep the
"compile tested only" part.

> @@ -1615,26 +1617,29 @@ static u64 mm81x_mac_ops_prepare_multicast(struct ieee80211_hw *hw,
>  	struct mm81x *mors = hw->priv;
>  	struct mm81x_mcast_filter *filter;
>  	struct netdev_hw_addr *addr;
> -	u16 addr_count = netdev_hw_addr_list_count(mc_list);
> -	u16 len = sizeof(*filter) + addr_count * sizeof(filter->addr_list[0]);
> +	int addr_count = netdev_hw_addr_list_count(mc_list);
> +	size_t len;

I know it was already wrong, but I've been trying to ensure any new
changes use reverse xmas tree ordering, so could you please fix that
up for this function.

change itself is fine.

lachlan
