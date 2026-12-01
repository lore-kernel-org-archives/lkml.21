Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098997;
	b=CY7zpdizkXglvESklUot2TztowgA3nipk95YUGpiRgA3o+russ1O3d3QSmVXVaxWaOaU
	 YdVHSBelbAP28ZgnCeHObcK69YzZKC6hiY7dD3EDiITlBmGacB1wF+9FgAuns6rFVAO6M
	 LjuKPeYrObNpkCSxWQO2BRhzI3B7KDb7/gCStR+23vmWp4BbCNPVc5OhFtz6Ov/Bh3i2K
	 DPfxZ1w6DONhpm/kSMnVKKXemjgMcPr+BFyktqIp96XPrNqacafU3kOfSELASHkbcK7xn
	 xy86jOOAXuqgzRIhucJTNQ3KqLLnuY3j2MqWMPZ68Z4nC00kRu5n19IlSRqlzPD2fnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qx761qz0F7o6biRohU4sSGYPm0vZxSUuRu2ZkHeisBQ=;
	b=0C/NscU5wZkZ/CFycN1G9HMUMm/Wci9gv1jSZMpLGTPr90UNCX5D3GRKPjMTDptAfVZu
	 YiNgW3BjkGZ1A+NsdvF2sHvIdDa3bbh2AusM3q0eCWaSFIMGpEiS2pKsxwPZL0g9O1QbZ
	 ZEcS+i0W7ZunaTo48lXfCsZ+AVyCTNcnU7Avuq+10nsr959eHb1ZPNLDOg6KP56e0xvwp
	 2QlruDC2PtYTN5pY1V6Qwy5WW2wk7KdunCWucFUNpfMAUi66BZ7P3IS9zAVohH1G9YXir
	 HTu501p0qc5eip2F30/kl20B3MQJlCx/6IOhfD82KuAx32oCeZ90EJs2mfBWk7znUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM7SdcIj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9FD606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9FD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM7SdcIj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so95613835e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098995; x=1796703795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qx761qz0F7o6biRohU4sSGYPm0vZxSUuRu2ZkHeisBQ=;
        b=aM7SdcIj8R3FhzHj3RZcxNyW0wGg4khKD45u3Mqx61Ms0dAiguPB5U4oSq+PV5IfSw
         dYLq2Gixd4pJ2HdfuXLIdbT9nsf7pTSs3y9MOEQ+SeRWQt/prFagkoonRt0fYp6JfDdf
         890xuRbpK3EPYTH+zsbQmab4IuWCzFZN9uEsBlUlr9zvKSXWNqngIOB7KPuDyA/i4rMi
         88/uPU/ZWknMUWw8Fws+9NVoRt/bQs6ANBiVTttFLfE8dSmMibuUmZg8ja2K7wQLobXg
         xPVEc2r7SeW096VDskq2RTDtmVynD0BYUd3NTIGZyhmY7WsdEN9JpxtdloTKPhJk9/ji
         zBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098995; x=1796703795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qx761qz0F7o6biRohU4sSGYPm0vZxSUuRu2ZkHeisBQ=;
        b=KxHN8WhaFqbxNda/T3qGEF+dSUztEsbwhGnhQsFND5h0TSk98ZNgSvP8S+sAtoBTpr
         wybtX2YPTzuH08HPe0VnbUeYmmpC8xZS7HxeYMnxi/RAarkUyCoJCeJS4KFNQC+S8lu0
         lXREllafzjrjnzbZvofUrXBbhhI9QkXmu0RCCNq/J+MHdXv9umM19fTOhgMRJZvQFfVI
         Bb4p0hzqEntJwElLX9I8DudqRU505HwQ6ubqvRJHZ6WOPyV2ULLABDXs0mSeGawozc5/
         5t4kF0NoHv+x9YjTvEaGMXPpPm8CANh8VipalhxIdgf4gxkcSIdiqa4ILG/HzVYWA2NT
         4tpQ==
X-Forwarded-Encrypted: i=1; AL+hErGXbM5y/SZcIzGs64V6sbqnYpGCbNBi2cbOPxbDLsIXsY66I76FBoNU1+guHoI1m4cov5yzyeQaMG033Zg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rv+jPtfHZHypX0Sf6vykZyL8GftgoPZWweryz8FRq3f+MQe1T
	7+CemMLq8GAUXcPxrti8HLFHOD2BqtnAZocQq7aLLSOKh2+YPlwCUxYHINhcq0kz
