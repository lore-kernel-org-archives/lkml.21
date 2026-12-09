Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830043;
	b=G/FkOEq2ag/gCu4YEqKzvzY/NhXoEH8ymoj+afNdl+PBUryZX2eeE1qyWaxqav6HQOtk
	 SQ4PNjh1ryoHx4nj3asfQiKBmd1YIlRGkRArvk4z/ucw4ShdYachDL8rDmSq2KTNPDMRZ
	 WdZ3dT5qePB+Izk4XTEB02YKoaDULBHzzRpupu7hWNBKlWWwv3X5ut82OTx+wT+XjsmDH
	 DQCwepr00KmYxrl3S6yz17FoD23vVAZug5clacqugYm9nuwXEvJsLE3LWb071DpyrqWss
	 Ej/oeFpPYI2FJ+6qfLJWySRBjcJrY2p+pc5J1sexrEZAhEjtP/d461Jcg/Fup0UD0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
	b=x4ov2mWTjbbtw/YGz/MGLsh9fcqpcgfJZBxnJI/ZmwAG74WnYyXPQj3Tjz/yWdGdaygl
	 H03OyztTmevDVWYJKyLjx1znbsS/RVwnxv/kL9mVtkxVJi4avYag0p1aeN8PaVSVPhX3x
	 rjjGivfEQntV5wH0E2LjJ5UgIcTxdKiPg3K+ydutBMuUY8IZW2KLxwx+RBESiI/3B56Rg
	 z8GbLX5Nh2m4xV3viLgtj5LOdATOF5nuYYsx8HjaTb20HXbW6HjurUy4r6mu/azQIXNe+
	 9WKYi7W2Pig8d4FUGmwL5IidX64HjQVfciHNtWhXO/cl1CHWSmU+EpcwIdI987mMI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBFB606A692
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBFB606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1128181c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796830037; x=1797434837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=PKrO4CT4D+J+9guhp/et4kOL9JroglNn+dsAAY/MoY7TZGNGlqZD/BlB0qmMtNor5J
         btn37T1Gu3BYYmht1swiyDxSC8Op0KmnUr1tNSd/3P3DkUsrXsQqAbGmxwMYJxEMdRAN
         KiMQGk8LYxHtVJEQxEmtj7hXTSlQnLJFvWiVTKQIToYebcbxU4UFxME8wtLZ+bwAV5fg
         lTQ88wphu5Yb85hP3137qdHg4bQG5jyscN8iAl4GGn/oY8/w90BdKr9AU7/W0X7Ysxoj
         dIprkM34p0coM1F+BF3lbHENsPsjkFRlyQsP0nHsNuoOnR9BwpNEZCwD7rmUvxSm38jj
         PSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830037; x=1797434837;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=H3Xcyat0DdPM4/NLGHpZwIil00WlEXBpmucR+SSm6X01Hild5TopKwxuzJtAI6a99s
         PTZ3dMnjAD8Y2Rmmwe8jwU8UFlgtW0eqCEcWvzCMw2dKruu8t3ZrCSaS0BfV/GqunL55
         LbBcm3uMhlLX82pROQ9XZTIBm+lGu5vbIGx/4UCH/usWwGDZ0VNORqpImmqR1x2abwCB
         lMa4Uk3pve4iiG+JxUe7n+vMh7yu2cd8Y0txbpfa3HSsEyCL1eM3xpPiRTeLILMNYZN1
         C0q2SVFk08/NXZkis0Lyd89T9AnJxoHLj1+L2kVPk0n8rJ1cgDSynwI/4VQ3vU5dTQ8Q
         +khw==
X-Forwarded-Encrypted: i=1; AL+hErF39t3pkq2Hm4cBP7D9CjR9ysldw384hv3yiHl4dfGpRQYOhEMVHgtQi92u/aGrWdIyKw5tOtug/K5F1lI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T/59M3e0XKekf0SVA+zewdaYJeCM7nqDyrFAAJ288M9ZdSG0p
	/nRysAbHG5FIdAZkXjZXfKePqZEOChwmCXxZ0INYNRMu9MOEg2lsxlHcKklMCsS7oi0=
X-Gm-Gg: AZFdTZfLjutcHgsBD/uUdC9bgYoyBB73gyFQlGoGrXIq84cftVO3JMn1pxubMXsY4ZO
	GS6C7sPiQi/jz5ywse6DhWKBxJ9piMiR67x1oG3eU6xu6EtCnvmh8nF3tCeIhXr6we0F0Bl21o1
	uZMyE4w5swmxLFyQWgRr9JbnsDt1f+oJstebUDfq+HbW+LgPt2U1cDfaKKKsrQ3uF0aggqNnDC4
	TwNhQUbg6ld3Z/EsI769sNkkTqy4RZz2PhyO6zXdLWvbZdVk/OW9rc7/mc4S+nyBp5p46HgSvmS
	B6j7Fh2qWgKnWnnJLd6ITRhvo/Gmv1VAsqG2slOxYPI1geuRCVT87u29DJBbJXteBr37c8wC6kj
	zILv54cKM/LmuSzYUnBcXk9VU1xS+KJmLLSBNW2btIfIgor2lI/GOrD7O3pGVCA94KN35AG3CW8
	lU0nIV7Q3fi53Z9o84bjIejjMnW9wKziN2SIw70rFnXeynJpYp4kKtU+sQa4tuGmY//ednVQOxa
	eutr1F/fEJMDOcawLfpozP8Q8qWsJAcLH7OUl/p2KbVyaVwerjW/6+2tQKX8Qu+JVdRpJguYkPX
	+ao/ps5CMB8Bz/ZsjYRVSmycjoYeXrecWK6XuXx+xbmwdnntTUFhF5+Fx/v9mM6GFhxZTFyem89
	FzzXyCUFDMHUGHjYV+pgMyGdqmDdtmRZtbpYBXLMZx8x0rW0N
X-Received: by 2002:a05:701a:ca01:b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b5fe88865cmr2651587c88.17.1796830036631;
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm8855956c88.6.2026.12.09.07.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
References: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
Subject: Re: [PATCH] io_uring/napi: use ktime_get() to avoid 32-bit
 overflow in busy polling
Message-Id: <179683003452.12440.11125551482098684014.b4-ty@b4>
Date: Wed, 09 Dec 2026 08:27:14 -0700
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
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 20:55:21 +0800, Jingyi Sun wrote:
> In io_uring/napi.c, net_to_ktime() converts the unsigned long value
> returned by busy_loop_current_time() back into a ktime_t via:
> 
>     return ns_to_ktime(t << 10);
> 
> On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
> truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
> (~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
> absolute 64-bit deadline:
> 
> [...]

Applied, thanks!

[1/1] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
      commit: b81ab8976999e0a3f5e6cedf533be42327c733c9

Best regards,
-- 
Jens Axboe



