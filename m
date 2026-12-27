Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395871;
	b=kON5HVsYY3wSV8ldX8z2/rmggR4Ql/H0UbfCooQjx5Vb//JQTsr3QCe/KPOh2uyZPtSq
	 1p48eJzmrcuAtI5S/Xjv/2cz81UFPVvF6T6psexo/Bf0tcNf5ZGuhXKzl3VD0zRu6vVjc
	 /V/nbkzrEzlGTwuexXwHM6Xe4qb1UokzxBsvmrM82JIbhH26jxjcS3VlF2kHYl9JMn9Yz
	 oITe/WPqmDUJ3HvmxTBVzX88Zxvx2Gr7tBW5ZOThRjWGAvyaHg5W6efakbziK+D8mHd1e
	 W0t0tsAAucuBFBsDRQahuyBzUemsTboMNXkFBv5XQhY1SuOgj78vokEBizldPAvNJQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
	b=RpOSTKsLYiCYCDnJfZNvTaUwtGOcLebc9Eg62a8Rnn2BPHegwIgC2A8wne+OBNm+Tbbj
	 WQU26ArFZmNcUnHjKzjgtNkzTrt/mxVHgM3ezpWjGPnKBHzwSflswxu3py8JWAM/OIbUk
	 qPai5iFEZ1FMJSJ2LUKsj9c1XV/4Ya2eApnEe4fSWptrWnKQ5IoEG1T/8yh1+zP2MH/6m
	 tVKerA5x7nbZ6LuUM3js0DefinDuMNingcZpkkVL6Lgu/tMC8oZ6Eu/ry0EnUloYkl3tr
	 KAYdISZDDwUqCC6QalhYmDn4CMIM3mIUX6tFZe1OuUPNUL6tVv7ZBScUmWQ5Z/NX3hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F669606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F669606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56070770cafso36740251cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395870; cv=none;
        d=google.com; s=arc-20260327;
        b=QJCuK2wqoHupuLaYYiwp3F8g4gLxRZsWhCCdRCSbMxHjV/uxT6GW6GOwjVVsfP8h9+
         ZkT+BUC5MeiSSCjAzrLi01+GF+/GH354cEfzP0I/95julJT1hL9dTe0kTPRv1Jwxw/Rh
         jnZz6bQCn6nxonG2Wz/ENn/hA3RAyGcfcK8v/lFfN2QhQCna7uxF1+ZakQl4xS3m8sFw
         cCkm/f7Olx3LBBsqX8XfMr0e82r3deMoz0D40rmbeZvz1ut3Erm9rJGvyfUJmuRnAzOW
         vpB/s44K2Fc67GWrKi3UqZhfW0OWihx4Z/62kq9EHSyuO9Y+xXtM9m8rG0m5o9FesyQH
         Wqgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        fh=kezsEy6QH7NBpp67gg6E4giPdHahsNh5SLMrPfHvHpI=;
        b=JTu605pZY+72Jg71iEIxmHSWnSITMz5RRwqAd8dLgQjr5NihOiyUl+BH/s1pX1ZE7y
         1SJ/urXtkIufu6CziQNRuMPwBmNaYRjpHu0EQGFKkt5dZnb++WNewBzZD1dZk8Pthr25
         1RwqncoeNlxS9km1vOPlwO+UCENLDoiQ13Sp723TK1rZKNkH0tJO+o1dsEQ9JCud+h0B
         EvvNccivrNJBOcCzABMNwVPrds9YkSTijP9zDErjOWG8pKxKcTIUxApYmMDQjkVlwkHL
         Qrg42F922aUL1tdmtj8FKkRH1EQB7gowiV4UiLfLpfPqllBHdzo8PpcJhD+LDE0XUtux
         YpqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395870; x=1799000670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=psQSHbse3cmIy/pNCwcU292Vr0ZlveBAdbvdt9SG6qJWXHjlDBQC/SJEy9OYfoAm6n
         0WMwBsxK0t0NWnT8CCG9OG3Dg6mIit+updm5SwZVOztJGKUbikFOkEzh1k2zOoVtnPG3
         TRIDGBnsGh2XCTO/3M8rnSfXDfOwU0SE+g2fEKu7mwfY2rHa9EwXLudx/iccckDD4kLs
         idupK4KANG3hLMPclIFa3dynSbmlnbgm3PEFqYzv9CCkE9Fm4X95CmNtIXuxzij2U2O4
         DBmp17WHRX0X4emb4NSiYk+WC/4PcU9E7F24F/v03yD/h+Oi4hzMR06Dj4GzgTM1wb8N
         PHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395870; x=1799000670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=mNvzbAP36YNx2MNm2U+ecEF6vabNAO/6iHNil7tUS5HrtvBw3aSWAYK12LUdmqUTLs
         egGfrFKWJV3CRz763oNhZSRg4AvddzYORGEiy7ARu8V+AhosfvDkacwSpd3ffTremDUf
         48LOswcBUhL2Ddwc9X9DZDEOq+BljA7iodLalokw0STXdsyLLdM2Rks9HV2lR4N0u+SG
         B7KDnXzkRdUEm5L7HPhjKo27InoXRNYxTZD0/7Ku0qdAlcqWOOPiGj/0ZXg7R3/StHd2
         /eH8z9O4lDfVahc+0Vzll5rUpjY2fhJTApW8xT/fknCPBpKVQXaOKcT4KQHKoYdwraXB
         eq8Q==
