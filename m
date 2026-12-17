Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514659;
	b=Nf/TatSqdAU14mUHdwZPcKnGhrKKuA+78v6h11KrNUTB2ZYiLKxUJkrHaebr9qbv5dDU
	 /oaTafy04R1fwYyDevJWkevhPYSydoB5QtHfI7uDWaWaemz8GroskbfIEO4EAUql9uSbR
	 FmUkj0mgx7HOi8NZDPgH0X2ouIISpuAKqsCbprumyyZbE1xbJAOUbsYFJrY4HNAZgfqG9
	 BzU0cf9fFPyic+GdR9UixuoC0SLJWkq8TyF1iv+Yidk3eKMwUMwEGkfvfF05up1O4isVG
	 JhaJ+4eU6tPlNlF78UHZ4s2mXVDa1TekRfOJam0sOPIGBVgZhK9ow86DS+mqPAHnOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
	b=LZrcSnjxtNzqezA2DEYVPmOMTiJEDA2aIJcfejWpBEFw77hqYQQ1dLF0gty9cK7D8TLw
	 Fh024iYQf71J5hhAGGl05mUFM5mkO+vVTJXQyvbxhwOqXg9Ye6CZ+HL3P97ujcfKNneX0
	 M5qMRdcnaKPztXPsGVc1A8ZKjkLpvx/VBze5cF55jyyoOGXezjzTHEqOO8lnm+QT5S4tB
	 W/uFqY8rX9hHPRW4JiJxmXpFyDr0GJiMBRfKmFjubVNeuIT67oZWX9GXZijO3oimw5Qpz
	 vju9SMs5P/jDDdRx2h0umNF92/5o0ldvBWh3QZVh1uU3GDAQg4DBdGX3UL1HpeOlA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hkvDilk4;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F71606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F71606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hkvDilk4
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3180B3F93B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797514656;
	bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=hkvDilk4teczyLU8+nDpMbM68k5CvZIsjtPPTfgH9TzF1Q6SJbedfaeYFQvRmSuDh
	 PcztmwrH50zAGOW4EGGIlLwj5KTgQc4NU5ZYe33mhj7YLTSpjXSqVXpf4x2uopsevI
	 H8a95Pm9n69c/WUMYghJM3T56Nea5wibu38hwQPTMmz+wlLKmCJicRMLIq/R7z7FZU
	 +JD+5vFq4/fPCFeycaPgNgbTEaob03R9YMsd5jSoaVAqNsQK6W7rt+gtMreMKEz+u/
	 ImGszvtzwO9YQuEIYRE8EDKYDf6u3UGQraef+Fbwa/0A4aNlfPLJbZZPDu7f8q9NQv
	 msri7M+WKHEp61hro24rIGZT2dKkxp/wthIgIakJQaZTaHnaG/UmhJw8jqf+cgtc9v
	 eFvQmS2xkxqkiBerJAYqlWjRr5Lkyr6gJjMf/esYtuyPwGSh3DGD5fLpIovj0etGjV
	 +a9PUE1w3dN9dU/hQ8z1Ts5QxtPnN5QjPCj71sxrMVwgUev8Inp4qYSH20LParjB8V
	 hIjU9i3qROHAgLYhrFIDTT7tfF7tslIvFxvnFuS7EEqTEIkIl5OXb16fGefXy6PSl6
	 haxEUYYLO3T9q4FClu//OGat3QKPunhXlfCVWSUn56pTxkJLVVh6UHGWzmvjN2aN7P
	 TnVwx+ShwU8BvD9z2o12Mjig=
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5274178075so76804366b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514656; x=1798119456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
        b=nA1KRUiWZsLL5aOK3H6dIClClakS5Dc79tny8mOM36jyPl/hrmCajRICcf1lFitzCO
         hOzzXoniX/xu+35oLzH7UcxrlaFO32v7Oh2NTWq0ZxuZyZQimxbsysT7ym9wFXksnfID
         wFR2qzVhZYeO4N8Tmd8u+BOh4Jna990xHohW5V9iGia/VRV7tEMoBHkLioqL7vQTt8W2
         eUlKVrJkvGrprvsD3iZNFfvVxJM1v/IeZDC1LJZU4Vbixv5Jtrlxv28wftajHKv6z+xj
         VH9SIGz/frZge6vOswJaKta9De4iSqVSPFunpvRzimKlds4zs1ENr3HokbYOqzIDivkg
         PTIw==
