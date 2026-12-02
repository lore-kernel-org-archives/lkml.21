Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210922;
	b=OUHoJ/A3IcXS3PZCJTnMZGDlkJJOVZjzGvBNg3BdbgxQryCtjjbZHbzPLQM2nNyN0exR
	 V6ZwCvoW0brn1nHrqtdw8vaunFC8S/Rn8EuMunUZ3/drubo+QKy2oSE9H5bmGBPo+YstA
	 Fsue+sLnpYv/gOrUGNLhSwkLZEt7Bi80aOGqiesQxz/b5mcFfEPH2iPw1Psd4BRve9uun
	 Bel+ynVbrUK1Yz6MqAhtYjFUcaHw/PAHYksh/KLjdBBG1/X/+jgW4918CZrMJmtjjG36I
	 r0Zb34igjvQMrUtDl7/+SELyZiDaDvUr/6e89Fa/Cnr2WczfDZapV8pLPwv8T8q0CmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210922;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QGs4icr9/Buq0ycTBajE7vx1JDxeDAX0aRR96yNSINk=;
	b=R/L6jyUU+1Jbwz8buD7R3fYQqQfkta5nPyuclBjD3EExBV8CiooHl5qiK/eW6XT/Vvrq
	 NQ7CI4s2tRoqobXJxowPVU2eDodTFz9sF6nl5eRBHaCgxeRiG9JQeSTFwZhzV4Xz56i1z
	 XXexGXEP3jN7AXHpU1ThfYnvhvSGTix4x3romf7k+uBHmiWSvAaHTjGACn3X82pY8YyOA
	 iF68jBYAvL0XS0wIMphaQoMqEWibP7/OB6haEuNnTZYhPy2VoToepwRMQM7Ro8ZHcbxOK
	 Mq2jGL6r47kpRXnIVV+qbAM51gGTO/Y1gvWkMAW5mAkcO6jBLSdo8po53GDB8A5+JLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="S5lkt/DM";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AE5606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=S5lkt/DM
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c0554;
	Wed, 2 Dec 2026 19:28:35 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: chunkuang.hu@kernel.org,
	p.zabel@pengutronix.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com
Cc: ck.hu@mediatek.com,
	amergnat@baylibre.com,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/mediatek: dp: Fix potential stale PHY device on probe failure
Date: Wed,  2 Dec 2026 19:28:35 +0800
Message-ID: <20261202-85cdeb22ca-drm-mediatek@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa236837a0903a1kunmb5fbdd1057fa49
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx0aVh5NTEpNS0lCHh5PSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S5lkt/DMUqSqmkScy/zEmeomSJymkUKcuGCYd6TnzLVCehsMLtldLmkH6ujDbwZ5kOMkz76CvxZ+jaewPlYR5dV+9r20yGvQSL/oV0G970KQkqb2iRbDxti6g3a8C/63M+4NAjQHbmWVpgaY2EUlylCe9Pc9iIZ8ntTHhGenbxo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=QGs4icr9/Buq0ycTBajE7vx1JDxeDAX0aRR96yNSINk=;
	h=date:mime-version:subject:message-id:from;

The DP PHY child keeps a pointer to the parent regmap. A later DP probe
failure releases that regmap but leaves the child registered, allowing
its PHY operations to access freed storage.

Manage child removal with the parent so it also runs on probe failure,
before the parent regmap is released.

This issue was found by our static analysis tool under development.

Fixes: caf2ae486742 ("drm/mediatek: dp: Add support for embedded DisplayPort aux-bus")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 974c4fff6fd3..b3c8b1088c47 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2688,6 +2688,11 @@ static int mtk_dp_register_audio_driver(struct device *dev)
 	return PTR_ERR_OR_ZERO(mtk_dp->audio_pdev);
 }
 
+static void mtk_dp_unregister_phy(void *data)
+{
+	platform_device_unregister(data);
+}
+
 static int mtk_dp_register_phy(struct mtk_dp *mtk_dp)
 {
 	struct device *dev = mtk_dp->dev;
@@ -2708,7 +2713,7 @@ static int mtk_dp_register_phy(struct mtk_dp *mtk_dp)
 		return dev_err_probe(dev, PTR_ERR(mtk_dp->phy), "Failed to get phy\n");
 	}
 
-	return 0;
+	return devm_add_action_or_reset(dev, mtk_dp_unregister_phy, mtk_dp->phy_dev);
 }
 
 static int mtk_dp_edp_link_panel(struct drm_dp_aux *mtk_aux)
@@ -2869,7 +2874,6 @@ static void mtk_dp_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 	if (mtk_dp->data->bridge_type != DRM_MODE_CONNECTOR_eDP)
 		timer_delete_sync(&mtk_dp->debounce_timer);
-	platform_device_unregister(mtk_dp->phy_dev);
 	if (mtk_dp->audio_pdev)
 		platform_device_unregister(mtk_dp->audio_pdev);
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
