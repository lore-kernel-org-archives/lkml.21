Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618271;
	b=4Qbb594ar6FZ/vZ6hLxRfws23CjIcAHpCfVNtNDfCafeJ7cJPCE5/2DC3AQBeZSn8HtG
	 mx+iF6c3CYsVyiaxJnjBZVK0TkHzAzIrvEpHERjE6c0vd4ovUOBSWmCh4KH5r/CFQEAvc
	 PCqe3ueo6WabddLjHI6whs0a8ceuwoHy9zAxgo8HqYo0yR+sYmtbQLmf024PU2jyGntwz
	 k3Mb7u6L3c1dtQCR4ICvm7nDlnUx4O9ruVUip2qKQYmfMfiA0Y9BazcB2W+dkeyMu9mxN
	 cOxHp64mpgJiNfFe+xEBn3e4LjKt2yFbaqVTHkCbpSglk8JVFZNNKguoTkFrET4sMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7C0f4pc0A1EOL9hhfLvmyQFke9fLPA2kZkNYsQWpk0=;
	b=qn+Pg5Q7DpnBgBOLCwhHd6CXUvb7PvEAL7IjajeySWO8Wy7eLoz3vA0KeB5q4gOoL0hg
	 DcEP2MitpBcEi2ovlM0D/4Y4yy0B/XfRjW71h+Zc9Ml1z0Op78VJjiU+x/wKWvkJcPseI
	 +mpXt9WKrMQevLxV5BBAKtn8SYhsFhoE1QH+0tE+LL/V5v0xJrHZ55uuhdOkwzhZ7t5v0
	 fGalvvnaBtJOMUCurJa6QO94KvoXHIB3btb9zNAnpqxbFCeIyNgrDKzggmihYpGk2XXkm
	 h53lmHfNICNOWnruUw/8MgAyaVKHaVRw17rRLTpjasG5my2dN1Q4LS06gWvY9ik99ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Gvf3pJgJ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E32D606A6B3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E32D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Gvf3pJgJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so19741005e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618270; x=1798223070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7C0f4pc0A1EOL9hhfLvmyQFke9fLPA2kZkNYsQWpk0=;
        b=Gvf3pJgJMBDlfOUVvhW2aeVW4R/23D7L9A2tnSLlbzrX+rggkhOWZz2h/Ny2NomPnZ
         AJ2NeOYQkbiucldVk/4uUD+YMXS+mHXsj5bkCfJBQ4Q+qygzS0efi9c3bw7Ts3tDQ/IW
         rzUfhL5vdJ5ibTVwnX0zdAV9k0S95hoJrTGkg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618270; x=1798223070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7C0f4pc0A1EOL9hhfLvmyQFke9fLPA2kZkNYsQWpk0=;
        b=yzUWpAI0FmqWA753ZO6hxUKuQdLb+EIpjUhfnA2Nvmg5ovY+vg4PXhs7rqBWx/bary
         5rt1RgN6lyNtYOO98g+aa4hQkzSH/fDuPXR1dAzaUengsvj4KxDIuPaEUTAL1JO/biy4
         ojgEgxhlHxeWfgbcLSU6OSv4uuGW9O8s6LK68Gp+qn60zK8ECc6eaZYGI4h0Grlzb4EW
         PeT1oTd6KmEC1C5oXsxulflmZsLXt7Xr/uyerqK0mR2vfL9Ym3Y4QAAryrKAv8ajHCVo
         88GmUFMS1BWwZsykdVxo1t3fl6zArN2Ba+FyCf9ujNPkfjrGnP8vORmNbU1fsvVpMtVX
         /XTw==
