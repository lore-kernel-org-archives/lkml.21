Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955706;
	b=dMk45bfDALuryRQepgwVyWe8qLsu58bb2h2IYclK08fRd+PsY/SUJlv6SN6doiFfMZWO
	 Jr+vIaNSsAItIs5+8XKBcZw2mM7qKFA2CWHP2H3ksvz65l9CXBK3S/AGcFrVyybL1Fidz
	 JSE0tZyr7Ju+euuov9moEUfkFg+WHm+u3m0ZTcgitlDTRURTIt/VladR5XoJemDoBZ/Kh
	 LnLKONlyev9OQ5eFdEikz3avT/HdRHCTqCid6ILr4Gwp8QqXKrfgYHX1WvHwfiDoUe1BX
	 NzUJ8wtgema8XpodACMyXqEdMmvTtep95lvQ2F7CtbibzJn0FlHygfAOC+w2n/ZBk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IaGOH76HbC076QPNV5O+ohkshQZAH7wsCMHgm4ymxng=;
	b=Ed1tfhVPzF51IGTbV7Ozthl0TA2B/iuj7qI2gRPaW690hIYhGHk6iMfQVzBGzgD9uAQU
	 byVeSf3y0leV8m+HP9pDwHlxhRy8v35dpCvtFCjL6gu5fv+AfUAJcnmrlmL3MT2daM4uP
	 kxPGRfb1hLQHdrHtnBDZUQELVlQC9l/v3NaFKKCdRQdwpcWFWsI/KOVQPc2H6lxev+OSv
	 ZkQJrdZ4gPZ9xAL6nOkFDhEf4wNKAx/S2U+cmgsXAoztFTqWS8nLVS8PclbyOehFbCoXN
	 YYAqKRklOsHoB9Rqsy1FjpisyPkiwEW7RJJh7tzoWbne7suskg8O20IqRoEhR8gB/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF5ibl+u;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0A3606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0A3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF5ibl+u
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1380733a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955704; x=1798560504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaGOH76HbC076QPNV5O+ohkshQZAH7wsCMHgm4ymxng=;
        b=hF5ibl+uLw3d8jyY7ptL0JU5hz43J0sxN9Jz1pOCELBg3vP3tHp/TcexHVjdenQdwb
         SCUqh2qyhiQSfrlPIeS95FX70MkREMxqovNYb0K73cXOU7+D3XyP9ekbWI04LEzcDnKf
         YmxXKwheoJPp/GLuVOlUUeqft+BiFY0x2ZEhAfFOUIgYfQw9kM4+7mk2WQzp39RV5QgH
         h9UnpdH34DHJlotVJ7NRIwRAw2pmVBrtzl/08vEnpGgAPAKhpkVlkXTOeRYjimoFSQq/
         ujKuGwZt3bK/vmQsqKFcRtai9vFwRKw/QPu2vTc/J/OmzOsTHI5pk794dtqZGLIzZYe7
         61yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955704; x=1798560504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaGOH76HbC076QPNV5O+ohkshQZAH7wsCMHgm4ymxng=;
        b=dfGAYsTcH+/0Be4ZjItypV2Xz8o00NLep9m9sUmjUuqSD7WaTaIgfQK2RqiS/stU1s
         +Il0kDbcgtEEZoFUM8b3mybLk/sCE9kbh02Vw7cTbiDIuMYEjyEn7J84cSk0QUXqLe6X
         /lBWmmI1FX7hiXI/9dFy68nu+4Oe/IITTcBVOqT2+RzFLSht3f5HgZLTTuQpypTK0DFP
         MkfdMw5bILRKTe4BxXqGcCPSsa+yoDkCAWU09sSrBl7C6Mti5YhL+hxIs5qs1M99LIOh
         +XPM8h9vwKnacric2PZd8ZFecI1DlNTXjHR/G767uL3t6fOXu3JqyYiFC/7pOmtYtA/t
         Ld9Q==
