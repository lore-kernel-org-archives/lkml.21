Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002600;
	b=YGaqyC6vAWZfI/EBV/LVR4VO5iCmc3NjHhBCf7QCRXGu4+Ia+q2XGftIYZa8HndZe/T/
	 avCHKcZ/NTuPRnjIIJYemYXaWXA7vjxLr1+l/JqgUApmh5kTnGrZJLjOr//jSHx+y4nej
	 OxVbqoJSFLTtesWaa8YhFAYXHgFzVvA/iYCb/322Y5YkNqhuBD2Or2204Nkd7ywTebY89
	 bM5vvSEg3ITya7vq+ZkZuxZmtKTEme95ER2ak5v1dUUmVts1nvvpOM+ahrdyX8KZphHnb
	 Z5jqerfJ8F3GzsoKIbGgiJnnuq+Wmcq+qt6Hnq3nvWl3Ijrs6MZt2V54Bz6Q448FMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
	b=a3c2ShNKlbgbai4y1+WJ6/aVQJHSp8ZxK+2vwMacndyWbZTevwjT+CuHgMXzI80mgIKe
	 9D2Qbmyck952TfsagZoWjLyvLuGD7bKi2Gs01Q6V3vqeOFzFWi+29UD22U7hmDe4tE5iy
	 LimmncDDalZfwKj2bfKKbh2Nq55yRctigHeQm1NhmgW4UJ+9qv4Ait5NvIODyOqZEN9M3
	 aTCKndqUf+b51lyk8FMUz8YMOi+mmSUGosmjS5McyiWxvOtSxvbCq45uFq+O2kQyMXaH+
	 5NVHqO8dMZj0dQVT9ZhSOG7urjSdBGKOxZlJ+5DaKjwb1z4qBM342emJ77DfFI9vZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EA7606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc20334795so9664545e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002598; x=1797607398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=ygpd2RIwK4vsrP1rh6VqNM7MbUHFuBqPRfpVgWI4jy/NzOif2/+GYnziSnVivp5lKJ
         ug6R/YC75CcvbBy1if9w91LYtcNPpgPwVTnPC4KyfSBsVWoHZRvH+nBeoy14PJ//3cNq
         oQRrfGOkzAGkEsrOqm+qohJ+pmLsqcV7hmYpjxHvrMtzq+kZwMaD2fRzL1HNTEVE07wR
         Bl1VWuTag6IkCOw4mYRnxQ+4sLHpH3AMhNE8ciNImWEXPz37Blt1ZU7f+Wfi9q5iQyE8
         ZDULf/uKuIEZzdYhh5yuCCM9eR+FOcpoegQW1vzidDqGsn3soqJ2TKF8JAhKUFH2NyX+
         K2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002598; x=1797607398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=BkQwjHsHP8VFNgIkL9bC2UNpFNVySFxFPUE5xm3e0ayycDgmxovA9YB9LYvZ4UUOhQ
         B42RGvVkoeI1i3Jvlar3T/zEbCBgFnpl7e4BropaoNAFe8DvZCjF9hi5cZNte/6oLqDe
         46qWsZJTxUGh9FwIqX21y6olDR3Y9i2G9WqFkmnuoLzc5AfDtm3urp7eojKH06RKWDFQ
         MlBTMrqymUQgsk5ZVsLJEDwAX/596l++MYVsT9YgUGDsvxc7fJjB/qF4RRPPK/U+bY5q
         S7NZetAKixSR7uF+oTiGOe04eQSyx4Ijmn3/aYvlvdOe+j5caGZjqdXtvBOlP65EStMO
         xiwQ==
X-Forwarded-Encrypted: i=1; AL+hErG57jQcyq6qH9MdULm7gYNWIKRWN/OVGLDHCXRooDeH0YvTMxqv20NkUxRsA4W/YPHsdvB2tZYBumEvxBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uscGvYTVHEMnA4CDqtJLRVIHwX4cAGeL4BWTrDK1thhOEvEMB
	GhRE7C0On24m3PBN6X+EEg0BNRJuZ5/CCWRWEQ6c9vFMDutN0i2lFSdB
X-Gm-Gg: AZFdTZctFCQn2rrZsBVzYw1f0by4lqXRbuX5X4WyrwqgHbOxBqSTNQYO8WIIwkaaMNT
	Fpln2WjzhiZqa2j7iQX76BD4jE0S3Hgq3ODl+LI41vLVdRH9h60dQJ2Kgbkw1iiSwx/z5Zc9hXJ
	qgtel/X5ZsFbi2xzPLdG4ZF2IgnGpSvKk1fVaiXpMMNAiwAK2xpm2l8JZKLs5jKZCHPOmG23vvr
	cFGvPA9fm1ik3N/YtESKjoOL4UiNepUNhPsqYpTQhjAZxqHdD4fVPSbfUYj9JsHGVDAK0JcVYVE
	ItsWASBcmhIB/Sz+gy1X4xe24dJ9qQJ0zHUgOq3UzwxPS8si0zdlGhOapMu/suUPvqDYkZGur+2
	FB1UCnaHQLeNIm6iMlTATPq5u1apm+30Luc9pp/9NeaMeJmi9jiNe4e/MrEjCdBaHNi7JTJQqDl
	oHOs7VMRXVE0Grsb4+OShQQmdMXgxQO8e8hMxdLMY3bDLV0pBaRwbGUQbin123J/7daTtakHcud
	6SLI1ZEpTVtqZj518lC9yT6MrP64bO/r2tgRkA9aa9Fp3ErqY9OVuyf1Y/eHeVm4qqjRQ4+141N
	1K+86pqRbUwgkiJtAyvTOaxSrYZmWHJxW3CRq2suezblbHYDkTcHrlsBujCXQzjDug==
X-Received: by 2002:a05:600c:3144:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc27a4527fmr58930545e9.8.1797002597625;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:13 +0000
Subject: [PATCH v5 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2
 TMPOUT values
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
Message-Id: <20261211-sdhi_hs400-v5-1-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=1935;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=W1vqgETJxTRxnayhClzH3mpV92WTcnlwUx3GSAq66xs=;
 b=x7ZMwNX0P8w+YSOLNV5qltl1dYvfKedefVfifQHMJ9couDF+IKk9eR9SsoqCbqIFTXb4Qtyl0
 ddi+8bes3YkDrJlvOaFhKXtk7/139mcIj48+5cHY9LFTQn67+c4TPi3
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

