Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957236;
	b=clrovefiZnlCj9dzlc4dGmOzw0tuRFqRy9k70Hmok5ZJrCAsE8qX23OBrU0zZe8iNuaG
	 1FYIexpg0KPTF/Bcc9HuGn9uuI+kbofgMC8kU/El/E2iMplgXvxcz2P2SReDjPj3naGzJ
	 Wk0/sFAyP3QGDJbyN/bMQjK6oD/xhp3XZ0vJA3f7cDsWi3CFFH8m83PRT4kGrAWMlF9Ym
	 +4yNH6SZYRyiOBX+TCCBh9PUr4w9p3zMbSGB9zpYdWKWnMwRJiV3j8f+BnfuKHyhwruJ6
	 WBaQBQuXgKkjToj6JeAhd2spErU7GVs7YsaOmPhWAX/ofB8EfwibfSWAznltjiS3+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXO5VkOY77zEhHC8kbd02XDdjt6uzROjV2GI9MXc7Z0=;
	b=ZiFG6OPnld6V0vuHjEWeSKB+53z7Ugy6oci8fAc+W3cHs7wbxNibvqxDWk+RtzOHUAuH
	 WaRD/DwdfiMF1vmZvsouIRdy71u8njyqJUw5PNQY7e/IsSBdcTqSocVZJP6DCiv+tSjfn
	 KR17+xFoha9RpROj2F0nQFSXO01Sb5K2CtJ90jKm43shy5vxAAhNLZQemCKw0/n5emp7K
	 bJRRdvS5+W6FbnbThfFoviFdm4OWljUjn5VqErQ+QoQJ5OKbzQVuO4oJ1sP/kSJspW1vg
	 qZ34QI+fwgmw6bLkeRuRPuAyEZHzDBCnZAaJ9TXzDBb/jD8TcTLx6rNjSf1YiB/IpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyb1GpS1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8910606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8910606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyb1GpS1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8663813f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957233; x=1796562033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXO5VkOY77zEhHC8kbd02XDdjt6uzROjV2GI9MXc7Z0=;
        b=Zyb1GpS1/6hkDFXxTGEamnuTzAYro2CNF52E2oVTno/ILWYr/GV62RftplLqzhO8q4
         vhPjknO0mQqYGlNkDYaJqpzKdoCbGr4aZMhO7dw2d0AMR1boeKC9iX2SU3gXQAPBJfTC
         5xjY6fcX5uYGOpvbCCTpfqaOS91vaIjJ3vbsyc4VXrQrWpgEGGQ7yl48ESZKmayYvhkk
         8XoOGAp2UUSmZJzFORbAXF1G/TcSAUo7q0/4nSiRzQi/52trTb8JtHxtnfjS4WTd9+kk
         BsCYB633g3pRHb5EC7mJEMTfRpIMDtywtWl3Ec3JKf/V8y1KdU5SExDKXNomGUQOx7k+
         UnxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957233; x=1796562033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXO5VkOY77zEhHC8kbd02XDdjt6uzROjV2GI9MXc7Z0=;
        b=dhq+lUE866iLW959HfpRElh7T8l+3z/BOuoaFBKVhJ3oguenZLghn7+QSw6qVyy/iM
         aNSk1KdbTon1aUn44lgLkQlkWGvebx8gerPsfX9oP29b3xsvr2dI9NyfQDLqEuxR61Ww
         LEGUh1LoLW13wU0SShJSKc51F9qboeQiPQPBMrPGOZaw7DqJ4W7d4xxRRWcSOOaVAI7y
         Xnc5eUjHW1s5NVXwzvay5wr68lTui8qOP6ylG8yXpA9zs0+xu1JsxDPSi0cHwjjOOA/E
         c76FIxma+uyEElIWchXA6goOmErU/Oct2c8oFpTalK8DiOZQjry3GuKpG78n/fneNTC3
         bX9A==
X-Forwarded-Encrypted: i=1; AL+hErHWvCmrPwL2F4MiLNbH3+deyIQhmFx4Ml4r7T0OLanZ5MHJgywr5/KUx4nihcMJe2xfnGRFRPFleLlgyGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UKzMhyh4mC6w38B3KZvmymQgwHITzMdHp9WDVXDWADrQ48xuQ
	z/Ai4WgjcxOthkf4uMz+rgXyHEuptv/hiPcMBRd9pOFLr41fdAT930g2
