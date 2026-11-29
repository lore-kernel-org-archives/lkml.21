Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957238;
	b=gr8a5xrG68EOuLw6HA/R1zlO5WabCUeM2BpM/VFQRgvnG3YpSO1sA5zDCsQi6qgvEL6q
	 urwjJ2PRPmbrJslIbcinN7GNSQTqHugeUBAupkm9Nr6LZobFFAVvZfxHyR++kFSsSstES
	 kjgeUGMDZjiQvl4zzaAYSnOlQOzu7kIKKmf7rY7Qa3Q9Xdyz6yF3lJL4WDzhBOdu6b6YP
	 auypwqKDJl0T9RY7PDABvdpUmbWtPtYO8/XtSMR/YKlcDPCKZ447g5BtIjozjmEkBwdKL
	 OJow9wb3zDr3ZTAXETfPU5+LvjneFPCDqxu6wUAJfamukyn+0BCKINttam5wF6geBNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DZCHS2zn1E1UUI7+KCKJ4foTopQce7Tjo+aWOAbkGaE=;
	b=g0xFDUIEkftP8BBWTyJBn1C4mOj2REnTShhBjSSdMaOLYfUJc2qFTiRIoNavIiOoFo8M
	 QDBn6UQ4rEupRcBJWKrKpcGrbKfPi2XGvjG6cNBkPhOSkavs6+CLD74ax4CEaElHEx5G8
	 Jho5iTJ4Jnx4VG9L5vAiTWnuTWac/toLlqT5sw4gvE/8anDQZjhoqNGlisYW8h5PogQo9
	 Gq2/Wjb5tIz1wqYM2h72pJOCpimEAzhiu887AqzTZ3KmMhfGxZY+IRQy4WdjXzFnWVUYH
	 P0OKrJzRpwz5oEx3TYiA+6oJ2/uF3gI4YudgmGBNsK3kBsyF7MrUk0o1bHophjr2Ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofOKz4Dc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C49606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofOKz4Dc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7459601f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957236; x=1796562036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZCHS2zn1E1UUI7+KCKJ4foTopQce7Tjo+aWOAbkGaE=;
        b=ofOKz4Dc5ywQqI4aLg0NB9sHAjvmtgTd2jc0SrHNajl0T77iYKK0Rtg1AhkXUSLJva
         /dHsfu2IJVublMsNSJTcjf+DLj2BSRhr2dhBsxLP5zt4o9SXqPrVj9sA05DHvaKDRaOV
         r0DWewgELR3uoHvm7CBKDwtFglmhUfN/GqQjVEnsafKwKxSjb1C2rYy/Z5UBIDsVLO37
         ysRY6pjUY2G0Jd25j+2fOeN4uWdUGM/bxYvKJv0aFVX3dyKsqhRLpDhtVuweD5HEvN4i
         GILLk0CQsCYgeGGrnH1KPPSNa8cJvQqps/MBYtnm5nMNuOknWalGOLqe6RbjNoRg8uoy
         ammA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957236; x=1796562036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DZCHS2zn1E1UUI7+KCKJ4foTopQce7Tjo+aWOAbkGaE=;
        b=sGlehXVOf81M1fDW3syMyUEJ+owOVGIW70fegRprb42vt+vl5d1i10TjE/qZgYxtWS
         vViLrSVv0hdreJ6Vgc+7xTHCCWiLKee0aae3Xm1ikwb1ASTyWM/wXgsdabv4NIFNdWVh
         9qTSW/jc9tYzNbKddJUjA97AGO2wKIzr4+2zrZIeuZvSrt+RKNRVdOGQoU/hwN6D1dnQ
         IFAJc0T0lFjQicEwcZWDSbjg6HmrI4Z+SNWZrO5jGwfvl5x9zgQeOrN+O4l2V7CJpMbT
         etCblcnIjsAQ0BEHnn8MXKPHJvdWzrCahlODNtg0nn9WlGmwHpy3IfBciOpsA1+RyvBa
         e9QQ==
