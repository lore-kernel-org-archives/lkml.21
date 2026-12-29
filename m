Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582502;
	b=WDb0/Bu8KlrPrvbF3DVrKtfcxu5dpWZ4PgWZXBg1uTZ7u3Bq5T3SysEg8vWmvv8Wj+tt
	 NM9LWV6RE1IA6gCOD7xBqWrwgyx7BDg/bQWV27vN5/rZrD0Tsd/DP68d7XRuUU1el+rW/
	 3ZMLOJivUXpEcU2XCnWDQQRK2S916kZ5uWc0uL+1piMq5njPvvamxcALTll/E64aLeds6
	 bP0EqHGDkkFaB+cmlzD+o1m4quglesgLSRSO7EGU/9Q7eqkxifyze45Grrvz18iA4jokm
	 4VUu8p3cQRNbLm4PESqCgN+T0bgOJqI4v+WDGyCsKEPI1sK2aVBc0Nuoav0eNoAwXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
	b=A6ikDRKkor4kahHSHOe9DdERA4wXXRyUlLzS784GAnIet1r3w+cKsuw0FdSvVI6jsCKC
	 osm9Xm5BY8UUBnukLFB2rxclevl+huu/UEKvz0sxXt+ZTA099Id4OEb0V2Dm4+tZkowa3
	 rlGk4Eb3O9ZaCnmK0i3YYPFTBgGm2gIcFw5/SziOPZyenpIsgDt5Rt/GHY4tRi/G+XsbS
	 GXnHcGRppgUNVaroQLCIjriXlot2X+zNdTLqSoiQ2htTKA6KYQvjZvHoa6IOipD1IJoYZ
	 /3ycmpar4jaqi0IGUdvrp2h57st9gR5yLeriP4CkcxgpOBZ7+vspzkFhkyM2P5gbmWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF7C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12482476eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582502; x=1799187302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=RfcVuMza+B9/9AEa7owyC1suxDpaKd19YCpgf6NsPUvqmC9zS2Q6FyfM+GcFqxq0T1
         vlOlukFsohyPkY1WtQjV2gXeGqAyc3il+lA6f098pCVO3ohIZZdIH/FmqwYFi0d/TBin
         ZwmMbynhjG5ex/21VihM9HjMyATUHfLWCThffzcRJmQs5YSW+eel2HqCCNqfcmZDNIiv
         olmGPCFIl/R6BcuXulifpzZOn5+0dw2wfyhALfz/Mvo5U/XNAK/hypY9Z2GZwARIFuI+
         dm9x048HbKroypdYQP7+gw9SkWsEFQaiv6t7C9ZZ+cX+O2qPscBJSzxVu1DgJUUyeO4V
         J0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582502; x=1799187302;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=mkTcgIA2YRqIwn2wfjMc1zkv2SqynKXLLnyMebibY/DPEkd8/n77fYH53ysPn39F0T
         3GPP+5AkOBByZJBSVvUGTaR3WllkhKvaT3v0KWBaNltwnFU3Z9GhyTzMeVub5q4i4/vu
         hztMMuLXPo7uxw8xeBOtQZAEqrbKnSgofT2VrnmJDPCmAzLzpGe9/6faq+v+yg7sSOt2
         tRO8RdpkKt+kfu2FYZ1Bv7WHd3JOkf45CwzW6gnnvHzfKLTHS9HI7E4M+vgCaqiGgR2r
         3KafvFfow5n7mRvC96kHq4QQbB3iAfTjN+grBpDdPwNovVxUJRBQ9wUKqJZ6sqK32a0M
         V0AA==
X-Forwarded-Encrypted: i=1; AL+hErEP5x9G5fGec8G/DdY0P0tQvcOyIn++csyzGfefSPW5RKwFF1Oi55soHu+DvrvVTULjggXIbHgAZAnmaSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfIRlLqYyW8m7SRAHs5p4fl0poqE7oVT0BFOZpBUrbBE3wbH7n
	gBqNnyu3S9/BHyO49x9IOcp0waHLsP3a9wbqnByA4sbXScdoO7EvUAzWxWyEtbonQoI=
X-Gm-Gg: AZFdTZdNn93Zf2U7Jcwv2w2a2LYeWSo3pgS/PB5O20hEho4FG0GwUMFmxFZ/ns0e62+
	dEfEoU5JG5hQgsucdW2UfjMDFIZkPw33NHf298vHh9K6srCbvN6hD3AKfFv3eUd8KDTYzdh/NJN
	k5513hbnDbAMva8CS33fHjiNU47uJXUYHLCAfcspUEyuZTSV9Pi0i02ITeos4HOzUfAyfb+23xy
	8G8G0WExOkS5FVH6Ibx+OKvgQt0ErkpNfgjdgSMb2zC8ZZvPW9d8xppKIPFbjsU03SHAXGLmAh+
	lko5elTUJ/VOAmTKuAzyvmGDsPQU9hcp0H1FpyI0HZxJFd/ejWigrszQdGSY/ntOPJECU5sI0wF
	PqrDktshMeNM3iD7f4TMtSZW2sqn/8bt10WTs68mrWYha527ndvvA2sjzfYqCKmBrC5+r1tkh8N
	/zsssKOHE41xcKAP4CeF0xO6O9Cb4vs8K7mNmRRX6kNZ40viuQqMZZ7DPx+6+ckcnAhki0C6y/w
	kyFLKSsDISOAK3N2SlayfTot9Ox5JAqCRGZmBDibwc2opLMOcQBX5ydsVqlV93EKSOrM33fiorU
	/Y4XBlQJFrHk/eYeRWiHLfnTT6B7xuZlZVhvERxOtoxIumWjr+ms4LUGs5hu1Wuth3OSfRvVkur
	psiUL2YV/tAwEc+PdLWYlL5CWUq1ohEzzPCdcWo/EllDfMvyZ+U8UfNU0LfZCrdt5m0o1+o73
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr39169592eec.2.1798582501674;
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45547849eec.26.2026.12.29.14.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai@fygo.io>, Weiming Shi <bestswngs@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 co+810e8f3d667f9bed@bugs.sh
In-Reply-To: <20261229173423.997527-2-bestswngs@gmail.com>
References: <20261229173423.997527-2-bestswngs@gmail.com>
Subject: Re: [PATCH] block, bfq: unlink bfqq from old group position tree
 on move
Message-Id: <179858250051.86026.1446097035403929532.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:15:00 -0700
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

On Tue, 29 Dec 2026 09:34:24 -0800, Weiming Shi wrote:
> bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
> which is skipped when bfqd->nonrot_with_queueing is true. Because
> bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
> runtime, a queue inserted into old_parent->rq_pos_tree before the flip
> keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
> frees old_parent, and bfq_remove_request() later calls rb_erase() on it:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: unlink bfqq from old group position tree on move
      commit: fc44bb70e4e451383dff101a067f0f99eb10b4b5

Best regards,
-- 
Jens Axboe



