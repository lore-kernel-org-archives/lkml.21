Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955709;
	b=M8bXO8FV4pmJgh6dNQjFQK8kgufLveTXUW6qHH/1EZYTfY2joJ0Ki+QyS/jftCpRdpLs
	 DABnj/8ia50kYiTtmI69vI2I9I4eT3ZNmETnnnQPhHoQpIlqX0+x3MaqP2qrKcFmobM6y
	 WfanL8ICDbN4ZCGHjobBozfCewDF9QoDWvdzP1/+6ort6DIcS3qpcg9ao2NWrXO9FwUrN
	 Ok/xhgPODzoJkLB2RMevlIlaMgKtkiJ9DfG0N05hdO4zyC0ni1jNEQcfJTETO0y0neAnG
	 deVi250hMa380uoe9PrhkYD3JBcGL5YOap00AfOFKWSFE0nkHPEZOKT75jw8JUeza9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
	b=UPByuEQDTvXHThGieJI1Ze73CufeQf03ZzfIrgog7kZNJrJ0zHF3FdgnDNIzNSmqtoPD
	 JtDVLUjG45v/teYNUWVa7I+r5b5qpE1dJ4MNz+BsYhEhihp3Js1x99ec7oDA43PG/JcFo
	 h6IDpjwrLOi8qZWUoxezZ2YQaOfdGwKXzhLnjXu2E2N8rFqCYc2FzZuwrIBO5SlMFv7Zx
	 42WjX1Hxuxz67TMiZZwfRl+3oXMksBFWhizy6+qmeeY8eIE30NbSUmOCfMvBNdP4/AcSk
	 zIXo3ifFWEBgMxZ5tOnDmSV3kReHtHxCXjeuXdz5wsrTHyezYDYbfyxmAKRYEWP0e2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhYaZmUy;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360E360A2633
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360E360A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhYaZmUy
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1040559a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955708; x=1798560508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
        b=hhYaZmUySwgkDaVcaOpPyf/wF+RG71t7WeUj+JKTvyV1VRcq3rksFoqFjUKsBRmIay
         8+2d3dVnB7P9IjB/cJmhQj81DCCaNyIw9ZeyCDOeGdWdHbQFkVO8GldxJcybthEQJsVl
         d1xFd5d0C8GSXx2GbFnoojsWLq+v4scKzaNTyPK0U/w5bSoK065QgTZ8SkrkJQ2ufvWv
         CpvY6dU8npCY25u/lRMAtK3tLp/NA3GGew6XnJ+kSVXRKFU47abwg85uL5KOJgUMhnfh
         smUDcb23V1jJLG9pN5Lx4yDWhr3+gU7a2p9EizkX2sxapeONYDi1sfUJ0Mj13OtExf38
         /4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955708; x=1798560508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
        b=u2Enz/x9DJyucXCpV3tyuNcjjlpATtB7sTxW1QSETD4oeExz1GdyenLAy09kkaoBi9
         ZRG8/movyIZuBoy2N0Mw5n0UYsPLGdkEDGygubG0JOSIG2gy9NGJNuE8cktIVa0XsK49
         3/BFKNZZImNtYGviykRnFPXglKV9rmRO74m5zDHoh9xeomd8DPn/Vi+HqrIT8PL8jmcM
         mFVmr6Fnr78ExL+mnXwu0JOTvXfpDxvQC4qMUwGBeBBWVzhDwI85qksg+Ai4Pjb5JAX7
         i1EEEnAVu1/nObV0i7RgzTC4XuZdQNdc4qFQymbr9826EZBSUX9S7ksTySBRYqpp67U9
         80Pg==
X-Forwarded-Encrypted: i=1; AL+hErEb254yiW+rrbdHzMpJ/perz7z8kAHSw3X4XQOrle53ymX+Sy8yhGZkZbb3HPDh6DKiLm07C4vwA7Rsw40=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpG++Qr9WsZOnzdzWTmtOEBcdJTCdzELHSxJp1TGWyuLJvO4W4
	C1ocXm+p1TbvmHnVNLwKclZbeLiTIIgAPpihRgYs1P1DybMdyieJOY2S
