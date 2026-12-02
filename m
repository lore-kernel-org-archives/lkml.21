Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229828;
	b=CG/0wzsru2OXw3jV0ZYlzQUb6zX/q0Zk3xZY11rdfzpIfVGB5sNxIaeihTeISUPNECsj
	 CnD/X1tLV7rjJO/9Z4HvTfs/8IKILueXO3dolHp/8I4kmLMW1y3YhuS+k7dixsnOM9uXk
	 OPFiGtyLGTxQVFWh4uHKaOccjdSKXHlEcYgnForhRsMvqnJxYxHh3ib44XIxYVfCqhsNy
	 mlWglHtF7erg7xgyDLqqxyO5vDVzPLa38scXSaOF9fc88l3H9oGKbOU0dkCTRXwM20S/Y
	 M6N79he6gEq3lWx5502c8jp/AWaxM3K24db5Y6zDbyorj2tI467lfb86QHWK6YMlECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
	b=3tVGo3PgnHdjrvgIzv+zocMfGR7P999rL9lSXsbKYMgVPKJJz5v6W011jxXWsxwqKTHF
	 3vlGnQXUFHwcwnWLzd75TGAeK2Gmndy60UC5SP4srvLxpH+Poz9FiWcxI6muWI1pOxhvL
	 nL/uchB0BuooEsa9CfREAhQgw0GKCXuvfYrPHEH1s7e0CTgWL4PYmEagwiIpkDhN/ZU+e
	 pZN02YSdmJSCMPBj3Qyo7uDSfpqxRubyYd+Igu9PZKIx4OvWRcgiVg+dT4wAESqIB2HD+
	 FUlce8Dj5cqbxur7+bqOnlSOHpQpsfTNg8WYSNngosZiw7IO49bjV7Zf/f1IIeGJ04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA391606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NscaM9Vy
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so874015a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229827; x=1796834627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=NscaM9VyhoJnTVCfkbddtN6WwBLGLs2EEMpsM6N8keExrnHinXMUwZXrW6hRJi5Du5
         4Gf+1mDDOnlqamPJH2hwxucMPziqVsuHAi2tSQlIAehMd2OxlViCqZPgUyNrp3U7Xi6C
         5+7n7D/8s/Bc4iyP7VXLlWtgHHdUQqJF9Z9cy8wniYnB4bm2GY7+KXwysELDyNZUH3N0
         MPy6AGhUbTnP4xVBycfTuwOn94o4lIp5fhTQZYtsiwpki+zUD4y1wRZE3S82Mpk6rZZe
         LdZrqTnbJSDJG21pj8rMB5VZSqymWhssgzSRpwiB1iUOGgAtyvX313mq4pdEnxaSei3q
         9iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229827; x=1796834627;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPim/UUNN5eTDuHfR2x7eGmpmRIAoYakMxA1O6te/G0=;
        b=KdOjeozEeXYyYEA3TcoLxY7+FtRDDMu0UNbAU5IwM/MBHCcj6+rIIFv8UWVo2DpF7t
         oh94KI2Zg6YSpKor2b6wMcsn+IXuvEWXHxRO/Y6unL+hLqHnprggMfjDCix2eznSpHQp
         npQpgDesB+uJ5WY3ourrNfMVzdOKJRnq63Ez37Ba/JwfAZ+fM+76PZhLRGhXUYxF+asO
         THdKgckKfoPsp60J4+a4XC3R7n+DoykQc/s2ZedyUEgOKq+u/tN7fXQRnbt18McSifzF
         KKFI2z2eoNNpZmSsIkUJ6p4jCH2z0H/oXcFQu+ZZrekKQGIWhBacOBJ83yT/b0TkxHIb
         nB5Q==
X-Forwarded-Encrypted: i=1; AL+hErHzo+jPOpa93Uk3clh4L+5i1VssDnzWVBVxoRa40zLV+PcyxshK4aMirl1p//tmMT9/xO6rcyobUr3EX/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BN9iqdievUQD5NQveHgctMXbccDw4ksubISPnZVdB+EoBa+AO
	0aAfC++8xmm/QPKZJXBPYt2HOskj6Pxu8nomm1QHy6JLWzLbLpxqxpO6K+ifRA==
X-Gm-Gg: AZFdTZfM4NBKpLR25B2XF+w5SporZD5/ZRsAYGjJTGEfAfHV73GZXmp8ovNmAy9zPtq
	VXlCCidZ0k0eMiXCIPRaka5J55zhMkpo8WlK47jAhX14KvRRI/PIeRfbFKbXID3vuS8IbLw8HjK
	FOvQcaUQ/3BZ3thhKUhW4g3lom1faCrBF3/K6gN2EDgixN/ZG4m6T38/dGuAZOGnI+t2/VtOQAt
	NhnJiLLrXYEqyErozYPxHIoXHrgMAvySizZ2bfiaWFx4k1SQZOjI6Tq5cn5KlzIVkVPdvvqKoKG
	oOYgnatF97tHuOQ2mbpPHfCcXH4sWMHF8HzwE4efHk3c395xmdQzTxQI0BJ0lTvsQo6wL1f22C2
	9kVS62rsmodg9unkPHplkPBCQ3zRbDHT3b8fl9yOkE56lK08VPim5iRV8PgY+ZxndH0d+U+Wu4e
	7mz1mgcwxm5T8W6T8IVU3YYtfpEdukbAOQ7UnexXEDM2NgUAkxXWLH8vNIdEseb+hhpz2Td0Z6L
	Win1CCwcD56hAp1n/Koj2e9+Jk384wLGcOv1meOiTgu/cW7QIqwNMSMwNNKFSoWtRcg2GJvyAIu
	X83DAVPWj8yYo/srbZNx/Y1wok6o3hjqozOfuPMcaYp+jQQSPwZNj4+GSYvkXB1WquE3W1eBrOs
	q9ZGptz22tAfaaQ==
X-Received: by 2002:a17:90b:3f0e:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b41c905c98mr41922242a91.35.1796229826876;
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm66432919a91.12.2026.12.02.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:43:46 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 01:43:11 +0900
Message-Id: <20261202164311.745594-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202163100.GH3157946@ragnatech.se>
References: <20261202163100.GH3157946@ragnatech.se>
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

Hi Niklas,

On 2026-12-02 17:31:00 +0100, Niklas Söderlund wrote:
> ... This check while also setting the new overflow flag will return
> -ENOMEM ...
[...]
> ... Which will be propagated and returned here ...

I do not think it is propagated. The block handlers ignore the return
value of the write callback and return 0, e.g. rppx1_ccor_fill_params():

	write(priv, mod->base + CCOR_COEFF_REG(0), 0x1000);
	[...]
	return 0;

None of the write() calls in the rppx1_*.c handlers is checked, so
rppx1_params() returns 0 after the buffer is full. In the userspace
model, with only patch 1/2 applied, 700 header-only CCOR_POST blocks
give 2047 pairs written and rppx1_params() == 0.

> I don't like adding a flag for this, and it's not needed...

Understood. Would you prefer one of these instead?

 a) No flag, keep counting in the callback and check the count
    afterwards:

	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

    and in risp_io_params_buffer_prepare():

	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

 b) Make the rppx1 block handlers check and return the result of
    write(). That is the proper fix but touches about 170 call sites
    in rppx1.

 c) Drop patch 2/2 and leave it as is.

Thanks,
Hyeonjun
