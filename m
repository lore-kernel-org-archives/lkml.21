Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=zZ4zua15lnp7wGkGJUQ8s8hjHGy2fm2uvhx0Nc6VYnyO8F14UBQopFf5jXERKbLR1moZ
	 hvBwTjsyqlx9OUnJez48yl/emW79UlxecX1je25GZSiNdAtLLlEIYAEJjFZYuDfjD4W2I
	 ESCa3loa+7e9SukkggJNEt4fzCxwm17sLpFHT6L1WMuJNZX5Vt+Mh5BVS9S0GIZG9EUV3
	 YOpCrFMy+6PBbHjgPm53h7RmmO/vZdvK0V666d+yG+St5UDMx+PXev1lg5/ve80SSi3oX
	 cMquITKAbc+Wo0qd35pDmWKrsAiddRAOkYTGq9YY/akqMH2TzJNXG7mDp1ar/R51CHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
	b=RDXi2XKq7iCku63nqPY8d9hP1EUfZSfWl9MGBvL65ZxksxDBNeopj4l5fwHSAOGGSLQN
	 Wp0Eo+zsWowWszoeJdx8KcDVyehzY3SpKEDKWnNs6z7dY4SM9L6RxHVtYQ8ABd4a5E/Ow
	 /5f+M58Kvh0+mHD2BbRx8x93vk1qcBxMq7LtNtBwd4gWbVnInFjemo7tGZ/NQ205qL9rd
	 iJkrPkndPbzgHUM5v+csnsS3J6gLRE1BSQaFxicYoMQBFQooj2C0zH4XIn9V9GzIpg1SB
	 q0dw0CqKlpJSuvup8dQz5oPQQelyV9qTMqCT56FeU8kqPNQBHyWSfLXSF7yDEpFxAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EE0606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EE0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106497345e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114379; x=1796719179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=hOr181q44NTknAfZGb/jOxQxIqj4tmvE8j2P+bRlrGMs13tRA0/5Ge65q+7hmsGwAf
         CQhxHBxyEc3SL1hMKXEL5wAwj2lfMs/CXrDrwf1sQgYaeg0Vuz4wNTAiK3DYhlWFtBCa
         EPUUYPnN9C28Rk51rChhqvGKlhId5pF71hZSXf59Nwe8B5lIJGBd5ZJae1deDWxWOoAV
         EyxXPQxT7nSBFuvPUrH4gXYvZTUtSRhmogE/iX+0I6fydc5XXKRnpyPYwL9o3LaIBDMc
         SSn19//WUD7ZJPfOHdDJX7bG1FgjBigHUtrgB/d8Agm5tJrn4w1ymhm2XKYaKzPt4kLO
         NoeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114379; x=1796719179;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=ekEPkf0UhMyVysuiFaMD5AZlGr/kZVmvQBzy/buVsnItTv/q1B10eUeFp6AREkmqk7
         cxpAe4pTxZ+j6YUDkm1vab/l1B/4O5yylonlHezi69+S/QY82C01jdqocfHLmEOGau0O
         Eie/8vMrjCKwOfO6+NPlD+7axbvLfdx71ubWI3ybWehxaaUaHy/6bKzPg0WKFOuMbqQ8
         FFgp7jLqKJy+BrtbbWDbvoX6Sr917V5Ofh8hQM3cwOiN1zx5bVo8N73BqgXpw0O1T+wj
         ImZI9jICAKBIeuYp4OTNxeY9ft76UmrK5ORaOCIGd07NXpyUL43qQWS645aa1HUwklIO
         LJvA==
X-Forwarded-Encrypted: i=1; AL+hErHYDLUXXjWXKwjf1zB3rJ3lbPgajpzNkXSqmZ9Ow7nT7eFCTYDOB+kwK6y9brv0MBYcrJnRiOAEbLdYinM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gv+0xnuri1kSTzwsP4NMnz5PJqFrm0C2+1tjnZuDBh2I4AEd1
	sK/HmT+8W5O+3p/V7tRrD1REwlRYlJJqu+Q+CoXDYqFVt1J0YHlyPLZZXgyNn+vDj1k=
X-Gm-Gg: AZFdTZcjXV0+TrCJdG8cuRTRWtguAIXjpslvt7nUsxRuqoOPhInxfMeSt+Wei+BepO4
	La33XCQkvtQMG2grmBY6Y+ddyHWV7RVtpSxBTHuFTdtqBnLWmy0J08GbF+nY01vnA4o3UzlkZVF
	ql/Psf3HwTb2hj2E2vtfkc2g/eemJxhcm84hkEtzMfNXWJs9VzrQzIFQcOwJ3EZfwZsIwT1/rlO
	ypgFMRQa0a7Hju+RbJ4Q597shpME0hTrcz47S29MC+f8flW7akheCtIuzOw4bqcgYWjpHoL5J+O
	kwZdBRszbrpqHHtHjJT7jAKGDyYsRbcZ/GOklLUjPpOPggIanbg8TqdOC4qbNXEASc5ltxEAm3+
	JwmQqs4gb7ncTlKlf2c11wJTT0L0i7iohV0kvKL572mX1GDuZxQb5Pa8VDNlP55k6dMKc8CzFvj
	3gyC2W43RRAjvlz0ngNvKnywNT+5cJSmNh6jtsFcOZs8kl5zM2G94tni8h1P5JQDXvk8LVDBAnm
	7uocTV6wzqckgKK/YOy7K8TJzQVVkxqdxymLY8jqqOk2q2bbCVoKadtP6sElenqv1WSduCvtq3T
	VnsVa6q20AMR/l4oirwqCFTcU40LnPVH9rDBKFA3RccYf+keBcprN6LC/1oHujEa9CUnm0Fb+Ym
	jqrHI5mxBVG80G5Ob1eYI/7Gmo64okiquG0b0ds6ttSMYEhefCyL3MELXtzzZC/0iT9JCQtX/+x
	m8yM/YX5O4ej+I7O7t3ph+G3csIxiH++pAjS2VMHqP9B1MbonjTIBQ4WzuvHlRyPxaOqA=
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr689370745e9.16.1796114378751;
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960109315e9.1.2026.12.01.00.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 01 Dec 2026 09:39:00 +0100
Message-ID: <20261201083900.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261119-cyclic-shoplift-fde1709c7180@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Nov 19, 2026 at 06:01:25PM +0000, Conor Dooley wrote:
> Is this not missing several clocks and supplies?
> Datasheet I found online had multiple of both.

Hi Conor,

On the Orange Pi Zero I tested on, power and reset are already on the
parent mmc1 node (vmmc-supply and mmc-pwrseq-simple in
sun8i-h2-plus-orangepi-zero.dts) so the card can enumerate over SDIO,
the 24 MHz reference is an onboard crystal, and LPCLK uses the internal
RC oscillator.

I wasn't sure how SDIO bindings usually handle this — is it enough to
mention the parent MMC/pwrseq setup in the description (like
silabs,wfx.yaml does), or should the chip's supplies and clocks still be
described as optional properties on the child node?

Thanks,
Arthur
