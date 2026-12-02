Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796201958;
	b=O0nRYgSshyFzxmQ4cbcKmnFqK3hPEOFuh4MEbnBXOlMoaogSp0Hi5fu1zsfubWYtOoxz
	 5Fc3flICXI4QBId+uxNBpiSj9HVZ047SZABnKYVnGDJYMKg2P+pbF/zKyL4DRlDBr+E7n
	 81wFbXOOPI0AwIVWWVhbekooyJJsFrVLX9VEXrAeNVOIwwX2Cl6RDUgx3WBvUGS0wqdcc
	 jzE5dGVOtXxlr1walILdhrcTxuaCMfxkKA99scOIjMYh9cJMdAo+l+PIh4F9fAeDMcncR
	 otFD97GlQaoVU5ZKOUXZi4O7CfCJa4ed7ehxOSZrZhy5POjsy/DX5doToWlvrbuIoEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201958;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fICU5v15WcyDiX3mXHRjkfHnNBet0eV2N0tX7MHWxt0=;
	b=EgZhTojiQPThRgtnGQS2X+YdhwiGOpkg3uTXsNn5QJptx6bWBh7B2dksiv6pTYt3HIyI
	 O8aRjqnOFES49ypwyhMjc5kGFNv89O/xZt/9aEvwDW/27pR6xxLj952zgbg/o83v24Qpy
	 C8zSlLQupGm6/jaYj/q4FZs2qOZe44QLsNn6I9T6xKC4VdvNMoBmBR/imV5Wv3utsTviY
	 9IVEW+21IImBoZIZPKQIoGlX3c1PoqNpb9u6lNBA9ymjOc5/44wMvtXQ7YuPbNkhC4pYz
	 67QSd81rsQO/nghdae8Uz6hEearqha2+giMIeOikLU8aZL1ZOgXyHybaPofbI+Ovvnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lShJdac5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B7A606A33B;
	Wed,  2 Dec 2026 08:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lShJdac5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796201958;
	b=jpJpHmfQf2WadLJPaOqVIfa+0GKhtuNlp65z80qOgVCrlh7gSsJ74HqX5UGZSa5arrR/
	 1TN+tg7/0VMDV++neXwJKu2NijO7N8fkZgKzMXCKWuCyQXr2ImZEtul0EK1D+ca9PUfSe
	 VhWmL6aYHL9XuDKKzcp4hY3LClTIi09dhbPCeYkeBNvUdCWu6wnh8NAHPTYbXf9Nn1vHf
	 ByYCylulF1N3GfWBmia2Q/L5EtgvHTJn1pheuHtLazj7I7J+bVE52SyrSBqKsKsBVl19S
	 vfYwpnN27Mjw0qujQ6UVqz/HkYalFwkvx2Hy66Wcngx2ejtsGfJGIGIjXCcoynz1PMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796201958;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fICU5v15WcyDiX3mXHRjkfHnNBet0eV2N0tX7MHWxt0=;
	b=eminXpQSpwsnmK+hyeQhApGKGfcu7KLozth7YdmrwpvkZ8CWlSSAtWNsaB4kSLsV4I2i
	 uUu8rouJdHSBHQERCb18WbsEAanwUETdk+NOsApZCrx8uSpjdGVWGnkIgc02yV4ryRwJ3
	 t5e754khCwOpq5vuTfY/wD7sF8A89Mspm4AiN2zff9hI8leucSZ8L3YZN1fXQDnUYk0xx
	 NBRurYLsWpFshhwlyiErm2c8J7JuCooEA8UQ9x5BqkZrLAI2DkNfurkEg+GOLWHO+Ilk/
	 teKiKG5Wnv9wBb+nNyn8K7pN5583rHOI5SjGFmNiRT81vsEcFfoTS2o4/NggbxXhJuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C75F21F0089C;
	Wed,  2 Dec 2026 08:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201958;
	bh=fICU5v15WcyDiX3mXHRjkfHnNBet0eV2N0tX7MHWxt0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lShJdac5RZ1GJYf12GusZ1kATtkUXYhvl1lDIcvnRKfjCPYnZ2KVC5bV0cZEooIGi
	 T23mkxFHit5w45p1tdZB2b3x3iL4XvgbWTy19a5D1VL+guH4w8Vey/MtBFspcVugzF
	 a0YfHu8dD+OkF5AfzbSqdPDNgGv9NTLjmTT8PjANbepbO5TpZ2UBc4NodwNFRqcGG6
	 wVWHmLQq0BeH5N5mqJvq4XMQkfrqBi72h9D1xWglEjm69txWROdNuzBpcQMriqvxgp
	 1+BOfXgDVKCpZmJgSDgb3M0UJy4GAs29r0iktGvZJOPtpz6xGcnBBHbmmo2saYo3hg
	 dmNztSy0AAIyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 553644F338;
	Wed,  2 Dec 2026 08:59:05 +0000 (UTC)
