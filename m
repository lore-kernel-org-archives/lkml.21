Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680085;
	b=RDYqFgl+QrSzcYB8Ivtvwjyln3Lrm123MNNOXyBfHX7nkCqdEnmuC4ERoFe45oZTo5d+
	 ISLr+UpE4+0jDxV9GjXgcwUEPlpcqTHIV3iME99IoCj5bwMLi01bjQIBqC2ru8pQCRUqi
	 ZvaJhxSO8fEMZUbnIuQKEDy97cf6NcTjimaJWhw4R6lCvfwSSeWrnT8r5e6Hft7ez8OS4
	 QsiSGjLoVKRVAfqYsAfTgJOQCE75TiKAyRGBFJXbai1XqvYhCV6y8+7v/bP21u6ddsfdQ
	 p++ezV+eyf6CR33+67Ikey2CvPd7nRqFC8ePY09W+sdWMYv42UuprBrfqf7dtDM7deA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
	b=yY6T53Pb9Qe9BVhs+wj0AFHMz7kjDQqZBQfKpDTp0o+sAVDHAy0MpGfusRhwaqhERxOK
	 Rf04a4xEy1SJbkIrBLymZYoi5cXf/3C49cRmhXo+miNvrq1U5oVxpDzQYAlGTW1DpS1Js
	 jCZMy40NYhwWXOJM409YOQy1jihe02kDjBi1yd9YZOIaTTM7S06YqVXKOf2Z31OHHL6QQ
	 5/FvpsWp7QYrq6Wrhq7oZITEACTGdjcQH7V18nvRQg/rRrPcG5kkToLyoHO0EsP84ybwF
	 /A56GIW92LYXOl61zuOW7RKKm07/0nvi11kLTZnRopBphOWsaqWmcSEex79se5vFItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B770606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B770606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so3989538f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680084; x=1797284884; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=eY7XOhNVzhiduscDjptIpk52FiJO/qwU0LmlGLzTW1wRk2GPonpR2OISxr3Pf+HGM/
         XFGBALPgbtNlq0fkYkavea4pUEUNk9kpDiCzKyis3Qg435vYdvXGpKsC1Vj7wi4v8GVO
         skflgrPyjqIEa7YgpIBQWvEZqvAPuOf38cMpaFGMXemktinquLVRDf3/vgB/v54DeK6L
         5wYHUntK2dm+PGWVaAbyMPtzfnIL0CnqMJbq+7Agzsd0C9AYziSZR4O4bN+5Lvc/6KSw
         0Jz5ajLH+gOIeww8v0p844sFSyU3f1GylW6LP1xMWoeYLb+V21zOgkqGMnky/VlhazI8
         Nyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680084; x=1797284884;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=tbXgrk+FYBEGtRMQ4Zpoxl9jLt0PxA7U5xSKcVxUr7jnBm8KfCNw9cfSLfs8fn0FOS
         9/Z20mLnSlfnh332fP+4DxJY2RwVWiVDMpJLdVSvZM8PvYkG4AWizK8xaLehyo7o887y
         96n8op5VEbwkYeZtI7IDOsEloTaiP/W7TUHYusOu3YQVaQrXo+Qh1pQAmvk+aaGPXDfk
         6Cqpsvg9negRXxsw8xJ2kRKZinYQoFuRUaM+IVzaq5qlnthYuRMMBx6HEPz+8kj0LQZz
         QmmzU8BWSHJSrtPD7dHhn5dDkWtOPEyrlYY6kb3BJUoiScl5lq32Q92bCQZXcfpQH40V
         dOww==
X-Forwarded-Encrypted: i=1; AL+hErGxkeTLQcIbdPftn9pNsfXRpDynfLZptchmrBKAPmuooTws21wwszgPW+4Kh3g4qSc+Y5gCByVLIPKwtPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG25wtzo/0ubV/8O4czRx81Hqm0oiCmBlqGuT0SumhmawinHbZm
	FIQgvi56Y3p9KF26D6dZM884y1tNA56y/memmkczC36JPMUTe6oGsdKO
X-Gm-Gg: AZFdTZemZiD56fxnd9Gg+nICBaHrcQI7Ej17hLkmlvQs3NY/8Pe/RgSfAz78hdrPGBe
	ZsmjzvLHKAiJAPWfXncEYtapnwifMXRusbJ0LuT2IJTJJXbww7HsMtvZB15OtclsT6f4ZubiP1b
	xmBIOVDU6I8zvya6fsNDlnIRvwbBKOxWC6T5LG+jW7dLzUxkwtJ2hz/wHskvx6q9EgG0WeyTDe1
	u46uUaidQm5DOaGgkMJcOcAEmijQoAm2gI0uHOnYefIR75lat0lWfGee6rffUgqkABC6irR39kT
	x/qtkpNGDnKXIDhY/tnaOamrzEo+/1AVEd32OdVFkmPykrBzdg5YVWMyCtxYr1InMnCzoPoYFi4
	9bjxBr4A9EkFW6i5SmitcPk4pvqRY86wRnxzcsYvXf/Fr6755HNPQCQFtjIOXrVfF0EF31X5VaR
	Z4HcyeYHv3KvfNEHdQy5bFYA+V7hvV4YD/EqRDwJ5WpMizq68leciUxDsusYcWuk7j1z4y12yAL
	wIBLUtElOWZ4d7jxjvnPQ9xyMMo2R1gFR+vgs9WPF0PtYHh/Ih5p2T98FcWuxiP91ZE678mR+ob
	22DfqHpeecWEB5zs1l4ulTYtHUFCJYXVVo+4LQsXLH2mfKIsLujpLNe/giz4g7wEuo8k0t13yw=
	=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr23251802f8f.45.1796680083670;
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm29207381f8f.12.2026.12.07.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:47:57 +0300
Subject: [PATCH v2] clk: mediatek: Fix memory leak in
 mtk_clk_register_mux()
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
Message-Id: <20261208-clk-mtk-mux-leak-v2-1-94586f36f797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNzQ6CMBCEX4Xs2Zp2BamcfA/DodYFVv5MCwRDe
 HcLxpOHOXzJzDcLeHJMHrJoAUcTe+67AHiIwFamK0nwIzCgxLNCmQrb1KIdQsZZNGRqcTESUcp
 Ep4mEMHs5Knjelbf8y368P8kOm2drVOyH3r33z0ltvZ9e/+snJVT4IB3rOMFToa9la7g52r6Ff
 F3XD8xvEETCAAAA
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
Changes in v2:
- Add the missing Signed-off-by (sorry for that).
- Link to v1: https://patch.msgid.link/20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

