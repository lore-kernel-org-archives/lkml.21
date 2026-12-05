Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475754;
	b=jgU73t3+nwkGVECY34GlVZ/5VihWZHzLfSLqirXDaoWXc5YJ7gaancpSVn7wLgpm9Mht
	 lq0Rlcl3K2UOYok/MdmkhsofkdmeJZtL4WixmnvLHI8x/yZmMFbkqOcpj/M4dmrxRGFqZ
	 /XYGwR3bIEjvq91yT/drrBh3iyI5gSbZvwhgyM4/WBmYskGXQ8MLMghlinwcIQKQi9c8H
	 Me1cdcVeF/ry/ESZfBqnKaGGkKshVTO941U9QFynTV4C9Xi5wqtMi2NgCH3GW2hEDuqbP
	 xy/rc5f0o7alDLw8qvZpEFxXFB/vCiVaGsLlTi5QQAHTFT2g6HhAhIUR+oZMVvsCGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQVHeD49VEMMkETMnCTgoz8cTWOH4IfiuWk1s8sNQmU=;
	b=Uw40AQlaMXg9J/7W4eoFIZeG7WBDw5+l0afHBWTTOnGutV9K5IwGqZ2r6fUi7fVPwKuO
	 HpfXDm+LF6mDuGJ0bas/SVj66hGG9F2HCnoQ8ugRV3fCt+rWkwYm8ui4PSxJHXLsFMsu5
	 U63cRYkPyR7bMe6ExO+QakCFETZ5XdxaYVVgAKLc3Vo9vjQWdAJlusguVvCbIHSIG2EI2
	 ZJTW2szFIfi6IpWn+BB3lhZCvnmxYk0j9QWpCLt7gubvrcOfkyvSRm2yhId/s+zX6yJiQ
	 Ks+033jT+B4xDJoM+ATAI8EkEXrUbeeFVHZnE2CViXHvsLvRoBd3ZCOGS1OhVIA3sFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=X+yCOBs3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68711606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68711606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=X+yCOBs3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso11123655e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796475752; x=1797080552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQVHeD49VEMMkETMnCTgoz8cTWOH4IfiuWk1s8sNQmU=;
        b=X+yCOBs30Z0OZ7tRSgK2EnNZU4aYd4uHSEz0GVZM1ecUPPxQ5+MmshkXArFsDz0OFH
         GnYqtmCVGN5hfvDRDn+cJm4q+e2uURNYHz6hM/SicRCWNxfGfCnp1EdDKTVUvMZSiQON
         lgeGgigGlcE+PPTiUiiBDNiAdC2nZ489UXO6g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475752; x=1797080552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQVHeD49VEMMkETMnCTgoz8cTWOH4IfiuWk1s8sNQmU=;
        b=ybp8EHz3YABO33/qLoegrPjFCFZSGRAGWZImNiXKbdxDZOqaQ2abH+UjAISLinakV4
         3hUKZsSlfQ2kKW4lDNIx1zzetHYDq1eX7SaSSudpOGb4gXqCOweYhEbycuVMvCiPTGqA
         xLiZSnXf7K4bPLq9QsO+g4m71qToC/zKcBSSa2WA6S4U5MOJQyd+sl5VMm6UIyd3EgO4
         EN1HTikzujOfi6t+dFcWdKpQMdQg/BYS5bFtgjVC9hZk+JxmN7PWlG7CXNm3rRrAfqBX
         izkInFHpX0YEbUrCU3kxYxdAfsHV1xE/xU1MDklye90ZDIZV7eBYjnlq+zOxoiNba7aL
         DHxw==
X-Forwarded-Encrypted: i=1; AL+hErGf673C2plIbiH1xpZa0Qbk8yDxvPuLvgIakWruuuuJKQGDArsEOfd/XgmjdUVS5mawlxKFNlPioBH8moA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lMQzY1+/xeLHNyo9j2wvysM6oKFSo4tobUe/iqaH8hWrnatN8
	gVh8iBGMZ784yEobrxzUFfDgQf5AndrZ+9aEI/N3dAUUQrsN2Ur6vdQQEz8nioRn2Lo=
