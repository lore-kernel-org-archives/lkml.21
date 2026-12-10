Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881744;
	b=cDxgtFAFDL0ts0uBq/I6KfybwFRYNXxHM4AJCVO8+rZ4ASZoe6MHQfezU8TEazNpelP0
	 A6KZNal1P/LE1/aE/lxSwZDsmMFlWroCPh9PnvO5qshO65B1Cng9VwJ/ki+pyTQVGyVr5
	 cQ9cBB51mSEHdbTWLjaJWxqLWshpDae8+FN/1vc1PY8TaSt/U0BKDoIog4BzF/YA9PKY0
	 oaa2dgfvpqKtpatl/2gJCOFibPc5e2o8uin3Pv4+MWeAAwaXBvwTR8jKduQCKnjzSkuZs
	 lzkjHZ4M2FHk848W3XRuXS+Ox/zDMWAG6wULtomg1IeEY4tQwFFh+klq9RNcSl4M8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CcvPggA2PC2hr56DH4YnamhtFnCAn5lu7/mAQLchaxI=;
	b=v74BocK4D4p9ba9YzJ7dxp1oSB9u8W8Erg4oHC4nogXW1uBRfichlNSrdHgA6WEZfrZt
	 4JJmCuOHc6vy+rBB5L2lRO360qZZpXGZTfaGYCNf3hNb2RSphTdwAPbV6qSf7ZMUDB2o2
	 GKdM1337IIpiXNxud4eZEfxUVMJuHjOTeII4XjrYnuxo+QT3+N2ivQDWQXAC7xLNKZrcU
	 JtKMH/i7+KxNI3fWljhpEpi3aYtECkXgz7bGL/4AMjWUw6KnrAh7Zq4Bcw+YYyy+bb0EF
	 sW2yMfU7EatwnFZJg4sufX9KwlIH1zdIWh2FeuT5+yUs4ukgzxVVlPeYa/spwWfw7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NnD8ixuQ;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3370606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3370606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NnD8ixuQ
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a68926c8c4so1434608fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881743; x=1797486543; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcvPggA2PC2hr56DH4YnamhtFnCAn5lu7/mAQLchaxI=;
        b=NnD8ixuQpV70n/9b66jWJLA7R2b8RLO5XX+NzNLuLNMgLDs6Hgzwm3UeHO8KyL42aR
         z8s8IbhOPs98Jg8cYQwrnMuQ+sNwoUzzGtN/iEkKyeQu5+iw8uDs5nXYYtswIQ3mt8MK
         +5JGbHwdfjqtj92kgUiDaEjzK/ep4myRmfI/uRetMcHdpGbpjm4aNnHr9MbwrGe+lkwm
         G5bwxLH8u6N1ix7KbEGxjc5UGaqGlous8/lL89bpwvVygklgozHCPimE7evYwtICskg6
         mN+lR/l2GgjVTNwEqMb/JrrBBEsojO8NXbqc4BmLGk46e7fsLog8pZX2czKMQ+pfHiQ2
         TfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881743; x=1797486543;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CcvPggA2PC2hr56DH4YnamhtFnCAn5lu7/mAQLchaxI=;
        b=WFtb70scS0E0omBK8HtknS0C5dUprh2NIMTV2en0KmRTlMnwBNPb+Gy+LqTHc/CZDK
         MIQNtIfK9M8jHob3X941zogyz1ezEShWSamkroVPWPW/q2Cyi20PeMrBIusqld+qWAWV
         5qgkXlialgU9xChMTdmxp2I42KvT+F1OrTMzRMS2eFnHGtoRGi+thej4MEEkNfRgyFnG
         TOGUz03MlhyygsytYpM704mPJESY0QnTZccigIRSHXUUuyZCvSDWdaS2Tbh0ThsryLNX
         Vu1Tuo70FXbdXRj6ZhDi8ucv9tZ0mQDYCDN8QSOKnBIA7m+lMEsWUgEgyhbFV7la/6g/
         6+iA==
X-Forwarded-Encrypted: i=1; AL+hErEVC//mYO/evafoYN0NcamO2GLoGXeGXt+RIABi/uI9V4BE/3lRioCmkzvxcUyLdDHt/1UPSwOia1JlaBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVebrQb9FryCOyhdWjouPohVccvQYo67xshvPcSZE4A9ayFEke
	7VonZBsLOL6fVgTJN5pvzczlxS/O1fr7ZEum4BJesjnHYjtsTe0VT6TBUagQI1X27kqwc7QqfHg
	hkz5PcT4SGg==
