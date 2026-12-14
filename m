Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240672;
	b=vKoSkuCENoEHEjTAbiilVAHhB1+Ap0gWtcMN2el2NEhcc1/x1Iomg65d+IP3oXACt0LA
	 QgGMcz+Fq3SnvwKI/OTamgtwlNJOVdMUfy4I0XW4h5f4tmvC9csVhZDiIYIQ/uUY5TTlt
	 Bh5JkY6QpdEarmhRUeuo7hfilquskcuk42is1pZU2GQmwDnsUmb24bndD8bIUV91T2Y0g
	 DuZocKIYC7gUBmqW8i87Nb2Uk77ynn9rp0t0Hf3sCxNjVl5qINv88xUnpMHBEMCaBN+Wc
	 LlwOccZJD5uO8lA3U+I588ptK24Zynb0LfG8gCAY53bG3ghKB+fQKPb0NfUD36vZFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240672;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XxL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=;
	b=CD8yVc0/wfeiAdFs+HDA3CM1w1kZ/rKKbzho4iqfEO6PSvTEcKf+1CmGa0zPQQGyVhdO
	 9S6To132PIGYJF8wGu20AAWpEyOANpe8AzzDDYyVYOe1DpFvOWuSbLcWcqIDXdB+0wJgV
	 CH1mhvfWw4cxn/2cOz3ctGOF9+KDYnVKvjTZXbKk4VNgNa4AHScv96Xa7OrjIMDt/jAvb
	 U9Kt331N07x2IWYF/4QGA7UyvkSf8jU2NhmLapbwNQTG+4TUe6juoj+kxrt9xLRut9Id8
	 4Q5HKq1XNj3VGpUNwOs6TLWgJ0i5pHC8SYzvGcFMmlREjuVlk/0eG7as1y1vLBZT9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=iIIWzbbW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeGL1wEH;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF80B606A6A7
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF80B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=iIIWzbbW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeGL1wEH
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 755A27A0096
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 14 Dec 2026 04:31:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797240671; x=
	1797327071; bh=XxL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=; b=i
	IIWzbbW4eEzmoMILnpHXRKMMA1J3NdN04QW81mDRq0tsxfBTI2aWKDONsSP/B7e3
	ys4BHzTaSbvsOmqtg6BSgYyEE0Vpmt/+n0KZSUnlekbCsirSVUW13yI3XvEzPUED
	z1AwmxYmuf5uT8U2Nh2B+WXiLrbcfqFEQXQ5QWkdBMQPi40gr6ZhnbQmlLDb6dlP
	ojXfemLJ1hqdUnYgV6Wps39dq09rUzqIXEzyC71xdMdbG4KbH3IyP3A9rt5x+V6/
	ltd6ihjYhMhAxiYiYwnLCez50CbF16RhcYPVvwU+tk2wbu4WCEdoVz/0mJkhh4/+
	bvqjA+F45AHQljvASR5KA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797240671; x=1797327071; bh=X
	xL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=; b=zeGL1wEH0hC75s9+1
	fh3sbgo2y0+3Ps7AnYqnKVark+/y8kYEB5SsutqSIjDAha79gvK3flf5MurHod90
	/72W9R/2Z1UxKFJEi8w7U/nhy/RtO0FxqPbHomZGfFRtcnHiPnb84wriSRnUarK4
	i/suLdmEdT0xoR8PJBCUHPOLxwAlmjb3wgFzpv2xH9sFtpJO6ZOZY7x+I35Xcyms
	FBuU1jjexGgC2xC27xCPMUt/8t8XrBXe5lhT1XOaEsMEr7IYFIR0RgNt62rdwKQw
	fdAtXGSWu+BtOJ1oPa6yVXdl1XKb60Bz1KuZB6iGItcPvdeD9ZLnbU4xGqiqEnmk
	08hqg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797240671; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PwEyRRpnsSA3Q7aMaClCRFCqyursMY6+7Kn1UplbqoMa5fS
	fjReJK4kdxlVwdShDD3i8Tvn+njyBZHbk9akjisdL3BKEziqckdxpP3G9TSbHjIn
	fTXTbBBmSMNKs9MFw9bkkl8lTOPcXaweLxRZ9cYcIWtnYKBiZa6SWgqQwpcU9ndF
	Om9+oziLnqulgKEWeNo6sFxiSXsxgZyeUZOjzPkXnCcB9XfPC+iLV2QdVx15FkUb
	n42exi184xxkOGDY/HqCSP/GfQac5A84rCuRNn1BtJGYDPYz1WabD8TUScZZKXUs
	Nc8WcFlEXh87/0vUShQIiCkFYXsIOBuObXFJFyQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OLaZ6RKbeOOfk0zFrKynBBkfMeftd8VObRWjbMILCr0=:fYsuNMtpt214KusMKcPp+q3p9yGKqPFoFbpa7yX//s8=;