X-Forwarded-Encrypted: i=1; AL+hErGeaNbSZPnPY6tvg12FLHfLuHhKgtQMANtCOgpnIGxO9E0zCT4VhcdP8dB6fIuY6tMxAqFjyKq2x9ASCEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHACbjoxuN6myCmbVE32+bibNCkYRx3w2lXmsRODnVCPdGcMuI5
	lety+ExSicCHlHw3rHUrNsocpUlDkKxy7IWYuCpekBKwR+xJMLVfHOpd
X-Gm-Gg: AZFdTZew3RUZI+n6lO6hy98vD9T64USVtzHxGqSJvY5tM3+klJLMoi3iGQkqKSWmCyj
	+FrMVtyR0l1YaKNNP792vNu/JzvwAyM4YzlVK41uuRRjyufBRGd58F4ANphocQV2w2hbRwfAhMH
	tswMg3eFZEX6nbXepVgdfpk/ba9U50Ri9sYMx2UCBaardopHNJZ+MWbJaew+TNpdDLZfnAYTMgl
	8zuzP/x2LDaeleOnLVK3ULP1QUy4Ggieuy+xLWjpC32Y8ILQ4QPsZvpcgTOVLPMneIHX07S3FoS
	LLMoZuxr82yFOvPIDiYp/L3SiLswXyXCDyh6GnTm1PNnEBTSHc2Ft3FObBAymZ6J8WsjOiroEHX
	+8PtRMiNR0WT2/zYPz/NcFVQP2SVe3rFgR1OGJYR991sYuAavnKuEZjzLha+1SJ570G9DqV683F
	BTVM4cbDrTUOdeV8KH9siKMd2zZKWW3xh4/wJK9uaHfsE7wNLCqdl9LJIhxObb2QX71TI7+KkVq
	E26QKoZYCbFkTBLUhNaxJD3avsWGz/9bLqeLSL/dIMFw4f2XTfX0QvjuOlTn0A5bg4xFaZqVfuL
	Ymcxtuj5VIz4k5x6uR+Q+PkzV+v+zeQ2Yl8nY3KaZpvVf+pL4yHFONMUKt+061yonAY3hSgCjTG
	l
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr1470807a12.39.1797955703859;
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 03/13] wifi: brcmfmac: pcie: recognize PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:06 +0100
Message-ID: <20261222160816.946121-4-kudzo51@gmail.com>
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

The BCM43684 firmware has a newer version of the interface in shared
memory. Broadcom calls it PCIe-IPC and marks it with bit 7 of the version.
It starts like version 5, but some of the fields the driver writes for
versions 5 to 7 belong to the firmware here, and the two sides agree on
capabilities.

Handle it in a separate function, and accept only what the driver is going
to support: revision 0x85, with the capabilities that the following patches
need and with compact items in all data rings. That is what firmware
17.10.188.75 has. Revisions up to 0x83 ask for host memory in another way.
Revision 0x84 does not, but I have no firmware to test it with.

The driver does not use any of this yet. The device id comes last, so no
device gets here before the other parts are in place.

The layouts are from bcmpcie.h of Broadcom's DHD driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      |   1 -
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |   2 +
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 110 ++++++++++++++
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    | 138 ++++++++++++++++++
 4 files changed, 250 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index cc4268965e26..86e67aaa6432 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -55,7 +55,6 @@
 
 #define BRCMF_IOCTL_REQ_PKTID			0xFFFE
 
-#define BRCMF_MSGBUF_MAX_PKT_SIZE		2048
 #define BRCMF_MSGBUF_MAX_CTL_PKT_SIZE           8192
 #define BRCMF_MSGBUF_RXBUFPOST_THRESHOLD	32
 #define BRCMF_MSGBUF_MAX_IOCTLRESPBUF_POST	8
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
index 1d0233c61983..a42edc9f3e96 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
@@ -23,6 +23,8 @@
 #define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE		40
 #define BRCMF_H2D_TXFLOWRING_ITEMSIZE			48
 