X-Received: from oaqu2-n1.prod.google.com ([2002:a05:6870:b042:10b0:49e:2cc3:427])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:384e:b0:4b6:6128:a387
 with SMTP id 586e51a60fabf-4f50ca83863mr3917231fac.2.1796881742549; Wed, 09
 Dec 2026 21:49:02 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:45 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-3-yidilin@google.com>
Subject: [PATCH v2 2/2] drm/mediatek: dp: Wait for the complete AUX reply
 before reading it
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"

mtk_dp_aux_wait_for_completion() returns for a read as soon as the RX
FIFO write pointer is non-zero, i.e. when the first byte of the reply
has arrived. The rest of the reply is still on the AUX line, so
mtk_dp_aux_read_rx_fifo() sleeps 500-1000 us before reading each byte
of an I2C-over-AUX reply and 100-200 us before each byte of a native
reply. The FIFO is drained this way even for DEFER replies, which carry
no data.

A 16-byte EDID read therefore takes about 16 ms, although the reply is
complete within about 300 us of the request.

Wait for the AUX receive-complete interrupt status instead, which the
write path already relies on, and drain the RX FIFO without delays.
Poll every 20 us instead of every 100-500 us.

The 400 us timeout status does not mean that no reply came. The
controller's timeout counter starts when the request has been sent and
is only stopped by receive-complete, whereas the DP AUX Reply Timeout
is reset when the reply starts (DP v1.4a, section 2.8.2). A CSOT
MNB601LS1-6 eDP panel starts replying about 275 us after the request,
within the 300 us the DP spec allows the sink. A 16-byte reply then ends
about 440 us after the request, past the ~429 us the default threshold
allows, so the timeout status is raised while the reply is still being
received and receive-complete follows. Only treat the timeout as a
failure if neither the reply command nor any reply data has been
received.

Reading the 256-byte EDID through the DP AUX DDC adapter drops from 266
to 6.5 ms on an MT8189 Chromebook, and from 547 to 23 ms on an MT8196
Chromebook whose panel defers every 16-byte read once. A 16-byte DPCD
read drops from about 4.7 to 0.5 ms.

Signed-off-by: Yidi Lin <yidilin@google.com>
---
Changes in v2:
- Only treat the 400 us timeout status as a failure if neither the reply
  command nor any reply data has been received. v1 failed all 15/16-byte
  reads on an eDP panel that starts its reply late, but within the DP
  spec.
- Complete on the AUX, EDID or MCCS receive-complete status (from
  patch 1).
- Dropped the Reviewed-by tags from v1, since the timeout handling
  changed.
- Link to v1: https://lore.kernel.org/r/20261112061736.4014993-1-yidilin@google.com

 drivers/gpu/drm/mediatek/mtk_dp.c | 94 +++++++++++++++++--------------
 1 file changed, 53 insertions(+), 41 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index bb1c323a6ad3c..5b24a2de7c3ae 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -45,7 +45,8 @@
 #define MTK_DP_4P1T 4
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
-#define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_POLL_US 20
+#define MTK_DP_AUX_TIMEOUT_US 10000
 #define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
 			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
 			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
@@ -828,20 +829,18 @@ static void mtk_dp_aux_fill_write_fifo(struct mtk_dp *mtk_dp, u8 *buf,
 }
 
 static void mtk_dp_aux_read_rx_fifo(struct mtk_dp *mtk_dp, u8 *buf,
-				    size_t length, int read_delay)
+				    size_t length)
 {
 	int read_pos;
 
 	mtk_dp_update_bits(mtk_dp, MTK_DP_AUX_P0_3620,
 			   0, AUX_RD_MODE_AUX_TX_P0_MASK);
 
+	/* The complete reply is in the RX FIFO, so read it without delays. */
 	for (read_pos = 0; read_pos < length; read_pos++) {
 		mtk_dp_update_bits(mtk_dp, MTK_DP_AUX_P0_3620,
 				   AUX_RX_FIFO_READ_PULSE_TX_P0,
 				   AUX_RX_FIFO_READ_PULSE_TX_P0);
-
-		/* Hardware needs time to update the data */
-		usleep_range(read_delay, read_delay * 2);
 		buf[read_pos] = (u8)(mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3620) &
 				     AUX_RX_FIFO_READ_DATA_AUX_TX_P0_MASK);
 	}
