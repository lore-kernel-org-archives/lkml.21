Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938300;
	b=c98jIwobidMuItaDmyNKit4U1eM3xNCpWUpVBkSnh+0Vgb3pevKdWBg02JgDPhx6JGUm
	 3h27RUSYP1SCuNTgstaiDLFLRi+pGbR0PFcV8uyVdLyxNDXhpobgVVPOkQGIqXPy9rnM2
	 cf67lubQ7g3B+vj7AO5H/aLV+xs5qEQPv1xVmedmKHr6S2XR1+qjqD9OsPzd4J4pDRg3B
	 EtBW75/EyzpGH4GjLq/xVjyQDLJNybTXXw2CGAbcDj6o6yFPO8mjaQwlUhwu7r/mczvjb
	 TRrtecpbB3hG/Pu4Q29QbmVbs9KqcAADx07cn46EXzKE8DetRc11B1rgHqrjEpfBdBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=;
	b=iv/AJYcdIT/SDn/caiN/TjrkwAQk6sPjRMGiHwjamIP6ub4RC2cM3CcDkYfWlGIpf1xr
	 ytkIhHruP8n8GgukRSgZT9N9xAw67p5zr/dhV6sLPJMcqizlfgCq0WpUOzWSUoxY0JSiZ
	 cV5EW63oD3sBsxYxq0WQAHIHiSXTlQNCa6XMciKK4+M8+tZku0bT101w5gVDOtX70joRZ
	 kD6eGfoyER3u5B/Gw4m4PubiXi+c0GU3kIxQ0GkMvu8AsLSxy4ZVbDkYwE7deLoBK6A/7
	 2iKlzyebSJfVIuVnKkXX+KlgAWxYW4fCXm3jMUUfheB6FIt6CeRq5kGElFZRNFWvgIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F46LgOid;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A209606A327;
	Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F46LgOid
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796938300;
	b=xqJUjgVDpkIUbdb8m+WeDG6On0bUx7+ePSEcA02ndH7xIUNID/jTQwSnhmcafbrfWTya
	 vcM9OarlzlWTdriuRRlojg8EOPDGlLR3u4cjx7Mec2s6y3vMx/HKEC3Nznp10FY4sFw5K
	 40+4OcBB58D+lq1pWpjhphoJ45zoLJGEC0Kzs+Mbk/Iuekm/RQ/PK7Kw7AQvi9KzheKHz
	 yqzJ2/ec44gu62l2D46KKVti3L2U8fFAPp0WRQjyXhMT8unoSfHXlzA4gAdu4g198k8oV
	 Rz4UhSCTh3P74oWJHJfISoOHbnG1jOAIvdAH389V5idFVNXMN242l/0rfX9lMEQnPkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=;
	b=M9GppfuAp9U7QgrUI08iGeHbfXGW0h9XENr+1by+eyxCHQiguV6Ylv13KLm5xjPTt826
	 iENIkQ0VljNpUTGsLYGdvq6bE12+S4dJFmXCMkNH8qA44WCPTVDYfcV+lHfJJzCwV1Szo
	 hRkTZ4A758e5PGC3MlXf+b5x3zNDBVxsOhXBQ121j5q7nbqjOMOHs/MJTkxvJ1a0sDve/
	 yVmHEe5p7IBnb04fisxZybreiy4qFw1f4zDe4zdZgovkHvq9KZk+4lAYrH6FxdwiKfRs4
	 2xVLqLf/U2ZNKhSMsyckCsfM89bbRz1a0VHgGAvK5aA0cABXGKnSwW4XYYUuJDNo9dQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7277E1F0092B;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938300;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F46LgOidvxNarRBnKyrTxAbYV7rTr91phnw/YbGULHBpLIrZtezas9I+Ig60+qaMR
	 v2SsXrjPKBgqwOJ4D0zsnT7Zc7zcnVx1yFnwe+YMMMHf3F/hmfZwq+d1E14T6kKGrV
	 Qr8EHN20/eO6kNW8JD7inzFjEVZRzhyQWN8uE7hNuw5ZAjHnrL7ENL6GhYLi2SlCA3
	 3m70duyymSU9Zex+7WIajSQRUz4x7yqFn/hako20XqIzqEfNYLN6L07Km+FHKkJ4e+
	 Yi3k4KC7lVEtSlcDgB9zdiBOfKxIdOJojYXENp3qFmEfWlVQcYwqxUx0T2qwoGM6Es
	 J2B8+rCOnSKeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F01315230E;
	Thu, 10 Dec 2026 21:31:38 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 16:31:38 -0500
