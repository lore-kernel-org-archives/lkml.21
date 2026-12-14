Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252867;
	b=WQjEIzQ1cYbnSujFFGFFfeFZmvTwh+8vMwr4tckx6UFJKb/PaaImCSPvYqoYn1OXGN/r
	 BlVmzKCzBIYzcQvJwvNPv4h92kVHdNZpc/Ds2Ax+D+hWKAGafTXP0TEL1g9cf4ClHK7ui
	 lcPesewU6mVDH+zAzFewFvpAL7tB4yPMSbGeV4G7SfClehvhuySua4vWLC5FHAbD8i5bk
	 dj0x81klofy1wiDXlMRNxt4ONHY1/zqM37nePRzn7gUZzbPRcQANx+BIRQlLakbKkiejf
	 KXEpkn39h3byceZZmR9sFOfat+DkLd8ZnYG+hU8ejSG2LwGuK4b61Hu49O2ey9GuHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
	b=pUkOkM88vDcCEOI5YotqZmjahdAEVWHUkzvmr5qmfhHNHF3tbIpmWx0+RXTdgh3Fbm17
	 A/p/j51R+TLkvlaW2Gunur+5F0DApCHhrIWIC2PN82xB3rCCanc359uQYGU4pIcfxgLFd
	 bjpa8xs+PaTj0v7MEF8h0rFXtIVjXvrsOmEkHg1dxVZFP7+2CsUDhQvvBq9jF5/Ifz/Q3
	 MTxTANS06pTIsuYd/bcFTGpAaOe8r/0OkRugsTiZYzyhYdrCRikXiYRdZhnu19ZXx7iWK
	 lsxEGUyCkoRIdWWVHqTmuCVBg5Y8fqonAqWShnCko245oQb1EWYnPKlrqr3Gqe30sLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5138E606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5138E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1835070b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252867; x=1797857667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=NNww0k6CaNv0BhLO3FnlG3g5hbbIRzzT/mK4pQy5iySuXBc3YcDSoCqHCVIb7sXbWa
         wm2A4IjdfARCAJ+K3Cu5HaKQqvxvxWaSh2UqdIbWEoh/SYiKr/1jIRpQopzPDCx5FV/p
         TrgIZK8zdoUAC5QIMqPpWysuISUJ2wzT2En8OcLE3sNydmApeU18NNntmhYbJndipMT2
         BLtjNhCtm8/O2evsVRP2fzx+VlzDWrgXX42ts28c3UtJLd2L1GUSmiLjRj8WE968zbng
         hNhHXntD1ixTwH51AJhWYHdLN2yKs2LyQjVQNXtjqYN1r37drk2Js77YuKGu3C2sKVMm
         FtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252867; x=1797857667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=mFyio3VdwwzLDbcoC1PMXbYJ+zRxOoQVgyjs0H1IC9cidUtwoHQ00VmITe2Xx4RAed
         8uibb983u6+PTBXDqAyM66ufntgY+/9Drr69dBrfgHiBzPmsdYZFhVAj+k3Io+FcIeUU
         ZerF6Vssq+A589nHEXApjMpYC6OAnSd/XtiBln2RZLFwfT/aQLUsV2dhrQwov7yL9Fp7
         MfzWiM2Oqu1zHyUqHm2WZD6BWGEkHuo5FEKanJzHwRDJkbJSWPjnBLiKDsXsT1sw4NnN
         r6R9vgJk8J4BSNLQufsNWyV55SB6ZZNtGzO3zkKsGt8pxBpULWY+btijyOZVAGrTMRTw
         8rjQ==
X-Forwarded-Encrypted: i=1; AL+hErFgpjfmBmvZbigi1cEE4ucB2Rqr3Gpum2l0hw6FqLMyzkgoYr9cQKAqb56lnFlNdAotSbgdfWzFetL0mk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uExsUhI8EOboxMH7U4SXuU9C3WZbzgCOTbZ7XjXF5NmlhI90kju
	hA+AXrn/MBN6YiHEzpD4Q3fJlgatCZi9ZYiKyFd2tm09croTQMYXLqdU
X-Gm-Gg: AZFdTZfxQYAGvA+fHGvXbe2ZXOsiYqlGntmhrDbr6+nk/DAEN6HsqjojiaAUmmZMUC7
	loSu4VtekVcafHZVme5+yUEXT+8cIMfF9JwSuyxk9/NDxofXx+Cxklb7YeDZwVJMTeaoAXch/8x
	AWjv7rLkIQ5qwg3eGeU6QUjrWk/0eClX33LdP/l4WbyZ1NJGeX41zkaU/Kk6HdzUC9qGx12BGnC
	5+KQ9rBC/IZA3MdlHlDhyIGaTxEltB8IMtuBGQ0sEs3lYKDETJkm9tbfq6XBrfXf5JSyas6lidD
	JDgr9mcf1A+ZouVbjLvi5rFiuDEs3z9rldBOSQ8C3aSBbYbDF5NXPhwuwADyeLkZy8Kevn5YHWs
	G/m44LLSV70ycDLOxJmyweURHm18x7nd2w6AIs66HXuacinerirSGQT7EQ/yAN22v0bSAEJ+afV
	4AYwwOCuuStqbmLzu82hW6jnmUgeda+01wEcYwrQuzu7sN3E6Z64qoSeBmu+MCPfQOqq7DuboqH
	w8gnEsmeSAJrw8dlaDm9gkW43+EFkeD/OW5LkeHeIzRVgAhnDsKol3M2l8jqmIR0TsxK5b4q9HL
	74nxacHt/ZzJkgMcj3IpKOalbWo=
X-Received: by 2002:a05:6a00:440a:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8e984bd9cc7mr4728789b3a.47.1797252866558;
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:11 +0900
Subject: [PATCH 2/3] phy: samsung-ufs: Keep the initial calibration state
 on failure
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
Message-Id: <20261214-samsung-ufs-phy-v1-2-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

If a lane times out during initial calibration, the PHY advances to
CFG_POST_INIT even though power-on fails. A subsequent power-on
without an intervening phy_init() skips calibration because it only
runs in CFG_PRE_INIT.

Return the error from wait_for_cal() before advancing the state so
the next power-on retries initial calibration on all lanes.

Keep the existing state transition on CDR lock failure. The host
does not retry post-HS calibration, so the next power-on must still
start in CFG_PRE_INIT.

Fixes: a4de58a9096b ("phy: samsung-ufs: ufs: Add SoC callbacks for calibration and clk data recovery")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 98cc0b8a65ec..d67a114f36b9 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -102,7 +102,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cal) {
 			err = ufs_phy->drvdata->wait_for_cal(phy, i);
 			if (err)
-				goto out;
+				return err;
 		}
 
 		if (ufs_phy->ufs_phy_state == CFG_POST_PWR_HS &&

-- 
2.43.0