X-Gm-Gg: AZFdTZcEYUwT/ehbRF5jWplJz1M3nhVtLsxBFSqCUy/LxMi+/EQlLXzcKEgwk0RTWT3
	BxcEcNyuTCFGVjesxxubQo9vGJy4/cSZbD+L/toVXrp2cHZ04YZyfRaU1GW1LgpP6jjCWLILZEq
	dg8v0JatOrA5i8vUtqm1Vlc3vSt8LaTp2iqoSqS+LtNzgaZaSN3NH/IeTRfiVchP/OZZ8aRN8Lo
	nIOGtTl3hJtha5zs6tcHI63ZyLIfhcoe7q5fxcEcm1o6gMTn9SN6g3yLDgorm5adb/cZ0rRTlSw
	uCTMoNemUVdJvDmmQKJfkkOG/XEnFerAMEyWm3ybrkBDVRE55VZl2VPr2UzyGt9+uVonrU86raS
	OkA+7UUpdwraVpaKD47ltW5gMGaPnsJnjKj70VucCanad78bQXoJLCbMds+zqz1LVFg8oHnlo1d
	3DtLl02D81pY+GMQ8iBL0Z6KilyS2pzE8IjeHrb8L+IPE6NHSUpNSpghstc99A0DFajTpF3JZBk
	8KzxVmoQVnt3chxu9etqjzziaHIXD+wMADSceFg4z+xRyTgTt2ZecDJnPhhbUTaeZumvOVnMzAw
	FY+jUhO0I57WYgBNxt6VAHJRc9tFJ18zlx+4rddchuxtd7LoK91D6pERWP71Fhf78sGQzZ5LMI7
	R+b7w5rFJAFwRrjZgGr3MbqyXovnl79MQVMm38E1s3oz5TW1vodPqOyfYt+wm/ujbzgE8vguf1D
	nHXsF9wcno1Qz8oU3TNhjmqryZGmtOl+NLB2qMMSiPUXY=
X-Received: by 2002:a05:600c:628b:b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bbeb8e110amr97728725e9.26.1796475751687;
        Sat, 05 Dec 2026 05:02:31 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm243562625e9.3.2026.12.05.05.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:02:31 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v4 2/2] usb: dwc2: gadget: restart descriptor DMA bulk and interrupt IN endpoints after BNA
Date: Sat,  5 Dec 2026 15:02:25 +0200
Message-ID: <20261205130225.341741-3-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261205130225.341741-1-vadim@yuzi.co>
References: <20261205130225.341741-1-vadim@yuzi.co>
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

In descriptor DMA mode the core raises BNA and disables an endpoint when
the descriptor it fetches is not marked host ready. For isochronous
endpoints dwc2 handles that; for bulk and interrupt endpoints it only
logs the interrupt at debug level. Nothing was transferred and no
XferCompl follows, so the request stays current, the requests queued
behind it never start, and the function driver waits for a completion
that never comes.

On a Sophgo SG2002 (DWC_otg 4.20a) with a video pipeline loading the
DRAM this happened every minute or two to the bulk IN endpoint of
f_mass_storage: debugfs showed the endpoint disabled with an 18-byte
REQUEST SENSE reply current and nothing done, the 13-byte CSW queued
behind it, and f_mass_storage asleep waiting for its buffer. The host's
command timed out after 30 s and it reset the port. Read in the BNA
handler, the descriptor is 0x0e000012: host ready, last, short,
interrupt on completion, 18 bytes. The chain is written completely
before the endpoint is enabled, so the core fetched the descriptor
before the CPU's stores to it reached memory. On this SoC that window can
be closed separately, by reading the descriptor back before the endpoint
is enabled, but a BNA on such an endpoint should not leave it dead on
any platform.

When a bulk or interrupt IN endpoint other than EP0 raises BNA, is
disabled and not halted, start its current request again, which fills
the descriptor anew. Start it from what has been transferred of it, the
way the next part of a request longer than one chain is started, so that
a BNA on a later part does not send the start of the buffer again. A
scatter-gather request is only started again from its beginning, since
its chain is always built from the first entry of the list. Report a
restart with a rate limited warning, since unlike on an isochronous
endpoint it is not expected. A BNA that leaves a request current on a
disabled endpoint and is not restarted is reported with a rate limited
warning as well, since the endpoint stays stopped until the request is
dequeued; any other BNA stays at debug level, as before.

If the endpoint still reads enabled when the BNA is handled, as on a
core that clears EPENA only after raising BNA, set SNAK and EPDIS, so
that an endpoint-disabled interrupt is sure to come, and restart from
that.

Restart a request at most three times between its start and an
XferCompl. A BNA that comes back after that points at something a
restart does not fix, such as a descriptor the core cannot read, and
restarting on would keep the CPU in the interrupt handler. Report it as
an error and leave the endpoint as before this patch.