X-Forwarded-Encrypted: i=1; AL+hErHgqmyp13Ticw/ORkUncIGc59CtEm1lmuMO9dYHhbwydJ9Z4LTfqenxuVfKDwlFF+Lx4VATpHVJTrV6p1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HlMvjsD3rXVLV6Ltz8b4bT+msqlkgMDYtLHk300e6oUubDaXN
	U5XoqIvdYO+53DAWUlt6obIpK+tRrmSlfSdb2NLBXnJa7F6cxEz8U9TD
X-Gm-Gg: AZFdTZcRcd8XHHDEEq2VNn0LCBtoUhe3F62zOkwopthIXy+1jNVodwQUoGt8lQ4zer7
	ztD6hnIDCNqFmywaGlX1pRsSXbmf7r4kqqZOmH3sZSaJCrT/slxW0BHe2pWAfzfdwmdjqMsFCLw
	OBHZbdEwYqfz+IDWNj8gXF2S7glAjeBo/UZqn5D/W7K/ZZ73J0k+k7W/YXp6fsVJnMhj4uD19gP
	QBEMI4nB2oR9/buqPH48U9sBUWLcJ4jfoGhFEcuyGz672qRTSeUltTg4PRwvWOMheRGOZI8Tm7Z
	IivaGM9cV/3HuvIX+FoCD0DcJ7QyXNXCyFfkAiXe1YcrNpgWd480SwXYgyVknb9bmJqlinedWM6
	E8O+pHmWGqh2AgXEC+sised5wtdsufP4JrmOhIAPmKNthWCJfjTRm35bXzRFfmyK/qHMhDbSsFF
	0qkFNeiTEnwtAkdH0dKJYz29LnjpYNRuiZdIPgihULOSvD3U8Lsb3U/tYWFf8ktMPUZLn2ji7kl
	9cgYOpzMJFfBO5A3vyyaMiWNeVl2Gc1AixuG56byoBY8oXACmHieezcRDf5C9VNPv6d+8OFgMAO
	3c0fd0tbUH2zmwd83HhdsFgnNpI4TN85YOLvUy/lmjwTRS8Q9cc2wIBrl+nXB6oGZynGRLVWjQ0
	=
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr602738395e9.31.1795957236476;
        Sun, 29 Nov 2026 05:00:36 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:35 -0800 (PST)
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
Subject: [PATCH 2/5] drm/msm/dsi: implement transfer_batch using multi-packet CMD DMA
Date: Sun, 29 Nov 2026 16:00:23 +0300
Message-ID: <20261129130026.581466-3-vlwwwwww@gmail.com>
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

The MSM DSI command DMA engine natively supports chaining multiple
packets in a single DMA buffer by setting BIT(7) ("Last packet") only on
the final packet of the transfer.  Previously, each mipi_dsi_msg was
dispatched as its own DMA transfer, meaning every command in video mode
paid a full dsi_wait4video_eng_busy() cycle (~33 ms at 60 Hz) on DSI 6G
controllers without hardware DMA scheduling.

For panels whose brightness updates require multiple DCS commands (such
as Samsung S6E88A0 AMOLED panels sending test-key, AOR, ELVSS, gamma,
latch, and test-key-off = 6 commands, 80 bytes total), a single
brightness change took ~200-230 ms (~4.5 updates/sec).

