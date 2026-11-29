Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916885;
	b=OXoiko6WuU1sV8102D2MrF593ec34psfeKyMfguuFKAgJLuRTHKD2G+YHUIr/eWyMSFT
	 s9xCBnFc+EJnPHuvaO5/UczrVTRPFxXGhAhAnwKa0TKLoYlJIfTnkkYbfSKy4u7KkXkJn
	 r9h6cOXciCtb84BQInNsG8zCLPpWEr8daoTa4Pvi/sjIYnHWAa1ZRVveGEARjNJ9NfFqi
	 r/aNhx3TxzcS4EVj45D5XgFAt+30hauKeZ+Kp+E/wnCLp7GljqxbhFmW/Fa7wP2rrlqOz
	 KQSYKFs0bAUhPAF54WuLVcFhywPHPNPLCVd3rxtgwEUztAJdZjXv5ch4zEpuvbUSkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
	b=1+KjWg/u+m/FZfxBgfcrNfFLdbPMrCIs99P9n03D04lYhHZC1csif9b9jhj9+Aza+ODq
	 6pU5Vya5E/+w1JJ/FgD8ZrmaJXO73OPxxhRGH6wr6FsIY8v0nvl/m0P35DWV6vQby0pnJ
	 J9m+U/zXipwom7FVmclQ1focn5vcV65qSLb5MqAy7Z/QHsWjsQQO7GaHXZQpX1ODTC0OG
	 OTahWwCAkO4oT1lB7h+nYQnNIAyG0iVxOYn/xS8Ql1hPOiux4+Z3OHvSEGDKkzieq5foJ
	 ZSXqzjxx09C5kWUCinVTwqn3aBeT92ER93FLDdsjkiFeuA3NX/rE+vnn/cFom/Xo3Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB722606A326
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB722606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so12311343eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916884; x=1796521684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=UWRGIPkIuozW/LU2urNatEXcg58DKty1UUNRIz3m/4gq7Lc7d6oyNUstLZpYwBj9N6
         r5nYQ4Mzdu3/UKlhOHze3N3i7hyOl38Lb5IG26lFD9XlBXbDTvuWajvt6fEUTIWAHhlP
         wPPN4vhazWSRvED1R/R6iYhmjhtpiQvt/hALNGasKG2mQ/eA2+c68azBBahZn/WbvtMg
         RmkT4hSg4QBK2eikTzjSZHuGt7xHrfeBIFNe1evBT+TjJq3uFU5LcuHV/Lybm4nFEuOs
         xUptwLYzM8IZG0XTdTg5PewRRCwXJLirYbyNYcP3VwXGVOJQ4viYsorTkJQJibZX2cze
         lvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916884; x=1796521684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=t4qjTo/AyGwcwdLGJB9Ss49sH8u0RwOxyDVewuSwXuHbJuiyVZZjyWFpEwZhfmD5Vb
         laD9Mwnxt0yL0TtcEyxAmSkznDWfIkTiyCitV5JhXxyLjPbRQx5KrC/UojP1RMec/TFE
         vP+mq9hOS8AlgJ0xb4OKt5AY3xN1vRHxXuwjUaCJxVmmf/HKLcxhGaASrrn6B7P/Jpg7
         V/iQX5vBGw8vVvEdkhv99EzX84IXtsUyJiv0NQXOorRWACMhrMqzIiIP7r7Sm+itbzUM
         sg/3C4sU9fz+0/PAFjbrR5RBhCghtYssn7mQ2qjkrMSEt14H/Yu7XdaW4addV6/WMafz
         RptA==
X-Forwarded-Encrypted: i=1; AL+hErHv6w1fEx7B4dCVZnGH7yf/iVUocQ4foWF63bbWEcyHgTKIg5uq/g4KLbEw+ql3LUwk+u820vcwFBucfAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tQUJYJWWSLSeJf15/zDSB0mJThc1H13iL/6fkfiLWkvh/d3+t
	1fUCeHl1t7qn3VEnE5tggIuC5ZklOp6wzifkBZ+cvSxAYI9yVfI518id
X-Gm-Gg: AZFdTZc1qCIGxrCTlA3V4JEx8HbgtgErUXpQaBgPZ9Z8TSi+1VjU8NqKsDZCl1y4KX/
	BTGkZeq3+c66oTo9nx+5lL5NoBa+FyTVz7ifObNMy4tl5hPz4E3G/X8w3YlLuT0ngTBTK/5riJI
	RdMlf3AAzwwLk0YKC8Kfd+NfVdLebRZuegFIOkIhfv5s94rqKI6KCPsJFTBEWbrsge9mjFRVjEO
	7YP+6ViHy4hLDjtKlYWDBtzg7sm4a4JS/vkgl06BqRWHsfP/HQ8zIBIvkvbLRscCYwI4BQc8h0i
	VMmUEC5LxSZM3LhR/mQtpSFb5TgKBasLf9gdpc9CkmA8QytB7nYZ0lowmrNaMwheDFk2pIIqrOw
	z+QWWDA5bo4KQe3t7U2F57NGmD7L6hYVAOMxzh7wra4yn/A3JzSo3LAxgBZlIEo+L7sQTry+29z
	SkZ/VY8FQ9tQG/v/pfB/kQDbg+R/ZJzWPJJ/vJohEk6m/V8duFkmo6hDMD9EdDmnackgHjKIi0g
	/9Pw/Nb3JpdHODb+cJ4DO6+qrQs18HYh1cMO6x07b7KuKLq7BQSU0br0vmgULal5Sg6bWtQ76IX
	CVNdWlCC+M1pkw4ObSSdIotsjlgTUvtzAAJJKq57XQ==
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr28013008eec.4.1795916884067;
        Sat, 28 Nov 2026 17:48:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:03 -0800 (PST)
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
Subject: [PATCH linux-next 09/33] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Sun, 29 Nov 2026 10:47:21 +0900
Message-ID: <20261129014745.3375923-10-akkun11.open@gmail.com>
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.0