X-Forwarded-Encrypted: i=1; AL+hErHQcKcBOuch6R5IG+HPPrJlyDOge37l1ebXEWstcS6lo699sfLMr+YTQh4D4S/dGls24TVVo04gzT2s1Pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhXgwRcfVlcQn5aVYcRp9y08ovD7ybFcJyrGKhr+n41aPGZ/hp
	CqrswWrlrQKl7/sng2Jt1nVg4niusm4ISqBrzwZmFLe0l5GLrv6QzZn0Mx24Cb8QD3G68Y3Y0fK
	C954DNOcRUIVU5pllYVmWTXZhgOTbzdI=
X-Gm-Gg: AZFdTZcR+Qa86WG4RMgpWYABc6+QJX8OwPehSYoknzjUQHeO5OvzIVfebaVVht++yih
	PoYCHdFf1hww86BVN1Gu9iqWSEC7Z4FAJdav56brh/vfYOr9Sd627wTWcaqIuN/SYBN70mGE66E
	+u+8ilurHvEM6g47RdFUEiAirC8iY0WF5Fi2A0AF4fp3sWyb/asqC1dKAk6WbsLudFEvX/Z+VYj
	/ogmNr/bCTSt2cvLbMa3UX9K2+BqtPGjKl6rSzMug9x2xb411dX1c+qcdBuBmEgudFtkQU43RIQ
	0CLqghfwKGat3n5jZaUyEYhyMpwzacLMbvCriB1djtXiN6StlkVPfoEaNExvuxoulpM7mx0LZFC
	8LtdyBetj/9v89Vm05JvaeHulBviahBfFXxmX9hLBw0pNM8vZUpXdQGSwFpzXc4itSLYS2bOxcE
	8vkPtrJMGG5rUG2MGWmloC41w506vHg/f93FSPkqXM
X-Received: by 2002:ac8:5d52:0:b0:560:3d0a:6c9d with SMTP id
 d75a77b69052e-5609bf06e4amr248199931cf.62.1798395870038; Sun, 27 Dec 2026
 10:24:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <20261227171409.GA133626@l14.localdomain>
In-Reply-To: <20261227171409.GA133626@l14.localdomain>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 18:24:18 +0000
X-Gm-Features: Aa3M54oy0bUyg73pwTvdi9HKE6sbztDzOjl-2-KvsC41z7CeTxwJkizk5ziZA0M
Message-ID: <CACxOQYQvYMpZxsM20iLmtY-wEcgj_g5LT8TMt1=8Xc2LYsyy3w@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: Henrik Grimler <henrik@grimler.se>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org, 
	peter.griffin@linaro.org, alim.akhtar@samsung.com, 
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Henrik,

Thanks for the review.

> Does the vendor kernel for S22 change the max baud rate in the same
> way as done in this patch?

Same place, but a higher value. The 5.10 vendor driver (exynos_tty.c)
passes MAX_BAUD to uart_get_baud_rate(), and MAX_BAUD is 4800000:

https://github.com/LineageOS/android_kernel_samsung_s5e9925/blob/lineage-24.0/drivers/tty/serial/exynos_tty.c#L87

I used 4000000 because that is the rate this Bluetooth chip uses, and
the highest one I tested.

> The above paragraph belongs below the ---.

I will move it in v2.

> Please test on 7.4 as well, you might very well discover some other
> regression when doing so.

I will. My tree for this phone is on 6.17 so far, so I have to bring
what Bluetooth needs to 7.4 first. Until now I only ran the
set_termios code of 7.4 with the change on my 6.17 kernel. Bluetooth
starts with it, and it does not start with the unpatched 6.17 driver.
I will send v2 after a test on a real 7.4 kernel.

v2 will also have a new first patch. The Sashiko review found that a
clock which is too slow for the rate can give a divisor of zero in
s3c24xx_serial_getclk(). Please do not apply v1.

This reply was prepared with the help of an AI assistant (Claude).

Best regards,
Mohammed
