Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680194;
	b=CW/4LhjlvhRzAK9gab6DGrUoIYbs/WIoEZ2yDTei6wjt2+HMGXsptAw/jCaWh3W1e/Sj
	 gTQaqgJgT80nXGQv+9LGOYJvr7QX5arSm4vNhrZNWE3QnDaKf4pfeja5KbFtY42aDJpcK
	 5K2TW97A2+M5ldcQl7WwPNzlYXIppBOdIL8OINVK0hge2oUKFjjxFdDxbPfSStgN+9SDv
	 +nB0ebqTJB4sw4D5ZtFhCRZmFROk+DXU1GG6O6oQTbB6HMEOFTLa4Xzqw/xOQ/mbPbc7f
	 KVApEjNZYMRn4DNwBh2+Pr6H2XXof/7uEgG0lX7PQznHbQ2vuYflupXba9J/1FWdZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
	b=ppPprIXRyNQPEnmrNpDcggASAJolJyixJsUioW2LdGpEknqdiaZTHK584Y1dkpF9Dtwn
	 jhHtDKRL3oQQWanNlLLvbUU5S3A+/o5Fg8ghRsOPynXpVW/smq4tUTZNkC+eEfY7P/HGN
	 YjskKSnsWqDded4MvH/mWMWjdhQiyCik+mdnBwuwa+p8szpgj1g1BhPTyivry6oPsPsvW
	 Ezf9RrKr2QqI32n7FbuF5Vtf8NWPL4DQomYOQqycvA2aBlDUaWeWl70cb51SkDnZqGICr
	 bNOEAeRRXRsWsTrGWSgwRsI1/RrLpfpgwraCGbikiTB5cwKE8Zflt5GeqwWCnVdZGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069A6606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26143595e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680192; x=1797284992; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=KYYpWg+Xvp3CPCU9th2REK6eqmWG+yalAhdh/hT1nt7bfTGCmf83HAG56G80ea1we2
         sawAo/N0lRgb25J9xJszCWwW3zsLVyslsabJKS5NnBthkWlrfNeuTerJMeW8S008DBBg
         zjkdGXaneNFwadJNiTu630EEHtmp9DkxybJZjq8EuCkZBIh6CwfU3dkRxETtQiAweXWC
         vSZK9On/5gcNolXLP4AXcB81xZPmGi3WiE0gZicgYnSzFlzbGuajVe/xd8WduErgaFJo
         q9WzoNGjxPYA/v2908650yvzscDu2Cpxiu8EW0PH1KSkkzJReuwOul0/EJ7+299TFkB0
         NgIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680192; x=1797284992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=oyPHNqXGykvR8ZRVu2ZFZSe/n4xKE8VRURZw+xR90KPwd1/tA1lBris3kGYur/C42i
         a2b1nx3TM+9PE3l6Vsa7WBEXdmNoTJnjPZwWW1Rh4QUw2j7bPf7/YIBxvWBODfdSStVX
         ArH+LsarZ6eniJ/IU2Ev9SZljNtUeCN4mHJkN/YixIxapOJ0qDBky4pyTBi+wruPS8Z2
         YxyvpBJE4sDvZ2ULsoQWfxQL+t9xrqQDhOjTB53twUYSHBK10xCnIpP3WW833o6Q4c47
         67tsTL9uAblNOdOaCoq73vHeAZpc8dKWsSM95ruegbDAkFAZCAZ4h1zm9kFtmnvxqkA9
         VPgQ==
X-Forwarded-Encrypted: i=1; AL+hErG+wMOYQ+/RCf7T2nEAzdgWbOg3eD49c4JastkbDMzez251fnoLhJCFJ0yX2aQLY+0bTv5Zw+GpML3P3Xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cx8SEk5Sx/GFpVy6hJD80RU3WE2remxRNeZ1TiOTGu+Ga7En4
	iuIxMZ4OD9+MsXbPeNWmanGEeoHLHkPBfnioWIAveUA4C1v+jz4fbTXO