Do this only while the first descriptor of the chain still reads host
ready. If the core has taken it, a part of the chain has been
transferred that req.actual does not include yet, and starting again
would transfer that part twice. Such a BNA is only reported, and so is a
BNA on an OUT endpoint: after a BNA an isochronous OUT endpoint holds
the packet it has acknowledged and writes it to the first descriptor as
soon as that is host ready (see "usb: dwc2: gadget: restart descriptor
DMA isochronous OUT endpoints after BNA"). If a bulk OUT
endpoint does the same, filling that descriptor anew would race with the
write and could lose the packet. All the BNAs seen here that a restart
recovered were on bulk IN.

In the BNAs seen here the endpoint was disabled already when the BNA was
handled, and no endpoint-disabled interrupt followed. As a precaution,
an endpoint-disabled interrupt that comes after the restart does not
flush the TxFIFO of the endpoint, which then holds the data of the
restarted request. The restart marks the endpoint for that only when an
endpoint-disabled interrupt for the BNA is latched and not handled yet.
Only the endpoint-disabled handler and the reset paths clear the mark,
not an XferCompl or the start of the next request in the same
interrupt, which would let the flush hit the request started after the
restarted one. The TxFIFO of a halted or stalled endpoint is always
flushed, so that a halt set and cleared by the host still gets the
flush.

BNA interrupts of IN endpoints are only enabled since commit
37981e00503f ("usb: dwc2: Enable BNA interrupt for IN endpoints"). The
commit in the Fixes tag is the one that started these endpoints in
descriptor DMA mode without handling a BNA.

Fixes: aa3e8bc81311 ("usb: dwc2: gadget: DDMA transfer start and complete")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/core.h   |  10 +++
 drivers/usb/dwc2/gadget.c | 151 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 157 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index d7bed6c98ec2..9c35b6f76348 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -128,6 +128,13 @@ struct dwc2_hsotg_req;
  * @isoc_out_drain: Buffer for a descriptor DMA isochronous OUT endpoint to
  *                  take a packet into that no request is queued for.
  * @isoc_out_drain_dma: The DMA address of @isoc_out_drain.
+ * @bna_restarts: Restarts of the current request of a bulk or interrupt IN
+ *                endpoint after a BNA in descriptor DMA mode.
+ * @bna_pending: A BNA of a bulk or interrupt IN endpoint was seen with the
+ *               endpoint still enabled; it is restarted on the endpoint
+ *               disabled interrupt.
+ * @bna_restarted: A bulk or interrupt IN endpoint was restarted after a BNA;
+ *                 its TxFIFO holds the data of the restarted request.
  * @frame_overrun: Indicates SOF number overrun in DSTS
  *
  * This is the driver's state for each registered endpoint, allowing it
@@ -173,6 +180,9 @@ struct dwc2_hsotg_ep {
 	unsigned int            isoc_out_drain_busy:1;
 	unsigned int            isoc_out_drain_tries:3;
 	unsigned int            disable_count;
+	u8                      bna_restarts;
+	unsigned int            bna_pending:1;
+	unsigned int            bna_restarted:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
 	bool			frame_overrun;
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index fdbc9677aef2..bd2e4f397f3c 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -1276,6 +1276,8 @@ static void dwc2_gadget_bna_state_reset(struct dwc2_hsotg_ep *hs_ep)
 			   DEV_DMA_BUFF_STS_HBUSY << DEV_DMA_BUFF_STS_SHIFT);
 	hs_ep->isoc_out_drain_busy = 0;
 	hs_ep->isoc_out_drain_tries = 0;
+	hs_ep->bna_pending = 0;
+	hs_ep->bna_restarted = 0;
 }
 
 /*
@@ -1441,6 +1443,12 @@ static void dwc2_hsotg_start_req(struct dwc2_hsotg *hsotg,
 		}
 	}
 
+	/* See dwc2_gadget_handle_nonisoc_bna() */
+	if (!continuing) {
+		hs_ep->bna_restarts = 0;
+		hs_ep->bna_pending = 0;
+	}
+
 	dma_reg = dir_in ? DIEPDMA(index) : DOEPDMA(index);
 	epctrl_reg = dir_in ? DIEPCTL(index) : DOEPCTL(index);
 	epsize_reg = dir_in ? DIEPTSIZ(index) : DOEPTSIZ(index);
@@ -2790,6 +2798,111 @@ static void dwc2_gadget_handle_isoc_bna(struct dwc2_hsotg_ep *hs_ep)
 	dwc2_gadget_isoc_out_bna_reset(hs_ep, start);
 }
 
