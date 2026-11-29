Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916866;
	b=hkkybUSvyjlmBQ9hsFInhENq/GGYL4b5M/xlUngyif28EyQmpIn5BkdjZ6mlp/fQj+RB
	 28olOb1tmtm+Skf9bjowEgb3PGnKhC93OQmhqQ/9yFDKtunNpITHMiy2JnO9Cp3K/hROq
	 /7NyHFWWMwwO3x1T+RXFi6ZJK/D55JN0S51onpEykYDZdp7laPm1aw+Wz4dF8T4IynnIK
	 +GKvp2nIEFzhbGNaSCierX1bA87FKYMoAEEm0/t+adLwLRzbkDM5MkQXVXfXWX0KPbKoZ
	 Cxv76NQrpBPNzWCKI1jHKVT9zFNcZ1bnGsV/AKOEoluVLUbts0JyO1l4TY9XVoPvLjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
	b=JkcxfDC9EbjY/F7N93NKtTIlxIa4K4M/IRNu3s10XWC5kRU1xYPmKFnIYD55/T57CeS1
	 uEk3Yoc7Dp3/9T6ouFAdOZUhx7F9jimsoG9u59QbXftuQ54zFNfNmTlAPsAlSzR2O0RUN
	 RTPjrWXE2oad7FCr72wLvkr1FENIXdPfd+SXAWA2fRh8MgLAWY4ITzlcAqqjeRecNXta/
	 VLNvryHqf0bhVJMkYJygy1wuRrnkEUjG+62kBO1FAPGWOywX/QKjjq+T7QoErKYpj8W5J
	 oxIVyymVBU0tV0D6igplvGAUmCOFbT3aG/k9HSGTWp/HtXv0iEdWlexX8VX+sDC9SWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A565D606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A565D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so13040849eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916865; x=1796521665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=fQM378zc6yYAFGWw1R8y2+4YfJm4s+CkREXRncX93cRJa65g0JMyx/9S8K0g9Qz04q
         f/RrhGLdo1i3hXI9ndFuln6bc3KduAJKB6kDKmQx5okmzQj2a8UM9Gx+c/wusNh8LV2T
         tOmLWOCzWvR42BMH2AEjavagnTZkAYpxGUahcluEbhLXzESBufZb/pUXk6UDONYiapwq
         3OorLYAx1Z5bg2lfIR7yR6kxqP9OQfBWhkTfZ+o3SUTNReki27vLd4ghGbaZFfUoGQx2
         mbUZ8TDmFRZuvMYAUJLSXs2CjL0MJj02Aux+g2gFBlVLcSifdOCVoNrFGKCmSSa1p0QQ
         HP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916865; x=1796521665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=UIdvBJMI+gpKyJLyK8cSCLwf7eC432cwJB0upfbNyTGtFpaLpF9ZpkE9uPD8eZBG0n
         h/q0hmOgtL0pPzPvinJxjeI0py5cHC68LLgFpc6yrAz1WCGF2CVYtyGMX1j4gTFbfhzh
         uNFTkgGF3WTl3tEId2MDDnMko3krUPzKI1xhtYvfdePcoDcrrMp2zxvzv7GowoQ6q5q0
         uc7nlFphPo1AtKs7IoKbLA8LDgUxJx60+iyYMqLdLd/xX4Qpdp+oI78uGbiM1CxnTiov
         xbwDOSb77YFUrXftREywlcGja9KlBnQuIYHwPGjT2unNjQ907xBP0hjCakaidTW3EkUP
         1UZw==
X-Forwarded-Encrypted: i=1; AL+hErGfg1ZAroiFJhhoGPCW906KV61GJXZFnJha4uxa22Rqd1vDsrdvfAU7gPaF5Ed5N5jnW8MX6sJo63JwNI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hz3fP97acrOYqz4NX1W3EYEAxj3yYLRFq7z0tSb6zxfhlkk5d
	1YSY4bKWyXOIThlWdu2tGgryPasT09f7+Wyz9xzQCB5Z2XtUN5O40yrB