Subject: [PATCH wireless-next 1/2] wifi: mt76: mt792x: log rx resume and
 DMA init failures in USB chip reset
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
Message-Id: <20261210-b4-disp-69ab6138-v1-1-a572347f8b6f@proton.me>
References: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
In-Reply-To: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796938297; l=3188;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=zBneqaHaz90/RYNQXFqw6E5KjnCBDf1yCdVpf7o+gd4=;
 b=dtDIc/EuD1cbr5mzerY6r2Bh8HQjN8YI0om/AC0/mxG27PfOLJxb7AaQINvYDncLgdSnhjEwc
 YYrKwHYbISHDpZrTC8oKK7UrXsR0qxhk/ag1WQaxK/R7eZGwBLBgMzM
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7921u_mac_reset() and mt7925u_mac_reset() return just the error code
of the step that failed. When the rx resume or the DMA init fails, no
line names the step. The reset work prints "chip reset failed", but
only if all ten attempts fail.

Print the step and the error code for those two steps.

Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Both lines were seen on the model from the cover letter. With rx DMA
    held busy, every attempt prints "chip reset: DMA init failed: -110":
    240 lines in 89 s, ten per round of the reset work. The existing
    "Timeout for power on" line also prints once per attempt.
    When one usb_submit_urb() in the rx resume is made to fail with -ENOMEM
    (dummy_hcd module parameter), that attempt prints
    "chip reset: rx resume failed: -12". The next attempt completes. The
    kthread_park() warning from the cover letter shows up in this test,
    before and after. Before, neither test has a line that names the step.
    By inspection, some other failures in the chip reset still print
    nothing: a failed bulk send of an MCU command, and a failure in
    mt792xu_wfsys_reset(), whose result the chip reset does not check.
---
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c | 10 ++++++++--
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c | 10 ++++++++--
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
index 90b9bdf15e9a..8adfd4acae31 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
@@ -110,16 +110,22 @@ static int mt7921u_mac_reset(struct mt792x_dev *dev)
 
 	clear_bit(MT76_MCU_RESET, &dev->mphy.state);
 	err = mt76u_resume_rx(&dev->mt76);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: rx resume failed: %d\n",
+			err);
 		goto out;
+	}
 
 	err = mt792xu_mcu_power_on(dev);
 	if (err)
 		goto out;
 
 	err = mt792xu_dma_init(dev, false);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: DMA init failed: %d\n",
+			err);
 		goto out;
+	}
 
 	mt76_wr(dev, MT_SWDEF_MODE, MT_SWDEF_NORMAL_MODE);
 	mt76_set(dev, MT_UDMA_TX_QSEL, MT_FW_DL_EN);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index b1f6ef35fffb..05542147b2d9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -104,16 +104,22 @@ static int mt7925u_mac_reset(struct mt792x_dev *dev)
 
 	clear_bit(MT76_MCU_RESET, &dev->mphy.state);
 	err = mt76u_resume_rx(&dev->mt76);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: rx resume failed: %d\n",
+			err);
 		goto out;
+	}
 
 	err = mt792xu_mcu_power_on(dev);
 	if (err)
 		goto out;
 
 	err = mt792xu_dma_init(dev, false);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: DMA init failed: %d\n",
+			err);
 		goto out;
+	}
 
 	mt76_wr(dev, MT_SWDEF_MODE, MT_SWDEF_NORMAL_MODE);
 	mt76_set(dev, MT_UDMA_TX_QSEL, MT_FW_DL_EN);

-- 
2.56.1