X-Forwarded-Encrypted: i=1; AL+hErE58Z0SQTLy6xbnBoKi1YFqhBl/rd8oykxT49bL5p+IzpZSa69OsKzwzcFAJC4DwLQVfmWAtrVvLVj6eTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZxI8M0vizqhofgyK2uzRbfFkvD96ypt+j+HV+YXe1Sp9ZCPY4
	VWYpSMbeu6TYsFGWZJdnE0nTaM7cmrvOl/7fAhW5JWiHZHLEBoNMyV105BSzbbFbvz4=
X-Gm-Gg: AZFdTZc/iyljgsqO7RRa6tJ1wFXC1qoqbViKKeXKtXzftf0UMZgt438aUoniDtx3VYb
	lCp+yyH9mLuXasrnCiqDbQHDDr7cUsmhCBvIfDzzFGC0QChwQ0GA53FV+FbfAUwsdfrDLA0wQjo
	fZCOq+dLIMzxSh3SWujM8j2wEujPqD8oYKOq8wvZyV9p8oV8Da19rXjGepETMI8f+KffrBUgCjU
	I4T6TurJOyFHvBbP2GTWBWNigFdwp25bKIqf71mU2aiM0h7aNUgXSRpQREs8ncZvTIQ8/UBnh3E
	IGVxVpfrrsRvhSQMEwu7G+utelniMk74JwQW8UH4vNsmkbAWOALW1bvuKH9a52jARq31yAzc7ZZ
	qIR0TAjlr1oiM/rOr4faWH/uPRmypXwC9H6M5YoxQJ0JhxrLPoNnDDH0isBY3+Ybro9xq/6N+3a
	PcJWtVGvVhpOsTkvrUjz+XFVtf2YzPIFtQkUILBK2VKKuXMkDEpmCBctc4NK9nfrdhodgtyOjs7
	qQGRceXMqxZ67/po++MswOrUYlFb72pRiUHcpZ4nFD5aYn091yeE3rb0phztoPz5p+LFt8C9eIv
	HxfzZCGTCOhupBbSYEIEIeFqj/JlOKo4xyBEh416s3UGO/BZEo80xnwfgJlxX01mDB0iOYl3EjE
	/c9W40P+ojbJ8CwTBFPqsFQcEO6yna/LKikM0UjjBxA1XN6tJe5N5V7G2B4JDwXJwSZsu5XBzf0
	G2VDsb8hjzMDr/yqIH8vdLU6lDn09hzIWd2EuNjwmVKAw=
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id 5b1f17b1804b1-4bd9e0de1f4mr127965295e9.26.1797618269922;
        Fri, 18 Dec 2026 10:24:29 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:29 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 4/5] usb: dwc2: gadget: restart descriptor DMA isoc OUT endpoints after BNA
Date: Fri, 18 Dec 2026 20:24:20 +0200
Message-ID: <20261218182422.49650-5-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

In descriptor DMA mode the core disables an isochronous OUT endpoint
and raises BNA when a packet arrives for a descriptor that is not host
ready, for example when the function was late queueing requests or
interrupts were held off for a few milliseconds. The BNA handler flushes
the Rx FIFO, gives back the request at the head of the queue empty, and
leaves the endpoint to be started again by the next OUT token interrupt.

On a Sophgo SG2002 (DWC_otg 4.20a) that endpoint never comes back:
- The core holds the packet that met the BNA, does not raise OUT token
  interrupts, and raises BNA again as fast as the handler clears it.
- The Rx FIFO flush does not release the held packet, and with OUT
  traffic going on it can leave the core with an Rx FIFO it no longer
  drains.
- While the packet is held, the Rx FIFO that all OUT endpoints share is
  blocked: control transfers on EP0 and bulk OUT stall until the host
  resets the port.
The core does write a held packet to descriptor 0 as soon as that is
host ready, with the endpoint still disabled.

Restart the endpoint from the BNA handler instead: NAK it, give back the
requests whose packets arrived before the BNA, drop the packets the core
holds by offering descriptor 0 with a scratch buffer until none takes it
for 25 us (200 us at most), then build the chain again from the queue
and enable it. If the drain times out, leave the endpoint to the next
BNA or OUT token interrupt. With nothing queued the endpoint stays
disabled and NAKed until the next OUT token after a request is queued,
as for a new stream. A BNA seen while the endpoint is still enabled is
ignored; the next BNA or OUT token interrupt restarts it.