Implement struct mipi_dsi_host_ops.transfer_batch() by packing
contiguous write-only messages that share the same LPM flag into a
single CMD DMA buffer (splitting cleanly if a chunk exceeds the BLLP or
TX buffer limit, and falling back to single-message transfer for reads
or empty messages).  Tested on Samsung Galaxy A3 (SM-A300F, MSM8916,
DSI 6G v1.3): backlight updates drop from ~200 ms to ~35 ms (~6x faster)
with all 6 commands sent atomically in a single VBLANK.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/dsi/dsi.h         |   4 +
 drivers/gpu/drm/msm/dsi/dsi_host.c    | 187 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/dsi/dsi_manager.c |  40 ++++++
 3 files changed, 214 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..e7b3c66e7 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -51,6 +51,8 @@ struct msm_dsi {
 int msm_dsi_manager_connector_init(struct msm_dsi *msm_dsi,
 				   struct drm_encoder *encoder);
 int msm_dsi_manager_cmd_xfer(int id, const struct mipi_dsi_msg *msg);
+int msm_dsi_manager_cmd_xfer_batch(int id, const struct mipi_dsi_msg *msgs,
+				   size_t count);
 bool msm_dsi_manager_cmd_xfer_trigger(int id, u32 dma_base, u32 len);
 int msm_dsi_manager_register(struct msm_dsi *msm_dsi);
 void msm_dsi_manager_unregister(struct msm_dsi *msm_dsi);
@@ -64,6 +66,8 @@ void msm_dsi_host_xfer_restore(struct mipi_dsi_host *host,
 					const struct mipi_dsi_msg *msg);
 int msm_dsi_host_cmd_tx(struct mipi_dsi_host *host,
 					const struct mipi_dsi_msg *msg);
+int msm_dsi_host_cmd_tx_batch(struct mipi_dsi_host *host,
+			      const struct mipi_dsi_msg *msgs, size_t count);
 int msm_dsi_host_cmd_rx(struct mipi_dsi_host *host,
 					const struct mipi_dsi_msg *msg);
 void msm_dsi_host_cmd_xfer_commit(struct mipi_dsi_host *host,
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 78f0fd259..6e1630edc 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1321,6 +1321,32 @@ void dsi_tx_buf_put_6g(struct msm_dsi_host *msm_host)
 	msm_gem_put_vaddr(msm_host->tx_gem_obj);
 }
 
+static int dsi_cmd_dma_pack(u8 *data, const struct mipi_dsi_packet *packet,
+			    const struct mipi_dsi_msg *msg, bool last)
+{
+	int len = (packet->size + 3) & (~0x3);
+
+	/* MSM specific command format in memory */
+	data[0] = packet->header[1];
+	data[1] = packet->header[2];
+	data[2] = packet->header[0];
+	data[3] = last ? BIT(7) : 0; /* Last packet */
+	if (mipi_dsi_packet_format_is_long(msg->type))
+		data[3] |= BIT(6);
+	if (msg->rx_buf && msg->rx_len)
+		data[3] |= BIT(5);
+
+	/* Long packet */
+	if (packet->payload && packet->payload_length)
+		memcpy(data + 4, packet->payload, packet->payload_length);
+
+	/* Append 0xff to the end */
+	if (packet->size < len)
+		memset(data + packet->size, 0xff, len - packet->size);
+
+	return len;
+}
+
 /*
  * prepare cmd buffer to be txed
  */
@@ -1352,23 +1378,7 @@ static int dsi_cmd_dma_add(struct msm_dsi_host *msm_host,
 		return ret;
 	}
 
-	/* MSM specific command format in memory */
-	data[0] = packet.header[1];
-	data[1] = packet.header[2];
-	data[2] = packet.header[0];
-	data[3] = BIT(7); /* Last packet */
-	if (mipi_dsi_packet_format_is_long(msg->type))
-		data[3] |= BIT(6);
-	if (msg->rx_buf && msg->rx_len)
-		data[3] |= BIT(5);
-
-	/* Long packet */
-	if (packet.payload && packet.payload_length)
-		memcpy(data + 4, packet.payload, packet.payload_length);
-
-	/* Append 0xff to the end */
-	if (packet.size < len)
-		memset(data + packet.size, 0xff, len - packet.size);
+	dsi_cmd_dma_pack(data, &packet, msg, true);
 
 	if (cfg_hnd->ops->tx_buf_put)
 		cfg_hnd->ops->tx_buf_put(msm_host);
@@ -1568,6 +1578,90 @@ static int dsi_cmds2buf_tx(struct msm_dsi_host *msm_host,
 	return len;
 }
 
+static int dsi_cmds2buf_tx_batch(struct msm_dsi_host *msm_host,
+				 const struct mipi_dsi_msg *msgs, size_t count)
+{
+	const struct msm_dsi_cfg_handler *cfg_hnd = msm_host->cfg_hnd;
+	int max_len = msm_host->tx_size;
+	int offset = 0, last_offset = 0;
+	u8 *data = NULL;
+	size_t i;
+	int ret;
+
+	if ((msm_host->mode_flags & MIPI_DSI_MODE_VIDEO) && msm_host->mode) {
+		int bllp_len = msm_host->mode->hdisplay *
+			mipi_dsi_pixel_format_to_bpp(msm_host->format) / 8;
+
+		max_len = min(max_len, bllp_len);
+	}
+
+	for (i = 0; i < count; i++) {
+		struct mipi_dsi_packet packet;
+		int pkt_len;
+
+		ret = mipi_dsi_create_packet(&packet, &msgs[i]);
+		if (ret) {
+			pr_err("%s: create packet failed, %d\n", __func__, ret);
+			goto err_put;
+		}
+		pkt_len = (packet.size + 3) & (~0x3);
+		if (pkt_len > max_len) {
+			pr_err("%s: cmd cannot fit into transfer buffer, len=%d\n",
+			       __func__, pkt_len);
+			ret = -EINVAL;
+			goto err_put;
+		}
+
+		if (offset > 0 && offset + pkt_len > max_len) {
+			data[last_offset + 3] |= BIT(7); /* Last packet */
+			if (cfg_hnd->ops->tx_buf_put)
+				cfg_hnd->ops->tx_buf_put(msm_host);
+			data = NULL;
+
+			ret = dsi_cmd_dma_tx(msm_host, offset);
+			if (ret < 0)
+				return ret;
+			if (ret < offset)
+				return -EIO;
+			offset = 0;
+		}
+
+		if (!data) {
+			data = cfg_hnd->ops->tx_buf_get(msm_host);
+			if (IS_ERR(data)) {
+				ret = PTR_ERR(data);
+				pr_err("%s: get vaddr failed, %d\n", __func__, ret);
+				return ret;
+			}
+		}
+
+		dsi_cmd_dma_pack(data + offset, &packet, &msgs[i], false);
+		last_offset = offset;
+		offset += pkt_len;
+	}
+
+	if (offset > 0) {
+		data[last_offset + 3] |= BIT(7); /* Last packet */
+		if (cfg_hnd->ops->tx_buf_put)
+			cfg_hnd->ops->tx_buf_put(msm_host);
+
+		ret = dsi_cmd_dma_tx(msm_host, offset);
+		if (ret < 0)
+			return ret;
+		if (ret < offset)
+			return -EIO;
+	} else if (data && cfg_hnd->ops->tx_buf_put) {
+		cfg_hnd->ops->tx_buf_put(msm_host);
+	}
+
+	return 0;
+
+err_put:
+	if (data && cfg_hnd->ops->tx_buf_put)
+		cfg_hnd->ops->tx_buf_put(msm_host);
+	return ret;
+}
+
 static void dsi_err_worker(struct work_struct *work)
 {
 	struct msm_dsi_host *msm_host =
@@ -1789,10 +1883,61 @@ static ssize_t dsi_host_transfer(struct mipi_dsi_host *host,
 	return ret;
 }
 
+static int dsi_host_transfer_batch(struct mipi_dsi_host *host,
+				   const struct mipi_dsi_msg *msgs,
+				   size_t count)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+	size_t i = 0;
+	int ret = 0;
+
+	if (!msgs || !msm_host->power_on)
+		return -EINVAL;
+
+	if (!count)
+		return 0;
+
+	mutex_lock(&msm_host->cmd_mutex);
+	while (i < count) {
+		size_t j;
+		u16 lpm;
+
+		if ((msgs[i].rx_buf && msgs[i].rx_len) ||
+		    !msgs[i].tx_buf || !msgs[i].tx_len) {
+			ret = msm_dsi_manager_cmd_xfer(msm_host->id, &msgs[i]);
+			i++;
+		} else {
+			lpm = msgs[i].flags & MIPI_DSI_MSG_USE_LPM;
+			j = i + 1;
+			while (j < count &&
+			       !(msgs[j].rx_buf && msgs[j].rx_len) &&
+			       msgs[j].tx_buf && msgs[j].tx_len &&
+			       (msgs[j].flags & MIPI_DSI_MSG_USE_LPM) == lpm)
+				j++;
+
+			if (j - i == 1)
+				ret = msm_dsi_manager_cmd_xfer(msm_host->id,
+							       &msgs[i]);
+			else
+				ret = msm_dsi_manager_cmd_xfer_batch(msm_host->id,
+								     &msgs[i],
+								     j - i);
+			i = j;
+		}
+
+		if (ret < 0)
+			break;
+	}
+	mutex_unlock(&msm_host->cmd_mutex);
+
+	return ret < 0 ? ret : 0;
+}
+
 static const struct mipi_dsi_host_ops dsi_host_ops = {
 	.attach = dsi_host_attach,
 	.detach = dsi_host_detach,
 	.transfer = dsi_host_transfer,
+	.transfer_batch = dsi_host_transfer_batch,
 };
 
 /*
@@ -2225,6 +2370,14 @@ int msm_dsi_host_cmd_tx(struct mipi_dsi_host *host,
 	return dsi_cmds2buf_tx(msm_host, msg);
 }
 
+int msm_dsi_host_cmd_tx_batch(struct mipi_dsi_host *host,
+			      const struct mipi_dsi_msg *msgs, size_t count)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+
+	return dsi_cmds2buf_tx_batch(msm_host, msgs, count);
+}
+
 int msm_dsi_host_cmd_rx(struct mipi_dsi_host *host,
 				const struct mipi_dsi_msg *msg)
 {
diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 531d4ff78..45c077fd9 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -539,6 +539,46 @@ int msm_dsi_manager_cmd_xfer(int id, const struct mipi_dsi_msg *msg)
 	return ret;
 }
 
+int msm_dsi_manager_cmd_xfer_batch(int id, const struct mipi_dsi_msg *msgs,
+				   size_t count)
+{
+	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
+	struct msm_dsi *msm_dsi0 = dsi_mgr_get_dsi(DSI_0);
+	struct mipi_dsi_host *host = msm_dsi->host;
+	bool need_sync = IS_SYNC_NEEDED();
+	int ret;
+
+	if (!msgs || !count)
+		return 0;
+
+	if (need_sync && id == DSI_0)
+		return 0;
+
+	if (need_sync && msm_dsi0) {
+		ret = msm_dsi_host_xfer_prepare(msm_dsi0->host, &msgs[0]);
+		if (ret) {
+			pr_err("%s: failed to prepare non-trigger host, %d\n",
+			       __func__, ret);
+			return ret;
+		}
+	}
+	ret = msm_dsi_host_xfer_prepare(host, &msgs[0]);
+	if (ret) {
+		pr_err("%s: failed to prepare host, %d\n", __func__, ret);
+		goto restore_host0;
+	}
+
+	ret = msm_dsi_host_cmd_tx_batch(host, msgs, count);
+
+	msm_dsi_host_xfer_restore(host, &msgs[0]);
+
+restore_host0:
+	if (need_sync && msm_dsi0)
+		msm_dsi_host_xfer_restore(msm_dsi0->host, &msgs[0]);
+
+	return ret;
+}
+
 bool msm_dsi_manager_cmd_xfer_trigger(int id, u32 dma_base, u32 len)
 {
 	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
-- 
2.43.0

