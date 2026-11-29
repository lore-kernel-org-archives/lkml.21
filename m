Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916874;
	b=w/Dtx5mAWFFiNtds6WIexckLaK1camrWpSzuBJgTl6c/8+Xvt0r0AIPI/fAlcmsYrYfP
	 LVbaIVmcr1L3+6yyrA6AWM/yt12acE0opDnBO/4LalyrWSQeYznnEspDEsEDeujvYRDK3
	 VmtG3Yw8M9iLgeysrn8rkNauEKhOco9YOgnQhrF3zOBuqha7cOKDGAtEjlViBRyG6Kkwf
	 PG4Yl+RISE4uU1nrOcyDsOV7y3S7DEbZMLg1IOX7+BAY6YRZqy/GA+dOcu+MF3AS1bCv6
	 8qtIx1jbxwL5jEN5vMRkFalBeHKdY3KlhHWrE4sjcqU7bWAomrHZsy3CdNDyB2I/QRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
	b=TU6S+y2kA0o+ZvQ2xmU6xSGji6fke3Ld2obFY/RKYTXnPBC4nIB9A83ekibGOBZMxV7Q
	 wRZ5jTsUu0KIWk74RXuZ/quZhamCQo5geX/cIE3MEkX6uyiTIRZgVSaVoQhZ/FshTP8vh
	 Gegq+iQLIyAW41mR5gRU0r+XOgjBUs07Qv+b4T51kvIhV6tLD+ubBTvOkasKTL0D5BYIY
	 saeVd+RrD9Hd01aVyvrinsODzz+A/Jb390KvLPtnu37eDvx0oCNorOakZtTPU/i9KwmTh
	 JuQridienz+5Wd2fps66ohJ7wpLoisSkixtpZQ+FoMl862eVwRP2G7xeWlMjjKXTSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AF0606A333
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AF0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392999eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916873; x=1796521673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=r8+1jDUXR8mxuy0Ebzpybhlf8GYa5ILyXIR5Jz+uaFlLQWioX/fjqN7EvYwe9dXdiJ
         pwXrcQLjKG8M6jIgYzYwD24tVhqtS/8fHgmMyVsoj7n6CMglKEkp74P2xif1TFPwnEBc
         BySnKFSdH/Pwy0zNeYz0C6H5Dq54e27XkADJ1q5LkqGx06jSy5gXfAkia8zxd8ZJYdg5
         W1vWSpFONkXLth1iaJqXWasO9dA5XL++pH3sG/RObE5YwTvXYcKNCA8yUkY6HEKQhZQ/
         gzu+3LxgqALemtGqm6yn9lw6p9m7Ll1wew5dWAxDng9ZiAfrEB26KSdrRf8T1V7o68W4
         oziQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916873; x=1796521673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=KmvujNwaGdYeFUKpZUQ+e2U4nKsMEDgmhVeYYWRKk++1tDBQY0keAc1RwVqeyHIvkr
         kV8g0p3G3Ev2kLpCb0AzbBcKcSw1OxpX24pYsLWZaJs2mVIlz+IbiND0x1Iri2vJRvOh
         gtttEpWcryOzNqz6EkhkH7oqybzaod9IQwQ81tF67r6yGxrCfhTBSq0X6rlI/XSwIEj7
         ejPm66XHNyKqBNPijLU788aGPV3K9yPKWmLdj8260XAuJ30D5U+/Xycw9+4Oqt/9OOsf
         89TPybUssh+nC0JiYGh2SG13fYaUOI30ARPuRbo0bwJSsb8CoWwsXObp2h24XNslyhmq
         LxiQ==
X-Forwarded-Encrypted: i=1; AL+hErFn2xd4FgycxOdJAIJuxTVbNAtTYC3rSDgyfoq3W3umsx2S/zILEeoL+dfAUT56EOiGZ5SVnBDrz+KkLv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gAenYZsh0hoa9uC9r9bmlp+Uck+StGCYdMr5L/3n6YDHy9uII
	tn+vlvaWYbXAAHFzHscSbT3JQq4PBSdgR0giSRB8Fc42MD9FiL/axC1I
X-Gm-Gg: AZFdTZdAlL3vOZ7TUjvW1BEtinHDZEriRGnmWI7l/w8RXREagoHodC1FDZtXionwO1a
	NT9omblNtMr5/27dy+vWKL9JuF/bFabqO1u8Ne7kCFzz03aUDaLgt3PXKhj4keDpQH9pYrT0xdP
	UdDt2lFxEjZ+wUn7PMNsWLNxKg5gXa8gV3O89eBF2e34zEt1QtXeiCIUXke5a2o6GYWSIYNkA0U
	WTpZWvq9azZtBPdVC5cDs9M5DoaruE6A6FIc88b5W7yUkBARFtWzf2+B+3dCuHoEUD96t8UVhzk
	XUdmf3G9PPf/G+kTnaKiqcIdoPpqyl/9+2QnI0Ot89HiepSXroLbp88WTSVu4zNHGzJ/FHqgW59
	ULmu6ALuwtrtC8l5dKFlQs88XgX56xL0RuTyHNz77j6ruQwrFfWXRyOCqf3xcq7bK4XVPCWiVue
	KvaI7AYgeB4ev01icflrdgVJatBbsYLrKjfihWpvt2xEoFscqmIxIDYqKSa+VmhtgoQBSLynIzJ
	VyadXG5alETjNvzqt5G5sA7GOezB4mpH4CqYURFwgD+SwnZqV2skgb1F/OshSzMCySKpaI9MxpS
	AHll6uFIe3jDdoyqYtNSt7NeOmAIEIAOHQ9jj/asdda6ZrT4ca+mkJv028WN1do=
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr27453887eec.28.1795916873026;
        Sat, 28 Nov 2026 17:47:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:52 -0800 (PST)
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
Subject: [PATCH linux-next 05/33] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Sun, 29 Nov 2026 10:47:17 +0900
Message-ID: <20261129014745.3375923-6-akkun11.open@gmail.com>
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
index 604d3a7d21b0..d09efe7eb2e5 100644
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
 
@@ -627,6 +635,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -675,6 +686,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.0

