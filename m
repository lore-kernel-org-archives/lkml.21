Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963550;
	b=ehueYqfSUZ83Dk4UiH7cVr3d0v/ViFmUMIOMRXRgHGdW9bfSaHcKBXi7HDLPG4o/JrH6
	 X3INyHF+cAE5z29vkh+jxnlOoLFmAwOnv/RuKeOlpfAo4vWCT2JVzgFIQYPPgEpOmy/ib
	 kMJ/Sq/m2K4T6wis+kT1GklqBLcURN2CrYwJIbhhQiEa8I8SvVIUTo9dDlRMDRfV12tmc
	 5VmQI7AhRBWawN2GnjoJ2ePgqDGQPzUWDQE2EQECyjszUORmjEvHDVUa9Cej8w63BnUia
	 TNOxSB8DwDri0UMvGMOadBZj5d7GWyb+EbpePJs1QeKHFlJQaVrKCqVl+CsKHM1zCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963550;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=0OIbIHIdejrQ43zlceN3Buq8qeAPANP5iLEb5YCdIA8=;
	b=5WKlzSNCQ970t0rv5gQlgOLcQ/Ebm5C/aB/tAwmURoP/v+cyccrjAzYOWN4BRUatWACp
	 95/eZUDQkA+cdq64cg2zDWILznK2Oof1jGY6TqHFCr622dcWQ6/t6WepNjsYJBG5c6VjD
	 mVeBCLu03FW1Cpd0Y/w9YJ2ORJm+kyJVzAsdf145OEMSLD4ljaq0GHlaFxyq+SmeS47Dt
	 4xTLHDsFlzVn/DU56rAAZESXVxxIHHAN3iCNogsp0Aj32U/bJVzdEtSz7EOMFteaE9/FG
	 N/fZrW07tnlGH9HrO9iTGy0yGnOSKfS3JbTMTTRM4wNGvc1ndZvnvwmgWNI4dGfM1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D9V0ghYb;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868DB606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D9V0ghYb
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f04f61282dso2572715ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963549; x=1797568349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OIbIHIdejrQ43zlceN3Buq8qeAPANP5iLEb5YCdIA8=;
        b=dwtLsHPp/sqOHYIcq8GZp51LuRslhGRy2mV8DodiJxlE8SY4Myrei/3k/XlNK4Va2b
         M/3pX1fGBLT1qgnaxFrFEaU03676ZBAApCEpD8jw+wmuHoHoELJcvOqnvvriffMpOLot
         ppu6wChRsxfiMmdKxvWE3OliBQ8Ye3QsnVgDmJEkRfbSqI/Fac/pdbmCIwkY9te+0dSF
         qY4IZqBh4/oMnZCFN75LYoVFqC2VA05uFF83sX7uTXVwScF7hiQYTB858ZJi+zTFVUrJ
         BncoICcDopsKtbrIPPTyuvnUPW4jk8q3PFmgSNmoELZl5yifjEFS/IBhxhtpRM9+T2TZ
         IaIQ==
X-Forwarded-Encrypted: i=1; AL+hErGfm5pWNe5b/RNVuVyfqRutGGYYIYQGiMHerAmes3xTixjCT4KnNUU/T6VpPc4dOZOdAI/7T4dtZnvmRPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6BruciXfNf4kyDAOf+VXeeS3kq68pEKJ0XuO+5bhOEPMHmPa7
	sgkx9hJBPBci6hcVBJiIZdDSepmQXHFdno8ywJ3GEI+0+RJNuQ7IMV/D9aVKWrvFGhg5zAEbNNL
	/pfglPEmG7wPDdwAumgNBcCXYi+7Cq+B3jJTmDHDWVCTAfSVM6iZpVIPBOeBZEccZ9IKnp9EKCo
	4uCGaF/G4gmnIzP5TDTaJak1nkT3CG0kyZONI27Ncwfb4Cee6/yWCyk22oMU6I/CeWqjRWQVN/8
	eHsrmGZ6pwQGlUS5iDBpg5NKZ16dQ==