+#define DWC2_BNA_RESTARTS	3
+
+/*
+ * dwc2_gadget_handle_nonisoc_bna - handle BNA interrupt for bulk and
+ * interrupt endpoints in descriptor DMA mode.
+ * @hs_ep: The endpoint, not EP0 and not isochronous.
+ * @ints: The endpoint interrupts that came with the BNA, for the log.
+ *
+ * The core raises BNA and disables the endpoint when the descriptor it
+ * fetches is not marked host ready. The chain of a bulk or interrupt
+ * endpoint is complete before the endpoint is enabled, and afterwards the
+ * descriptor reads host ready, so the core read it before the CPU's writes
+ * to it reached memory. Nothing was transferred and no XferCompl
+ * follows: the request stays current, the ones queued behind it never
+ * start, and the function waits until the host gives up and resets the
+ * port. Start the request again from what has been transferred of it, as
+ * for the next part of a request longer than one chain; that fills the
+ * descriptor anew.
+ *
+ * This is done only while the first descriptor of the chain is still host
+ * ready. If the core has taken it, a part of the chain has been transferred
+ * that the request does not account for yet, and starting again would
+ * transfer that part twice. A scatter-gather request is only started again
+ * from its beginning: dwc2_gadget_config_nonisoc_xfer_ddma() builds its chain
+ * from the first entry of the list.
+ *
+ * It is done for IN endpoints only. An OUT endpoint that raised BNA may hold
+ * a packet it has acknowledged already and write it to the first descriptor
+ * as soon as that is host ready, as an isochronous OUT endpoint does, see
+ * dwc2_gadget_isoc_out_held_packet(). Filling the descriptor anew could then
+ * race with that write and lose the packet. A BNA on an OUT endpoint is only
+ * reported.
+ *
+ * A BNA seen while the endpoint is still enabled disables the endpoint, and
+ * the restart runs from the endpoint-disabled interrupt that this is sure to
+ * bring. A BNA that leaves a request
+ * current and is not restarted is reported as a warning: the endpoint stays
+ * stopped until the request is dequeued.
+ *
+ * A request is started again at most DWC2_BNA_RESTARTS times, counted from
+ * its start or its last XferCompl. A BNA that keeps coming back points at
+ * something a restart does not fix, and restarting on would keep the CPU in
+ * the interrupt handler.
+ */
+static void dwc2_gadget_handle_nonisoc_bna(struct dwc2_hsotg_ep *hs_ep,
+					   u32 ints)
+{
+	struct dwc2_hsotg *hsotg = hs_ep->parent;
+	struct dwc2_hsotg_req *hs_req = hs_ep->req;
+	u32 epctl_reg = hs_ep->dir_in ? DIEPCTL(hs_ep->index) :
+					DOEPCTL(hs_ep->index);
+	u32 epctl = dwc2_readl(hsotg, epctl_reg);
+	u32 status = hs_ep->desc_list ? READ_ONCE(hs_ep->desc_list[0].status) : 0;
+	/* A request is current, and nothing else will move the endpoint on. */
+	bool stuck = hs_req && !hs_ep->halted &&
+		     !(epctl & (DXEPCTL_EPENA | DXEPCTL_STALL));
+	bool restart = stuck && hs_ep->dir_in && hs_ep->desc_list &&
+		       (!hs_req->req.num_sgs || !hs_req->req.actual) &&
+		       status >> DEV_DMA_BUFF_STS_SHIFT == DEV_DMA_BUFF_STS_HREADY;
+
+	/*
+	 * Not disabled yet. Disable it, so that an endpoint-disabled
+	 * interrupt is sure to come, and restart from there, see
+	 * dwc2_gadget_handle_ep_disabled().
+	 */
+	if (hs_ep->dir_in && hs_req && !hs_ep->halted &&
+	    (epctl & DXEPCTL_EPENA)) {
+		hs_ep->bna_pending = 1;
+		dwc2_writel(hsotg, epctl | DXEPCTL_SNAK | DXEPCTL_EPDIS,
+			    epctl_reg);
+		return;
+	}
+
+	if (!restart) {
+		if (stuck)
+			dev_warn_ratelimited(hsotg->dev,
+					     "%s: BNA, DxEPINT %08x DxEPCTL %08x descriptor %08x, not restarted, endpoint stopped\n",
+					     hs_ep->name, ints, epctl, status);
+		else
+			dev_dbg(hsotg->dev,
+				"%s: BNA, DxEPINT %08x DxEPCTL %08x descriptor %08x\n",
+				hs_ep->name, ints, epctl, status);
+		return;
+	}
+
+	if (hs_ep->bna_restarts >= DWC2_BNA_RESTARTS) {
+		dev_err_ratelimited(hsotg->dev,
+				    "%s: BNA after %u restarts, descriptor %08x, not restarted\n",
+				    hs_ep->name, hs_ep->bna_restarts, status);
+		return;
+	}
+	hs_ep->bna_restarts++;
+	/*
+	 * An endpoint-disabled interrupt latched for this BNA and not handled
+	 * yet must not flush the data of the restarted request.
+	 */
+	hs_ep->bna_restarted = !(ints & DXEPINT_EPDISBLD) &&
+		(dwc2_readl(hsotg, DIEPINT(hs_ep->index)) & DXEPINT_EPDISBLD);
+
+	dev_warn_ratelimited(hsotg->dev,
+			     "%s: BNA, DxEPINT %08x DxEPCTL %08x descriptor %08x, request restarted\n",
+			     hs_ep->name, ints, epctl, status);
+	dwc2_hsotg_start_req(hsotg, hs_ep, hs_req, true);
+}
+
 /**
  * dwc2_hsotg_rx_data - receive data from the FIFO for an endpoint
  * @hsotg: The device state.
@@ -3392,7 +3505,15 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 	if (dir_in) {
 		int epctl = dwc2_readl(hsotg, epctl_reg);
 
-		dwc2_hsotg_txfifo_flush(hsotg, hs_ep->fifo_index);
+		/*
+		 * A bulk or interrupt endpoint restarted after a BNA, see
+		 * dwc2_gadget_handle_nonisoc_bna(), has the data of the
+		 * restarted request in its TxFIFO already.
+		 */
+		if (!hs_ep->bna_restarted || hs_ep->halted ||
+		    (epctl & DXEPCTL_STALL))
+			dwc2_hsotg_txfifo_flush(hsotg, hs_ep->fifo_index);
+		hs_ep->bna_restarted = 0;
 
 		if ((epctl & DXEPCTL_STALL) && (epctl & DXEPCTL_EPTYPE_BULK)) {
 			int dctl = dwc2_readl(hsotg, DCTL);
@@ -3408,6 +3529,12 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 		}
 	}
 