X-Gm-Gg: AZFdTZcGOhpjmUVZWGqOw7YTMKTgrGg/Bu/Q2bZBB8e+EzNf7ioDbV2Yi1oQwDrvM1s
	aVdeZKlB4yBz3Tt+b0j4yDwS/R6krIEwHRJrRLaLhcf9QDQnuWyoyl3dzY81u8NzJuLRc+kwzUb
	0fXvlKhvfp81e65F7/lHDqGvHWlFiLMpJbnkY6kevLA1A30CDC6d83Qt6fo9EHheDHFHt504FIV
	79eLFdxYU0EMb2tbxlmEtQ+J5Qjh5hmN7voDSR6IkBLoWRjCcYazzPEBfL3sXZSN0fYAfMV8QEq
	YstI7HanvMwQL3Tm2DJraJhc9vzPK1dTEvFLqCPqHMNm6ceDUejp7ECgTeiii8WpJ4+Ih7d3F39
	4U/MT9VVBNJY/a95BfkNEqKg02lBCpVkmIAVVr31OwgMvEZeQGXKI4BiewBeMZ+H2M6dbOtWAvH
	hyZYuXY7NPh3h6leZPeHz0sUCekEXSl+64Q+Z4gh1ah7Q5fICynuVs4biOUrMzyh+qCPxFoR1zY
	TcyKQxIH9BAbzK4zB0Esif3kVaF1ix9NppvyHuUddRsyler0l4irL1P7oOrcl9PGc0NNy/ZJruh
	l4HSVdzZhR/d5cMEKKD7/Qtd98iA2KGtOwFuHICh2ZHh9FW5ErnPSQKy/YMNM5GyYgr3usSQHpz
	e
X-Received: by 2002:a05:6402:4506:b0:6ba:37ab:bbea with SMTP id 4fb4d7f45d1cf-6d300085004mr1498950a12.18.1797955707539;
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 08/13] wifi: brcmfmac: msgbuf: build the LLC/SNAP header for PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:11 +0100
Message-ID: <20261222160816.946121-9-kudzo51@gmail.com>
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

PCIe-IPC firmware takes the addresses of a frame from the work item, but it
leaves the LLC/SNAP header of the frame body to the host. It reads the
header from the 8 bytes in front of the payload. When it aggregates frames
into an A-MSDU, it takes the complete subframe header from there, which has
the addresses and the length as well.

Without this, frames go out with whatever is in front of the payload, and
stations cannot connect.

Insert the header before a frame is mapped for DMA. Remove it again when
the frame is put back into its queue or has been sent, because
brcmf_txfinalize() looks at the type of the frame. The core already takes
care that there is enough headroom, it only has to know the size.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 62 +++++++++++++++++--
 1 file changed, 57 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 50b7285819d2..9cb8a8b71879 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -11,6 +11,7 @@
 #include <linux/types.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
+#include <net/cfg80211.h>
 
 #include <brcmu_utils.h>
 #include <brcmu_wifi.h>
@@ -74,6 +75,9 @@
 
 #define BRCMF_MAX_TXSTATUS_WAIT_RETRIES		10
 