X-Gm-Gg: AZFdTZe1TzcRdehmswuV9fBhaaUccNdRXeSxuz+2ypoo+Z2RFQDZ1rbBip7t4kbWNd4
	Oii0FjIoR/c5Z2bFKpK2fkf0lt3/taz3E12G2ubAbSv1F4Bad4wUQ7hkPybXUjFglHYZn7SOMyq
	8HewCi711n7KvEhvHq+27wDtYCSw2KLPSDFyaGIlDlhelWaNde5HDAe+Ja1IzCA+1GKpedK1epM
	hbFMGsRjbcQ0JWKk7bx2xH74aRKBroVY1uNPtgZtMG0yj1SMOD0/O85hUPM8k4C27n6w/M+5oDE
	/I+5f04V1c92H18GM9tA+VzZdVwFrvIU1v9tsrqqa2rinMUd3pohtP77DK2kH/YgZrzeYd+9/iB
	gGwm0sx5l8/kb5gpup7pIshE1yISdbuqIwfT7Il8U37IcS7ujg6g9EWREOIn0Y2ydlZsPwIMeW5
	lMpslxk7T+UJ0Pouv3gLX8cqfABAET/r/R80PskFcssLO+HA==
X-Received: by 2002:a17:903:fac:b0:2f0:7707:2294 with SMTP id d9443c01a7336-2f47bb30158mr15163625ad.22.1796963548732;
        Thu, 10 Dec 2026 20:32:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f47d9412fbsm398725ad.18.2026.12.10.20.32.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so426401eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963546; x=1797568346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OIbIHIdejrQ43zlceN3Buq8qeAPANP5iLEb5YCdIA8=;
        b=D9V0ghYbQBOBu8chkmUavp3NEFUOSrtrCjM+5yTL2wsgFjN0PhDnG2V0Tlxa/E3ag/
         kKWQQcHyBZjU4c+ZdGE88GuTmdeecNIV4d+Urn/jPAtPmlCOQyEqlR5DalUPi4cLzLqE
         AGzf7HQ5SjVtFMNfmzUp0iK1E02aAzQAZzOiQ=
X-Forwarded-Encrypted: i=1; AL+hErG5fjoKfjXNBQf7jqv9bo6bitkMfuLe4K4PUP7GIOf4Tcsv4ZLZ3rVRYKu3Bi7O9kltb7DNWLQzZphDllA=@vger.kernel.org
X-Received: by 2002:a05:7300:7481:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389e36212e2mr1525770eec.17.1796963545393;
        Thu, 10 Dec 2026 20:32:25 -0800 (PST)
X-Received: by 2002:a05:7300:7481:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389e36212e2mr1525726eec.17.1796963544654;
        Thu, 10 Dec 2026 20:32:24 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:24 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	mkubecek@suse.cz,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>,
	Dharmender Garg <dharmender.garg@broadcom.com>,
	Kumar Mudide <kumar.mudide@broadcom.com>
Subject: [PATCH net-next v2 2/3] bnge: Register dump support for extended PCIe statistics
Date: Thu, 10 Dec 2026 22:32:00 -0600
Message-ID: <20261211043201.170957-3-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
References: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Implement the get_regs_len and get_regs ethtool callbacks so that
"ethtool -d" works on bnge devices. This patch covers the PXP
register block and the extended PCIe statistics.

Registers read and dump layout:

  Dump offset         Size   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347    0x238   PCIe statistics (see below)

1) PXP registers (offset 0x0000, BNGE_PXP_REG_LEN = 0x3110 bytes)
   Read as 0x3110 / 4 dwords starting at register offset 0 of the
   CHIMP register view (CHIMP_REG_VIEW_ADDR) with HWRM_DBG_READ_DIRECT
   by the new bnge_dbg_hwrm_rd_reg() helper. The read is skipped when
   firmware restricts register access (see below).

2) Extended PCIe statistics (offset 0x3110, up to 0x238 bytes)
   Queried with HWRM_PCIE_QSTATS (struct pcie_ctx_hw_stats_v2) and
   stored right after the PXP block. Offsets are relative to 0x3110:

  Offset  Size  Field(s)
  0x000     64  pl/dl/tl signal integrity, link integrity, tx/rx
                traffic rate, tx/rx DLLP statistics (8 x 64-bit)
  0x040      8  equalization time (64-bit value that packs
                four 16-bit phase times)
  0x048     16  LTSSM histogram (4 x 32-bit)
  0x058      8  recovery histogram (64-bit)
  0x060    376  TL credit NPH/PH/PD histograms (3 x 8 x 32-bit),
                completion latest/longest/shortest times, completion
                latest/longest/shortest headers, write latency
                histogram and all-normal count (94 x 32-bit)
  0x1d8     40  posted, non-posted, other, blocked and completion
                packet counts (5 x 64-bit)
  0x200     56  read latency histogram and all-normal count
                (14 x 32-bit)

   ethtool_regs.version tells userspace which data is present and
   each version includes the data of the previous one. Version 0
   means PXP registers only. For the PCIe statistics, the size
   reported by firmware selects the version:
     version 1: size <= 96 bytes (pcie_ctx_hw_stats, up to and
                including the recovery histogram)
     version 2: size between 97 and 567 bytes
     version 3: size == 568 bytes (full pcie_ctx_hw_stats_v2)
   bnge_copy_regs() copies only the fields described by a table of
   (size, count) descriptors, converts them from little endian with
   unaligned accessors and never copies more than the length
   returned by firmware, so older firmware with a smaller structure
   is handled safely. The equalization time is copied as one 64-bit
   value, matching its definition in the firmware interface.
   The ethtool register dump parser for the bng_en driver decodes
   this layout.

