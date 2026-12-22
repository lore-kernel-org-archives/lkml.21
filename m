Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955711;
	b=j1AFmJzpHv43zZidPGSZ7c1GNXqic7IKpJsAkygHqEMWf8ckmkOPFAPJPGdWDxFgin65
	 z2F7Moh7dUfRyvgDC/F37RB3icsu72vXT8jDO8ZjZ/24JIPaM7pO4luNdtXR3MT/bjfm9
	 1vv/TYRBE7pAD/ypwTQWItMauXxVbABVeTE7g9WM1V5+Q1TXAFc31uWSGlfGZzCcUwopK
	 nDtUmxKDvKfMSkPWbaVMcKbxPZcE+KaRCOIy/ZE3zOLZ1v1ijc7Z1ynkU4i5KjVfaKUlO
	 tP94JhdJOTDJrsImGvp9ySgrYzEAUqH5AqY5yby/RYTF4g7YRS+pusSmT+QuSazZJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
	b=jomKliQmQdpgWynJUGZEGPDydLFyrMKiW9xFddqiJ6FLzx9ksGFDF/LM9du31WYRlf5D
	 6thBziH/oaU3pffTmWeyzpKItHjpBepoR5As0A7QraI/79S4haQef7qj3jo9ktN8csjIb
	 ZR/oZF/RH6tglRFzOmHXnqBJ/THxa3nKQ6dvwcse+zsRD7Oxvi2t4uHCrLmftlfr7qMdS
	 jN794GOLW8XObycB1l5FUoYV1R5Vp2FrS89DD/W+TcTHUupSbtk4esiLtpWsY6lvXoPQV
	 3FiEPk9cEdKMai8/Hl1O8rHmUMqhQJjyB5qRoyi5V6+s+Dx/qivJxi8Dn4qgSjQPZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wwmM/x2w";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55DF60A3813
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55DF60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwmM/x2w
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so934603a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955709; x=1798560509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
        b=wwmM/x2wjz5spC4tPP3BzYMve9whVH+13Ue5e3nxR2l92b88etoFR6mBpJtFRgjNnK
         Or8ncztOHVt0vL0ungXe2CUuub6QOkyaoXCN3qCGlWbYbFtxcGa79pCkmJHslxplbzPL
         46QFV9735UyNj8oauY8WM2zHBCCHcB6qnCzqYLBweBLGStLsvVVWttxe7n/ZcfDBf96w
         Ie5oB2rQQC7XBRuXC33IPS/BFOGajYbFEBk6tju3bY+9Lj0hVK37v7xVbt8bKLraRL5a
         6gJQB4PDsL+dsP6AqHWd/7NALvKzMJMb5sE0uG6nXNGQ2JLqhtUTwV+TEoUj1efAF3J3
         WIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955709; x=1798560509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
        b=NN+YjS82p5My9Oa7SGeLH/FofLxAHq1zaSAt2tKZa+f/Hc0W+7bktHZK+VRoCo5yBQ
         EnHRvu6MgLBps2g3ogjPtUtCPK4Cq18LIUSK+zd0sGSeQoq1RAp9peev0YfIKJEGHCS3
         Xjvo3mOwymaEw2+ZLrTnp7qg27MCpDzWJPyTn8bohGcn/xVU00mWcvTdkssVh7t54kk4
         OlpCZpM/0QxRx9CfnXuyJSDMAeLHtE1KdfuumUqOUI+KgruxjMxLaIHBuZjrZA6idzid
         J4tCittE4MzsjwombqKS2bdU+ukHrr0WQntESztUbkOtrZ2xHyG9IU52pPyVi7fjA/lW
         emcw==
X-Forwarded-Encrypted: i=1; AL+hErEG+ZjNfozBXab8DcFkO4eMIwwss0z6lEVZK321vFs6ZaHxwzn7FxMbYpYM4SGlY6xboEE1yoBDN0uIrzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXeQx8M+lI7ptmp7vt1WAQffdgbNAaxWuz2us0cG9S87UI+FNm
	t3QGSwcidqMALTTbPOEW79QEwftFy2dbiQFN9dvBHmsrPRB2FdcvFb+kLhiJSuyk91o=
