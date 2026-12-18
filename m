Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601681;
	b=1HJldZdeXe16t5PEE/psgGyVCNF3JpruvdOn4p1P/+5V5QCM7xwFa1BCm7k52/70+bSm
	 oaELrMVRglI8S4iLviq3wMQHKnrLH2W8aOiFH3F5e6EPv0AjPU/uKmNwe5R3HuPVY0mBW
	 OXgdS0Bt82F/Bh0YgaJ+1laa2pAgUg6Hcu/jyPjH7EDD2vSJLRKgbjIb3obXiDYUK9tPO
	 6LPUT/38xIRlAfEukvhYSuW1I0tCoA4Uo4fxmJzwpZKPraedaQ21tQJ5sw9mK1hetpb/Q
	 mnu0a6wGZ/fycN6uNh4bHBEtqkyPUa/IAt8PAGW4IhJ2oGN5QC+ETwgsFd1ijIO5HXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601681;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tTzaQ7fL/47ImtSIvCtSvA9IqhsRbFxo9Pe8U8Um1Nc=;
	b=ia8xZv3ezfaW08qejSR3uc0uVVkdfd13UkaxLn+ZI68HaiKf1FJfsZRwa4v05Ru4uTo+
	 VgeZ/YDa3FZcQPdx05lm8PN/Crmg3ZExvzT3OlV1ig7Cz1rAqrYhR9OiJljKHUDwA29L6
	 K3fLmKSwYZUsi9TRHpYsjGxYiOiDOKiIajlP1FGR8FvpY0U8TOHfsUqlXapagPAny7nJC
	 wILMhPzmdYW2WMCObTDCfv/bMLjvFRlpQ4g1ia1iRZIOBhafHjLCPhPK+Tn23GdO+a833
	 f8hnJWiboN5ONdgVdlefnFyYUbiiUjPrCiQoOKXMgTeaGMK5qItfAwGRldgs0+i20uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRyG3U0T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F49606A6B0;
	Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRyG3U0T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797601681;
	b=UTji82couMDoYLJrbX+f4Q9FwNT6XAnWHopv72mlg3MiKojZPmfZQRDFSU7hsbzSr1Sa
	 X43flQj8eFclKXryJBdpmyuG1uyxFcetw7J7so96AZQnFC+LWDJc2IMuVNZaEdv0UTiK4
	 gxNYK296y/OCmX4VRGq3/3r/0omQO0MfrupdC/Vgvhd4SBEenTAggZigJSXYFZ4otwuot
	 pBq6uQyFQHRqnqdR0h3yEpPqvqO3jvLmxx1hMBp1MiMRyesGSbyAUGesmX6+rMBG0wlSK
	 CLSpZCIMSH8FStLc33LdywKVZLKPFWSrfCKiRoTHdzCYgckx3WHnt0T6JKLZ16U7TpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tTzaQ7fL/47ImtSIvCtSvA9IqhsRbFxo9Pe8U8Um1Nc=;
	b=JJUzse4py1O+xeh1x5/hDIZGnmIPpr6/H09RidZe60/ZZNKZ5dDlmxbo9ESWt/fdpiWH
	 gGth4coIccM5JBGMm9A+HWRgV9+SWMX0d/1ImCEMQSPQ97KLsr+6HesDD+gF6rlH0nZfN
	 hRuuLJwC9o3QCSwUeGx5hmx2KMwqh5o8qrA9dVPBYQNtaQSVYtwd7pxV/2ALmNl0LBg9g
	 nthNmilUj/LyTxzLObKhTT2Z5NvyPeS/ZAQfidqb7tQ6n/tUoVU/+2/hTuEvv2aeHgzxb
	 9jDDDx2I2d7kJSWYzssryatSWRU+c6RwKYelUq0rpwOhUyyxDuEZgqpbhfk7rlzmn+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 562FC1F000E7;
	Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601681;
	bh=tTzaQ7fL/47ImtSIvCtSvA9IqhsRbFxo9Pe8U8Um1Nc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DRyG3U0T97c9JnfarXxaH36BOYrn5oGUpa8TBd6dDpwyhwrz3QCKP86fmT0JyWWLD
	 gojBCFMMnfCgWkQs2Cjtf35N2esJQZIuOM76yFEOaAFZOzofpjgE0xIn3SbAbMVuJq
	 8AvZ0KdHzs+r8k+jm9XjR41uG1HRVnkMKe3mb6AbqAVY7IgMXe1QIpXvHvShbvA9qC
	 Y7kmDCQ72TPnr/xpH2QrRtS/xSMUSDPvt8AVYrs8qUQrEmyjeND5ok0OzZQ0pO3SpV
	 ywuMFjHtj7PWsBUILLG1vhwtXxlXhQ4KjE4sdh249RvFMMrSJh83ZIXCu6y+0qhxtV
	 2Oa7fgZo/x+Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1D365530F;
	Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:54 +0000