Firmware capability handling:
 - bnge_hwrm_func_qcaps() records PCIE_STATS_SUPPORTED in stats_cap
   (BNGE_STATS_CAP_PCIE) and DBG_QCAPS_CMD_SUPPORTED in fw_cap
   (BNGE_FW_CAP_DBG_QCAPS).
 - bnge_hwrm_dbg_qcaps() queries HWRM_DBG_QCAPS and caches the
   result in fw_dbg_cap. The direct PXP read is skipped when
   firmware reports REG_ACCESS_RESTRICTED. If firmware advertises
   HWRM_DBG_QCAPS but the query fails, register access is treated
   as restricted rather than attempting an unconfirmed read (bnxt
   leaves register access enabled in this case). Firmware that does
   not advertise HWRM_DBG_QCAPS predates the register access
   restriction and is treated as unrestricted, as in bnxt.
   HWRM_DBG_QCAPS is issued once at probe time from
   bnge_func_qcaps().

Robustness:
 - bnge_get_regs_len() returns BNGE_PXP_REG_LEN plus
   sizeof(struct pcie_ctx_hw_stats_v2) (0x3348 in total) whenever
   PCIe statistics are supported. The length handed to the ethtool
   core therefore always matches what bnge_get_regs() may write and
   does not depend on a one-time firmware query at probe time
   succeeding.
 - bnge_get_regs() clears regs->version before checking firmware
   access, so a stale value supplied by userspace is never returned
   when the device cannot be accessed. The version is set only when
   PCIe statistics were actually copied.

Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
Reviewed-by: Kumar Mudide <kumar.mudide@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge.h     |   8 +
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   4 +
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c | 151 ++++++++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_ethtool.h |  12 ++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |  77 +++++++++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |   3 +
 6 files changed, 255 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge.h b/drivers/net/ethernet/broadcom/bnge/bnge.h
index 5e701e39ffac..07c0a21f2ce3 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge.h
@@ -87,6 +87,10 @@ enum {
 	BNGE_RSS_CAP_IPV6_FLOW_LABEL_RSS_CAP		= BIT(7),
 };
 