X-Gm-Gg: AZFdTZdjk9cXZhnj/9vNykrD6ps6QwxC4t+UkH8HNp4OQvi/hBuv/m3BpiwwfACJoUN
	HY53skWC7/XQGqsA8jnnlIyGzguPQw45mWFFGcn4Ttx9VcrVx0VPdtfty3GX/LVcgj+3P5R6SO+
	MbMqD2MtFk8TtUxdr9aKZCucSEYklvhr4z+5KxCdlrjxOyQd/hMz5WZjdEjFyUwynQRnwUUDRmS
	uRAKtg6kTIBlHD33hJhT/gOPPmhXzvZqvj4TpIlbJ8EBNQAw8XpAGwaGPlmLpfE79f4HuxDfCya
	REcKoy2a8pYgWEhIIQFfDQ69/oBVqq3Hr+UdRn7P2LxJHGuKokzGygSd+T9Nu4lenLLBaA+FhpK
	0l4A2WDjgM8FVVWIH5Gjm4srs04SlKeKqSSmXQor1q4uuiGK7GXlI/WirhldVGsF6vORx9+0064
	nFg/o/zlbzHpAo+J9RQ1LoV8/qI+/xDPVmuqpOWEl7jg252XQjk3L4inzz5CGfW7OyWYWZQ6IYw
	FCZ5YAPylPsPL1qAbo7bNV22w9LNrE1iA7ACfBir5dX71kpsmIHaTgqTmk/GRPMTM1X8bzzLE6d
	bKnukOwFfnftcDoCwIdfr1PhSykfZXcUTvovOucs+o7fNcYzCaCPgA==
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr344983605e9.26.1796098995317;
        Mon, 30 Nov 2026 20:23:15 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm266360845e9.13.2026.11.30.20.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:23:14 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH 1/2] MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
Date: Tue,  1 Dec 2026 04:23:11 +0000
Message-ID: <20261201042313.3010724-2-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201042313.3010724-1-orgads@gmail.com>
References: <20261201042313.3010724-1-orgads@gmail.com>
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

cvmx_pko_initialize_global() sets PKO_REG_QUEUE_MODE from the number of
queues in use, but only on CN38XX, CN58XX, CN56XX and CN52XX. On CN63XX
and CN66XX the register keeps its reset value of 0. The PKO then splits
its local command storage over all 256 queues, 8 words each, however
few queues the system actually uses.

On a CN6635 (CN66XX) this breaks transmit under load. With one queue per
port shared by all cores, and the PKO freeing the sent buffers itself,
the PKO latched PKO_REG_ERROR[CURRZERO] after 3 to 15 minutes of heavy
traffic and stopped sending. A dump at that point showed an engine
holding command words from the neighbouring queue's stream, while
the command buffers in memory and the doorbell counts were correct.

With the mode set to 2 (up to 64 queues, 32 words each) the same load
ran three times for 20 minutes without an error.

The Cavium SDK that this file comes from includes CN63XX and CN66XX in
this check, with the same thresholds. Do the same here.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
Tested on a CN6635 (CN66XX) board with a 7.3.4 kernel. The transmit
path that triggered it is ours, out of tree: it hands buffers to the
PKO to free, which mainline's octeon-ethernet does only when it reuses
skbs. CN63XX is by inspection only; the SDK treats it the same way.

Applies to torvalds/master and mips-next, where this file is unchanged.
An LLM helped write this patch.

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-pko.c b/arch/mips/cavium-octeon/executive/cvmx-pko.c
index b0199d5..b98b7e6 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-pko.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-pko.c
@@ -208,7 +208,9 @@ void cvmx_pko_initialize_global(void)
 	 */
 	if (OCTEON_IS_MODEL(OCTEON_CN38XX) || OCTEON_IS_MODEL(OCTEON_CN58XX)
 	    || OCTEON_IS_MODEL(OCTEON_CN56XX)
-	    || OCTEON_IS_MODEL(OCTEON_CN52XX)) {
+	    || OCTEON_IS_MODEL(OCTEON_CN52XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN63XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN66XX)) {
 		int num_interfaces = cvmx_helper_get_number_of_interfaces();
 		int last_port =
 		    cvmx_helper_get_last_ipd_port(num_interfaces - 1);
-- 
2.47.0