X-Gm-Gg: AZFdTZfwEbBQ77ySIFeKTmixdn8/R3XTsd4ad+tpmNV9hxaFkVWnvEpbMfWlxVbIG2h
	pRN7oYhtRAfumFPbOOfM+xai4BaeRzqEUcoOgjeL0P6/7tox0SsaDnuQtLN8FnssQkrvzTjDkQS
	Ou9jI16NVZ8sfmjLO7qsGmn+hOC3cpgwTw8sTpbJKc8rPlaS+2JOSXDuf0b8/oe1LhSf78YbWGE
	ye+jNep/aSpuC8UxLYTNkXDp8rwPpqfDPunjRnTLTePy9AWxjBTdX0GraF/E6OMg9T/fZ6T6Rsg
	TukX66sy6ftNq01W7uLoWTogASTEZuE79LQ0FPa/OxMioJ5Dq5xD2GmQJObD/BG9o9XVx5JC8Ej
	Mk4mybbMFiiroMikqkrgrsiZz1sFNaWKNIlTuIu/kAfSsV86sOdG0x4wpZeKc1RuJDHeh0Nbijx
	M2l+ffCpsV4PsDk5SVWphhQotYBQfYuxQetdkx/l3aYhkYoixkEl26xpzfADIDVVIIN/fh/kY7D
	XESJkw1eyW8Bir5R7aD/5f4xFyTMskGwIR8VGQwTY/wLRRfQJAeKB2lRZt6QeyofirEtE7QVFr5
	myIznQEG3YxkxWfW0yNk+1UMc1wxquqSSSd4v+KgJ8UrMSLF6qD+zveNY5On0oySfYqyi+qqA4A
	=
X-Received: by 2002:a05:6000:2b92:b0:493:8847:841b with SMTP id ffacd0b85a97d-4abb400bc12mr36629158f8f.19.1795957233149;
        Sun, 29 Nov 2026 05:00:33 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:32 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/5] drm/mipi-dsi: add multi-message batch transfer support
Date: Sun, 29 Nov 2026 16:00:22 +0300
Message-ID: <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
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

Add an optional .transfer_batch() callback to struct mipi_dsi_host_ops
and a mipi_dsi_dcs_write_batch() helper (analogous to i2c_transfer() and
spi_sync_transfer()) so panel drivers can submit a sequence of DCS
commands together.

When a DSI host implements .transfer_batch(), its hardware can pack
multiple command packets into a single DMA transfer and transmit them
atomically within one blanking interval.  Hosts that do not implement
.transfer_batch() fall back transparently to sequential .transfer()
calls.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dsi.c | 98 ++++++++++++++++++++++++++++++++++
 include/drm/drm_mipi_dsi.h     | 21 ++++++++
 2 files changed, 119 insertions(+)

diff --git a/drivers/gpu/drm/drm_mipi_dsi.c b/drivers/gpu/drm/drm_mipi_dsi.c
index 3ac1dd5ad..03c077764 100644
--- a/drivers/gpu/drm/drm_mipi_dsi.c
+++ b/drivers/gpu/drm/drm_mipi_dsi.c
@@ -459,6 +459,37 @@ static ssize_t mipi_dsi_device_transfer(struct mipi_dsi_device *dsi,
 	return ops->transfer(dsi->host, msg);
 }
 