+	/* See dwc2_gadget_handle_nonisoc_bna() */
+	if (hs_ep->bna_pending) {
+		hs_ep->bna_pending = 0;
+		dwc2_gadget_handle_nonisoc_bna(hs_ep, DXEPINT_EPDISBLD);
+	}
+
 	if (!hs_ep->isochronous)
 		return;
 
@@ -3674,6 +3801,14 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 			__func__, dwc2_readl(hsotg, epctl_reg),
 			dwc2_readl(hsotg, epsiz_reg));
 
+		/*
+		 * See dwc2_gadget_handle_nonisoc_bna(). bna_restarted is left
+		 * to the endpoint-disabled handler below, which may still have
+		 * an interrupt of the BNA to handle.
+		 */
+		hs_ep->bna_restarts = 0;
+		hs_ep->bna_pending = 0;
+
 		/* In DDMA handle isochronous requests separately */
 		if (using_desc_dma(hsotg) && hs_ep->isochronous) {
 			dwc2_gadget_complete_isoc_request_ddma(hs_ep);
@@ -3780,12 +3915,20 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 	if (ints & DXEPINT_BACK2BACKSETUP)
 		dev_dbg(hsotg->dev, "%s: B2BSetup/INEPNakEff\n", __func__);
 
-	if ((ints & DXEPINT_BNAINTR) && (!hs_ep->isochronous || dir_in)) {
+	if ((ints & DXEPINT_BNAINTR) && hs_ep->isochronous && dir_in) {
 		dev_dbg(hsotg->dev, "%s: BNA interrupt\n", __func__);
-		if (hs_ep->isochronous)
-			dwc2_gadget_handle_isoc_bna(hs_ep);
+		dwc2_gadget_handle_isoc_bna(hs_ep);
 	}
 
+	/*
+	 * A bulk or interrupt endpoint is restarted here, after the
+	 * endpoint-disabled handler above has flushed the TxFIFO of an IN
+	 * endpoint.
+	 */
+	if ((ints & DXEPINT_BNAINTR) && !hs_ep->isochronous &&
+	    using_desc_dma(hsotg) && idx)
+		dwc2_gadget_handle_nonisoc_bna(hs_ep, ints);
+
 	if (dir_in && !hs_ep->isochronous) {
 		/* not sure if this is important, but we'll clear it anyway */
 		if (ints & DXEPINT_INTKNTXFEMP) {
-- 
2.56.1.windows.1

