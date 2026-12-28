Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491693;
	b=bDkjNHuj1CsDTkbZ3A+DL0C/Yy0OrMaX1PBwK1x5v6jesm/An5pUsgh8soeZOv9DzoCL
	 rahY7vRAy+gEfyOIrkIg5xfLaT0U5KeS/IP4WQh6MRkd4g41XrZLSG4V7yIJNXU9vvW5Z
	 kdI6pSgemQ1tSL5WLm2mzmDtzyxBTVuPdG51nnbVmTfV99EyFmIZ2ER8AEiy0YBIi4o/P
	 sxPkmFOzxX9XzPHqQbgVzbpKfq8lD7Gy4HL7/0rUifqVtOwyUJRxBOFuwZXgohVOvnvhN
	 oWG3H5CleJJPsSW8tUoPvoO0OjnldCkNneRDnhYer/WsEfDII1PbsnuFn9x+k97cN+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=35xCHCcC58NPbDdCpaIQXwsGqtnup8YUuPTXx1mYJux4uIC3vtLjx2PxvkgTQqIhT/fY
	 W58vSkN16x1KnuCdFl4zDLfXg6icLuBKLB+25YYbAU0xHRs7A/u5WQWpCIOsQgcojt5Ah
	 8+xyC+Mqv0ehMZGcQydJHA2R6pUcduM00wONf/8bMIorFK4GquMJuuJOAJeil+N7rm5SI
	 a29HbYlKUG7Zsx3Qns4w1ex6LEfUoWRMLuXPW5TVau5HAXCpxMvliXIl/dc923ZRxXDAM
	 ct1xPaZvfClBSz+/ssQFDRqn8/4RZNg3ITUYhPAqvLqesgLLFnwPTYl5jgOfyPPYjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWg3Q6Fg;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36769606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36769606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWg3Q6Fg
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-730d908d5bdso3050984eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491692; x=1799096492; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=xWg3Q6Fg7Pc8Um6OYLmPZ7vPk/npefrYSlKoCOGQrL/YpqeP+KTYW2lNIA45p/80V/
         uEWfCHDPKEXToqUVky8Iz46WcWcCsh9X3WpA+cJIOI7eUz93e2bJLPZP/5PSR+OgKrU3
         RSMFbMNvNmVJ+i9rWxKYuL++zvT+JCu9trr1DIITzUsuBQxrr6ZjARYk4A2MSMaZtoCz
         3kt1N8i02zSWAvRdNE22gwRbDsvgvXSZZX9ufAkffeKTlihQZpZJPFJMoEZVth92e/4i
         jr7WpkY4q/w9BwQfUZVaoiVoa7LcsCgjRl9ZZoV2seUTcCvYviKWS8Ds/Sx1mChpXrar
         plUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491692; x=1799096492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=wMpkYE6nhfNh0AXfAJzW39V/s5x2/XjqQAKuEXVOtRU6wj4y5xprnw805uFCPG8dF5
         Y3kvy1FjdqTBvYsDGthbbrk6/1CHDU0jRngqBX8mRUdJIUi1kNTUNRWd1XwhaVGreJLR
         kZU9eRzl0yCYxM3NJWcwRtiIyzN0Qd6BQpAS3bIhCj/j0EN8396jBb+oTNPDieb5Xvys
         BMLfexSQt2dQf01Gz/1jfJC+BHhcLmONs1/Et946fZDzTNrCaGpmpQtdpqwFjRlOZOY+
         bggfmoINkfH3fqFZMG0s69cgdSBm9RCeVzcHE1AbgUiMH5uYf66gHVy2Ixiha7vv33tW
         UNAw==
X-Forwarded-Encrypted: i=1; AL+hErGOEQx2BuyhhUt7X9a3kf9fiFoEBq3wgdM5f+YJWXHCiFzliOvfh6jbyUPZ4WdpIegFU3hIxDaL+OeKeHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2/2/4RkVcp99kbjEXlveHdXijBA/UfMPj7ZPLTfv3ZloxTUMo
	1M+4vNN+xbaGmhKcsuaOyeU26FLUAQt+DeFSKZ2brD7XApiwVT3dEVdAKr6Bug==
X-Gm-Gg: AZFdTZeVCAZbv9puJTIBgygTqeYs4ZdAb0YROgqgviOQOdNUsOUrvHi5ywBwkQvKhJi
	+75azBjfnLpNSmoihm3AT0cjmMPo8HPPF7tSeUco4pw9eakBsiY+MK9khzjgZV6nDySaDD7utN7
	rU/SCWOdZzyeH7ivT7Q9WGW5kxt/x0N7wX7sHSinMYGMF7g0bLA/vYiCAAa+C1YEFI5PAPTR8Pm
	mX+2FUG42kwkadujEaW4INl7hIQ9RhouFVdXF+oDKJpDYc6FvLwoCEFAOse7t4c10eq+zih6u/y
	dumPtdxA/PSD49YapNbMmn3eGJep39FxTZezNW9Zc7IUNTyaeTG11iPpTbYQtB7sA/XaDqPVmZz
	cJOHuWeWMEVgL8WlDnfaG3D02kxChctbBfvKbIvdKZLOwjuMvebqGuGFOrPqg3y30HUzdRS18iy
	q6KV2JfLD8gzOtcWpMv6b+b96yV4Tz13UnbQRGLDkv/lw5GPlsxCuEAGp/LcfHOwcQDfRwx/koC
	Kqjmv7PznOq+vXYtgLgIvYTLPt4NOwbuMLM1K8lDHWxAiO870co9i3S++2qIbAOS2FpSdYwcw/0
	43hUGSE5Eo827dR2FbS+wYsHDX132zfU7dVb9Ag44XNgVs8iFRaRa537lMiN0PWmPD/lEGwJLT9
	IUhlrj1t6dju8VXWH4kmeXo+WfwmkDInlOGfGJS7sKyf7rMT5AW/xeAay1PVeDHBjnjKyNJKsEv
	3jfCBj0WjuO/CaAZ/9seEbt+KO/5Y9kl3JwiJFnKuSBJYfAWZx/c+koXjDLgNK2hiVthvX40qJd
	EY7
X-Received: by 2002:a05:6820:c708:b0:730:f716:e8c4 with SMTP id 006d021491bc7-73ac7bac866mr10480316eaf.86.1798491692094;
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:02 -0700
Subject: [PATCH v6 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-6-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0

