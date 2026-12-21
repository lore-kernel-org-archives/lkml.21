Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840655;
	b=rOgwxY75xYa6GgJZtKYjXmciIMfZbwumcB/6s7JIA5JaTAgZfNMX4W6lLLr2wILUfiks
	 v6RDrJ5KXBCSRgqXW54tfxYLKQ/ureqvGPgS4JphboV7YfnqfHAvDThXK2nRiUt8V7yGJ
	 WQzxMxgiLZLh5Skn8d9ljwLiv76xLQi268tV4iA+AtdxpS3rJHJtxcotE0IMOOVAhgUNe
	 TfE6gGw6PUIgmp4uDTUEXwuEIsVZ87lRZuKpR4vf99Wuxy9BQ3LpI0y/R2bLm/oq6JQKV
	 XZlSTAfA6Nt4ZKfRhem4uVR7zcOG+vQxHW0PZ/q11BPcewWMKw8w54mtDFwT/g2hheg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=;
	b=O5zfdSupklAbXYd+eZ72ZbK2TV9sWVIuKXkcdL1QB4LFeF3rQDxOIhX3s/yp9M3BgsIO
	 wRJTOp9YT0p0Fl1OmDOzKUGdLthfuFh84wp2GI9ofU4rwj8mHwWrfGO7UiInqVF0wKy+5
	 g3TjRgaV2VlOkHBBP6Rb3KGqFUcfHebQojwP0gFRMkXBuwwivo+diiVH+LXcGo3ZkU6qN
	 xs2MfmdaQEC7yyjRIr0waKgV+dhztccW9rylGJ6EHju6IvhmZIhBY8sPawGj6vnn0EjY1
	 2az96iktfdlzne0V34Mmp4ayh8fglJRmuWClB5VFTVM+wzebDhFhkNPMg9Qj2H4MRDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw1bFH9P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357EC606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw1bFH9P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840654;
	b=c9FqvqcFqfxPCPp4nN0AEC7Gck2bg7GXPzratr04BecxU5KFNkR6n/1piD6XqA+goG/8
	 oT2o+4+FSf0l/b9dvOHPhSu+IKJiMOChDtcFwOZwYHnt/jPbb6Dg6V7Cr1NNkL/dlIcp3
	 /tujmLMYdxNmhV+sVF6+vbFxyfW4owbyO1tMy0VkiyuoUBsxrk7gdZonnjZ+20ttUZ/Lm
	 xht4RdnNqcMWg54Ccev8XijKuLyb187MUm51ksaNkX8WlPd1kDkTyLnTEHVKEWb6pnKVS
	 X+6BC6ht+ndo6WxzymFW9Km0w7tX4XAdzj7yCK4MFfSwkFzorMsnC2ja/CHIe3gu5tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=;
	b=hBU284V5Q41kaFc+m3QvMnkRl2OLM3dM6x5UpPZryMaZIUaTRGR96ExIIWLRtPgNy2Uc
	 hS8AjE7vnvDAY2Y8mCGBOrqJxH1P4YfcdTwPxF/DZBTxW90vdjEMDDs6FAqQwIxEaPm9X
	 MG/7msSSlc6dWCx24fdw413SuFPbMXpCZ91CwnHYCbH7imK647sE9n9Wk+XaNSLQZSrLp
	 Bkf4oFvSfJKR6Z6ujUCo8wpUpKdAjZbVzGRD2EHHJCQX6PZAVlMwNGrWCGfArdAbCYkSO
	 f9Gir+8VoSnciNI7OoDLMBn+R30etIyVaVuUcah8i3W2vecNTcVpg2fGi3aTL1pwVfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44EA01F000E4;
	Mon, 21 Dec 2026 08:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840654;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dw1bFH9PCdnpayluH54gsvq/ja7XQNCV/DoYn17/QRi+aAfj1Dzh3UX58xMvU1LYn
	 Z+ae8wVBysWL1E3h6i+KjJvNgoDDKvYDYF6KfI4NWVkLbv72FCMa3PPZyBZPon2Jm9
	 zGr6JBse2j1+/H2WrdV6zTvK9DingPMNdBiP1l9p9tDAK4hxRKknIqp3vQxf83rudq
	 ThmMUVqAnWHkW1dMIruWrampm67fv1QrXt+MI907ps52a1xIr+q/53sPLA+XBQrSpm
	 ttqMZJlgGaYcKI8RvgFdtnh8IINykm/AoLkKzH8ROJVyR4wmgo5DuGdL7ccmkusPqT
	 P9FHEeHytZ+4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEB4656065;
	Mon, 21 Dec 2026 08:10:53 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:53 +0000
Subject: [PATCH] phy: mediatek: hdmi: Make the bias current properties
 optional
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
Message-Id: <20261221-b4-mtk-hdmi-phy-bias-v1-1-0854a5a1a80e@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOyw6CMBBFf4V07URogIC/Ylz0MdjRUEinGgjpv
 9tqXJ6b+zoEYyBkcakOEfBNTIvP0JwqYZzydwSymYWsZd/IZgDdwhyf4OxMsLodNCmGXtV26Ka
 x7UYrcnQNONH2rb3efswv/UATS1dxaMUIOihvXJEKnj1uEf5DxeSI4xL2ci6l9AFKbwIQrAAAA
 A==
X-Change-ID: 20261218-b4-mtk-hdmi-phy-bias-6a0d85f9459d
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840653; l=1885;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=G3Gs92+/1TlR3PBMGTNDxbMAtOlg9A+9eyvnwfYnDjk=;
 b=SreJQoUVEBMWsMzf90Y5z8LRYccg8gvplxSCaGEwyH3OZQWf4kXpUxwrycokl2VjgaOJGC4Vk
 XOXzyRP0/O1B1rCr0miyOxuqKZevgE3952Cl7/cCr8wC6ERL58lHn7Z
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The binding lists mediatek,ibias and mediatek,ibias_up as optional, with
defaults, but the driver fails to probe without them. Use the defaults.

Prepared with help from an AI coding assistant.

Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested. The
PHY now probes without the two properties. HDMI output was not tested with
a display.
---
 drivers/phy/mediatek/phy-mtk-hdmi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/mediatek/phy-mtk-hdmi.c b/drivers/phy/mediatek/phy-mtk-hdmi.c
index d063fc787c28..a5034e96d04c 100644
--- a/drivers/phy/mediatek/phy-mtk-hdmi.c
+++ b/drivers/phy/mediatek/phy-mtk-hdmi.c
@@ -142,14 +142,17 @@ static int mtk_hdmi_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(hdmi_phy->pll),
 				    "Failed to register PLL\n");
 
+	/* Both are optional; these are the defaults in the binding */
+	hdmi_phy->ibias = 0xa;
 	ret = of_property_read_u32(dev->of_node, "mediatek,ibias",
 				   &hdmi_phy->ibias);
-	if (ret < 0)
+	if (ret < 0 && ret != -EINVAL)
 		return dev_err_probe(dev, ret, "Failed to get ibias\n");
 
+	hdmi_phy->ibias_up = 0x1c;
 	ret = of_property_read_u32(dev->of_node, "mediatek,ibias_up",
 				   &hdmi_phy->ibias_up);
-	if (ret < 0)
+	if (ret < 0 && ret != -EINVAL)
 		return dev_err_probe(dev, ret, "Failed to get ibias_up\n");
 
 	dev_info(dev, "Using default TX DRV impedance: 4.2k/36\n");

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-mtk-hdmi-phy-bias-6a0d85f9459d

Best regards,
--  
Erik Peterson <emcp@enser.io>