X-ME-Sender: <xms:X7cfa7sWn76ksXi2Ozqwn0ZlF5yuYYYaGPGdt7vZdJB-PW5VWE9U4A>
    <xme:X7cfa8kwHkET5MiSOSNBM4v_XxKllJBLFzbZVZuOMi30vlLFXFTbrA9O6lAC3PAnw
    8Yi5H4_dloCiIYOi2DKzlqg-aY90kWkhMi_jXpo_bovTzkYUyiSeK9hww>
X-ME-Received: <xmr:X7cfa2tlzo69edOmWOp-ObVX3PDoGt96fJ6deZ7pLRzufYl2MqHHZSfDYUC_VtVQfIcPO1CKjwyj3y2qHWfsJa7498urmEoC4zEspyjwGNXm>
X-ME-Proxy-Cause: dmFkZTEgFf+ZHTesKfCfz7AS0/l5eoJube06PMUFWfD3zwtoVv+z32hgMrMHpnCfTtcI/b
    nchgJUQSOuh0cAhvOJzAshqbgvbaF3oErKqZc09nivWdG4TSb6DJ7VNOEZI7DjJnxn8Rv4
    ZLpT54Z3DPTg3oZSwCKMgX9zp+UYkMMV0CZDUdW0BbdUjxaRdCgMK5YUxgIijN1dVOzptF
    RXkTsiTe36LatdZ+9Ibgmu2F0z2Vxwc60+qOp8QdHlxLubREb02Ht8UNtJIp9kQarFt3eQ
    saK6OZCLaSR0XjfHLCDjYL8B06a3JHFy21W1LGWrHBuaReUML5zjKtp/oMsZjubo/TFtlk
    fyp6LM2WKiCihEoHI8Rj2UUqYa1kcVnNzF0s+OMUD9Fdd2spQ0wlCOri5O+8HyxGLFR2uY
    Q9Kv6HnECjqnatwO+L7iR3odfSAR465Yi32mqTFwLy7BcW9gPGVyZjyu8gdghce8GSKEcA
    1aSK9Uw5VV+e+rgWTp0h5nZ90pksG6NL8sC79l5Q8TTVg3LpevpttvQWKae/LSMAiuIco5
    cRwZtRpdJD6jam5mum89w2sFb+XDnbaXfq86kz1xzspWDM/wgvVfy2DPvdd5sVIOH/Ly27
    DJHmFqq1vOVFLDtjkZCKvOwB2TAdv6rJXQWojObCEBK0xVb4slJI/lQB6kFQ
X-ME-Proxy: <xmx:X7cfaycR0ugxlDHykeKu_3tXoyKMF23uJUvdy9kNfYRaCEdcC5_b_g>
    <xmx:X7cfa2xluOzOxyCQrynMe3rXJRiGOrCqhJBD__SK6sLafNELLo4ceg>
    <xmx:X7cfawFFUnYTfxecJvIQc3uTbT7VN-tK1wF1eRIWZwRq2HbSf8Ee_w>
    <xmx:X7cfayx9M3MRxVcfVfwAaJyqi1CxsYHGYyyCdNMacX7C70eQYMwDkw>
    <xmx:X7cfa3BL4DlEGgOm0VzJZbAtChhpSM2VrtkmApII4mDYOohFHaFIdl2g>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:31:09 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH 3/3] firewire: sbp2: update linux1394 mailing list address
Date: Mon, 14 Dec 2026 18:31:00 +0900
Message-ID: <20261214093100.13389-4-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
References: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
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

The firewire subsystem mailing list has moved to lists.linux.dev. Update
the mailing list address in the firewire-sbp2 driver's notice message to
reflect this change.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/sbp2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892..47dc3d8da8ce 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -1090,7 +1090,7 @@ static void sbp2_init_workarounds(struct sbp2_target *tgt, u32 model,
 
 	if (w)
 		dev_notice(tgt_dev(tgt),
-			   "Please notify linux1394-devel@lists.sf.net "
+			   "Please notify linux1394@lists.linux.dev "
 			   "if you need the workarounds parameter\n");
 
 	if (w & SBP2_WORKAROUND_OVERRIDE)
-- 
2.55.0