X-Gm-Gg: AZFdTZeYNBCQJWxrVaBJsYpX//+7/EqgU6qtEYvxqbnjfkNJV/ijQRiZCBSmDWMB55L
	lfzxPvgJLfyOEUovjShhIbqj4RmM79myAR3PcnlqPRZxZso2ufC01IF+WY0AoMsOCxYhqoVqtCn
	26pC3f7er3g5LDjefZHe7LYzDNSoOIewT32CqW9Ha0IEkDbTWkfHFuiSJi+WwXvJXZbib+JVVd2
	EZBU+BK+TQcxmvayUQkqa8/heQ+Y/KlZ+ZMWhzL8fSqS0nlwWcMqr5YuWHGoa3eOC2YlxhbGB8P
	WfTO53DTBYX04A1Bug/9crenktSvGfsoF9lzgHxiLztCjNO8sZBfOVj9fCPujOvZZ6oCi1jiroy
	LJWWBuxLm3rIH64pyRlXLq4Sahi0/DZ2JaLl08ar/lkoYIcyEetwIpkdegkuIm/aX4bHrUhZqFZ
	pkC9IQaw8YopX0jkWyrF05cB1sK3Jvks/goVHr+bmKOawQ5JXvGJR4QwYUH6iGSNyZU3LnTP45R
	Dyg1ys+DKXo1JF+4JFwtNyT5+Fg3wG3oLnjDNqrDOMokjrVDEd1zks4U3XnatTw0eXjQX7NdX8F
	RwQhOjfMd+VjbtsbhalP1aXDNl+qD0tuv40HwnbftSlub1ZOWoN0ppS8j26bukcHarO8pqVntfL
	p
X-Received: by 2002:a05:6402:4449:b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6d2fed377c6mr1503396a12.8.1797955709224;
        Tue, 22 Dec 2026 08:08:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 11/13] wifi: brcmfmac: handle the RxPost ring events of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:14 +0100
Message-ID: <20261222160816.946121-12-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

PCIe-IPC firmware stops the hardware behind the RxPost ring when a radio
goes down or up, and has the host start over with an empty ring. It sends
an event for each step: stop posting buffers, take back the ones in the
ring, and post new ones from index 0. After the last step the host has to
enable the receive path with the hwa_rx_en iovar. Buffers that the hardware
had already fetched come back as completions without data.

If the driver ignores the events, an access point starts, but stations
cannot connect because their frames do not reach the host.

The RxPost ring is now used by the event worker, too. Protect it with a
mutex, which is fine for the irq thread.

Vendors number their newer events differently, so map this one in the BCA
module.

The event is in bcmevent.h, and what the host has to do in dhd_msgbuf.c and
dhd_linux.c of Broadcom's DHD driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bca/core.c    |  10 ++
 .../broadcom/brcm80211/brcmfmac/commonring.c  |  13 ++
 .../broadcom/brcm80211/brcmfmac/commonring.h  |   1 +
 .../broadcom/brcm80211/brcmfmac/fweh.h        |   9 +-
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 111 ++++++++++++++++++
 5 files changed, 143 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
index 6cb8343da936..029ae87f1346 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
@@ -11,8 +11,17 @@
 
 #include "vops.h"
 
+/* event codes of BCA firmware that differ from other vendors */
+#define BRCMF_BCA_E_HWA_EVENT		181
 #define BRCMF_BCA_E_LAST		212
 
+static const struct brcmf_fweh_event_map brcmf_bca_event_map = {
+	.items = {
+		{ BRCMF_E_HWA_EVENT, BRCMF_BCA_E_HWA_EVENT },
+	},
+	.n_items = 1
+};
+
 static void brcmf_bca_feat_attach(struct brcmf_if *ifp)
 {
 	/* SAE support not confirmed so disabling for now */
@@ -28,6 +37,7 @@ static int brcmf_bca_alloc_fweh_info(struct brcmf_pub *drvr)
 		return -ENOMEM;
 
 	fweh->num_event_codes = BRCMF_BCA_E_LAST;
+	fweh->event_map = &brcmf_bca_event_map;
 	drvr->fweh = fweh;
 	return 0;
 }
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
index e44236cb210e..aa78c4cd4018 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
@@ -48,6 +48,19 @@ void brcmf_commonring_config(struct brcmf_commonring *commonring, u16 depth,
 }
 
 
