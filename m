Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912249;
	b=Zz/+Dg//tt2jjGI0OAEJ5lUfeNtu0F2uly7BQvCBbDEsduIMxQlqT3aMbeF4RDNOtnhv
	 Dj+d+maydrpES9GDydgJL/3JyW2JTfivNQqapmd+GPPPGHl0FpXnpZifEZ8JIHj21Ktj1
	 M3Fcu/j81Npw8Md8JCenGcYxWjK6xISPJV2Q+RgeFwRrObT2OahV+D1p9UHx4gjDIPrxq
	 yxMURA4vsQAcE4BPzQrw2vlqYdvpfDztDpaLs7mGmF9ByChQO9D19x2lWjrKWZZxTlx7g
	 mE8MUbdit0zSqofPwYqPe7pSiKPH5/OTclzLYDCwwse2py3v233gr2v2xl8h1brUEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
	b=SZ43ugbZ8V0OvnN5ZrdUcxZYhoy8ZLpY4re0h4aJVjjxePPupl7aYAEoNdg9O990yNUu
	 ivjWzXiMF0PTs52UScO73xolXyPi1CMmVhi0/MQhFfX//7fOjqEvfMvpeqwXDOXrSXjVV
	 voT3oJ+rHHekiDIJo8u+f6O/9KQKjG+cwHm2NNBr0naftntzitT7lx7AufAD30ZYusz4u
	 u+mMOz9MSEKRlZqFlLRvKV9Eat9ovCXvtr2zH3fHpKI+FhLfdXWUayLFJU0qFh6Dzp8hU
	 ZwAM9yCqm2NP5+24ZEAxQzNmubLn8gDDmcS6jz5TR+F3lUMDiWeOcsAN3PFuCF9NRwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PNFauSxa;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A6E606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A6E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PNFauSxa
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso13055956a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912248; x=1796517048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=PNFauSxaKCiuqrEe4FGvDUNofXTMXw927TYnDJKsGIWoLkhbFKEr3unyit+2xg3Dib
         oxI16AwIJOtFdSEOuzPtTbOJH/rOIKMsHgLrgAPb4x8oXogiJQF/z24Yc7R9M6ml5+LA
         jPQt5l8vXQtSyw3JE93rMqyx5nqLCxGmhg2swdUd/MbyGFI9hwwgQD1f8e6qy98dJY8G
         WneXm3Q0Mpt8idOsQv0NQ7Kjf+Rga3ZtFo5UCJcfSrDB+gTMfwxM0CkN4GGa1zwm4xoV
         kav/LOa1J9pAv4H0rTK+yWaksLDfwk9vYK/MoQshMqFSTzMsuMAJk7DsNBUFF8fi0PPL
         uurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912248; x=1796517048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=pzG4IeXr/gbQ1rEnNMBnpcEVoSy4AEPk2aIw67waVqaz+0blWy0N6G6TCRco27yYKV
         jheGJGuQAtjeYpMOObgTWgkqtyLgmT4e//dZMx7kmXqSerZxuSBfswqmTH0dJuCLlgF+
         B07M4wnvFzL25m0W062aRYhLFr5ZSIEPfOPKwVULObqj4C+JPOZB+4IQrNjE9HGR1d1L
         lrAchOMks5Ri4qGf9eJa4sEZnfeOVmAQc6rj0r/xGESn4DDkScDSxuXezsPWrDMnl4+t
         N5JyFRCGTN8cr894EbRINkJGaUcht4zw45SsJdmnEz6JR5wIqlwoYuzAHtSS+p1KPoIf
         NEHQ==
X-Forwarded-Encrypted: i=1; AL+hErHu3dBvetwTn1XW3eIRYfZcX2WqRYn2+JbvDjzu0SQP1ndZIlDWmF6mpOiQahJEEKfmHRQCRDg/aCdhvsw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y99WT3Qxohm2FVd9weQtCCiejZI3whiRSBKoZ5vhhEZBDoPtO
	dmV7QUh/EEM/bTPw15+AgDyXyB0g0Fy1iHpqB4lPa+aengvvMkB8Chaw5coifHxvCA==
X-Gm-Gg: AZFdTZfGe+bxlX7z7+av646n4g6JWNUDOHytPjHjP/+y/AgYH1/sI9I7i0q4AQeNz84
	FTwJiFqMCH02vIiYEgCcAO3xNpjStJBiWKsGF5R3ZqN+J1TkCx5vhI6WC1Me3ikLg1T5TZVXefw
	KMx0j0h+6TzDCzLXcdBsSVD6Ik3P3LOjB2b+p+RIYnkvHc+rujUOZMREBz6sa/ixbOCSA4yGFtT
	p/o/yiyzzu5RCi2VfsuYy9C5eGei9KGhctd7ZUq2g6Z9MewJZlpXmCs5ERpbBTdpSHL8izK/Ska
	bVZwGxmwHawbQ6vGyQRRiYNO10TjYO2FzY3ryR/bjFQXV2XbFiTN25nko5Te4AOep2daAEhtX2M
	8498dLNHagHI51rrtO+zDHAtYPUw/FubvZtDCv1A/AEyYv0J55nHMdmZrpcIhIj6HXMrxnQDwiA
	NtZT0FxiT8pa5xgVti6jLmZ9fq7cvbeKXjTxM99fGHJ1O5RMsz/G7UHbc+CDaC1gjdl7ktOmKyE
	LN81ozgKVhgJdYkHA0LrjcxL3GE7ib58W+PByCMlq8qh2qdEh8w0hc5gKnd/a2sQ4PXd6ekmTd6
	PiJNYfG4IdQy6QbNeybdLY6kv/v8LyYlmw9Ai4QLFHRg6H+A7tKhjZvT7EWCBfQm6PpkVrFV3SC
	og3/r1yy3zJbFarmPkoG/n5PGk0a2ZkXI184ObxNXjIBnWCleYcJfqqZWaYebH/2qCgcwiIcToe
	ir6QcZis7LYwzQGpiL3bNW6v6paRg45BRd5O704tZHa6i4mPxEyui4hLsgv6wykbCF2dhHkl/xF
	yGXXHuwftnHXs8Q45Ov8KOYRmLYZkwmmHS40OpmD2r3Wxgsc5r3bAOFXMmX56xEOBlrCl2aqE16
	Fkv1NtQLC1EP
X-Received: by 2002:aa7:c690:0:b0:6b5:9849:e335 with SMTP id 4fb4d7f45d1cf-6ba37c7c3b2mr15831814a12.1.1795912247771;
        Sat, 28 Nov 2026 16:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Sun, 29 Nov 2026 01:30:33 +0100
Message-ID: <20261129003035.214349-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0