X-Gm-Gg: AZFdTZdmF96VmiFcZL/os937KnNmZPslrz311u3Tjw5+Kol6855/p8oXLyF3IznY/LU
	JAFn8CX5c4hkA7v8sOdW2T0VYCOctFs2AMySOliNVJ9xgIMcFVrFZ9/InhTIzpmYYytElHwGypr
	WmP+Z79XB5NQbRO6sf4zJIgPwwH4cB1SdMh0SOuZqfu4jjOCZXK4TM//LrP/ybT7/QBXhnwWMdT
	7hpvd8sGstCnwBZsmWC7PKbSceX+E4hFznLcewKV+yV8m7rU2rxo97PNVOUX7olMRXEoJ13yRy4
	Q3c2443SeGojtrOT7K6fZAapjiy7Hhx1yDCuTReDPAXFCwtbsF/VZAbK/9GolfyNaJZKUSLPMN4
	T9dMkqi5jcnB1h3oK2Ka61DSHqmXWqbqi8CUfUDVqhFyYrm/3rNgXyeFEWrRMT+Zvk7VtHAHgfS
	ps3Gj79fe9Je8n3bFHLynU4PalBlRXgCEGmyudO9Tf2ITrbpE3HA534khfwIbm9VO8ZvgqK2O+1
	pPY82ma6LiLoBa/zEuw3Dn3mrjzSFd0wWuSlJC796ncGU+UiJyD5/klVMBkzEYlPxXczJ6eqynN
	HeitfoymLsBb77Q0yMz6T2i1uSXeZe/IWY89K/Cq4Q==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr22231249eec.11.1795916864695;
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 02/33] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Sun, 29 Nov 2026 10:47:14 +0900
Message-ID: <20261129014745.3375923-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

__mtk_clk_simple_remove() only calls device_get_match_data() and does
not fall back to platform_get_device_id() to retrieve mcd,
so when removing clock drivers which are not registered from devicetree
such as mmsys, mcd becomes NULL and should cause a kernel panic due to
a NULL pointer dereference.

Extract the descriptor lookup logic into mtk_clk_get_desc() and use it
in both __mtk_clk_simple_probe() and __mtk_clk_simple_remove().

Fixes: 252091242404 ("clk: mediatek: clk-mtk: Introduce clk_mtk_pdev_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index f5938672ba20..5d8bcd09c9b5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -466,25 +466,34 @@ void mtk_clk_unregister_dividers(const struct mtk_clk_divider *mcds, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_dividers);
 
+static const struct mtk_clk_desc *mtk_clk_get_desc(struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const struct mtk_clk_desc *mcd;
+
+	mcd = device_get_match_data(&pdev->dev);
+	if (mcd)
+		return mcd;
+
+	/* Clock driver wasn't registered from devicetree */
+	id = platform_get_device_id(pdev);
+	if (id)
+		return (const struct mtk_clk_desc *)id->driver_data;
+
+	return NULL;
+}
+
 static int __mtk_clk_simple_probe(struct platform_device *pdev,
 				  struct device_node *node)
 {
-	const struct platform_device_id *id;
 	const struct mtk_clk_desc *mcd;
 	struct clk_hw_onecell_data *clk_data;
 	void __iomem *base = NULL;
 	int num_clks, r;
 
-	mcd = device_get_match_data(&pdev->dev);
-	if (!mcd) {
-		/* Clock driver wasn't registered from devicetree */
-		id = platform_get_device_id(pdev);
-		if (id)
-			mcd = (const struct mtk_clk_desc *)id->driver_data;
-
-		if (!mcd)
-			return -EINVAL;
-	}
+	mcd = mtk_clk_get_desc(pdev);
+	if (!mcd)
+		return -EINVAL;
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
@@ -668,7 +677,7 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 				   struct device_node *node)
 {
 	struct clk_hw_onecell_data *clk_data = platform_get_drvdata(pdev);
-	const struct mtk_clk_desc *mcd = device_get_match_data(&pdev->dev);
+	const struct mtk_clk_desc *mcd = mtk_clk_get_desc(pdev);
 
 	if (mcd->populate_children)
 		of_platform_depopulate(&pdev->dev);
-- 
2.56.0

