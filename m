Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135368;
	b=WSLUo21IwUufAwH+0fO3q0Jjstyqh8OCn2k7vHhbEo+Y102cskJssEqR9VSFdK4HDR7t
	 qvh1uRyFDMqEAoZnRcCQL97TVYjrZY8WsSf5q8km+0aZ8orXXH8dgqDKEcU7MHa63fz3o
	 pdemz1E9p18Qc6C+0wM55WH0iWW/wB11vfLh5Bpv1n7HV2Few9OA7irza8q7oa6C7CZ8K
	 9J71rxNCJ+qOSONFwHr6hohZ5gp/bpwetWf7u2csj3T39zRqSTnJlTCVJEdR5tN0pT3AV
	 IxyLkyfjIyyJFozgsQNrgyTyGmmv2qH0jRske/Gr8MNTWOJb4wr4UqW1SmL/Tl7Qhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
	b=tMh0JyZBwpL1vEHQv7hrY56VEU8dSIeRmnd0Oz3tWaYxSiw3NmRAjXWkuZtxbMx/65YC
	 elQFpjaQ1UlbsuGt9+XudJdfp1AsZ8cnhnjOSRpvKLaRTn4lZPqoDSOBHF6O7w1HZPAqN
	 CovSnMzfZIr5hcIb87NK7Hpzx9XP2CRL+m+cDTK1xsS2V4y4hwXCxMDiWwwn7yvM8klIs
	 0SIw7NeYKf9zRVXXEiXkSb0/zUrANslVlxyKXBpnF9lcwginB2sPmC2IJXw/Id8uVz1+x
	 YlFZ1wVncqGUDWLJWjtsmpuZbBo07M0mUSm8w+LQO7l88cGrkBWexNfAyXx/75A+k+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=HoZk7XWk;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8484A606A6BE
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8484A606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=HoZk7XWk
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso110246245e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796135367; x=1796740167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
        b=HoZk7XWkwEuV8EFf3kswUJACrXw9SNYHhn6lIuYJCLCzysXv9YN2wEzBg0xW0/6pIz
         9oYPDvRvkZuQb5DtFRiyXxhkguC3ChI0Z4mZElMA9Xk7q3UCWMTMX3SSRsXRGBAASmrK
         dH9gNHU5WWqWoRi8YFTx8hougTemYJq0g5ugU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135367; x=1796740167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSDzNXQJDvMsf3ZxApgMa5zEmdOOw7OrqN0TzdnVSFg=;
        b=RxQFO+PzN9BBDmPRPu5WuN7ojQvopTduV010cUADiDE7QQrDDPItbV/5G7/ZclJVM+
         /2Q4InposSzKr58TdIe5nt3QF63x1SsZPlNcK3pE1w2XMnLNFxCfCwS91K5OqCedV8Zl
         3j3Ia9Y+yFX5m+w95ZdrifJoUNJr2E96EJ3sb4jry8AqO1VnaKGfBQ7ubgtWhVNrcV/R
         C66sdVw5upz1ArWj5g1J/6dOjDrbGsHYiCWrmTmrZQsbWfbO1PJulN6v+wB6IzURPKQN
         x16+gHq9X3BJ4ZsZXoChYT8WngUV7jn0wTkc6qaGvZ3EY0ZHvJA00fZkZY9u32LsdOLP
         SsTA==
X-Forwarded-Encrypted: i=1; AL+hErH2/bNCmv4SNa4WrgEWdtKsw00YWRUrmboMqKp5/15z9buXCI67/ZNWalmqVZy3fMFL4e19QwmwqiqM7MU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P93QLSM88oglvdavid+rrapXspOO3/tCSIU0l0VbBG4xprHcN
	0utO1hBVTFlTkAu3UY7e27g0zId3ofuBE72G5QESCgPZGf38z3aBxos9aimDtRZKbi8=
