Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=dpGPcasTAZ5yJs0NKLJJENuSozmDoZWvvQmEFx2WQCdaZCBG+1svMZ1zVUOSBTYW4/xE
	 Da0DBBgzGhy2fyghbHMlBv5KvtsE6mi3eYp8T4ZHrgZ5r8Jad2H3rQID7sp7q5raNTDjs
	 R5oR4v6oruet9VJvh4O5evo67qPWr0J0yrveF5AgKPVagi6OzMAYtSTaFJhZX4jRXobU1
	 NCjnKiYubLSYc59A6EsaRzP1XKZRTh0Xj7fBNuNbr+/cpvC3Sd4RbMmfQrMmge3nOAGYc
	 9iMGhBx8mlvl2MlSz3Upi40J4WnPTF9oRfaJq+3XfKZ72ED3/FaHYLaZ70Os33wrWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
	b=cvfTElj1yXEI2cK7cZSWoLscLtlVx6lNfyc9lyP9E+yQHkXMrzG7PwdvnhnsCWXLDJsI
	 mW/1Utdtdrn5OY99VJ+nsNX4yRyc0mY+7B0alTcigwyGvkTZDEXLytelNdOTLzaBI/s0U
	 5nduDzTGSP+tLMs4j/yDghj5ctWHr0WJdw6NinJ369Lqk4cCAflkoHWdgO05CCbpXmsZa
	 YQjof3gUWDdkUB6g12Z8jVhX5W6lVYgYAp0+sye0zTUhvry0NN0Gf/Ff2Bm6DLFV+gs5a
	 pVojys1zfFtCZdFfy8PtETjV6QYmbYi9EHVbxjyQxYLeamt6DdCHQgo4ni5RkDdKdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F4E606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F4E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso7634316eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860671; x=1798465471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=VRzD4ESzoYt13NwzggiZEnNjoQHdwE+fcMpcvdRmV/kjp4mQg0333iMtrnaYjhxG8W
         rDfXTiYzTu6zwtG7l38KwSRlrm45r5npFxRFffijxlPJGwQFwRuAWOUub/rlLnUJCqB7
         +HDQLFDnqYZnyKN/Mz7xe6dL7P7zfeV5RWdaWom5n4N20YY6U6KNCPvOjGwGFUjkGYfp
         mOLxKZniqjHQvli054nX24Pz9TfOn4slA71NWVRTqgOVyJcebxevGZYwHIw9wSV3cnZf
         sIhZE1umFvVO/gVNKsK7vUEggzNuH0lyIaTLc5d6zWOjq+N2MuK7Oe49szHRGVelcemS
         jafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860671; x=1798465471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=APIDZrNsjgW8aBBPMUVCYDSYCFktWoxXdgadsBr9vCGeThwUUq7Y3ZsZea5fmzESDp
         Hi9u/+avVfy7nVDAf8ws7QxHyKZmjV8qlA9DFVsr2TQzxv/LDC5M9vwXUdoeZXwbUmou
         0peCAjmreU88lvB0ETa/aW1Iuay6+eVUmLBQHus3ilEwSeZBaUudLEA8OIwNqS+UpBUm
         +4KirdB44shFnfjEwxxaY7gDzEepDuxMcRSY24MCa1+EhSgCBnKxGTIsKM+ZFzH+qnJ1
         qW9mQYDtIj7Vn2PfV8D2MRkuzwl7s6dy7Tr/PtxEkAyiFfhV0DsSpiE4zVndezYH4nl7
         9ENA==
X-Forwarded-Encrypted: i=1; AL+hErEIs0EqU+y/RNFtYpPFsIoK8ey4WU2J5l8nnnJdDNOXH7bAEpcUlkLhS8llJhS6fiC0ANd3BW5LCbU+OY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGWt/tD74HtU6Du6nqF1OMPA3Ohk7vlZt15+Xq0xNAlE5SRSmg
	6bDjpgtMxV/yqgehr9ios53qfunmlL6qCpzf8zZqEn5vYQu1fF51UeJE
X-Gm-Gg: AZFdTZerYgjb+v9yNwRiIexz5Q080XUs3KpUF2HWQZspxr8d/Pk/JYLEHk8mXEAbyW3
	1QkKnV4fbIAG7yPtQxyff0YV4WIlIrqdIywzzhYXpef2duPlRPa+Hgl3WtZkXUc7sF8j4IQf6TK
	Nw3Y5akatK7la6gdr8s2Qx3KLlW0VWbsoatDT4OZiZSNPVWBF9jNuRcSm7g6VNrOcm78y5bcqz7
	ePio+97YwCRD8QQVhWBAudYgqp7BJPKi7Q2ieYvqg0NjrgFZqswo3S02pO8Y9jguCa6W6NNYPP1
	hDMvIUsOf38oRaUVYLBfJ9I6Q4hmiCfkYYNbmlZby3BmSVWOloJJO2qz63U0mFdUBZfWkdnTKcW
	z/3veruRZtgHegnNRmu6xUDf+0MeCivHZjADLXcD/KkM0MU8yye7m0YpgRIuOxR/bZfvRX5xc88
	71u+F5xU4Fy5VE/Tq0bCb4Z7ukn8lFZ+bSCd8DhDXk4wjfOUuEoPnr9trtxTJEFwnyXiJAPoQYm
	DuFZHM1CvnV1Zwa+haeA5j++Ie6SPmT4V2Ly11293FthCnnH2B9uuUzAf3BmCQN6K9SMnu9Oqxa
	f9kwQ2eyTyoL/49BgQ3ngM5e+lIvhMyflTOooVupN5FaNJOvBI4VTJaj4L70ZG8=
X-Received: by 2002:a05:7300:f691:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a9a024865mr11048535eec.1.1797860671040;
        Mon, 21 Dec 2026 05:44:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 02/18] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Mon, 21 Dec 2026 22:43:46 +0900
Message-ID: <20261221134402.3672780-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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
2.56.1