From: Jack Wu via B4 Relay <devnull+jackbb_wu.compal.com@kernel.org>
Date: Wed, 02 Dec 2026 16:59:01 +0800
Subject: [PATCH net-next v14 2/6] net: wwan: t9xx: Add control plane
 transaction layer framework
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
Message-Id: <20261202-t9xx_driver_v1-v14-2-08ebc870ea94@compal.com>
References: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
In-Reply-To: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jack Wu <jackbb_wu@compal.com>, 
 Wen-Zhi Huang <wen-zhi.huang@mediatek.com>, 
 Shi-Wei Yeh <shi-wei.yeh@mediatek.com>, 
 Minano Tseng <Minano.tseng@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, Robert Yu <robert_yu@compal.com>, 
 Jeff Chang <Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201942; l=4384;
 i=jackbb_wu@compal.com; s=20260526; h=from:subject:message-id;
 bh=shY3kDnZtaEvc4BMt0zSFQSsD5CeUMBH2ILvOLLuGwo=;
 b=nbvTAmwlbUZ80klkrPkjkOMA6DOtLO/3qUFtJ1MONiy8X8hiH8bdCbyfRbzvEEbqD4mEL2BnY
 CBs3ecu1jwNBlpmUWju0Dh+iVL5F0KOc1r8QRDv+m5bhiUzdeW7DBIc
X-Developer-Key: i=jackbb_wu@compal.com; a=ed25519;
 pk=VH1prTWixNl8OEUPPSfII3p46MzJpQN8J3+ecE1tZXg=
X-Endpoint-Received: by B4 Relay for jackbb_wu@compal.com/20260526 with
 auth_id=793
X-Original-From: Jack Wu <jackbb_wu@compal.com>
Reply-To: jackbb_wu@compal.com
Content-Transfer-Encoding: 7bit

From: Jack Wu <jackbb_wu@compal.com>

Introduce the control plane and transaction layer framework
for the T9XX WWAN driver. This patch adds the core data
structures (mtk_ctrl_blk, mtk_ctrl_trans) and initialization
entry points that subsequent patches build upon.

The control plane block (ctrl_blk) starts out with only the
device back-pointer and an opaque pointer to the transport
context; later patches add the port layer and FSM hooks to
it. The actual DMA engine and TX/RX service
implementations are added in subsequent patches, and
mtk_ctrl_init() and mtk_ctrl_exit() get their first callers
there, in pcie/mtk_trans_ctrl.c.

Signed-off-by: Jack Wu <jackbb_wu@compal.com>
---
v14:
  - No change
---
 drivers/net/wwan/t9xx/Makefile              |  1 +
 drivers/net/wwan/t9xx/mtk_ctrl_plane.c      | 45 +++++++++++++++++++++++++++++
 drivers/net/wwan/t9xx/mtk_ctrl_plane.h      | 19 ++++++++++++
 drivers/net/wwan/t9xx/mtk_dev.h             |  3 ++
 drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h | 15 ++++++++++
 5 files changed, 83 insertions(+)

diff --git a/drivers/net/wwan/t9xx/Makefile b/drivers/net/wwan/t9xx/Makefile
index 0eb5fb1be0e2..65b3c1f70c36 100644
--- a/drivers/net/wwan/t9xx/Makefile
+++ b/drivers/net/wwan/t9xx/Makefile
@@ -3,4 +3,5 @@
 obj-$(CONFIG_MTK_T9XX) += mtk_t9xx.o
 
 mtk_t9xx-y := \