+/* LLC/SNAP header of a frame body: rfc1042_header and the type */
+#define BRCMF_MSGBUF_SNAP_HLEN			8
+
 struct msgbuf_common_hdr {
 	u8				msgtype;
 	u8				ifidx;
@@ -849,19 +853,54 @@ static void brcmf_msgbuf_fill_tx_post(struct msgbuf_tx_msghdr *tx_msghdr,
 	tx_msghdr->metadata_buf_addr.low_addr = 0;
 }
 
+/*
+ * PCIe-IPC firmware does not build the start of the frame body, it takes it
+ * from host memory, right in front of the payload. It expects the header of an
+ * A-MSDU subframe there: the addresses, the length and the LLC/SNAP header. The
+ * core has made room for it, see brcmf_proto_msgbuf_attach(). Frames with a
+ * length instead of a type get a SNAP header as well, as in Broadcom's driver.
+ */
+static void brcmf_msgbuf_push_snap(struct sk_buff *skb)
+{
+	struct ethhdr *eh = (struct ethhdr *)skb->data;
+	const u8 *snap = rfc1042_header;
+
+	if (eh->h_proto == htons(ETH_P_AARP) || eh->h_proto == htons(ETH_P_IPX))
+		snap = bridge_tunnel_header;
+
+	/* the type stays where it is, that is behind the SNAP header */
+	eh = skb_push(skb, BRCMF_MSGBUF_SNAP_HLEN);
+	memmove(eh, skb->data + BRCMF_MSGBUF_SNAP_HLEN, 2 * ETH_ALEN);
+	eh->h_proto = htons(skb->len - ETH_HLEN);
+	memcpy(eh + 1, snap, sizeof(rfc1042_header));
+}
+
+static void brcmf_msgbuf_pull_snap(struct sk_buff *skb)
+{
+	memmove(skb->data + BRCMF_MSGBUF_SNAP_HLEN, skb->data, 2 * ETH_ALEN);
+	skb_pull(skb, BRCMF_MSGBUF_SNAP_HLEN);
+}
+
 static void brcmf_msgbuf_fill_tx_cwi(struct msgbuf_cwi_tx_post *cwi,
 				     struct sk_buff *skb, u8 ifidx, u32 pktid,
 				     dma_addr_t physaddr)
 {
+	u32 hlen = ETH_HLEN + BRCMF_MSGBUF_SNAP_HLEN;
+
 	cwi->pktid = cpu_to_le32(pktid + 1);
 	cwi->ifidx_prio = (ifidx & MSGBUF_CWI_IFIDX_MASK) |
 			  (skb->priority & 0x07) << MSGBUF_CWI_PRIO_SHIFT;
 	cwi->flags = BRCMF_MSGBUF_PKT_FLAGS_FRAME_802_3 <<
 		     MSGBUF_CWI_TX_FLAGS_SHIFT;
-	cwi->data_len = cpu_to_le16(skb->len - ETH_HLEN);
-	cwi->data_buf_addr.low_addr = cpu_to_le32(lower_32_bits(physaddr));
-	cwi->data_buf_addr.high_addr = cpu_to_le32(upper_32_bits(physaddr));
-	memcpy(cwi->txhdr, skb->data, ETH_HLEN);
+	cwi->data_len = cpu_to_le16(skb->len - hlen);
+	cwi->data_buf_addr.low_addr = cpu_to_le32(lower_32_bits(physaddr +
+								hlen));
+	cwi->data_buf_addr.high_addr = cpu_to_le32(upper_32_bits(physaddr +
+								 hlen));
+	/* the frame has the type behind the SNAP header */
+	memcpy(cwi->txhdr, skb->data, 2 * ETH_ALEN);
+	memcpy(cwi->txhdr + 2 * ETH_ALEN, skb->data + hlen - sizeof(__be16),
+	       sizeof(__be16));
 	cwi->rsvd0 = 0;
 }
 
@@ -893,9 +932,14 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 			break;
 		}
 		skb_orphan(skb);
+		if (msgbuf->ipc)
+			brcmf_msgbuf_push_snap(skb);
 		if (brcmf_msgbuf_alloc_pktid(msgbuf->drvr->bus_if->dev,
-					     msgbuf->tx_pktids, skb, ETH_HLEN,
+					     msgbuf->tx_pktids, skb,
+					     msgbuf->ipc ? 0 : ETH_HLEN,
 					     &physaddr, &pktid)) {
+			if (msgbuf->ipc)
+				brcmf_msgbuf_pull_snap(skb);
 			brcmf_flowring_reinsert(flow, flowid, skb);
 			bphy_err(drvr, "No PKTID available !!\n");
 			break;
@@ -906,6 +950,8 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 		if (!ret_ptr) {
 			brcmf_msgbuf_get_pktid(msgbuf->drvr->bus_if->dev,
 					       msgbuf->tx_pktids, pktid);
+			if (msgbuf->ipc)
+				brcmf_msgbuf_pull_snap(skb);
 			brcmf_flowring_reinsert(flow, flowid, skb);
 			break;
 		}
@@ -1065,6 +1111,9 @@ brcmf_msgbuf_process_txstatus(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
+	if (msgbuf->ipc)
+		brcmf_msgbuf_pull_snap(skb);
+
 	if (!brcmf_msgbuf_get_flowid(msgbuf, flow_ring_id, &flowid)) {
 		brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, ifidx), skb,
 				 false);
@@ -1818,6 +1867,9 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 
 	msgbuf->drvr = drvr;
 	msgbuf->ipc = if_msgbuf->ipc;
+	/* room for brcmf_msgbuf_push_snap() */
+	if (msgbuf->ipc)
+		drvr->hdrlen += BRCMF_MSGBUF_SNAP_HLEN;
 	msgbuf->ioctbuf = dma_alloc_coherent(drvr->bus_if->dev,
 					     BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 					     &msgbuf->ioctbuf_handle,
-- 
2.56.1

