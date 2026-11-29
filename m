Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996591;
	b=Dg4WYUeiDRmhyYDFG0N1UnRhI65O7G6Q7asbSsNp88gLtq4Y2E3cdrr2DJjG85v0VpQ0
	 srS+KQOF4qdD9ZCWsmM7Dt5wGEJtl38k+R5KNdqSBDV0FZ676ojTMifRlo8WxWNK1MOe1
	 xbCAxXo3g+fY95uQ+Ayl/bCHb30LO9aQEic4HMdT0QYuwawcxQKd7kLfOMdFDw2tq5zKY
	 Bo8PxvxuKOmHd3GJOXj8gupL73FyU2zsw7xaiOV7izJEaCti90YI/IUBObf+xJLK7oIWp
	 tRFdLAcpDjfLKVSM1Buyv2Rom7jKHMwnw7ZAkYwY8Z3sDfxjToGOroZIQX2g/CC4onw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
	b=Z2QaiH2L+u1vFXlFWPjXGQ4zQZMJeE99Z8aYlHdbmFhLkIHUWLGPPhLf/NzFlrYQ1cjK
	 DPtiU78swk/2WyW2lBNksJk66B+FMKxcQKPPtUAoRiBjiSQ+Z+J9+gYhEvl7GQ6kQ90Yu
	 cKJNggYCmsTBUvRNSlBajlAAA0uI6dgr6FMoT1ZxN13h6PcPTzOUVWzmzclb1YIJiwzNB
	 SeH7SWcmiEM4b7VBj/bO6I6zk9vJdoy+3VMmlYdYIHIImYE/FG9d4TBvUVRz49nsa0nGH
	 KB50UZ2zGiG1EknPvCsn40fqYHiv0PnIrvGRhUbo6Snie7PWCoX0A+w3R2mOtQ6nEKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B009606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B009606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1222769266b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795996589; x=1796601389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=WTtcm97otgyjhuOPOY6n4jONAC3R2Gp4RvRVtcX3bQK8XlBgifeAY4gCyObz2zWkz8
         XQxQQuuGSeUTEVzaTs7d3gBSI7MQGsbLtHETcfBGUmQjxuXUbgfRN3WusyZjvnDc3KSf
         huSzFuOMdqGgpszYZxpt6x5U9BOsisW6ncnpyBDJzXXI2LsNyT3Fx2o8G4KeORsT6HIL
         Wn3Fw8zpdMNRlAsO85xdEEYQg5SX44RrLAf7jDARYFz8XFvqHQQXFWGxsn+AOIJM4LO3
         6pYowa3cBrrL4Ebo3dSchROZWJSq3uVvz55bQ9oSL9NxZMz33+PdURi+vPN62BYYhb4B
         l91Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996589; x=1796601389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=Quq8BiqSnNsj78p4cd75NDqCbSUjTbvuyfuPYgeEC6ehtVgSeykMRlj4P6qQTAQ3xu
         XKLwJKZ5tUlauhaQ/BlfkOPpblMk3n4kAZTXig9PWsXsKE9aSXElg8rwa7CH2KSPcikG
         di5Vl3DMa6GSmGoVkXkIckxOTvDXVKBDR2vUeRnbmUFeV01GIUm1hnPmxE7p7qTYOm6c
         u815gO37X5VvJdEAfKupGGKqeITskb87epHFfN28yM3rkOBauQ8AKi4rQYkOcLw92vYO
         op7zMrFhDRDm0u/v9ui5Li/Qu/EKUei9gcMK2vfluyNInkAsPXqggmH9o31A4k/HH0x/
         AIXw==
X-Forwarded-Encrypted: i=1; AL+hErGL3r9KSXoXyjQu7l9WH61Q/0pmKkm1XB2YmVbSAQNW+lyMd8SK8N6tSvIgD9uHCGXVLJi5IMRIMcVDonM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+55qjhGArRAqy52TtJBhSZXJBgbwBabSwm6g3TTndzG+uY+QQH
	ght7pkw18yf+h4eSIPqKE+79Jo07CFZx1xTI4xfJ+DKA2t+Ujzqov66t2tyKqrrAsbPcx1qLMuZ
	YT98Cja8j