@@ -867,39 +866,60 @@ static void mtk_dp_aux_set_length(struct mtk_dp *mtk_dp, size_t length)
 	}
 }
 
-static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
+static bool mtk_dp_aux_reply_done(struct mtk_dp *mtk_dp, u32 aux_irq_status)
 {
-	int wait_reply = MTK_DP_AUX_WAIT_REPLY_COUNT;
+	u32 fifo_status;
 
-	while (--wait_reply) {
-		u32 aux_irq_status;
+	/*
+	 * Which receive-complete status is raised depends on the reply code:
+	 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+	 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+	 * Accept any of them.
+	 */
+	if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
+		return true;
 
-		if (is_read) {
-			u32 fifo_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3618);
+	if (!(aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0))
+		return false;
 
-			if (fifo_status &
-			    (AUX_RX_FIFO_WRITE_POINTER_AUX_TX_P0_MASK |
-			     AUX_RX_FIFO_FULL_AUX_TX_P0_MASK)) {
-				return 0;
-			}
-		}
+	/*
+	 * The 400 us timeout counter starts when the request has been sent
+	 * and is only stopped by receive-complete, not when the reply starts.
+	 * A sink that starts its reply late, but within the DP reply timeout,
+	 * can still be sending data when it expires, and receive-complete
+	 * follows at the end of the reply. Only treat the timeout as a failure
+	 * if no reply has started, i.e. neither the reply command nor any
+	 * reply data has been received.
+	 */
+	if (aux_irq_status & AUX_RX_CMD_RECV_IRQ_AUX_TX_P0)
+		return false;
 
-		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		/*
-		 * Which receive-complete status is raised depends on the reply code:
-		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
-		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
-		 * Accept any of them.
-		 */
-		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
-			return 0;
+	fifo_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3618);
 
-		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-			return -ETIMEDOUT;
+	return !(fifo_status & (AUX_RX_FIFO_WRITE_POINTER_AUX_TX_P0_MASK |
+				AUX_RX_FIFO_FULL_AUX_TX_P0_MASK));
+}
 
-		/* Give the hardware a chance to reach completion before retrying */
-		usleep_range(100, 500);
-	}
+static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp)
+{
+	u32 aux_irq_status;
+	int ret;
+
+	/*
+	 * Wait until the whole reply has been received. The RX FIFO write
+	 * pointer becomes non-zero as soon as the first byte of the reply
+	 * arrives, while the rest of the reply is still on the AUX line, so
+	 * it cannot be used to tell that the reply is complete.
+	 */
+	ret = regmap_read_poll_timeout(mtk_dp->regs, MTK_DP_AUX_P0_3640,
+				       aux_irq_status,
+				       mtk_dp_aux_reply_done(mtk_dp, aux_irq_status),
+				       MTK_DP_AUX_POLL_US, MTK_DP_AUX_TIMEOUT_US);
+	if (ret)
+		return ret;
+
+	if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
+		return 0;
 
 	return -ETIMEDOUT;
 }
@@ -937,7 +957,7 @@ static int mtk_dp_aux_do_transfer(struct mtk_dp *mtk_dp, bool is_read, u8 cmd,
 	mtk_dp_aux_request_ready(mtk_dp);
 
 	/* Wait for feedback from sink device. */
-	ret = mtk_dp_aux_wait_for_completion(mtk_dp, is_read);
+	ret = mtk_dp_aux_wait_for_completion(mtk_dp);
 
 	*reply_cmd = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3624) &
 		     AUX_RX_REPLY_COMMAND_AUX_TX_P0_MASK;
@@ -961,15 +981,7 @@ static int mtk_dp_aux_do_transfer(struct mtk_dp *mtk_dp, bool is_read, u8 cmd,
 				   AUX_TX_AUXTX_OV_EN_AUX_TX_P0_MASK |
 				   AUX_RESERVED_RW_0_AUX_TX_P0_MASK);
 	} else if (is_read) {
-		int read_delay;
-
-		if (cmd == (DP_AUX_I2C_READ | DP_AUX_I2C_MOT) ||
-		    cmd == DP_AUX_I2C_READ)
-			read_delay = 500;
-		else
-			read_delay = 100;
-
-		mtk_dp_aux_read_rx_fifo(mtk_dp, buf, length, read_delay);
+		mtk_dp_aux_read_rx_fifo(mtk_dp, buf, length);
 	}
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