Packets the core held at the BNA are dropped, as an isochronous
transfer allows.

Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/core.h   |   6 ++
 drivers/usb/dwc2/gadget.c | 169 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 169 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 1495bc75447d..283a8843de48 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -107,6 +107,9 @@ struct dwc2_hsotg_req;
  * @size_loaded: The last loaded size for DxEPTSIZE for periodic IN
  * @target_frame: Targeted frame num to setup next ISOC transfer
  * @frame_overrun: Indicates SOF number overrun in DSTS
+ * @isoc_out_drain: Buffer that a descriptor DMA isochronous OUT endpoint
+ *                  stopped by a BNA drops the packets it holds into.
+ * @isoc_out_drain_dma: The DMA address of @isoc_out_drain.
  *
  * This is the driver's state for each registered endpoint, allowing it
  * to keep track of transactions that need doing. Each endpoint has a
@@ -153,6 +156,9 @@ struct dwc2_hsotg_ep {
 	struct dwc2_dma_desc	*desc_list;
 	u8			desc_count;
 
+	void			*isoc_out_drain;
+	dma_addr_t		isoc_out_drain_dma;
+
 	unsigned int		next_desc;
 	unsigned int		compl_desc;
 
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 970e98e0865d..3399931693f8 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -21,6 +21,7 @@
 #include <linux/seq_file.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/slab.h>
 
 #include <linux/usb/ch9.h>
@@ -2272,21 +2273,153 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 	}
 }
 