X-Gm-Gg: AZFdTZfFcimyJcgdCwEe07NxbN0XM1ci4Tte5VM8wdv7uVKyDF3jT0qluMQC9N861Y7
	WFCB5Vpx7BsLy85gqYEnQhByvReuGsgQ2oYtkudPWadlde6UghsAoT/nHIXX18H+bcJHkVLC0H/
	h/BKd81ptnpkCoEQse266zSbqQ4Avh8agg3ApElepsqwzryhUEdnRYA+It9/d/wxlJa9p0gZZve
	ZyztMIrGDhTJHKyyqHvzfGrC4r5lfr5KqHJAqqPI8deNcaG3SxLnyGmuG83xFh+L1ohVlwIV3d2
	TBw495hm/7feqLAj2FBPjE79K7ENRPvAF2rktYgbXAoEvMEsU48vRzR+npDYAauAeyvEEngQB85
	W9GFlkFLfisOnraMtqRQ5xdreXrXehnIuVOruju02cqw/jGo2UvcwjdkX/0px8olmDNKZgbzIf3
	GT3qrCGLxZ22uyrrDpAVamiZU5QgU+zCzazzaO2lTiU9sweWIDi/DRRDmSzOSC320cvcTD6jzM8
	xHmOv6On78cwrazIWysaYnT1rlJvP5NR4URkGe4EAheUuQF5+esg8TuoTdlPo9FtQxCqRL8GpYs
	joXBEC2QuUSL/aCuCjYPDGPaOfgqB5/w3alUkImFeSVkJV69XshUQJyK9Z8D873Pd9uorXdGujh
	GDQbdcckDx2bnwfs1uddBUcQFX6BhkmLhqH0n6JQYQLtl09l1DBsvp8W6vgAs1ZPzaq0QnctVVn
	gqB9sO5BpBpUhoTSGkw9Su37PSIU0PFts3aF8AzZ/IZBg=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751431735e9.3.1796135366909;
        Tue, 01 Dec 2026 06:29:26 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1011034555e9.10.2026.12.01.06.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:29:26 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v3 2/3] usb: dwc2: gadget: restart descriptor DMA bulk and interrupt endpoints after BNA
Date: Tue,  1 Dec 2026 16:29:18 +0200
Message-ID: <20261201142920.49830-3-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261201142920.49830-1-vadim@yuzi.co>
References: <20261201142920.49830-1-vadim@yuzi.co>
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
before the CPU's stores to it reached memory. The next patch closes
that window on this SoC, but a BNA on such an endpoint should not leave
it dead on any platform.

When a bulk or interrupt endpoint other than EP0 raises BNA, is disabled
and not halted, start its current request again, which fills the
descriptor anew. Start it from what has been transferred of it, the way
the next part of a request longer than one chain is started, so that a
BNA on a later part does not send or fill the start of the buffer
again. Report the BNA with a rate limited warning instead of
at debug level: unlike on an isochronous endpoint it is not expected.

Do this only while the first descriptor of the chain still reads host
ready. If the core has taken it, a part of the chain has been
transferred that req.actual does not include yet, and starting again
would transfer that part twice. Such a BNA is only reported.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 55 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 8ca0667b4c85..3f3de2fd4590 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2502,6 +2502,52 @@ static void dwc2_gadget_handle_isoc_bna(struct dwc2_hsotg_ep *hs_ep)
 		dwc2_gadget_restart_isoc_out_ddma(hs_ep);
 }
 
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
+ * transfer that part twice.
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
+	bool restart = hs_req && !hs_ep->halted && hs_ep->desc_list &&
+		       !(epctl & (DXEPCTL_EPENA | DXEPCTL_STALL)) &&
+		       status >> DEV_DMA_BUFF_STS_SHIFT == DEV_DMA_BUFF_STS_HREADY;
+
+	dev_warn_ratelimited(hsotg->dev,
+			     "%s: BNA, DxEPINT %08x DxEPCTL %08x descriptor %08x, %s\n",
+			     hs_ep->name, ints, epctl, status,
+			     restart ? "request restarted" : "not restarted");
+
+	if (!restart)
+		return;
+
+	dwc2_hsotg_start_req(hsotg, hs_ep, hs_req, true);
+}
+
 /**
  * dwc2_hsotg_rx_data - receive data from the FIFO for an endpoint
  * @hsotg: The device state.
@@ -3472,6 +3518,15 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 	if (ints & DXEPINT_BACK2BACKSETUP)
 		dev_dbg(hsotg->dev, "%s: B2BSetup/INEPNakEff\n", __func__);
 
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