+enum {
+	BNGE_STATS_CAP_PCIE				= BIT(0),
+};
+
 #define BNGE_MAX_QUEUE		8
 struct bnge_queue_info {
 	u8      queue_id;
@@ -147,6 +151,8 @@ struct bnge_dev {
 #define BNGE_STATE_OPEN			1
 
 	u64			fw_cap;
+	u32			stats_cap;
+	u32			fw_dbg_cap;
 
 	/* Backing stores */
 	struct bnge_ctx_mem_info	*ctx;
@@ -240,6 +246,8 @@ struct bnge_dev {
 #define bnge_for_each_open_nq(i, bd) \
 	for ((i) = BNGE_FIRST_OPEN_NQ; (i) < (bd)->nq_nr_rings; (i)++)
 
+#define CHIMP_REG_VIEW_ADDR	0x80000000
+
 static inline bool bnge_is_roce_en(struct bnge_dev *bd)
 {
 	return bd->flags & BNGE_EN_ROCE;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_core.c b/drivers/net/ethernet/broadcom/bnge/bnge_core.c
index c5d51b8ee9d1..73def5f4c10a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_core.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_core.c
@@ -8,6 +8,7 @@
 
 #include "bnge.h"
 #include "bnge_devlink.h"
+#include "bnge_ethtool.h"
 #include "bnge_hwrm.h"
 #include "bnge_hwrm_lib.h"
 #include "bnge_link.h"
@@ -74,6 +75,8 @@ static int bnge_func_qcaps(struct bnge_dev *bd)
 		return rc;
 	}
 
+	bnge_hwrm_dbg_qcaps(bd);
+
 	return 0;
 }
 
@@ -124,6 +127,7 @@ static int bnge_fw_register_dev(struct bnge_dev *bd)
 	int rc;
 
 	bd->fw_cap = 0;
+	bd->stats_cap = 0;
 	rc = bnge_hwrm_ver_get(bd);
 	if (rc) {
 		dev_err(bd->dev, "Get Version command failed rc: %d\n", rc);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index 7b1b1a188013..f6ceeb521680 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -15,6 +15,7 @@
 #include "bnge_vnic.h"
 #include "bnge_resc.h"
 #include "bnge_ethtool.h"
+#include "bnge_hwrm.h"
 #include "bnge_hwrm_lib.h"
 #include "bnge_filter.h"
 
@@ -1863,6 +1864,154 @@ static int bnge_set_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd)
 	return rc;
 }
 
+static void *__bnge_hwrm_pcie_qstats(struct bnge_dev *bd,
+				     struct hwrm_pcie_qstats_input *req)
+{
+	struct pcie_ctx_hw_stats_v2 *hw_pcie_stats;
+	dma_addr_t hw_pcie_stats_addr;
+	int rc;
+
+	hw_pcie_stats = bnge_hwrm_req_dma_slice(bd, req, sizeof(*hw_pcie_stats),
+						&hw_pcie_stats_addr);
+	if (!hw_pcie_stats)
+		return NULL;
+
+	req->pcie_stat_size = cpu_to_le16(sizeof(*hw_pcie_stats));
+	req->pcie_stat_host_addr = cpu_to_le64(hw_pcie_stats_addr);
+	rc = bnge_hwrm_req_send(bd, req);
+
+	return rc ? NULL : hw_pcie_stats;
+}
+
+static int bnge_get_regs_len(struct net_device *dev)
+{
+	struct bnge_net *bn = netdev_priv(dev);
+	struct bnge_dev *bd = bn->bd;
+
+	/* Reserve room for the largest PCIe stats layout so that the size
+	 * reported here does not depend on a one-time discovery at init.
+	 */
+	if (bd->stats_cap & BNGE_STATS_CAP_PCIE)
+		return BNGE_PXP_REG_LEN + sizeof(struct pcie_ctx_hw_stats_v2);
+
+	return BNGE_PXP_REG_LEN;
+}
+
+#define BNGE_PCIE_REG_SIZE(reg)		\
+	sizeof_field(struct pcie_ctx_hw_stats_v2, pcie_##reg)
+
+static const struct bnge_reg_desc bnge_pcie_reg[] = {
+	{ BNGE_PCIE_REG_SIZE(pl_signal_integrity), 8 },
+	{ BNGE_PCIE_REG_SIZE(equalization_time), 1 },
+	{ BNGE_PCIE_REG_SIZE(ltssm_histogram[0]), 4 },
+	{ BNGE_PCIE_REG_SIZE(recovery_histogram), 1 },
+	{ BNGE_PCIE_REG_SIZE(tl_credit_nph_histogram[0]), 94 },
+	{ BNGE_PCIE_REG_SIZE(posted_packet_count), 5 },
+	{ BNGE_PCIE_REG_SIZE(rd_latency_histogram[0]), 14 },
+};
+
+static void bnge_write_val(void *dst, const void *src, u8 size)
+{
+	switch (size) {
+	case 1:
+		*(u8 *)dst = *(const u8 *)src;
+		break;
+	case 2:
+		put_unaligned(get_unaligned_le16(src), (u16 *)dst);
+		break;
+	case 4:
+		put_unaligned(get_unaligned_le32(src), (u32 *)dst);
+		break;
+	case 8:
+		put_unaligned(get_unaligned_le64(src), (u64 *)dst);
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
+void bnge_copy_regs(const u8 *src, u8 *dst, const struct bnge_reg_desc *desc,
+		    int num_desc, int max_len)
+{
+	u32 off = 0;
+	int i, j;
+
+	for (i = 0; i < num_desc; i++) {
+		const struct bnge_reg_desc *d = &desc[i];
+		u8 size = d->size;
+
+		for (j = 0; j < d->count; j++) {
+			/* Stop at the first element that does not fit: a
+			 * later descriptor with a smaller size could
+			 * otherwise be copied from a misaligned offset.
+			 */
+			if (off + size > max_len)
+				return;
+			bnge_write_val(dst + off, src + off, size);
+			off += size;
+		}
+	}
+}
+
+static void bnge_get_pcie_regs(struct bnge_dev *bd, struct ethtool_regs *regs,
+			       u8 *dst)
+{
+	struct hwrm_pcie_qstats_output *resp;
+	struct hwrm_pcie_qstats_input *req;
+	u8 *src;
+	int len;
+
+	if (bnge_hwrm_req_init(bd, req, HWRM_PCIE_QSTATS))
+		return;
+
+	resp = bnge_hwrm_req_hold(bd, req);
+	src = __bnge_hwrm_pcie_qstats(bd, req);
+	if (!src)
+		goto drop_req;
+
+	len = min_t(int, le16_to_cpu(resp->pcie_stat_size),
+		    sizeof(struct pcie_ctx_hw_stats_v2));
+	if (len <= 0)
+		goto drop_req;
+
+	if (len <= sizeof(struct pcie_ctx_hw_stats))
+		regs->version = 1;
+	else if (len < sizeof(struct pcie_ctx_hw_stats_v2))
+		regs->version = 2;
+	else
+		regs->version = 3;
+
+	bnge_copy_regs(src, dst, bnge_pcie_reg, ARRAY_SIZE(bnge_pcie_reg),
+		       len);
+drop_req:
+	bnge_hwrm_req_drop(bd, req);
+}
+
+static void bnge_get_regs(struct net_device *dev, struct ethtool_regs *regs,
+			  void *_p)
+{
+	struct bnge_net *bn = netdev_priv(dev);
+	struct bnge_dev *bd = bn->bd;
+	u8 *p = _p;
+
+	regs->version = 0;
+
+	if (BNGE_NO_FW_ACCESS(bd))
+		return;
+
+	if (!(bd->fw_dbg_cap & DBG_QCAPS_RESP_FLAGS_REG_ACCESS_RESTRICTED)) {
+		int rc;
+
+		rc = bnge_dbg_hwrm_rd_reg(bd, 0, BNGE_PXP_REG_LEN / 4, _p);
+		if (rc)
+			netdev_warn(dev, "Failed to read PXP regs: %d\n", rc);
+	}
+
+	if (bd->stats_cap & BNGE_STATS_CAP_PCIE)
+		bnge_get_pcie_regs(bd, regs, p + BNGE_PXP_REG_LEN);
+}
+
 static const struct ethtool_ops bnge_ethtool_ops = {
 	.cap_link_lanes_supported	= 1,
 	.get_link_ksettings	= bnge_get_link_ksettings,
@@ -1897,6 +2046,8 @@ static const struct ethtool_ops bnge_ethtool_ops = {
 	.remove_rxfh_context	= bnge_remove_rxfh_context,
 	.get_rxnfc		= bnge_get_rxnfc,
 	.set_rxnfc		= bnge_set_rxnfc,
+	.get_regs_len		= bnge_get_regs_len,
+	.get_regs		= bnge_get_regs,
 };
 
 void bnge_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
index 21e96a0976d5..95608eee1298 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
@@ -4,6 +4,18 @@
 #ifndef _BNGE_ETHTOOL_H_
 #define _BNGE_ETHTOOL_H_
 
+struct bnge_dev;
+
+struct bnge_reg_desc {
+	u8 size;
+	u16 count;
+};
+
+void bnge_copy_regs(const u8 *src, u8 *dst, const struct bnge_reg_desc *desc,
+		    int num_desc, int max_len);
+
+#define BNGE_PXP_REG_LEN	0x3110
+
 void bnge_set_ethtool_ops(struct net_device *dev);
 
 #endif /* _BNGE_ETHTOOL_H_ */
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
index 4d535fdef2fa..4a8b030b545d 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
@@ -600,6 +600,43 @@ int bnge_hwrm_func_resc_qcaps(struct bnge_dev *bd)
 	return rc;
 }
 
+void bnge_hwrm_dbg_qcaps(struct bnge_dev *bd)
+{
+	struct hwrm_dbg_qcaps_output *resp;
+	struct hwrm_dbg_qcaps_input *req;
+	int rc;
+
+	/* Firmware that does not advertise HWRM_DBG_QCAPS predates the
+	 * register access restriction and is treated as unrestricted.
+	 */
+	bd->fw_dbg_cap = 0;
+	if (!(bd->fw_cap & BNGE_FW_CAP_DBG_QCAPS))
+		return;
+
+	/* HWRM_DBG_QCAPS is advertised: if it cannot be queried, treat
+	 * register access as restricted rather than attempt an unconfirmed
+	 * read.
+	 */
+	rc = bnge_hwrm_req_init(bd, req, HWRM_DBG_QCAPS);
+	if (rc) {
+		bd->fw_dbg_cap = DBG_QCAPS_RESP_FLAGS_REG_ACCESS_RESTRICTED;
+		return;
+	}
+
+	req->fid = cpu_to_le16(0xffff);
+	resp = bnge_hwrm_req_hold(bd, req);
+	rc = bnge_hwrm_req_send(bd, req);
+	if (rc) {
+		bd->fw_dbg_cap = DBG_QCAPS_RESP_FLAGS_REG_ACCESS_RESTRICTED;
+		goto hwrm_dbg_qcaps_exit;
+	}
+
+	bd->fw_dbg_cap = le32_to_cpu(resp->flags);
+
+hwrm_dbg_qcaps_exit:
+	bnge_hwrm_req_drop(bd, req);
+}
+
 int bnge_hwrm_func_qcaps(struct bnge_dev *bd)
 {
 	struct hwrm_func_qcaps_output *resp;
@@ -625,6 +662,10 @@ int bnge_hwrm_func_qcaps(struct bnge_dev *bd)
 		bd->flags |= BNGE_EN_ROCE_V2;
 	if (flags & FUNC_QCAPS_RESP_FLAGS_EXT_STATS_SUPPORTED)
 		bd->fw_cap |= BNGE_FW_CAP_EXT_STATS_SUPPORTED;
+	if (flags & FUNC_QCAPS_RESP_FLAGS_PCIE_STATS_SUPPORTED)
+		bd->stats_cap |= BNGE_STATS_CAP_PCIE;
+	if (flags & FUNC_QCAPS_RESP_FLAGS_DBG_QCAPS_CMD_SUPPORTED)
+		bd->fw_cap |= BNGE_FW_CAP_DBG_QCAPS;
 
 	flags_ext = le32_to_cpu(resp->flags_ext);
 	if (flags_ext & FUNC_QCAPS_RESP_FLAGS_EXT_EXT_HW_STATS_SUPPORTED)
@@ -1777,3 +1818,39 @@ int bnge_hwrm_port_qstats(struct bnge_dev *bd, u8 flags)
 
 	return bnge_hwrm_req_send(bd, req);
 }
+
+int bnge_dbg_hwrm_rd_reg(struct bnge_dev *bd, u32 reg_off, u16 num_words,
+			 u32 *reg_buf)
+{
+	struct hwrm_dbg_read_direct_input *req;
+	__le32 *dbg_reg_buf;
+	dma_addr_t mapping;
+	int rc, i;
+
+	rc = bnge_hwrm_req_init(bd, req, HWRM_DBG_READ_DIRECT);
+	if (rc)
+		return rc;
+
+	dbg_reg_buf = bnge_hwrm_req_dma_slice(bd, req, num_words * 4,
+					      &mapping);
+	if (!dbg_reg_buf) {
+		rc = -ENOMEM;
+		goto dbg_hwrm_rd_reg_exit;
+	}
+
+	req->host_dest_addr = cpu_to_le64(mapping);
+
+	bnge_hwrm_req_hold(bd, req);
+	req->read_addr = cpu_to_le32(reg_off + CHIMP_REG_VIEW_ADDR);
+	req->read_len32 = cpu_to_le32(num_words);
+
+	rc = bnge_hwrm_req_send(bd, req);
+	if (rc)
+		goto dbg_hwrm_rd_reg_exit;
+	for (i = 0; i < num_words; i++)
+		reg_buf[i] = le32_to_cpu(dbg_reg_buf[i]);
+
+dbg_hwrm_rd_reg_exit:
+	bnge_hwrm_req_drop(bd, req);
+	return rc;
+}
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
index 596064d3bb05..36a5b6854eb0 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
@@ -72,4 +72,7 @@ int bnge_hwrm_cfa_ntuple_filter_alloc(struct bnge_dev *bd,
 				      struct bnge_ntuple_filter *fltr);
 int bnge_hwrm_cfa_ntuple_filter_free(struct bnge_dev *bd,
 				     struct bnge_ntuple_filter *fltr);
+void bnge_hwrm_dbg_qcaps(struct bnge_dev *bd);
+int bnge_dbg_hwrm_rd_reg(struct bnge_dev *bd, u32 reg_off,
+			 u16 num_words, u32 *reg_buf);
 #endif /* _BNGE_HWRM_LIB_H_ */
-- 
2.52.0