+/* Isochronous packets are 1024 bytes at most. */
+#define DWC2_ISOC_OUT_DRAIN_SIZE	1024
+/* A drain ends after this long without a packet; 1024 bytes take 17 us. */
+#define DWC2_ISOC_OUT_DRAIN_IDLE_US	25
+/* The longest the core may take to write a packet it took a descriptor for. */
+#define DWC2_ISOC_OUT_DRAIN_WRITE_US	100
+/* The longest a drain runs from the interrupt handler. */
+#define DWC2_ISOC_OUT_DRAIN_US		200
+
+static u32 dwc2_gadget_desc_buff_sts(struct dwc2_dma_desc *desc)
+{
+	return (READ_ONCE(desc->status) & DEV_DMA_BUFF_STS_MASK) >>
+	       DEV_DMA_BUFF_STS_SHIFT;
+}
+
+/*
+ * dwc2_gadget_isoc_out_drain - drop the packets that a stopped descriptor DMA
+ * isochronous OUT endpoint holds.
+ * @hs_ep: The endpoint, disabled and NAKed.
+ * @timeout_us: The longest the drain may run.
+ *
+ * A packet that meets a descriptor that is not host ready stays with the
+ * core, at the head of the Rx FIFO that all OUT endpoints share, and so do
+ * packets that arrived before the NAK took effect. Control transfers on EP0
+ * and bulk OUT transfers stall behind them. The core writes such a packet to
+ * descriptor 0 as soon as that is host ready, even with the endpoint
+ * disabled. So offer descriptor 0 with a scratch buffer until no packet takes
+ * it for DWC2_ISOC_OUT_DRAIN_IDLE_US.
+ *
+ * Descriptor 0 is host busy afterwards, unless the core took it and did not
+ * write it back in time.
+ *
+ * Return: 0 if drained, -ETIMEDOUT if not.
+ */
+static int dwc2_gadget_isoc_out_drain(struct dwc2_hsotg_ep *hs_ep,
+				      unsigned int timeout_us)
+{
+	struct dwc2_hsotg *hsotg = hs_ep->parent;
+	struct dwc2_dma_desc *desc = &hs_ep->desc_list[0];
+	u32 len = min_t(u32, hs_ep->ep.maxpacket, DWC2_ISOC_OUT_DRAIN_SIZE);
+	u32 hbusy = DEV_DMA_BUFF_STS_HBUSY << DEV_DMA_BUFF_STS_SHIFT;
+	ktime_t end = ktime_add_us(ktime_get(), timeout_us);
+	u32 mask = 0;
+	u32 sts;
+
+	dwc2_gadget_get_desc_params(hs_ep, &mask);
+	do {
+		WRITE_ONCE(desc->status, hbusy);
+		desc->buf = hs_ep->isoc_out_drain_dma;
+		dwc2_writel(hsotg, hs_ep->desc_list_dma, DOEPDMA(hs_ep->index));
+		/* The chain address goes out before the descriptor is ready. */
+		wmb();
+		WRITE_ONCE(desc->status, DEV_DMA_L |
+			   ((len << DEV_DMA_NBYTES_SHIFT) & mask) |
+			   DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);
+
+		if (read_poll_timeout_atomic(dwc2_gadget_desc_buff_sts, sts,
+					     sts != DEV_DMA_BUFF_STS_HREADY, 1,
+					     DWC2_ISOC_OUT_DRAIN_IDLE_US, false,
+					     desc)) {
+			WRITE_ONCE(desc->status, hbusy);
+			return 0;
+		}
+
+		if (read_poll_timeout_atomic(dwc2_gadget_desc_buff_sts, sts,
+					     sts == DEV_DMA_BUFF_STS_DMADONE, 1,
+					     DWC2_ISOC_OUT_DRAIN_WRITE_US, false,
+					     desc)) {
+			dev_warn_ratelimited(hsotg->dev,
+					     "%s: dropped packet not written\n",
+					     hs_ep->ep.name);
+			return -ETIMEDOUT;
+		}
+	} while (ktime_before(ktime_get(), end));
+
+	WRITE_ONCE(desc->status, hbusy);
+	dev_warn_ratelimited(hsotg->dev, "%s: packets left after %u us\n",
+			     hs_ep->ep.name, timeout_us);
+	return -ETIMEDOUT;
+}
+
+/*
+ * dwc2_gadget_isoc_out_restart - restart a descriptor DMA isochronous OUT
+ * endpoint that the core disabled on a BNA.
+ * @hs_ep: The endpoint, disabled.
+ *
+ * The core disables an isochronous OUT endpoint and raises BNA when a packet
+ * meets a descriptor that is not host ready, usually because the function
+ * did not queue requests in time. It holds that packet and raises BNA again
+ * until the packet is written somewhere.
+ *
+ * Give back the requests whose packets arrived before the BNA, drop the
+ * packets the core holds, and build the chain again from the queue. With
+ * nothing queued, the endpoint stays disabled and NAKed, and the first OUT
+ * token after a request is queued starts it, as for a new stream.
+ */
+static void dwc2_gadget_isoc_out_restart(struct dwc2_hsotg_ep *hs_ep)
+{
+	struct dwc2_hsotg *hsotg = hs_ep->parent;
+	u32 epctl_reg = DOEPCTL(hs_ep->index);
+	bool running = hs_ep->target_frame != TARGET_FRAME_INITIAL;
+
+	dwc2_writel(hsotg, dwc2_readl(hsotg, epctl_reg) | DXEPCTL_SNAK,
+		    epctl_reg);
+
+	/* A request queued from a completion below only goes to the queue. */
+	hs_ep->target_frame = TARGET_FRAME_INITIAL;
+	if (running)
+		dwc2_gadget_complete_isoc_request_ddma(hs_ep);
+	hs_ep->next_desc = 0;
+	hs_ep->compl_desc = 0;
+
+	/*
+	 * Descriptor 0 may still be the core's: do not give it a request
+	 * here. The next BNA or OUT token interrupt starts the endpoint.
+	 */
+	if (dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US))
+		return;
+
+	if (list_empty(&hs_ep->queue))
+		return;
+	hs_ep->target_frame = dwc2_hsotg_read_frameno(hsotg);
+	dwc2_gadget_start_isoc_ddma(hs_ep);
+}
+
 /*
  * dwc2_gadget_handle_isoc_bna - handle BNA interrupt for ISOC.
  * @hs_ep: The isochronous endpoint.
  *
- * If EP ISOC OUT then need to flush RX FIFO to remove source of BNA
- * interrupt. Reset target frame and next_desc to allow to start
- * ISOC's on NAK interrupt for IN direction or on OUTTKNEPDIS
- * interrupt for OUT direction.
+ * Restart an OUT endpoint, see dwc2_gadget_isoc_out_restart(). A BNA seen
+ * with the endpoint enabled was latched before an earlier restart, or the
+ * core has not disabled the endpoint yet; the next BNA or OUT token
+ * interrupt restarts it then.
+ *
+ * For IN, give back the request that met the BNA and reset target frame and
+ * next_desc, to start again on the next NAK interrupt.
  */
 static void dwc2_gadget_handle_isoc_bna(struct dwc2_hsotg_ep *hs_ep)
 {
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 
-	if (!hs_ep->dir_in)
-		dwc2_flush_rx_fifo(hsotg);
+	if (!hs_ep->dir_in) {
+		if (!(dwc2_readl(hsotg, DOEPCTL(hs_ep->index)) & DXEPCTL_EPENA))
+			dwc2_gadget_isoc_out_restart(hs_ep);
+		return;
+	}
+
 	dwc2_hsotg_complete_request(hsotg, hs_ep, get_ep_head(hs_ep), 0);
 
 	hs_ep->target_frame = TARGET_FRAME_INITIAL;
@@ -2966,10 +3099,20 @@ static void dwc2_gadget_handle_out_token_ep_disabled(struct dwc2_hsotg_ep *ep)
 		return;
 
 	if (using_desc_dma(hsotg)) {
+		if (dwc2_readl(hsotg, DOEPCTL(ep->index)) & DXEPCTL_EPENA)
+			return;
+
 		if (ep->target_frame == TARGET_FRAME_INITIAL) {
 			/* Start first ISO Out */
 			ep->target_frame = hsotg->frame_number;
 			dwc2_gadget_start_isoc_ddma(ep);
+		} else {
+			/*
+			 * A chain was started but the endpoint is disabled:
+			 * the core stopped it on a BNA that was seen with the
+			 * endpoint still enabled.
+			 */
+			dwc2_gadget_isoc_out_restart(ep);
 		}
 		return;
 	}
@@ -4184,6 +4327,20 @@ static int dwc2_hsotg_ep_enable(struct usb_ep *ep,
 	else
 		desc_num = MAX_DMA_DESC_NUM_GENERIC;
 
+	/*
+	 * See dwc2_gadget_isoc_out_drain(). Allocated before the descriptor
+	 * chain, which the error path below frees.
+	 */
+	if (using_desc_dma(hsotg) && ep_type == USB_ENDPOINT_XFER_ISOC &&
+	    !dir_in && !hs_ep->isoc_out_drain) {
+		hs_ep->isoc_out_drain =
+			dmam_alloc_coherent(hsotg->dev, DWC2_ISOC_OUT_DRAIN_SIZE,
+					    &hs_ep->isoc_out_drain_dma,
+					    GFP_ATOMIC);
+		if (!hs_ep->isoc_out_drain)
+			return -ENOMEM;
+	}
+
 	/* Allocate DMA descriptor chain for non-ctrl endpoints */
 	if (using_desc_dma(hsotg) && !hs_ep->desc_list) {
 		hs_ep->desc_list = dmam_alloc_coherent(hsotg->dev,
-- 
2.56.1.windows.1

