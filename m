Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031674;
	b=R3sYJfqkqavqzDCp1OGZmhD+QBShnupaJP1VAfjJtW2AIKq76kD1P5Mo3vDXJH3TpM4Z
	 c27K2fB7f2WhYcHRUNrFiwOJnKl0mvC/b7oC4eNj/yM5pcKOoQGijrJ6mg6mAYfZzT9w3
	 Kwjo6N5+rVby3bwpdAh4aonrkVKkaBZOkFwdQoDqdnsbh72UkqBuSMQmPFumXQ/7sDS5n
	 vxpZUphjyKIPKdd3vaGZJSCBVl7w6ahEzsJhLNPavbET78G6TOfD+noi/gKAHVcao6kUB
	 wftib77kiaqhBGUs8moQ5p+pEkz1wfDBOKLYy+bM6/npzQYtX/c5nq79yEPbBoCUxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
	b=P7asPp9BQdtLnHARh61ZTebCx4t8recz3thtzPP/NXp1TWRFgG233tZbQnVj9U0JCF0U
	 rTwrTdzsiC4ltgOjNyI3jpQQDfFlQ+HakBVPbqFIE6rJNExSjAZB6q1WtXOctLPpqR8N7
	 iNbCjwG+tXPdjv48DIosSbhs/eBXXfk5vPrFNlSh1QjMVNWwIjSeucNv22dPe/OEEDVHQ
	 krDrpOg4SVD4aJMHMQJb6Vt/pYrbQ5baHUf109DN0wPmJCcZP5sLZIOx4eLvRWBdQ5lgg
	 /mBYshzk3yCTgBg/K6E20uh32SP2Ss9S6zVJqAtLXXVNP5wSgzQJvxcpYpoVwyzX4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F7E606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F7E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso126340615e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031672; x=1796636472; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=fy2EpKz79g36+VS4IbJhq3dx/6+xu1ieIbapiLaXpflPjNUwtV4u5OPZ26FPUiD1oP
         fJhX8KzARx86Wa5WLBNoJbiMCHbz7kmMLj6rVDBUmF0r/akJN2BYiuC0Ll2FLQBZvxeT
         M2KAo37RRrbvkzvN5mNGzJj9eEw6y91vZYPcrtWWpWRBn/HCn2bXbPas9Lgsoe1KQLeC
         XvQysLBilT1fS6ToN2MV8eNseacgNiWSWZsFh3jaXyHhj/HhELexFQ1cFhvUWAK/MyOw
         Ffp8gJkQpbfJl6m0YaJV10B+nLFqjhEx0D/rJ3HKeKKmJ1eRpP/UvQtUixuuvVozEW3A
         nj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031672; x=1796636472;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=pL05kcGJv6jPdSO22gY+heNAr4oVPcrz4cHxrtH7n8nHxeUIA4RX5i2lq9rk3wjNHs
         wJCzOr5fkpT1xK7g/oqLmfSnXjB7ZYR8v+nW+zcaGLuxDJ436L5EmAy2XgbCY7sh0ANl
         /cnNHsP9meHHyDXJ6cai7WRJpi3iWugqnOUueBSemtZMfSW0Yrvj653xcOMqV4fXRRNl
         L8xMX/E24byiXhnn259QTe+FrBoTV6zkHVneZ3XL/TNqdDRPGm20D29l7VCVZfJeYynr
         +z5fCx+jR7303YHO5oO9OxvcrvYhlbuSAoC25LY2z1OX/cd8SAn0Vg9XOaQ7ziKGWubd
         boqw==
X-Forwarded-Encrypted: i=1; AL+hErGhlF/HQuoGeKYki/pvcEZpBv/f+nijQzdg79h0YGro5AL4vahtuLWFp9ED/zKYB45ZPCP8DlBu8C+xWEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8aGtyR1F5/8yt7IogXNPCF61NjecyPouVuTz46sfhr2tP66iN
	tfc9A9rmnhveTN18+QFHoE3wxmfvCHBY2N2RZ+1iGcSN/ltDKUx8wiMKTk3N23inG7/3B2+5UL3
	JKbP5
X-Gm-Gg: AZFdTZeMWvSqcgTvFy8bi93v5wgs11qKmJvNF+PoPP8KHtG3/qxt6aKXrA5JPZIjgft
	TzBwgiV6C/Lg2kmSFSlTt+ZSQ56exhgLzqYkaVkFyM0uAbvX/pP1kvORzJF4o9Ugeg6/6PS+5IO
	9ZpubiKMaaOK3rfHwCKpJUokL35DtjT6DdgJ0j5aziVRFiZNjQBdvYKCZtBiV80C0OyoEBeW8HK
	P8HZmBHvstbeSmoMjNtNOsLryEhg6rw5zyNs6G9p07cYwOjzILFz9qtxD1SJtBzgMD0EICwDpqy
	pHklUKWH5rGq+j5vgWFXGCiK0Oe5Sw9IAtoTzRSsth8slM78aaLbHOCF+arC3TsbMb59rgI4zM7
	idr/LKrcabHRf0ppCadxJ5kqrOdSbfhPDNDFdPh/Fsj9Gk6Q3lMDoD1ddreRfjQne9p2odZE4NF
	2kgvDCjLpmoM3YYV8W+9vVazbftKbOFRRJOojRbqN66OAlSrGWm+rSTJwpVuPt9lWtu6JO5K8QX
	R0hsjuXVXsdFieeZzQxMaV+vgK3dXn4nTjreCBEz84+F04WQY+8FHugcwq8uynrWTFtfu2HIgN0
	9kIc43po81hG2aJZHE90BwKZQqAn8dNaonnNaevOjlDujaSpVwqPWaJm/rSof30DNHw+iw==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr655933335e9.26.1796031672373;
        Mon, 30 Nov 2026 01:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm901879105e9.2.2026.11.30.01.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:41:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
From: Jerome Brunet <jbrunet@baylibre.com>
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
Date: Mon, 30 Nov 2026 10:41:09 +0100
Message-Id: <179603166961.3729322.2241747840642770671.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=injpDI/lU9ynHzK7EHuePeQfIAx6kzKsFT91Ed6lGzM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm8LtteL7o759eDi9tvyXY3hUmvS110ZM5yl3s1bktP3
 T27dHP4ro5SFgYxLgZZMUWWGu5q8XeSWl9mTde5DTOHlQlkCAMXpwBMxHkVI0Mbr+f3mb9tBEQT
 P1TLbvjcKPmJiWtmpYjvK7YNX9qTL2Qz/FMME3XpffFl4rNq/k+fBd493t81zal4ctC1rB3xf7h
 u3GMBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> A gpio-enabled clock represents an input clock, which state is determined
> by a GPIO signal. It's similar to a gated-fixed-clock, but GPIO direction
> is inverted. Consumers can use the output clock to wait until the clock
> is ready and only then initialize / access dependent peripherals.
> 
> The usage example for such a driver is when peripherals depend on PLLs in
> a FPGA, which can't be directly accessed by the CPU, but need a GPIO pin
> to check whether clock is actually usable. E.g. some of the IPs might not
> have a proper split between registers and IP core, which means that if an
> external clock and/or PLL lock is missing and one tries to access the 
> registers, the response never comes, thus the CPU stalls.
> 
> Signed-off-by: Vyacheslav Yurkov <uvv.mail@gmail.com>
> Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> ---
> Changes in v12:
> - Use new devm_kzalloc_obj() API
> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>   the specified timeout or 10us.

What is the reason for this change ?

> - Remove range check from the driver
> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>

I had also asked to wait for the DT guys review before reposting

-- 
Jerome

