Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252864;
	b=5s19zzOQCXyWjx9OIn5waVNx3wwOfgW2EWhXSh+fJ3nJBpEPK/TyYORq49avOUraJ3sv
	 B81VnsbVsbbf29A2TrOQlCPSud+1V7tb6Ve9Au8lkjD7iUHK6LG3B+SJvdu6zH2YXqMyE
	 IKkXC7tZAjfup8hfx25La7BEzml8L2Aq/yGb5eCUgEmaW7C7wNwyiRoEs39QmWDq7fHue
	 PkK5BT/iH1QgJad1KXBlM82j8BiOOBPZLdpQZP3TS5+qVJFVyfo+Q/weupz58jS08trJj
	 G3dvtdl3bU11wCvBQhiMvxiKrXSWJfmlLbf49zXBfu/ctSU7JxtSHywavTxB6BhyEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
	b=pYoTgwj+gP9ya/xpqNpS1F6mUml3NH/vymrKrOM78Ex9VOjED29zWZBYazIN/rQlJjgW
	 NEh0Pxq2f5Atp0kVB9klXYK1N0pwh+BlKJy/kK7MH+7TMVfO4H9Bq+vX4pJPbK4prm5og
	 tWEA5ie8/4XnrEdbLRlBOkZhPWjVDqvasyevkJ6lkSVMiArv1x2QmuBAut8Nd5xyxdTKn
	 NYDrvOm4tn5miaKAOsFQrXScOP76189MSPFqwE9FWR9zybdIoJU0wgCeQk3EG5cfOWdvK
	 0P6dsGgk7N+jRrts1X32PEbiheXpMq2gmMjmNPebkie4J+LAvLTWNDebkc5UNi7hrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED07F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED07F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1473670b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252863; x=1797857663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=TyIO6eKebShjk89djoscT0y4v4RTkG1ujBQtX8OWLtiuyCppHM0+mKJxRDKlhF55go
         NcAW5sUDmXW0Mp6mWAi3lMsD09Rey3Kz+7kTF2TWEXQHONLzE0oUOo3VEnrJrhjUdm2Y
         5D3XwutQA3eR1ibG0NPs7X5xVPITgsLml/a2Pe/+7wapARrl5koOH9jWpq3qo2MIvXY1
         +dcs/HZAN9zy2zEVtEj7gNA0yedTTC8ln7s3UzlpWVzHOg+K0psdYF5xinWlJxzc2NIn
         mQ0QSmhiPr3hoLSeo2fuCth57xROscMTfhJHKtiIx5THkfp05Hgi59xEvg2CpId+87gF
         tS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252863; x=1797857663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=a2cWzTau58EYwgNCMaDhTjfYwSQ7vAd2DNeDpyLG0hATS4TvpXO6xDEkXvNmxuZIT1
         /PLDXMHDInOuI3vnsr4rRJHVgBELNH8sWqwCGLAAyO5JfxSXZB72uve0dy8sh4phNjQv
         aS58p/rLE341dPnS8eL10A5qSPpj/u4FBKZiz/Rp9ilB/m/H6jOC8MMAhdK8nq/vxm38
         4hbgNfFIhAPosjVF295bA6RNVpVEjqKxU0ML5/d2zekfQwyC8w5YVLLONQONDOlt98hZ
         zQ21Hnddf+yIdeH+MkRcDKZH7On4chJXxD84rp0pGRDrwIxSj3Z9KclRhi8w/GjY4XSa
         EBYw==
X-Forwarded-Encrypted: i=1; AL+hErFdJh6+/JjYwvAYTVbZqgZ+x2hFt38P0VNox5V2/b0rUx49aYQo100LKGORCPKTMWfavmK+oZR98jLXWaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQk1ZFi1TXytzj9+5rgMHorhIm2kU9Sz09i3mytw8hHeNrZAOg
	iUztDE6VaH2nrDeZuCBO3BwFSBZvGcKEf+smmmFbOKqhepAdPCvGWPFT
X-Gm-Gg: AZFdTZdWdAyh6TvjbaPGUPIidK40mJeZhWaz8ms4YEoiIVOHLJCtMWru5rhXTjEgEbC
	vbxl/rPBwmjYcPX5pMkWv0gPnWAhE9k79h1c2jvGQ6w6TCbyaLV6c/h3Qll66OX+ONJ+tHGTeJQ
	Tjuwzww8TGWfbpR45UmEwbZAj8TnuCno1Z66l3pq96mtZNZuUFR1rf3Y6umhkXvERHZugaYLmao
	6//c1uSLITZMTaGPINJLYVykZ7ZO5nTeIf2uIgImG+fBYRfUSsyZQoTrkwK4A91CRPDalypBGCQ
	eJUmX2U2WYkstsB8S5ykE0uAvh/XCGIyvxMYg0xvRNhBvCUkutYXIrNHtTzJmIz2+P4+2zK6HTO
	GR8lvuqCWOJq4YZQleZzJkSFW/XohX2u6lbidnYmg5sMzyZlEP6g69TUnVVGEmt5TYv/b5WPOMC
	DgjVEzV8VYLfXLZXWQolGYL7C40B9YA93K29TyjsaB6CEIEw6tAtmJ2RD0vjGfu/HPY6RlJGjKg
	Fa9nQXD2XD6abHTaC8BatMh8h5O5s3pjnG87zvrj/r8OuLlP1CQoAApzNEwS/j6/Sm5Bjb7Gxkj
	Py2ZlYDacoqQHt1hTjP5UYc7VBo=
X-Received: by 2002:a05:6a00:3319:b0:8e1:1eeb:fe94 with SMTP id d2e1a72fcca58-8e944d238cbmr4051885b3a.7.1797252863111;
        Mon, 14 Dec 2026 04:54:23 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:22 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:10 +0900
Subject: [PATCH 1/3] phy: samsung-ufs: Unwind failed PHY power-on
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
Message-Id: <20261214-samsung-ufs-phy-v1-1-2a61ef0a9cf8@gmail.com>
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

The driver deasserts isolation before enabling the PHY clocks. If clock
enable fails, the PHY stays out of isolation. If initial calibration
fails, the clocks also stay enabled. The PHY core takes a power
reference only on success, so no matching power-off will undo either
operation.

Restore isolation on both error paths and disable the clocks if
calibration fails after they have been enabled.

Fixes: 4e123efa4567 ("phy: samsung-ufs: ufs: change phy on/off control")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index ee665f26c236..98cc0b8a65ec 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -181,15 +181,22 @@ static int samsung_ufs_phy_power_on(struct phy *phy)
 	ret = clk_bulk_prepare_enable(ss_phy->drvdata->num_clks, ss_phy->clks);
 	if (ret) {
 		dev_err(ss_phy->dev, "failed to enable ufs phy clocks\n");
-		return ret;
+		goto isolate;
 	}
 
 	if (ss_phy->ufs_phy_state == CFG_PRE_INIT) {
 		ret = samsung_ufs_phy_calibrate(phy);
-		if (ret)
+		if (ret) {
 			dev_err(ss_phy->dev, "ufs phy calibration failed\n");
+			clk_bulk_disable_unprepare(ss_phy->drvdata->num_clks, ss_phy->clks);
+			goto isolate;
+		}
 	}
 
+	return 0;
+
+isolate:
+	samsung_ufs_phy_ctrl_isol(ss_phy, true);
 	return ret;
 }
 

-- 
2.43.0