Subject: [PATCH 03/20] drm/meson: Add RDMA register buffer management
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
Message-Id: <20261218-meson-vpu-pipeline-v1-3-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=4900;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=d7573jUN2a0L73IkSRT+As6WWT1gCCvVcfxoLYbhtdE=;
 b=zRoS2yDtZ+3o4KU+cO93zGHnFxI3zuFqTR+nB53nAF7eaePR1yg3ng1GJRA1/PdhNjHzgpkbV
 E/4Tz1Q3W+RAjIcI72dEs3FnS/tm9vV5BN4flTQgvsulC+QAskWy9Qy
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Reply-To: ao.xu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Ao Xu <ao.xu@amlogic.com>

Add double-buffered DMA memory management for RDMA channels.

Each channel maintains two DMA coherent buffers to prepare register
write commands while the other buffer is being consumed by the hardware.

Use an xarray to maintain a register-to-buffer-entry mapping, allowing
existing register values to be updated without appending duplicate
entries.

Provide APIs for appending, updating and reading cached register values,
as well as updating individual register bits.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 110 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h |   6 ++
 2 files changed, 116 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 853df0aea9f6..1227ea4dc7ef 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -73,6 +73,116 @@ struct meson_rdma_dev {
 	struct meson_rdma_channel *channels[MAX_RDMA_CHANNELS];
 	DECLARE_BITMAP(channel_bitmap, MAX_RDMA_CHANNELS);
 };
+
+static void meson_rdma_buf_reset(struct meson_rdma_buf *buf)
+{
+	buf->write_ptr = 0;
+	xa_destroy(&buf->reg_map);
+	xa_init(&buf->reg_map);
+}
+
+static struct meson_rdma_buf *meson_rdma_pending(struct meson_rdma_channel *chan)
+{
+	return &chan->buf[chan->pending];
+}
+
+int meson_rdma_start(struct meson_rdma_channel *ch)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&ch->lock, flags);
+	if (ch->state != RDMA_IDLE) {
+		spin_unlock_irqrestore(&ch->lock, flags);
+		return -EBUSY;
+	}
+
+	meson_rdma_buf_reset(&ch->buf[ch->pending]);
+	ch->state = RDMA_PENDING;
+	spin_unlock_irqrestore(&ch->lock, flags);
+
+	return 0;
+}
+
+int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u32 val)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+
+	buf = meson_rdma_pending(ch);
+	if (buf->write_ptr >= buf->max_entries)
+		return -ENOMEM;
+	index = buf->write_ptr++;
+
+	entry = &buf->entry[index];
+	entry->reg = reg;
+	entry->val = val;
+
+	xa_entry = xa_store(&buf->reg_map, reg, xa_mk_value(index), GFP_ATOMIC);
+	if (xa_is_err(xa_entry)) {
+		memset(entry, 0, sizeof(*entry));
+		buf->write_ptr--;
+		return xa_err(xa_entry);
+	}
+
+	return 0;
+}
+
+int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u32 val)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+
+	buf = meson_rdma_pending(ch);
+	xa_entry = xa_load(&buf->reg_map, reg);
+	if (xa_entry) {
+		index = xa_to_value(xa_entry);
+		entry = &buf->entry[index];
+		entry->val = val;
+		return 0;
+	}
+
+	return meson_rdma_append_register(ch, reg, val);
+}
+
+u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+	struct meson_rdma_dev *rdma_dev;
+
+	buf = meson_rdma_pending(ch);
+	rdma_dev = ch->rdma_dev;
+
+	xa_entry = xa_load(&buf->reg_map, reg);
+	if (xa_entry) {
+		index = xa_to_value(xa_entry);
+		entry = &buf->entry[index];
+		return entry->val;
+	}
+
+	return readl(rdma_dev->base + _REG(reg));
+}
+
+int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 mask, u32 val, u32 reg)
+{
+	u32 old;
+	u32 new;
+
+	old = meson_rdma_cached_read(ch, reg);
+	new = (old & ~mask) | (val & mask);
+
+	if (new == old)
+		return 0;
+
+	return meson_rdma_write_register(ch, reg, new);
+}
+
 /*
  * Channel allocation only happens during driver
  * initialization and is not expected to be called
diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/meson_rdma.h
index ffcf720ac718..29ae089bde5c 100644
--- a/drivers/gpu/drm/meson/meson_rdma.h
+++ b/drivers/gpu/drm/meson/meson_rdma.h
@@ -32,6 +32,7 @@ void meson_rdma_stop(struct meson_drm *priv);
 void meson_rdma_writel_sync(struct meson_drm *priv, uint32_t val, uint32_t reg);
 void meson_rdma_flush(struct meson_drm *priv);
 
+int meson_rdma_start(struct meson_rdma_channel *ch);
 void meson_rdma_channel_stop(struct meson_rdma_channel *ch);
 
 void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,
@@ -41,4 +42,9 @@ void meson_rdma_channel_unregister(struct meson_rdma_channel *ch);
 int meson_rdma_manager_init(struct meson_drm *priv);
 void meson_rdma_manager_remove(struct meson_drm *priv);
 
+int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u32 val);
+int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u32 val);
+u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg);
+int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 mask, u32 val, u32 reg);
+
 #endif /* __MESON_RDMA_H */

-- 
2.53.0


