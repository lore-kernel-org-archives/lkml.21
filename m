Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860734;
	b=gWkVyHcnm0IBrH4gC7sWlSa2AQJPXJSQCdVc8gP2doB2TvDhecVXUD37U4x4YUR6rNyt
	 mDbE8cWMMdR2h/aXaQqAhljyfygXD71XrKbsS9YO078GiwpLWG3EHgHHnL+Nc7o/vfmYC
	 8Zz27VljUT1Blz7v43g/kLVtXUpV1DAMjKk6bW6K6/f7gSBMyHnXP7oW+kE4jaaz7rTE4
	 QAbAsa12pmH0t/jo9hrlVRu6PxRLvzW4UmhjsWi59L2vy5Jh/VYBeYghaMRz9qddS8Ygx
	 D3G3IXJckm+8ifG4F28sJK0otjz6obNv0eA/KJdjf+l8cBrwP474VhWZwCL/Cc3dGDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
	b=b/FP6PxEJfoq/bK9GlEPcV/Mc5cNnYoOvdMdzX+JTKtSHTBETFRtJv4QaB+Pm8aFPLks
	 rNsaqoVv1YxcGOzQZ3bi34IY1D9IoiTb9P9AfNjGaiZyZfRTSQh1t4IubkigApKBhjJmQ
	 wZbT4ARAPe/iOYniABFevldxjRZHcDmk9wPpcsQw/fPhimNJ/3oyDOtq+Ztu46CbyV46I
	 YQUADlq7DzY6EtT9WTUGEbkZiibnWcbljnXKJQbft7TamScxj5AR3/Akt3l1FTRoh63c4
	 gC8DlYpdKks5l9GjPkcsPlPLJ8Wrt9QBwFjzJTK0cmCwgawh/evuJcHmmsJp2aTpSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m84zPdkc;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2574B606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2574B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m84zPdkc
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab585c86aso1400812eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860733; x=1798465533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=m84zPdkchx98NHFBynqdiG1mv5qk+F00cYGxaJY1G8JaqilV+98aNkcb0onxFiRqfw
         8RX1Uk4jM14v7k6AFI4y7fOe1x/dgf8kSdtZKmFHH+KiUDF1ULWEqb6dy8YC0sYY5d1/
         WX+CylNplAIrOwSCvRtOim8RpubRBVpIOnmw8xH7azcCTXz5IDCGR2e8QJsWEcyN7Kec
         tqHCpBEoZsd1tsfyT4Er4JZsreZDz/ytm9Dj2Vt6JZuhvqvQZY/vX1fajA0pDNB5MlHE
         wj8OdR79bRIZDtgh2c7Z2ror5oCFawAtrN2FGk6weWgPG6H0VnxGBQ7+3kFUZNX6sDp6
         HEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860733; x=1798465533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=zIWkjT/exGo+4yj5tS1QohcHW6CUvq489GMgVzd/FaA3rAm8Ds4Zz2LAkbA2d8crJk
         8vvuOeWZQGgamdUWxXrIXFSpiRG+Njs0bGpuGvnaRPeCsZ7Jtizj5JsrWpQcG9MzSdOA
         Z0ZPueZmgOZTIPkOvo8FWRCcA9rBpJgXi03Pj1n35uOB5oOQFEAk2IEr8vpsKvK4c+CA
         ig1T+/OP0WKEG00GsWd5Wn4HTLsW8xpaaCjnUQ4AJoT+dMvpljLvry8OoedX8EopV1hi
         QjuOdWZyZY1X3IUEieCnSrxWL80zpFPh+2y/NC+a00mPbjQ6lcRsUHTtpZtZdEShFRq3
         cZSQ==
X-Forwarded-Encrypted: i=1; AL+hErG4iilvA4KG3WDHXPWFXvtO47lloZTvSB89BgDLVs5HqxMU2qsYRtppGlg/WH0opFfdxeh4iFkF+kyqSq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1K1wScEP0V3brewlTgJ4nyfLwTmhjfzWQIo6rnUuKRFVNFYCG
	6voQB3QWcCWz/HFRA3es8fLabU1e/RN7R0lO+7FBsD0rf2cMcFwove+U
X-Gm-Gg: AZFdTZe6NNWewmgNwAdgXzkiskPbVDjxBJfwWBjuoD5LHWT8i7oC8iGpOCFvNjlzU5T
	ZGoFoeJ05FoOpJIYUt6j+ZxKSvo6TNhfnvuCNwoaahkik3FCFjzzZ/+5T80zcSjtgc8k7EFakg6
	Yv9KqqkTTBn7/adBRfPnnuYw7juKaS3Hf7PkA8L9+3bRA76EaSU6yXlFj56RnCcc9XR6EwFk+YF
	IVXuz7muRHDoBABEEy0MRLHplTwvkM/N3uciN5g1UGTX59xM4IdQ2ZoU38NyuX4Hx3IFaNtP+me
	qYmSLB7LXWLVIluhGM7QRZ3vqm3OMG1W/IpFghIXtG14gyz0Is+mwUzvL1+ZgOGGN9MXSSvi3Ck
	qTOhOgSFIMvDOE7SGF8PoZ0l5mzLsv8dDz73l18eIrGBaSefdptJXWQMNFAr0UEiGVn1lX6ENOo
	zR0CDfpqXtFCcfa5XDYIH4+hGeqyemPsrAv3/aXkDib8cr8iTHrdUu49jznDAfcM5StwfGNyHXH
	bvLFSohhKFsJaf3wOt56dv7iJuch7vqp6afoOkS08DiLC42MflWuxFZnd30sngAvT4SeUaK+oXh
	mnoLmWPCQEcUzNTi3XGwkcehPbfAW/RZaHPv2MgZNAdII+Ts3fq3OmEicJUQdqk=
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr10078289eec.4.1797860728694;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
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
Subject: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:01 +0900
Message-ID: <20261221134402.3672780-18-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.1