X-Gm-Gg: AZFdTZfJtFtkhYi9DhSoSSEzPRSiOlNrRnGIsZdNVAlUWbh7r/iIHl9G584KWHRUij2
	0U1WiIRB6qFVQ2WmpZ2Ym94g23tooitDPQ7g0G96ewmS2Pdvg7JgxLd1Z7DM+MIRedbfUi0oAMr
	seW6VTbWFx13kR1Z9KV0OEK4nVSb834nlBkJhduB+e8m25skzlnBz+AJXolrjcOj9oIwqERuOhx
	/+o9r2lTDsh8p0/5Yw4cIwDSH7FzGSZUwuD/MvjOi4F2gUaEd8v6EGAz3i4kMN0J9unye6Jm75G
	sC3v5mwl44Q3Qo3OexKTZeys3AWuq/0k40cZZH93Uw2Umlj0aRCphyZ+z5LHh2rMjHM6od3ZxuI
	DrVQwtHoFtT4uv97FLF6CZFHzy/x3Kz1ogkqoQ9NJnuv4LXLp4pVXGgHVmcz4wkDk6esAPnATEp
	WBz5vU0FJYWjummQaUDiA2F13AnoCh2GnfTrHe5FXfcdLzrREmkVrJXhtIwrwRpb2vQkwCZu/9D
	lcKxNZ8yCKFaiprhiDXQiNmMJ25cjoXTHG5fkjXSsIkk2nMvjVNMKO8a3+QFqOGmgmPVUiG0sKO
	EpqXtI5AFpNRq/Caoq0lOWmAyzbLL9P9SMo4Qns7GBnMGIqvv3xd/+IMfRPRcpKCxz2hHzSA
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr251492905e9.7.1796680192216;
        Mon, 07 Dec 2026 13:49:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4806265e9.0.2026.12.07.13.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:51 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:49:48 +0300
Subject: [PATCH] clk: mediatek: Fix module dependency cycle with
 mtk_clk_get_hwv_regmap()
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
Message-Id: <20261208-clk-mtk-hwv-cycle-v1-1-6a63b079d5b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWXeSlgWiVzEu2nFqx1ZsAFFDu
 HupLt/i/wyBvXCAk8rgOUmQp6voGgU09e7GKNdq0K02nW4PSMuMjzjj9E5IX1oYrT3q3hBZHgl
 qt3oe5fN7ni9/h9dwZ4r7CErZAJ1ojqt1AAAA
X-Change-ID: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc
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

clk-mtk.c calls the registration functions of clk-mux.c and clk-gate.c,
and those two call mtk_clk_get_hwv_regmap(), which clk-mtk.c exports.
With COMMON_CLK_MEDIATEK=m each of these files is a module of its own,
so the modules depend on each other and depmod fails in modules_install:

  depmod: ERROR: Cycle detected: clk_mtk -> clk_mux -> clk_mtk
  depmod: ERROR: Cycle detected: clk_mtk -> clk_gate -> clk_mtk
  depmod: ERROR: Found 3 modules in dependency cycles!

Seen on arm64 with MFD_SYSCON=y and COMMON_CLK_MT8196=m as the only
MediaTek clock driver.

Make mtk_clk_get_hwv_regmap() a static inline in clk-mtk.h, so that
clk-mux and clk-gate no longer import anything from clk-mtk.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Fixes: e504d3bdb3d0 ("clk: mediatek: clk-gate: Add ops for gates with HW voter")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The MT6895 clock series [1] adds a third caller in clk-pll.c; with this
fix it needs no change.

Tested by building arm64 with COMMON_CLK_MEDIATEK=m: before the patch
modules_install fails with the depmod errors quoted in the commit
message; after it depmod is clean and clk-mux and clk-gate no longer
depend on clk-mtk. Also built with COMMON_CLK_MEDIATEK=y and with
MFD_SYSCON=n (W=1, no new warnings).

[1] https://lore.kernel.org/r/20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com
---
 drivers/clk/mediatek/clk-mtk.c | 16 ----------------
 drivers/clk/mediatek/clk-mtk.h | 18 +++++++++++++++++-
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f4c4a11724d7 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -731,20 +731,4 @@ void mtk_clk_simple_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(mtk_clk_simple_remove);
 
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
-{
-	struct device_node *hwv_node;
-	struct regmap *regmap_hwv;
-
-	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
-	if (!hwv_node)
-		return NULL;
-
-	regmap_hwv = device_node_to_regmap(hwv_node);
-	of_node_put(hwv_node);
-
-	return regmap_hwv;
-}
-EXPORT_SYMBOL_GPL(mtk_clk_get_hwv_regmap);
-
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..c109299b9a88 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -10,6 +10,8 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,20 @@ int mtk_clk_pdev_probe(struct platform_device *pdev);
 void mtk_clk_pdev_remove(struct platform_device *pdev);
 int mtk_clk_simple_probe(struct platform_device *pdev);
 void mtk_clk_simple_remove(struct platform_device *pdev);
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node);
+
+static inline struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
+{
+	struct device_node *hwv_node;
+	struct regmap *regmap_hwv;
+
+	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
+	if (!hwv_node)
+		return NULL;
+
+	regmap_hwv = device_node_to_regmap(hwv_node);
+	of_node_put(hwv_node);
+
+	return regmap_hwv;
+}
 
 #endif /* __DRV_CLK_MTK_H */

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