X-Forwarded-Encrypted: i=1; AL+hErFPS2PtwtjVOvODVF1kqI1mmgSzHamwSwwyFcPzYEwBFihGoeQbakuBrP3mvOh/fiim/NN511THX5iqvZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmRsyz5xsJW7ijqa4qyPJEj3ovdGbbado23SLMfzMf7QCV5pRr
	zMnKthW5CiOnfHHVmApecQDlTQVbNZG1nCiJ32K+wI6UOR22d/xBwtG3mwclUrl7cC0fBBgtM3Z
	JJhXer83Yy76oh6Z8CSDmcQgAH8ipqVl9yFXnG41kR1BxLwcwp82iesxerWp72uWJGgrJsh9P5b
	JcUX7aBg==
X-Gm-Gg: AZFdTZcvJ2lQfy9DGqrj1guD2XuuNob2tZ/FTSFvxKzGYPVRPLSfzn4FVuJVDOFJOqd
	50/p2LdNv172Wg9pfkUly/QS1fALiuF8F5o/BkyrW3bDVZfAZ1iJYHL+x612+d//9ceg7qVAAqF
	W1OuBpHKAFmeDvIuCEd3poKq1OTKYwOQJ0UB1PSiWu8lDd//T+8QaRo56SFCWqiaiPceCk7nDru
	TOtTnd5Spqp/zYpDeV+rtjksaYaC9hU3WE/6xSHXsO0q32idcKHBWXxR/aCw+RxBb8Fpo3o5yP3
	XsgwZfhygYezH5gywxcvvXGj0Lq1YBLJ/YRvIo0tWbsGPdjuYCmoEgqK9+muf5zZ8i9rPWT4zkI
	UrpPoI/zqlVuCr0IaRHWDo0Xw9xEd3n8qorH4Hrcc7BUTHfvP5q4cZgOiSUhXmuV+Ez30htzTR7
	okTF+GFW6wYljNWqv2vDxVaivR6HiD9SiZzARFMCa/Lnt/aOWq1oa2sSXU4VlyvHWuCU4q+UTNm
	4Pnb5YeQc45
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134223466b.45.1797514655731;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134221666b.45.1797514655285;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm173064766b.67.2026.12.17.05.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:37:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 14:37:30 +0100
Message-ID: <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121713091867da8df0@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local>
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

On Thu, Dec 17, 2026 at 02:09:18PM +0100, Alexandre Belloni wrote:
> And so the question becomes: why aren't you setting the proper
> calibration from userspace instead of encoding policy in the kernel?
> You are going to have to set the time anyway.

The driver already does this at probe: if the register reads 0, it
writes the value from the rtc clock or the calibration property. Before
07dcc6f9c762 it always wrote it. My patch doesn't add anything new, it
just fixes the check, because on this board the register isn't 0 after
a power loss.

Setting the time doesn't fix the calibration. set_time doesn't write
it, and nothing in userspace I know of (timesyncd, chrony, hwclock)
touches the offset. So the RTC keeps running at half speed even after
the time is set, and loses about 30 s per minute until the next sync.

To fix it from userspace, every distro would need a board-specific
script that checks the offset and writes 0 if it looks wrong. That's
the same check, just in a worse place.

I picked 1% because a real calibration only changes the value by a few
ticks, while the garbage we see is about twice the normal value. But
I'm open to a different limit if you have one in mind.

Thanks,
Krystian
