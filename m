Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860683;
	b=YJoXFTyqPY9cco1aLNHAwa9EyDy2bCWtl2zqnK2dlj0DKFY9gTw0vG72RDdYtcxZQu8p
	 lkzXY6C4ZvY2MUJLpodVBrzaxacvlWieOW+oXZRK5a7vliQnNumAWDgFa21sZxn/iNMHp
	 uJh4PmfMp9EXN6YWouNjvm1532bNmHcbzIzOR9zIJx/eIgxk0WHBMbPLLEcH/RcCwqiSm
	 OukEgTKSYD/0mlTdYjnD3d0rBKuwEdzt9O3rTi3CYe+HisFw1GdfuZssarxv3Sl6J0Jcp
	 MOe27gSAAjO8vrrtaT9SVeeM69P20sEK4cb1gmEAKDvgQpeqalxw31vvv0v4uGfli3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
	b=bzcZdw7eU2B/TAe/y1F3GGwaZW9k49I+AkdALuECMUQJfZblpf4GR94Gop9tjwJYFczT
	 dyy48aKJooYm3FEd5THivkp5sg8kQcHIF95Iact0pw6+IUNby606ZCUyGjSM3r1uQlljr
	 KlY7KZ3Lam6VfozKcE/HX53gzikq0v66YjtZ/lGUTvX8Wx965Q5nY3Nym/ny2CRXgA3di
	 8/WURC9W2AvyNNOinCKci13saAZzVrk0G3SOdQkc9VGYQd7TO/LPOrOxwhQ4xjB7A5fbq
	 gX5dZceUtekDwPJCrVqbRBhgBf7l4kS6DyqIj5KBFwa03awAzDBoCnBMFM7Z3K43dNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E537606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E537606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982983eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860683; x=1798465483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=zAFrh5MGUyy3xK7IZhvvgHjdOmsPJ3ifOqLadEV9VRK9WV+4SZ12diIhxUqTeKhCeF
         gBuWmlNxyEgBRUmrbwpGwilI9hmjo8wxGXnLlaXDTYJ9nVNctFRmj8aTINzs7ApGx+nU
         aMaZQbtLY2JdvVjz5vcGaLoX5GaJgfBhDy+x2+imiTwNM2gPV+FLXLEWNsn1sCHn8BSE
         3gTtUMPxlcF0/BWmqNuKFLG2IqEbmW9A7tDPH3VxN9R6OI1sqEZi79VHWZ4F9Uw9GTyY
         dAPMJEQFiXwoBpA/toPkopsvILqBf7l6Jse3cckdcibzYd8Jv94uzV5psWyBTpj1Gl7V
         /2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860683; x=1798465483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=vyUzCPcG+5t6EuqZjeBLy/b3k0nBHRLJniXGYyZEihYeSoCJiujKFyEqouC/96MYVT
         3ZUyFTroLliOnggsZdSDbhspD7G9X15ddc/En4bOLWTutxrQxT8q18UjGt48Vk/W+LkQ
         9dwFCKNkiu8DmwlCzCaDiR9F64QoFzTxPOBTjph1EvB94Gm5Ro+q+mpVgnQWpWnjD/m7
         QWlx11QeXV1VE6ZSHNfejw1/ffChtmbh5VefQiOJEEUdcJeUFPdIUqogoAqL0uoR2ZSX
         k7ehgDXXPMDN0g9KH1+GiK/LN3s4UUCpsZ+5sMSTklLUvLe6ATxTbNIPqTum9Vuo08N4
         3auw==
X-Forwarded-Encrypted: i=1; AL+hErHKeBYH5ZpFpK/vhq25w7RlQSckXecDvi9GqUX6nVBoOwEIogJUsi/A12Vaz7Z/AI3xL4mkydnPceTmRo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaD6gpjzw7/4OvfzF8TZRmPyKf4VVtwuz/JbM71/UdL/pQtcT4
	nlXpLJ4K48D+bxttjfKNSu9L0N309ztwtoN1TwlamqQ67Yo+LMb5x/kD
X-Gm-Gg: AZFdTZfai0WSMrqfVgtmAisxHxoKBj6ZXsqZHhETXIL9UX3Pd+U6wmzYLmuA8sFQBrY
	+k72m/mgmuYThIP/OQOTbWGo0TiP5qX+MeXbJaPNwAZeEBxFOk5wICi/JFAky/FwK/xM3Ok6Lc9
	Pg+74E5ioNt4xsxKP2XBV1r2QeB7ks4ywLTa43RKSpZ9KkyeLdtaApyl2y5WtK11rFq0HmL9RTf
	Uqaubp43EGMwiSyEKrMynsWG5k+Z29S5L7x/8JqfW8+L41a0pJEZvDjrH2OUAEb60kJIopAobRm
	ApSACq4MVecLeAbYseeF9Y9I6oorbO9mFzneAhPaQMJxqwzNkWt0w5sDxset0xXCheEnhSg4/Gd
	3AfjqUcuTqL2Ft/CnDGDqwe8Bwnxa57FtOYreJFyT4Mr3VVedJo6e5TdTDzHKT2233ZC85ooLhn
	xLMsxKYj+ko+aYfMBkET3y+tFdOFEIQ6S8Vp9XaOCzxNwmHSqrGi0BXLM7OjPdYoTnRgWDUdXw5
	MUdH+Vv/WkxBRgKW5vXrXKaox9/ExOJEYsrp9vo1S50jMjKQ13OQHK9LrNEtk5agH5YObuc5G+e
	ViC2uGAKusrPJzPT0z+umEx10VS2goVyRQtsEUya0fLFDfwK3np1HRbUDyuf0DI=
X-Received: by 2002:a05:7300:7b91:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38a9cfe7f82mr10319285eec.7.1797860682567;
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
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
Subject: [PATCH v2 05/18] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Mon, 21 Dec 2026 22:43:49 +0900
Message-ID: <20261221134402.3672780-6-akkun11.open@gmail.com>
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

The MFG mux notifier is registered through mcd->clk_notifier_func()
using devm_mtk_clk_mux_notifier_register(). However, clocks registered
by the common probe helper are unregistered in its error paths and in
__mtk_clk_simple_remove().

devm resources are released only after the probe callback returns or
the driver's remove callback completes. As a result, the remove paths
free struct clk and cause a use-after-free.

Place the resources acquired by the notifier callback in a devres group
and release the group before unregistering the clocks. This ensures
that the notifier is unregistered while its clock is still valid,
both on probe failures and during driver removal.

Fixes: fd9fe654f41c ("clk: mediatek: clk-mtk: Register MFG notifier in mtk_clk_simple_probe()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..d15099b4cab4 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -591,16 +591,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->clk_notifier_func) {
-		struct clk *mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
+		struct clk *mfg_mux;
+
+		if (!devres_open_group(&pdev->dev, clk_data, GFP_KERNEL)) {
+			r = -ENOMEM;
+			goto unregister_clks;
+		}
+
+		mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
 
 		r = mcd->clk_notifier_func(&pdev->dev, mfg_mux);
+		devres_close_group(&pdev->dev, clk_data);
 		if (r)
-			goto unregister_clks;
+			goto unregister_notifier;
 	}
 
 	r = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, clk_data);
 	if (r)
-		goto unregister_clks;
+		goto unregister_notifier;
 
 	platform_set_drvdata(pdev, clk_data);
 
@@ -628,6 +636,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -676,6 +687,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.1

