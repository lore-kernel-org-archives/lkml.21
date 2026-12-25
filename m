Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195499;
	b=zvh/j90bzfXZWv2OPDWAPbqFavRrfAycN1KrRzsJy9CuVh0Wvk5OQU3MvWNhUlIBGEjL
	 UfJYpD4c4jlKINkYa+KcpGPAIaTRu1kvlX3Z5qaqIYpRgbZHWwocU8SsIZcV1zPA1tUL7
	 +I7c0QRfocTD+M+Chcy5z8bMex3vfV1wlnLnfVJ70ag1p6MVswMHQW2Ucb68v0fm1rAJO
	 000tDctMYxc8rpbwnoJLUaLuVIyC2i6hB/2NPtBJ+qj6l7k9L8i+jNFHH08tSZadcGFjs
	 TR5acvNHuWdzYWSVRaiSZLlimHW1RXnpWQyDOMw4IGI0p/NIaRnNeJGhNO7zNtceZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195499;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cA8Pe4zZZgP7OyVzmepBcIUVofcmbQN9QTkAyoQWAVE=;
	b=u9s5zgK+uFm8UGJjH83OKfyq7sY6NGm1sPUHkKBfBeONvqzkpR/+f1z1bUg6k1dGd89x
	 Ol5vIOJtIjMq7Ckl80Mr7RzVT8k3FyrYgNLkpacV/UTxKFQf2+m7TLTJQQY1l3qPAXOvH
	 4u7nczjvTyfQMbNgYDb2BB+P0S/Yki3PEUMMESTcxJzMaItO+7R7qtY/uTqMOrW0e9MQl
	 PBgb94v0fvQu4sde/GHiJYfNP5oEujJTBHI0+xDdmL8vFzfXLdrw/OE0stxPiIVt7hrli
	 3HoC/XmLkcUpbNclxDQemmC6VVIadexdFv/Hfv/DKQX9G3jqISsNNwZ3+YlRXc4x9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=sPlxAV7d;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22279606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22279606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=sPlxAV7d
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798195489; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cA8Pe4zZZgP7OyVzmepBcIUVofcmbQN9QTkAyoQWAVE=;
	b=sPlxAV7dVOGUFrM0C4FABgINs/RQ0rGTJeQV5pQWzqFJzOO5/QfTRYWYfvDFEeXZ3NbTaBsZWfqkdy4EmVNQJgD+d2lzhnBWpAR7ZwFP54jF3JEBO/tMQxHVdhLepXjUkO5UrTVziMkkUOGQa8AjYdSo5Oa56uvb0FKUQamlCVY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04890548|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00290493-0.000969069-0.996126;FP=2373821544761632398|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kVsKLgV_1798195487;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kVsKLgV_1798195487 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 18:44:48 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Liang Yang <liang.yang@amlogic.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: meson: reject out of range CE index from device tree
Date: Fri, 25 Dec 2026 18:44:43 +0800
Message-ID: <20261225104443.91350-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

meson_nfc_nand_chip_init() reads each chip-select index from the "reg"
property of a child node and passes it directly to test_and_set_bit() on
nfc->assigned_cs. Only the number of entries is checked, not the values.
assigned_cs is a single unsigned long, so an index past its width makes
test_and_set_bit() access memory past the field and corrupt adjacent
members of struct meson_nfc.

The binding allows indices 0 and 1 (MAX_CE_NUM is 2). Reject any index
>= MAX_CE_NUM with -EINVAL before test_and_set_bit().

Fixes: 8fae856c5350 ("mtd: rawnand: meson: add support for Amlogic NAND flash controller")
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
Boundary analysis: MAX_CE_NUM is 2 and the DT binding allows 0 and 1.
assigned_cs is one unsigned long followed by bool no_rb_pin; an index of
64 or more accesses past the field. Rejecting tmp >= MAX_CE_NUM also
covers the smaller invalid indices. The log format uses %u for the u32
tmp variable.
The device tree is trusted configuration, so this is robustness against
a malformed DT rather than a low-privilege attack surface.
Testing: compiled meson_nand.o for arm64 with GCC 9.4 from baseline B
plus this patch; forward and reverse apply passed on B and C; a pure
boundary model (not driver or hardware execution) accepted tmp 0 and 1
and rejected 2, 64, 128 and UINT_MAX before bit operations. C was not
compiled; no hardware run.

 drivers/mtd/nand/raw/meson_nand.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/meson_nand.c b/drivers/mtd/nand/raw/meson_nand.c
index b8834aa96e81..13f7b99ed51f 100644
--- a/drivers/mtd/nand/raw/meson_nand.c
+++ b/drivers/mtd/nand/raw/meson_nand.c
@@ -1413,6 +1413,11 @@ meson_nfc_nand_chip_init(struct device *dev,
 			return ret;
 		}
 
+		if (tmp >= MAX_CE_NUM) {
+			dev_err(dev, "invalid CS %u\n", tmp);
+			return -EINVAL;
+		}
+
 		if (test_and_set_bit(tmp, &nfc->assigned_cs)) {
 			dev_err(dev, "CS %d already assigned\n", tmp);
 			return -EINVAL;
-- 
2.50.1
