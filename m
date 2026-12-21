Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860676;
	b=W2q5353sZ4wfywimXgcgTjC2jwKm4TryGNy1gSAayaWbCN4gb4IpRDivpsWISSJzLyw1
	 UYE9yHKcMEeRz02pRKscQibvZEwM3YLbw2BL7o4pEtO800KqImqjLHjo4jYOtu2fIsFdV
	 b98oYuVydywc7qHZVvDs2r6mXxaEad7AVrnH2sQrtPYdN8aDTkWKlvtUh4p74ZvErrm7D
	 Ecb8YEHp75v5CUcLyzOLq/WR6akihEbkTDBrAU9wJvRvji03dN4xDttE289xXp7Z7Ijr+
	 3EpUeAPDRm1TSNMC95AeD5l5SMvtsq/QNog/0yxibsR/e/S302Mbg9f37hb2jKt4Sgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
	b=F1lGpBOV1IiAcPoUEFmXq+CcgeThydGqVmgiJ9z4RrXOMQ+KFbnSf4s26muxcnDpucIu
	 cAYY4EcU3zx9zqnLeui4m1DpI6zh71pMHeU6L4p43EHKdosYZ0marXhWen4pQARErLTLv
	 fNpDnJSLsg/IJJEfF7KeEL5Q0Cz+v/aBieWckejv5AmBZubW+o5E+kJ6DbePeVZPc8BA+
	 cbzr6So8RybPerL3LCldhKbsRIb1d6TM8IkV4jxrbnFG7MnI5boAOENpL9aZEtKgxuRPy
	 dkUr5rtyAlSpQ9w24VAT6opU210w4JrX+WPguslEAPx6Xfbp/jYcDO+r8gyh1fZ7PeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2iAv9kW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67C8606A6A8
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67C8606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2iAv9kW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso2442570eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860675; x=1798465475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=o2iAv9kW08fA79bp5rZNbD9FlPNHdzcpETYljBVf5mvaBsxsdwVv2mXL3qrnfwfIWX
         TKmJtdQYtcMmcS+E1gx9NutLVp+KfSu4l3Pt0rKzsqnMNgIfkYmtx/jEW/c4aFc+2VLw
         bCSH9besgFOGKPzAVUEGTudaOo/df2NQphY353VqI1HmmFpoX7ayBwIiM+a3hzJdD0GU
         KPK4+GJH9PJ0KXMKsRJD3q+wXHkWxKrY+GaHYiX1trmrVzSdEKKXNuJ4eVmTv+o4KSCA
         fZfqw+X/49avjf450ZWTtua4bJsH4rD1gEPbjAQQFPfPT9yyk036PG1NLFXyHMZRQuLy
         BeuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860675; x=1798465475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=UyK3DF5KkZC0xhFreJTcmX5M+DTA3cet4rGr2qPuwVdkVNToCYs2VDdgke+2fOK8bY
         jwbrz7/6fFMshzkWtVTurRU70Xp2rBxVUYU/bCqRxhD60KUofeAfK6U59JSIxit7MhWs
         45R3FmljfjK4mP9hKc5R0atKl2zpuan/W0+r/aMuaDUDuHyCx3QIfqZ2V6ucwwbcEmWQ
         PVsFo7t06+kFZ6BS/y3l+Ck3EvCwURgk4tmxTDv12g23tGENGRGf0MUntjyoZKViD0Ps
         0K2rMYgUbpSTXHzU9emWGOzDBbYAR0aULT7tqIN65sqa77hHr6UW4MvtvOMUt9RGxjsT
         lArQ==
X-Forwarded-Encrypted: i=1; AL+hErHUXWiyjoRWMTcZDdRwBgmgv78EZj/b4iItptkNJ7TaF1cWaQN45Gw0vYSW6kogWH1iJfCibecXJ7ZZMvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4NUKi/vxkmnjbv2ToIldFBPburGDhdvUVRCkYJjhvQpp+FV5O
	FFP2B0QVB7GkLWtBkJdPTsG2Z2fT7TJx1yDW8473I/aOnClVi8o9ToeG
X-Gm-Gg: AZFdTZdd31Sk4sno1c3w4BgYLTFlyqD0W69RAtLp5lrJfaBjjTz6eWBwuZmaLrxRebt
	16VdOcQJyi9ee+vj7FOzOfEURgVBz7kDIQER6ukABQa+eGn6iVN9RXKYfzXm5ZXaWlJzKx4AWRn
	eHjY7vgyuBUv+6ph11sqRZOh3IQYyhvYkdhP5b6saAbi4/tLv7R6LF0vceCoqs0+3trxYFTHOEe
	VEffOw3HMjNTSenPpuaMbqOfGhiI4ZiH/qE+lkj3hl9tigUndYySTg+4a31PQB33ewkczLk3Zqg
	TrDd5zJ2iU5QsSwRwqmDAdwtTzg9bi3FbL2JSJwYM2IyEVNiT7EKoYS0Jn0YqE32/+x94NfEKgF
	sNMdBtdGfzAPSjcEjeqylZX7JYoIsxyLlRcEQF9RdxwMQDemgWSzRu9JPqm22jxl5tekbavJM3H
	B/jG/wqlUHqHH2x47MbHdFDhBCxYpeWCGzms85uVVKBLxD1dBSaRVXRj8IvmfXk2uE70XXtcop3
	0ErgW3D2w84rJMUKRtXAJrfQ0kfRrhPiMw+nCkh604Kj45LhZesQL2XXlttrm+Bu2TTD+SKta//
	Rim0luGdVuju2m7hfMCUDIflCqX955V0QPfm0gYo5BdkmSnb/A4YD0Jy+Q0Zdi2miZnYif4k3vM
	mZt2DAwgl
X-Received: by 2002:a05:7300:3b21:b0:386:b494:864e with SMTP id 5a478bee46e88-38a9a3c2e34mr10761006eec.15.1797860674781;
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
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
Subject: [PATCH v2 03/18] clk: mediatek: Drop unused shared_io flag
Date: Mon, 21 Dec 2026 22:43:47 +0900
Message-ID: <20261221134402.3672780-4-akkun11.open@gmail.com>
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

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.1