+/* Empty a submission ring, whatever the firmware has read of it. */
+int brcmf_commonring_reset(struct brcmf_commonring *commonring)
+{
+	commonring->r_ptr = 0;
+	commonring->w_ptr = 0;
+	commonring->was_full = false;
+	if (commonring->cr_write_rptr)
+		commonring->cr_write_rptr(commonring->cr_ctx);
+
+	return brcmf_commonring_write_complete(commonring);
+}
+
+
 void brcmf_commonring_lock(struct brcmf_commonring *commonring)
 		__acquires(&commonring->lock)
 {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
index 7fb11f4823e4..0a9a4cc40211 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
@@ -40,6 +40,7 @@ void brcmf_commonring_register_cb(struct brcmf_commonring *commonring,
 				  int (*cr_write_wptr)(void *ctx), void *ctx);
 void brcmf_commonring_config(struct brcmf_commonring *commonring, u16 depth,
 			     u16 item_len, void *buf_addr);
+int brcmf_commonring_reset(struct brcmf_commonring *commonring);
 void brcmf_commonring_lock(struct brcmf_commonring *commonring);
 void brcmf_commonring_unlock(struct brcmf_commonring *commonring);
 bool brcmf_commonring_write_available(struct brcmf_commonring *commonring);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
index 53c4b58e6323..a2459853a600 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
@@ -98,7 +98,8 @@ struct brcmf_cfg80211_info;
 	BRCMF_ABSTRACT_ENUM_DEF(EXT_AUTH_REQ, 0) \
 	BRCMF_ABSTRACT_ENUM_DEF(EXT_AUTH_FRAME_RX, 1) \
 	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_TXSTATUS, 2) \
-	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_OFFCHAN_DONE, 3)
+	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_OFFCHAN_DONE, 3) \
+	BRCMF_ABSTRACT_ENUM_DEF(HWA_EVENT, 4)
 
 #define BRCMF_ENUM_DEF(id, val) \
 	BRCMF_E_##id = (val),