+#define BRCMF_MSGBUF_MAX_PKT_SIZE			2048
+
 struct msgbuf_buf_addr {
 	__le32		low_addr;
 	__le32		high_addr;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c9925c..26a2fea75229 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -42,6 +42,9 @@
 #include "chip.h"
 #include "core.h"
 #include "common.h"
+#include "proto.h"
+#include "flowring.h"
+#include "pcie_ipc.h"
 
 
 enum brcmf_pcie_state {
@@ -261,6 +264,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_RING_STATE_SZ			8
 
 #define BRCMF_DEF_MAX_RXBUFPOST			255
+/* PCIe-IPC: leave packet ids for the event and ioctl response buffers */
+#define BRCMF_PCIE_IPC_MAX_RXBUFPOST		1024
 
 #define BRCMF_CONSOLE_BUFADDR_OFFSET		8
 #define BRCMF_CONSOLE_BUFSIZE_OFFSET		12
@@ -364,6 +369,7 @@ struct brcmf_pciedev_info {
 	bool irq_ready;
 	bool have_msi;
 	bool wowl_enabled;
+	bool ipc;
 	u8 dma_idx_sz;
 	void *idxbuf;
 	u32 idxbuf_sz;
@@ -674,6 +680,17 @@ brcmf_pcie_copy_dev_tomem(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
 }
 
 
+static bool brcmf_pcie_ram_has(struct brcmf_pciedev_info *devinfo, u32 addr,
+			       u32 size)
+{
+	u32 rambase = devinfo->ci->rambase;
+	u32 ramsize = devinfo->ci->ramsize;
+
+	return addr >= rambase && size <= ramsize &&
+	       addr - rambase <= ramsize - size;
+}
+
+
 #define READCC32(devinfo, reg) brcmf_pcie_read_reg32(devinfo, \
 		CHIPCREGOFFS(reg))
 #define WRITECC32(devinfo, reg, value) brcmf_pcie_write_reg32(devinfo, \
@@ -1803,6 +1820,94 @@ brcmf_pcie_adjust_ramsize(struct brcmf_pciedev_info *devinfo, u8 *data,
 }
 
 
+static int brcmf_pcie_ipc_init(struct brcmf_pciedev_info *devinfo,
+			       u32 ipc_addr)
+{
+	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
+	struct brcmf_pcie_shared_info *shared = &devinfo->shared;
+	struct brcmf_pcie_ipc_rings rings;
+	struct brcmf_pcie_ipc ipc;
+	u16 n_h2d, n_d2h, n_flow;
+	u32 rings_addr;
+	u32 dcap1;
+
+	if (shared->version != BRCMF_PCIE_IPC_REV_85) {
+		brcmf_err(bus, "Unsupported PCIe-IPC revision 0x%x\n",
+			  shared->version);
+		return -EINVAL;
+	}
+
+	memcpy_fromio(&ipc, devinfo->tcm + ipc_addr, sizeof(ipc));
+	dcap1 = le32_to_cpu(ipc.dcap1);
+	rings_addr = le32_to_cpu(ipc.rings_daddr);
+	if ((shared->flags & BRCMF_PCIE_IPC_FLAGS) != BRCMF_PCIE_IPC_FLAGS ||
+	    (dcap1 & BRCMF_PCIE_IPC_CAPS) != BRCMF_PCIE_IPC_CAPS ||
+	    ipc.dma_rxoffset ||
+	    !brcmf_pcie_ram_has(devinfo, rings_addr, sizeof(rings))) {
+		brcmf_err(bus, "Unsupported PCIe-IPC firmware (flags 0x%x, capabilities 0x%x, rx offset %u, rings 0x%x)\n",
+			  shared->flags, dcap1, le32_to_cpu(ipc.dma_rxoffset),
+			  rings_addr);
+		return -EINVAL;
+	}
+
+	memcpy_fromio(&rings, devinfo->tcm + rings_addr, sizeof(rings));
+	n_h2d = le16_to_cpu(rings.max_h2d_rings);
+	n_d2h = le16_to_cpu(rings.max_d2h_rings);
+	n_flow = min(le16_to_cpu(rings.max_flowrings),
+		     BRCMF_FLOWRING_HASHSIZE - 1);
+	if (rings.txpost_format != BRCMF_PCIE_IPC_FORMAT_COMPACT ||
+	    rings.rxpost_format != BRCMF_PCIE_IPC_FORMAT_COMPACT ||
+	    rings.txcpl_format != BRCMF_PCIE_IPC_FORMAT_COMPACT ||
+	    rings.rxcpl_format != BRCMF_PCIE_IPC_FORMAT_COMPACT || !n_flow ||
+	    n_h2d < BRCMF_NROF_H2D_COMMON_MSGRINGS + n_flow ||
+	    n_d2h < BRCMF_NROF_D2H_COMMON_MSGRINGS) {
+		brcmf_err(bus, "Unsupported PCIe-IPC rings (h2d %u, d2h %u, flowrings %u, formats %u %u %u %u)\n",
+			  n_h2d, n_d2h, n_flow, rings.txpost_format,
+			  rings.rxpost_format, rings.txcpl_format,
+			  rings.rxcpl_format);
+		return -EINVAL;
+	}
+
+	devinfo->ipc = true;
+	devinfo->dma_idx_sz = sizeof(u16);
+	shared->max_submissionrings = n_h2d;
+	shared->max_completionrings = n_d2h;
+	shared->max_flowrings = n_flow;
+	shared->max_rxbufpost = min(le16_to_cpu(ipc.max_rx_pkts),
+				    BRCMF_PCIE_IPC_MAX_RXBUFPOST);
+	if (!shared->max_rxbufpost)
+		shared->max_rxbufpost = BRCMF_DEF_MAX_RXBUFPOST;
+	shared->rx_dataoffset = 0;
+	shared->mb_via_ctl = false;
+	shared->htod_mb_data_addr = le32_to_cpu(ipc.h2d_mb_daddr);
+	shared->dtoh_mb_data_addr = le32_to_cpu(ipc.d2h_mb_daddr);
+	shared->ring_info_addr = rings_addr;
+
+	brcmf_pcie_write_tcm32(devinfo, ipc_addr +
+			       offsetof(struct brcmf_pcie_ipc, hcap1),
+			       BRCMF_PCIE_IPC_REV_85 |
+			       BRCMF_PCIE_IPC_CAP_HW_COHERENCY |
+			       BRCMF_PCIE_IPC_CAPS);
+	brcmf_pcie_write_tcm32(devinfo, ipc_addr +
+			       offsetof(struct brcmf_pcie_ipc, hcap2), 0);
+	/* the driver keeps the default DMA mask of 32 bits */
+	brcmf_pcie_write_tcm32(devinfo, ipc_addr +
+			       offsetof(struct brcmf_pcie_ipc, host_physaddrhi),
+			       0);
+	brcmf_pcie_write_tcm16(devinfo, rings_addr +
+			       offsetof(struct brcmf_pcie_ipc_rings,
+					rxpost_data_buf_len),
+			       BRCMF_MSGBUF_MAX_PKT_SIZE);
+
+	brcmf_dbg(PCIE, "PCIe-IPC: capabilities 0x%x, rings h2d %u d2h %u, flowrings %u\n",
+		  dcap1, n_h2d, n_d2h, n_flow);
+
+	brcmf_pcie_bus_console_init(devinfo);
+	brcmf_pcie_bus_console_read(devinfo, false);
+
+	return 0;
+}
+
 static int
 brcmf_pcie_init_share_ram_info(struct brcmf_pciedev_info *devinfo,
 			       u32 sharedram_addr)
@@ -1818,6 +1923,11 @@ brcmf_pcie_init_share_ram_info(struct brcmf_pciedev_info *devinfo,
 	shared->flags = brcmf_pcie_read_tcm32(devinfo, sharedram_addr);
 	shared->version = (u8)(shared->flags & BRCMF_PCIE_SHARED_VERSION_MASK);
 	brcmf_dbg(PCIE, "PCIe protocol version %d\n", shared->version);
+
+	devinfo->ipc = false;
+	if (shared->version & BRCMF_PCIE_IPC_REV_BCA)
+		return brcmf_pcie_ipc_init(devinfo, sharedram_addr);
+
 	if ((shared->version > BRCMF_PCIE_MAX_SHARED_VERSION) ||
 	    (shared->version < BRCMF_PCIE_MIN_SHARED_VERSION)) {
 		brcmf_err(bus, "Unsupported PCIE version %d\n",
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
new file mode 100644
index 000000000000..607dc9e4fc7d
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: ISC */
+/*
+ * Copyright (C) 2022 Broadcom
+ *
+ * PCIe-IPC, the shared memory interface of the BCM43684 firmware. The layouts
+ * and values follow bcmpcie.h, pcie_core.h and dhd_pcie.h of Broadcom's DHD
+ * driver.
+ */
+#ifndef BRCMFMAC_PCIE_IPC_H
+#define BRCMFMAC_PCIE_IPC_H
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#include "msgbuf.h"
+
+/* bits 7:0 of the flags, the revision of the interface */
+#define BRCMF_PCIE_IPC_REV_BCA			0x80
+#define BRCMF_PCIE_IPC_REV_85			0x85
+
+/* flags of the firmware */
+#define BRCMF_PCIE_IPC_FLAG_DMA_INDEX		BIT(16)
+#define BRCMF_PCIE_IPC_FLAG_2B_INDEX		BIT(20)
+#define BRCMF_PCIE_IPC_FLAG_DHDHDR		BIT(21)
+#define BRCMF_PCIE_IPC_FLAG_HOSTRDY		BIT(28)
+
+#define BRCMF_PCIE_IPC_FLAGS \
+	(BRCMF_PCIE_IPC_FLAG_DMA_INDEX | BRCMF_PCIE_IPC_FLAG_2B_INDEX | \
+	 BRCMF_PCIE_IPC_FLAG_DHDHDR | BRCMF_PCIE_IPC_FLAG_HOSTRDY)
+
+/* capabilities, offered in dcap1 and accepted in hcap1 */
+#define BRCMF_PCIE_IPC_CAP_HW_COHERENCY		BIT(9)	/* host, always set */
+#define BRCMF_PCIE_IPC_CAP_ACWI			BIT(17)
+#define BRCMF_PCIE_IPC_CAP_IDMA			BIT(18)
+#define BRCMF_PCIE_IPC_CAP_HOST_MEM_EXTN	BIT(19)
+#define BRCMF_PCIE_IPC_CAP_FLOWRING_TID		BIT(23)
+#define BRCMF_PCIE_IPC_CAP_HWA_RXPOST		BIT(24)
+#define BRCMF_PCIE_IPC_CAP_HWA_TXCPL		BIT(25)
+#define BRCMF_PCIE_IPC_CAP_HWA_RXCPL		BIT(26)
+#define BRCMF_PCIE_IPC_CAP_HWA_TXPOST		BIT(27)
+
+#define BRCMF_PCIE_IPC_CAPS \
+	(BRCMF_PCIE_IPC_CAP_ACWI | BRCMF_PCIE_IPC_CAP_IDMA | \
+	 BRCMF_PCIE_IPC_CAP_HOST_MEM_EXTN | BRCMF_PCIE_IPC_CAP_FLOWRING_TID | \
+	 BRCMF_PCIE_IPC_CAP_HWA_RXPOST | BRCMF_PCIE_IPC_CAP_HWA_TXCPL | \
+	 BRCMF_PCIE_IPC_CAP_HWA_RXCPL | BRCMF_PCIE_IPC_CAP_HWA_TXPOST)
+
+/*
+ * struct brcmf_pcie_ipc - what the firmware and the host tell each other.
+ *
+ * Addresses are device addresses, unless named haddr. The host fills in
+ * @host_mem_len, @host_mem_haddr, @hcap1, @hcap2 and @host_physaddrhi, the
+ * firmware the rest.
+ *
+ * @flags: revision and flags of the firmware.
+ * @console_daddr: firmware console.
+ * @max_rx_pkts: number of receive buffers the firmware can use.
+ * @dma_rxoffset: offset of the data in received buffers.
+ * @h2d_mb_daddr: mailbox data to the firmware.
+ * @d2h_mb_daddr: mailbox data from the firmware.
+ * @rings_daddr: struct brcmf_pcie_ipc_rings.
+ * @host_mem_len: total size of the memory given to the firmware.
+ * @host_mem_haddr: table with one host address for each memory user.
+ * @host_mem_users: number of memory users in @host_mem_daddr.
+ * @host_mem_size: size of @host_mem_daddr.
+ * @host_mem_daddr: struct brcmf_pcie_ipc_hme, the memory the firmware needs.
+ * @dcap1: capabilities of the firmware.
+ * @hcap1: revision and capabilities of the host.
+ * @host_physaddrhi: upper half of all host addresses in compact work items.
+ */
+struct brcmf_pcie_ipc {
+	__le32			flags;
+	__le32			trap_daddr;
+	__le32			assert_exp_daddr;
+	__le32			assert_file_daddr;
+	__le32			assert_line;
+	__le32			console_daddr;
+	__le32			msgtrace_daddr;
+	__le32			fwid;
+	__le16			max_tx_pkts;
+	__le16			max_rx_pkts;
+	__le32			dma_rxoffset;
+	__le32			h2d_mb_daddr;
+	__le32			d2h_mb_daddr;
+	__le32			rings_daddr;
+	__le32			host_mem_len;
+	struct msgbuf_buf_addr	host_mem_haddr;
+	__le16			host_mem_users;
+	__le16			host_mem_size;
+	__le32			host_mem_daddr;
+	__le32			rsvd0;
+	__le32			buzzz_daddr;
+	__le32			dcap1;
+	__le32			dcap2;
+	__le32			hcap1;
+	__le32			hcap2;
+	__le32			host_physaddrhi;
+	__le32			rsvd1[7];
+};
+
+/*
+ * struct brcmf_pcie_ipc_rings - the message rings.
+ *
+ * Starts like struct brcmf_pcie_dhi_ringinfo, up to the ring counts.
+ *
+ * @max_h2d_rings: rings to the firmware, common ones and flowrings.
+ * @max_d2h_rings: rings from the firmware.
+ * @max_flowrings: flowrings alone.
+ * @rxpost_data_buf_len: size of every receive buffer, set by the host.
+ */
+struct brcmf_pcie_ipc_rings {
+	__le32			ring_mem_daddr;
+	__le32			h2d_w_idx_daddr;
+	__le32			h2d_r_idx_daddr;
+	__le32			d2h_w_idx_daddr;
+	__le32			d2h_r_idx_daddr;
+	struct msgbuf_buf_addr	h2d_w_idx_haddr;
+	struct msgbuf_buf_addr	h2d_r_idx_haddr;
+	struct msgbuf_buf_addr	d2h_w_idx_haddr;
+	struct msgbuf_buf_addr	d2h_r_idx_haddr;
+	__le16			max_h2d_rings;
+	__le16			max_d2h_rings;
+	__le16			max_flowrings;
+	__le16			max_interfaces;
+	u8			txpost_format;
+	u8			rxpost_format;
+	u8			txcpl_format;
+	u8			rxcpl_format;
+	__le16			rxpost_data_buf_len;
+	__le16			rxcpl_dataoffset;
+	struct msgbuf_buf_addr	ifrm_w_idx_haddr;
+	__le32			rsvd[13];
+};
+
+/* format of the items in a data ring, as the firmware reports it */
+#define BRCMF_PCIE_IPC_FORMAT_COMPACT		1
+
+#endif /* BRCMFMAC_PCIE_IPC_H */
-- 
2.56.1