+static int mipi_dsi_device_transfer_batch(struct mipi_dsi_device *dsi,
+					  struct mipi_dsi_msg *msgs,
+					  size_t count)
+{
+	const struct mipi_dsi_host_ops *ops = dsi->host->ops;
+	size_t i;
+
+	if (!count)
+		return 0;
+
+	if (!ops || (!ops->transfer_batch && !ops->transfer))
+		return -ENOSYS;
+
+	if (dsi->mode_flags & MIPI_DSI_MODE_LPM) {
+		for (i = 0; i < count; i++)
+			msgs[i].flags |= MIPI_DSI_MSG_USE_LPM;
+	}
+
+	if (ops->transfer_batch)
+		return ops->transfer_batch(dsi->host, msgs, count);
+
+	for (i = 0; i < count; i++) {
+		ssize_t ret = ops->transfer(dsi->host, &msgs[i]);
+
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 /**
  * mipi_dsi_packet_format_is_short - check if a packet is of the short format
  * @type: MIPI DSI data type of the packet
@@ -950,6 +981,73 @@ ssize_t mipi_dsi_dcs_write_buffer(struct mipi_dsi_device *dsi,
 }
 EXPORT_SYMBOL(mipi_dsi_dcs_write_buffer);
 
+/**
+ * mipi_dsi_dcs_write_batch() - transmit a batch of DCS commands
+ * @dsi: DSI peripheral device
+ * @cmds: array of DCS command buffers to transmit in order
+ * @count: number of entries in @cmds
+ *
+ * Builds a DSI message for each DCS command in @cmds and submits them via
+ * the host's .transfer_batch() callback when supported, falling back to
+ * sequential .transfer() calls otherwise.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int mipi_dsi_dcs_write_batch(struct mipi_dsi_device *dsi,
+			     const struct mipi_dsi_dcs_cmd *cmds, size_t count)
+{
+	struct mipi_dsi_msg stack_msgs[8];
+	struct mipi_dsi_msg *msgs = stack_msgs;
+	size_t i;
+	int ret;
+
+	if (!count)
+		return 0;
+
+	if (!cmds)
+		return -EINVAL;
+
+	if (count > ARRAY_SIZE(stack_msgs)) {
+		msgs = kcalloc(count, sizeof(*msgs), GFP_KERNEL);
+		if (!msgs)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < count; i++) {
+		if (!cmds[i].data || !cmds[i].len) {
+			ret = -EINVAL;
+			goto out;
+		}
+
+		msgs[i] = (struct mipi_dsi_msg) {
+			.channel = dsi->channel,
+			.tx_buf = cmds[i].data,
+			.tx_len = cmds[i].len,
+		};
+
+		switch (cmds[i].len) {
+		case 1:
+			msgs[i].type = MIPI_DSI_DCS_SHORT_WRITE;
+			break;
+		case 2:
+			msgs[i].type = MIPI_DSI_DCS_SHORT_WRITE_PARAM;
+			break;
+		default:
+			msgs[i].type = MIPI_DSI_DCS_LONG_WRITE;
+			break;
+		}
+	}
+
+	ret = mipi_dsi_device_transfer_batch(dsi, msgs, count);
+
+out:
+	if (msgs != stack_msgs)
+		kfree(msgs);
+
+	return ret;
+}
+EXPORT_SYMBOL(mipi_dsi_dcs_write_batch);
+
 /**
  * mipi_dsi_dcs_write_buffer_chatty - mipi_dsi_dcs_write_buffer() w/ an error log
  * @dsi: DSI peripheral device
diff --git a/include/drm/drm_mipi_dsi.h b/include/drm/drm_mipi_dsi.h
index 7ff439672..e728f6c1c 100644
--- a/include/drm/drm_mipi_dsi.h
+++ b/include/drm/drm_mipi_dsi.h
@@ -64,11 +64,22 @@ struct mipi_dsi_packet {
 int mipi_dsi_create_packet(struct mipi_dsi_packet *packet,
 			   const struct mipi_dsi_msg *msg);
 
+/**
+ * struct mipi_dsi_dcs_cmd - DCS command buffer for batch transfers
+ * @data: buffer containing the DCS command and parameters
+ * @len: size of @data in bytes
+ */
+struct mipi_dsi_dcs_cmd {
+	const void *data;
+	size_t len;
+};
+
 /**
  * struct mipi_dsi_host_ops - DSI bus operations
  * @attach: attach DSI device to DSI host
  * @detach: detach DSI device from DSI host
  * @transfer: transmit a DSI packet
+ * @transfer_batch: optionally transmit a batch of DSI packets in one operation
  *
  * DSI packets transmitted by .transfer() are passed in as mipi_dsi_msg
  * structures. This structure contains information about the type of packet
@@ -78,6 +89,11 @@ int mipi_dsi_create_packet(struct mipi_dsi_packet *packet,
  * transmitted for write packets or the number of bytes received for read
  * packets.
  *
+ * When implemented, .transfer_batch() transmits @count packets in order and
+ * returns 0 on success or a negative error code on failure. Host drivers whose
+ * hardware supports packing multiple command packets into a single DMA transfer
+ * can use it to send a sequence of commands within a single blanking period.
+ *
  * Note that typically DSI packet transmission is atomic, so the .transfer()
  * function will seldomly return anything other than the number of bytes
  * contained in the transmit buffer on success.
@@ -94,6 +110,9 @@ struct mipi_dsi_host_ops {
 		      struct mipi_dsi_device *dsi);
 	ssize_t (*transfer)(struct mipi_dsi_host *host,
 			    const struct mipi_dsi_msg *msg);
+	int (*transfer_batch)(struct mipi_dsi_host *host,
+			      const struct mipi_dsi_msg *msgs,
+			      size_t count);
 };
 
 /**
@@ -336,6 +355,8 @@ enum mipi_dsi_dcs_tear_mode {
 
 ssize_t mipi_dsi_dcs_write_buffer(struct mipi_dsi_device *dsi,
 				  const void *data, size_t len);
+int mipi_dsi_dcs_write_batch(struct mipi_dsi_device *dsi,
+			     const struct mipi_dsi_dcs_cmd *cmds, size_t count);
 int mipi_dsi_dcs_write_buffer_chatty(struct mipi_dsi_device *dsi,
 				     const void *data, size_t len);
 void mipi_dsi_dcs_write_buffer_multi(struct mipi_dsi_multi_context *ctx,
-- 
2.43.0