@@ -161,6 +162,12 @@ enum brcmf_fweh_event_code {
 #define BRCMF_E_REASON_TDLS_PEER_CONNECTED	1
 #define BRCMF_E_REASON_TDLS_PEER_DISCONNECTED	2
 
+/* reason field values for HWA_EVENT event */
+#define BRCMF_E_REASON_HWA_RX_STOP		0
+#define BRCMF_E_REASON_HWA_RX_POST		1
+#define BRCMF_E_REASON_HWA_RX_REINIT		2
+#define BRCMF_E_REASON_HWA_RX_STOP_REFILL	3
+
 /* reason field values for PSK_SUP event */
 #define BRCMF_E_REASON_FWSUP_OTHER		0
 #define BRCMF_E_REASON_FWSUP_DECRYPT_KEY_DATA	1
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 18af6518d730..1652c74ec2a6 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -23,6 +23,7 @@
 #include "commonring.h"
 #include "flowring.h"
 #include "bus.h"
+#include "fwil.h"
 #include "tracepoint.h"
 
 
@@ -300,6 +301,9 @@ struct brcmf_msgbuf {
 	u32 max_rxbufpost;
 	u16 rx_metadata_offset;
 	u32 rxbufpost;
+	/* the RxPost ring, for the irq thread and the HWA events */
+	struct mutex rxpost_lock;
+	bool rxpost_stopped;
 
 	u32 max_ioctlrespbuf;
 	u32 cur_ioctlrespbuf;
@@ -1228,6 +1232,9 @@ brcmf_msgbuf_rxbuf_data_fill(struct brcmf_msgbuf *msgbuf)
 	u32 fillbufs;
 	u32 retcount;
 
+	if (msgbuf->rxpost_stopped)
+		return;
+
 	fillbufs = msgbuf->max_rxbufpost - msgbuf->rxbufpost;
 
 	while (fillbufs) {
@@ -1249,6 +1256,100 @@ brcmf_msgbuf_update_rxbufpost_count(struct brcmf_msgbuf *msgbuf, u16 rxcnt)
 		brcmf_msgbuf_rxbuf_data_fill(msgbuf);
 }
 
+/*
+ * Free the buffers in the RxPost ring that the firmware has not taken yet, and
+ * clear the ring, so that an old item cannot be taken for a new one later.
+ */
+static void brcmf_msgbuf_rxpost_reclaim(struct brcmf_msgbuf *msgbuf)
+{
+	struct device *dev = msgbuf->drvr->bus_if->dev;
+	struct brcmf_commonring *commonring;
+	struct msgbuf_cwi_rx_post *cwi;
+	struct sk_buff *skb;
+	u32 pktid;
+	u16 idx;
+
+	commonring = msgbuf->commonrings[BRCMF_H2D_MSGRING_RXPOST_SUBMIT];
+	/* the read index tells which buffers the hardware has not fetched */
+	if (commonring->cr_update_rptr &&
+	    commonring->cr_update_rptr(commonring->cr_ctx))
+		return;
+
+	idx = commonring->r_ptr;
+	while (idx < commonring->depth && idx != commonring->w_ptr) {
+		cwi = commonring->buf_addr + idx * commonring->item_len;
+		if (++idx == commonring->depth)
+			idx = 0;
+
+		pktid = le32_to_cpu(cwi->pktid);
+		if (!pktid)
+			continue;
+
+		skb = brcmf_msgbuf_get_pktid(dev, msgbuf->rx_pktids, pktid - 1);
+		if (!skb)
+			continue;
+
+		brcmu_pkt_buf_free_skb(skb);
+		msgbuf->rxbufpost--;
+	}
+
+	memset(commonring->buf_addr, 0,
+	       commonring->depth * commonring->item_len);
+	brcmf_commonring_reset(commonring);
+}
+
+/*
+ * PCIe-IPC firmware stops the hardware that serves the RxPost ring while it
+ * reconfigures the radio, and has the host start over with an empty ring.
+ */
+static int brcmf_msgbuf_hwa_event(struct brcmf_if *ifp,
+				  const struct brcmf_event_msg *evtmsg,
+				  void *data)
+{
+	struct brcmf_msgbuf *msgbuf = ifp->drvr->proto->pd;
+	struct brcmf_commonring *commonring;
+
+	brcmf_dbg(MSGBUF, "HWA event %u\n", evtmsg->reason);
+	commonring = msgbuf->commonrings[BRCMF_H2D_MSGRING_RXPOST_SUBMIT];
+
+	switch (evtmsg->reason) {
+	case BRCMF_E_REASON_HWA_RX_STOP_REFILL:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = true;
+		mutex_unlock(&msgbuf->rxpost_lock);
+		return 0;
+	case BRCMF_E_REASON_HWA_RX_STOP:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = true;
+		brcmf_msgbuf_rxpost_reclaim(msgbuf);
+		mutex_unlock(&msgbuf->rxpost_lock);
+		return 0;
+	case BRCMF_E_REASON_HWA_RX_POST:
+	case BRCMF_E_REASON_HWA_RX_REINIT:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = false;
+		brcmf_msgbuf_rxbuf_data_fill(msgbuf);
+		/* also without new buffers, as Broadcom's driver does */
+		brcmf_commonring_write_complete(commonring);
+		mutex_unlock(&msgbuf->rxpost_lock);
+
+		return brcmf_fil_iovar_int_set(ifp, "hwa_rx_en", 1);
+	default:
+		return 0;
+	}
+}
+
+static int brcmf_msgbuf_init_done(struct brcmf_pub *drvr)
+{
+	struct brcmf_msgbuf *msgbuf = drvr->proto->pd;
+
+	if (!msgbuf->ipc)
+		return 0;
+
+	return brcmf_fweh_register(drvr, BRCMF_E_HWA_EVENT,
+				   brcmf_msgbuf_hwa_event);
+}
+
 
 static u32
 brcmf_msgbuf_rxbuf_ctrl_post(struct brcmf_msgbuf *msgbuf, bool event_buf,
@@ -1424,6 +1525,12 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
+	/* PCIe-IPC firmware returns a buffer it did not use */
+	if (msgbuf->ipc && !buflen) {
+		brcmu_pkt_buf_free_skb(skb);
+		return;
+	}
+
 	if (data_offset)
 		skb_pull(skb, data_offset);
 	else if (msgbuf->rx_dataoffset)
@@ -1661,7 +1768,9 @@ int brcmf_proto_msgbuf_rx_trigger(struct device *dev)
 	u32 flowid;
 	int qlen;
 
+	mutex_lock(&msgbuf->rxpost_lock);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_RX_COMPLETE);
+	mutex_unlock(&msgbuf->rxpost_lock);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_TX_COMPLETE);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_CONTROL_COMPLETE);
 
@@ -1872,6 +1981,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 
 	msgbuf->drvr = drvr;
 	msgbuf->ipc = if_msgbuf->ipc;
+	mutex_init(&msgbuf->rxpost_lock);
 	/* room for brcmf_msgbuf_push_snap() */
 	if (msgbuf->ipc)
 		drvr->hdrlen += BRCMF_MSGBUF_SNAP_HLEN;
@@ -1894,6 +2004,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 	drvr->proto->add_tdls_peer = brcmf_msgbuf_add_tdls_peer;
 	drvr->proto->rxreorder = brcmf_msgbuf_rxreorder;
 	drvr->proto->debugfs_create = brcmf_msgbuf_debugfs_create;
+	drvr->proto->init_done = brcmf_msgbuf_init_done;
 	drvr->proto->pd = msgbuf;
 
 	init_waitqueue_head(&msgbuf->ioctl_resp_wait);
-- 
2.56.1