X-Gm-Gg: AZFdTZdGiW8LI6hOyKVu5zKPyKNamkzaApmbe6rLHZUp3CDnKcjZmeviLOIlY50Py0g
	KERdMkp+I3yTgVhdbYE2roSam240VpwYyPUuxbyZKXgbCztTpu1YWNha9smvkopny24GsNWrinc
	cSACS1LF5IeCLz9eGmBXcxDyJlukIXZgwozFK2olK8b+BUEiIQSzfQxn0+TfKaZJFzabsVArk8r
	9N17I52UonTTJDVt0qEm0y1iCKrK0QuFtrEW+lSlArnziRCBsdXhBw4FUjI+oe2/zmAkxxjXEWt
	bO006gUFQmrHfdub1pyrPYbCuLIvWzDVPsixaG0oUO7f+VLGyrES/4q0I+NVCnWx27pIvjCxtbv
	yn9RDadfSPJZt0K7BxrsAZxwUwFKVlayHvVDaY2wovidIliDoD/dqZ2lewIDgr/IBR4B4cQG6fE
	IXGXfrDCjlGZonoXz5O7mCsdKSi8FjrWWrQCXS0NKbTDJ+QFV3+ZXzbWazmO/r6+AG1lpHd82IL
	UURW0SBdIc5eYJebOASN5jZWhq6ZJ2N966S6IsJeeZsDW5LF9Z00IsU82Wpypljdn/KGA6jBNbR
	f4jX1eWwcQHBeL6Dn5v3konRyyEvXcpLCQLpuiFIUbsMku1oT7Nz7MqVbcgY2MC8+h5H43O53Fn
	jMLGuHIU5GgRIAfTGn7Tn9RPXzQRYRkZWe52sHidAZHb+VtIleygAQjbIm4G7l36caFEjAUKfkr
	3OBRIQcM+nbrxicbzgTzyYnjSQJR5nzT65WKUlIuU5//WlvIh9fvNiQbq8INzyhPup6IfC/EUBj
	Oi2TkHP2PyyQMGBHntiqcH5DCSjFTTu+sBfGGzZ9ZgF+TSDJ/kVKWkqD6zCCN4Us5ee+zfsYqMs
	etRDYnBY32hr
X-Received: by 2002:a17:906:d553:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c513a3ab1b7mr2392607466b.3.1795996588949;
        Sun, 29 Nov 2026 15:56:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513a8678cdsm1076983966b.0.2026.11.29.15.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:56:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
Date: Mon, 30 Nov 2026 00:56:26 +0100
Message-ID: <20261129235626.184587-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

From: George Moussalem <george.moussalem@outlook.com>

GCC_UNIPHY_SOFT_RESET is mapped to bit 0 of 0x56104, which is the bit
of GCC_UNIPHY_AHB_ARES. A consumer that asserts the soft reset of the
UNIPHY therefore resets its AHB interface and leaves the SYS, RX and TX
resets alone.

The soft reset is the combination of SYS (bit 1), RX (bit 4) and TX
(bit 5), the same bits that GCC_UNIPHY1_SOFT_RESET uses on IPQ8074 and
IPQ6018 for the UNIPHY at this register offset. Set that bitmask.

Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
[julius: reworded the commit message, used GENMASK() as gcc-ipq8074 does]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    RFT: a run on an IPQ5018 board whose UNIPHY consumer asserts
    GCC_UNIPHY_SOFT_RESET is welcome. OpenWrt's qualcommax target carries
    this change as a local patch (from George), and its IPQ5018 UNIPHY PCS
    node references this reset; I came across it while moving that target
    to 7.4.
    
    qcom_reset_set_assert() uses .bitmask when it is set and BIT(.bit)
    otherwise, so the entry as it is today toggles bit 0 only, the same bit
    as GCC_UNIPHY_AHB_ARES two lines above.
    
    I used Claude (Anthropic) to help write these patches.

 drivers/clk/qcom/gcc-ipq5018.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
index 37ccdc44a8..d081c4d8b4 100644
--- a/drivers/clk/qcom/gcc-ipq5018.c
+++ b/drivers/clk/qcom/gcc-ipq5018.c
@@ -3653,7 +3653,7 @@ static const struct qcom_reset_map gcc_ipq5018_resets[] = {
 	[GCC_UNIPHY_SYS_ARES] = { 0x56104, 1 },
 	[GCC_UNIPHY_RX_ARES] = { 0x56104, 4 },
 	[GCC_UNIPHY_TX_ARES] = { 0x56104, 5 },
-	[GCC_UNIPHY_SOFT_RESET] = {0x56104, 0 },
+	[GCC_UNIPHY_SOFT_RESET] = { .reg = 0x56104, .bitmask = GENMASK(5, 4) | BIT(1) },
 	[GCC_USB0_BCR] = { 0x3e070, 0 },
 	[GCC_USB0_PHY_BCR] = { 0x3e034, 0 },
 	[GCC_WCSS_BCR] = { 0x18000, 0 },

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
-- 
2.53.0

