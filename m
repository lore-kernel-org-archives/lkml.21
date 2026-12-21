Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860725;
	b=WprtENpT2ZlAYZTMLSOOMVu0p+b2wiF5zkPrEArR6OTkPyQ07ls+nmEtoNQFLNFj8C0P
	 I4VfF7jsnB357Hjgq5wv3YL5x2aHBXnN23p8Y5dgdBjfUwf8UL+pMvTUWJEyGi3dL5bOV
	 9rI0K18UiaVuxO18wpeRnItmgaFUmyDMM5rSbLt4CyVn3Rlf4IuSyG8fguTfFLCn078zc
	 ilbjKm2v5vq+W337z3utP6zLnBastXnmG/a0eb/0/jG2Y5V0bzTRzMzP4jNLp6TmYuYba
	 9QDRCxMULxS8NpuIF0vzjwYqYVmeFc0gpCOtv5Aq1FBzhQq6Wib12f4wRM7HM7F1JBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
	b=BaiXPqjMjy/wXcJ1QhOHwp+xik+1MhRwZXW3bZ387E9aARE2tfHX6xQNCiYZVV7FHmXN
	 91BBOATHyWf+ZieDTHsmyGFO7LocoUePS+qDtbeL8UJYbQ5o4SqaW7Qz0A4YxYMPNq2Xh
	 kTeeXyPsgl97esHSdBeelnToupfMuM6JpIMejPs7vOMqDQg1o/ykK/dj0dpc1FDk1r3ku
	 aGcscoRNjcVvsrbYjrh3JDo1jG+Z/LIBFcTwHlzGapLcYYRY18YRv0mgujrZtvsI4FHGJ
	 pxsje50k8i3fmSUXOIuo7FYtdwwveGYVr3PfbeLrI5DmxVdsafsJcHOdMZcHnccw3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E149606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E149606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1590121eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860725; x=1798465525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=gCHwC5POkqi6s6STWzt2X65FGTI7rn81zqbaRFh0qPCBs+i+a8CGVZxS77/dw+NISG
         /XSjMz3LZsjPlgPV3FWqJExeOG8xO3hia+dif81UDig007EY1PEWWuqXsZNvoehA7nSi
         vTekuERgJ8PXPF8N1wUSkygP8RWhlv1OwS9/BtAPqxf/NN0md1suZBpI0qXhjxcfX14E
         25culEP+VzSVW1bsTr2FS95i4L7+0FD0V4Cc2R72knQ9+SYRRl1PCRwwmv+tFmFbI51O
         2X3hI7wWI3AJEciU+O00ZjFnRV3H4Es2FgKc8ba6TSN2QcSDRqpKl8k2amMhxJ5puiOE
         G/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860725; x=1798465525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=lh+/LuSkNZzETwJfO697oNpaQS2G29KwvFLWspX+0b+GvtCh4VyX3Ab72HeWD16WxH
         67Z8ftHP+PrX2fhTzVC79O93QkmN/zlsEaOaYH7sGB5gnlCABQgJbH39V4QvG9vy1Gep
         UddjLvhYea4MxOLrxC7ySs9dE+ssLxN1xo+dTaaTVJPi2HmevrXqhk0xvy3xf/hb7oe8
         Y3MsP1sIky7Rui2DsJNpLX53Jw8qvWRdNaRK0W5zL0eqDztDzmA9lFGveu7NWkRf8emZ
         JimIg4ADYtnee7ZrHS0pm3L8m+sXyuDgfw5X0VCO5AdDvF7rPpeBJvaEDINX9+98MftH
         6fwA==
X-Forwarded-Encrypted: i=1; AL+hErEGZu3dOQBsvOOp6WcxoOypHrYHMz/9U+cffGExs0e49ex7K2RYntKt5mk1CwVvTSxn8leyS49V4CE9Lzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU/AGLibQ2u4Jk6QK+4U+NTyjPdXzsziNAjamprQIQEMN3S1rj
	/gtIdXstzpYMtgj+TuFuTpS+yuJQEr3WFYQ8KWpWqAKZzXGg2Aoy5iXM
X-Gm-Gg: AZFdTZdkBLbLozdD9IrP9jgtxJMLuAUJ3Ywpaj40Mtvq6Bsa1l/iY7lGDCol7UJDjYW
	w9PEzpN5XuCIhTrSMz2ZD8zqlAMsclOfnwfeDiVOekdCeGrOBCzx0pKUZ8p+pHApqNiiPggmXTM
	5VeySlgAdcLoyco8cnKrAYNjPorxOAQswNrwjBLacpyGqTN8iRNUV1fAf7PVPHKSDJuRQMnYFh2
	QPTT7BIViGdsAhLx4ewiCTdwfBaGi+8qEsuznQf4NIy1MS/t922DlSXy6O4dgYqx1dKnW2fOmV9
	zDR05jrFbKtfH9CLcOJ33Vwvu2ZelACUM8ab9lbzAx89tWlW41c8pUiTAsCSBDSCU1ZZEXMgPoD
	a6kYaoU+Nxr0hayQP0EiTdenf5utUs7FkLWSW+7dkLMdqsEa0ALPuMK267FA+HPYzREq62AyVX1
	dth00QGO0zG/0rpn3sKgRsCT4Kg0uqGcCmtFxQm1+8y7QIue18oqRfO3urPi47RDgQD8EJVuyDI
	qHdqvufIoRPXJYnWlyZC8NQ6K4vaoMZpKV/bPXRkVWzmTHG+19bcU/z0hPJ5rWGs/evRkyN4ZPV
	QA/a4xRf9SK5J54ISMCsaFQuR/oWyR8sqUYXpTrBTv7Alvq7puBjK9VmaKZpTsw=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10171968eec.30.1797860724509;
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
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
Subject: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:00 +0900
Message-ID: <20261221134402.3672780-17-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1