+	mtk_ctrl_plane.o \
 	pcie/mtk_pci.o
diff --git a/drivers/net/wwan/t9xx/mtk_ctrl_plane.c b/drivers/net/wwan/t9xx/mtk_ctrl_plane.c
new file mode 100644
index 000000000000..b755b6f03a72
--- /dev/null
+++ b/drivers/net/wwan/t9xx/mtk_ctrl_plane.c
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2022, MediaTek Inc.
+ */
+
+#include <linux/device.h>
+
+#include "mtk_ctrl_plane.h"
+
+/**
+ * mtk_ctrl_init() - Initialize the control plane block.
+ * @mdev: Pointer to the MTK modem device.
+ *
+ * Allocates and initializes the control plane block
+ * associated with @mdev.  Runs once per bind; the allocation is
+ * devres managed and is released at unbind, not by
+ * mtk_ctrl_exit().
+ *
+ * Return: 0 on success, -ENOMEM on allocation failure.
+ */
+int mtk_ctrl_init(struct mtk_md_dev *mdev)
+{
+	struct mtk_ctrl_blk *ctrl_blk;
+
+	ctrl_blk = devm_kzalloc_obj(mdev->dev, *ctrl_blk);
+	if (!ctrl_blk)
+		return -ENOMEM;
+
+	ctrl_blk->mdev = mdev;
+	mdev->ctrl_blk = ctrl_blk;
+
+	return 0;
+}
+
+/**
+ * mtk_ctrl_exit() - Clean up the control plane block.
+ * @mdev: Pointer to the MTK modem device.
+ *
+ * Clears the control plane block pointer. The allocation
+ * itself is managed by devres and freed on driver detach.
+ */
+void mtk_ctrl_exit(struct mtk_md_dev *mdev)
+{
+	mdev->ctrl_blk = NULL;
+}
diff --git a/drivers/net/wwan/t9xx/mtk_ctrl_plane.h b/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
new file mode 100644
index 000000000000..16b60eeb0aaf
--- /dev/null
+++ b/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (c) 2022, MediaTek Inc.
+ */
+
+#ifndef __MTK_CTRL_PLANE_H__
+#define __MTK_CTRL_PLANE_H__
+
+#include "mtk_dev.h"
+
+struct mtk_ctrl_blk {
+	struct mtk_md_dev *mdev;
+	void *ctrl_hw_priv;
+};
+
+int mtk_ctrl_init(struct mtk_md_dev *mdev);
+void mtk_ctrl_exit(struct mtk_md_dev *mdev);
+
+#endif /* __MTK_CTRL_PLANE_H__ */
diff --git a/drivers/net/wwan/t9xx/mtk_dev.h b/drivers/net/wwan/t9xx/mtk_dev.h
index d969a04d4413..fe2cd8c95719 100644
--- a/drivers/net/wwan/t9xx/mtk_dev.h
+++ b/drivers/net/wwan/t9xx/mtk_dev.h
@@ -26,11 +26,14 @@ enum mtk_dev_evt_d2h {
 	DEV_EVT_D2H_ASYNC_HS_NOTIFY_MD	= BIT(6),
 };
 
+struct mtk_ctrl_blk;
+
 /* mtk_md_dev defines the structure of MTK modem device */
 struct mtk_md_dev {
 	struct device *dev;
 	void *hw_priv;
 	u32 hw_ver;
+	struct mtk_ctrl_blk *ctrl_blk;
 };
 
 #endif /* __MTK_DEV_H__ */
diff --git a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h
new file mode 100644
index 000000000000..1827cb1d4959
--- /dev/null
+++ b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (c) 2022, MediaTek Inc.
+ */
+
+#ifndef __MTK_TRANS_CTRL_H__
+#define __MTK_TRANS_CTRL_H__
+
+#include "../mtk_dev.h"
+
+struct mtk_ctrl_trans {
+	struct mtk_md_dev *mdev;
+};
+
+#endif

-- 
2.34.1


