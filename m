Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606686;
	b=fBkBOI8Q3KGndUXtEXZQm6WmEFz5u3TnlnoSQRNb+3rnylDeS6++WBBz971/OUhJ58gK
	 eD+uf43sN4KDiX1myjChcl0Ag7jEhWDUc5YdXYO/3nxui+7f0RThXe7OSAIVPHb7tLsDB
	 lMzVj6U6ehzFjqhSXxoWVF+QJHZ01pLmtNsUnOppgGFDRxASB9+Bkf+/x1rdqdp4zCaka
	 jpHAlV3KKV80SJF5EAod9RmMPAuRAQeknVxuTuK9/4U0ANv6cuRtqZJczoTh+uqfy/gn3
	 0y/8Y1+99Fs9QSBZmDJ7NjoGBpfHg0vEUwVX0BaprqJQw09KmkvLzgtE8cDMfF5rSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606686;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t7J+nU5QLQQJn0deD+cUA0ggUmd5F3ZgkQksyqO9Fy4=;
	b=gOUlk/jSsmsC45pGiHAAg6P/MauhfwSmTTHH2MCV1yx40h0yyHWL7u3/oD4mQ0hhS+xE
	 J+RNTwrMx+/z5Nsu89FYGCehEs451oTuyXFp1/cPmsPFlSXb9yq71cif06n0TgOigVkw1
	 V4iRrA5lm3n/nITTOo3KAes3tqCLNX/rykKBB7bXB7ovsQHipLhiFhqwzMCDRIYQINd5Q
	 VOcfPVNMt4htonrLrDFXjdW+/cOjNB/61w1Fc0TLGfhxqrlhOnWGYGlMPxcT2awgQ34RY
	 orONe0IGcqg/wG5foO7s83Px1juTopd4wYvyR4YH6wLJTReIjvLaT06TVORzVKkdvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96689606A688;
	Fri, 18 Dec 2026 15:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96689606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from mehrangarh-blr-asicdesigners-com.asicdesigners.com (mehrangarh.blr.asicdesigners.com [10.193.185.169])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIF8OqN010982;
	Fri, 18 Dec 2026 07:11:00 -0800
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
        ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com,
        horms@kernel.org, linux-kernel@vger.kernel.org, bharat@chelsio.com,
        harshitha.vr@chelsio.com
Subject: [PATCH net-next v7 13/15] cxgb4: extend CUDBG support for T7 adapters
Date: Fri, 18 Dec 2026 19:40:40 -0500
Message-Id: <20261219004042.1464496-14-bharat@chelsio.com>
X-Mailer: git-send-email 2.39.1
In-Reply-To: <20261219004042.1464496-1-bharat@chelsio.com>
References: <20261219004042.1464496-1-bharat@chelsio.com>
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

T7 has more than one microprocessor core in CIM, a new memory layout,
three MPS TCAMs and new register ranges.  Extend the CUDBG collection
code so a debug dump taken on T7 is complete and can be decoded.

Changes:

- CIM: collect the device log, CIM LA, queue configuration and IBQ/OBQ
  contents for every uP core.  Records for core 0 keep the existing
  entity IDs; each extra core gets its own record of these entities.
  The UP CIM indirect registers, the PIF LA and the MA LA are
  collected once, for core 0.  The dump length includes the records
  for all cores.
- Entity headers: struct cudbg_entity_hdr gains per_core_flag, set on
  the records of the per core entities, so it grows from 52 to 56
  bytes on all chips.  The CIM LA, queue configuration, IBQ/OBQ and
  SGE context records use a versioned (rev1) layout on all chips, and
  an SGE context record holds up to 16 words.  The dump keeps version
  1.14: this is the layout Chelsio's cudbg tool decodes as version
  1.14.  Dumps from earlier kernels carry the same version number with
  the 52-byte header and the old record layouts.
- CIM queue configuration: T5 and T6 read the shadow copies of the
  queue pointer registers.
- Memory: add the T7 memory regions to the meminfo collection and
  limit region sizes to 4GB.  Fill the memory descriptors through a
  common helper.  Memory entity lengths and the dump length are
  clamped to 4GB, as T7 memories can be larger.
- SGE context: use the T7 context size and read context data with
  unaligned-safe helpers.  T7 contexts are read one by one through
  firmware, as their 28-byte size does not split into the 64-bit
  words of the memory image.
- TID info: add the hash TID count and the T6+ fields, and skip the
  ETHOFLD query when firmware is not ready.
- LE TCAM: treat T7 like T6 for the CLIP TCAM index and the TID count.
- MPS TCAM: read all three T7 TCAMs, using the indirect SRAM_H
  access for the upper bits.
- Registers: take the register dump length from t4_get_regs_len()
  so it matches the chip.
- Flash: the dump start address is written as 0 rather than as
  FLASH_EXP_ROM_START, as the expansion ROM is not at the start of the
  T7 flash.
- Add the T7 PM, MA, HMA, TP, CIM and UP indirect register ranges.
- Check return values in the UP CIM register loops and stop on error.
- Hold cim_lock while reading the CIM queue size, since the select
  register is shared with debugfs.

Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
---
 .../net/ethernet/chelsio/cxgb4/cudbg_entity.h |   99 +-
 drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h |   23 +-
 .../net/ethernet/chelsio/cxgb4/cudbg_lib.c    | 1297 ++++++++++++++---
 .../net/ethernet/chelsio/cxgb4/cudbg_lib.h    |   60 +-
 .../ethernet/chelsio/cxgb4/cudbg_lib_common.h |    1 +
 .../net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c  |  133 +-
 drivers/net/ethernet/chelsio/cxgb4/t4_hw.h    |    1 +
 drivers/net/ethernet/chelsio/cxgb4/t4_regs.h  |   65 +
 8 files changed, 1469 insertions(+), 210 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cudbg_entity.h b/drivers/net/ethernet/chelsio/cxgb4/cudbg_entity.h
index d5218e74284c..2e033c505d73 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cudbg_entity.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cudbg_entity.h
@@ -21,13 +21,58 @@ struct cudbg_mbox_log {
 	u32 lo[MBOX_LEN / 8];
 };
 
-struct cudbg_cim_qcfg {
-	u8 chip;
-	u16 base[CIM_NUM_IBQ + CIM_NUM_OBQ_T5];
-	u16 size[CIM_NUM_IBQ + CIM_NUM_OBQ_T5];
-	u16 thres[CIM_NUM_IBQ];
-	u32 obq_wr[2 * CIM_NUM_OBQ_T5];
-	u32 stat[4 * (CIM_NUM_IBQ + CIM_NUM_OBQ_T5)];
+#define CUDBG_CIM_IBQ_REV 1
+
+struct cim_ibq_rev1 {
+	struct cudbg_ver_hdr ver_hdr;
+	u8 qid;
+	u8 coreid;
+	u32 data[]; /* Must be last */
+};
+
+#define CUDBG_CIM_OBQ_REV 1
+
+struct cim_obq_rev1 {
+	struct cudbg_ver_hdr ver_hdr;
+	u8 qid;
+	u8 coreid;
+	u32 data[]; /* Must be last */
+};
+
+#define CUDBG_CIM_QCFG_REV 1
+
+enum cudbg_entity_cim_qcfg_qtype {
+	CUDBG_ENTITY_CIM_QCFG_QTYPE_IBQ = 0,
+	CUDBG_ENTITY_CIM_QCFG_QTYPE_OBQ,
+};
+
+struct cim_qcfg_rev1_data {
+	u8 qtype;
+	u8 qid;
+	u16 base;
+	u16 size;
+	u16 thres;
+	u32 obq_wr[2];
+	u32 stat[4];
+};
+
+struct cim_qcfg_rev1 {
+	struct cudbg_ver_hdr ver_hdr;
+	u8 num_cim_ibq;
+	u8 num_cim_obq;
+	u8 coreid;
+	struct cim_qcfg_rev1_data data[]; /* Must be last */
+};
+
+#define CUDBG_CIM_LA_REV 1
+
+struct cim_la_rev1 {
+	struct cudbg_ver_hdr ver_hdr;
+	u8 coreid;
+	u8 ncol;
+	u16 nrow;
+	u32 config;
+	u32 data[]; /* Must be last */
 };
 
 struct cudbg_rss_vf_conf {
@@ -50,6 +95,25 @@ struct cudbg_hw_sched {
 	u32 map;
 };
 
+#define CUDBG_TP_INDIR_REG_REV 1
+#define CUDBG_PM_INDIR_REG_REV 1
+#define CUDBG_MA_INDIR_REG_REV 1
+#define CUDBG_UP_CIM_INDIR_REG_REV 1
+#define CUDBG_HMA_INDIR_REG_REV 1
+
+struct cudbg_indir_reg_data {
+	u32 offset;
+	u32 data;
+};
+
+struct cudbg_indir_reg_entity {
+	struct cudbg_ver_hdr ver_hdr;
+	u32 indir_reg;
+	u32 indir_data;
+	u32 nentries;
+	struct cudbg_indir_reg_data data[];
+};
+
 #define SGE_QBASE_DATA_REG_NUM 4
 
 struct sge_qbase_reg_field {
@@ -187,16 +251,27 @@ struct cudbg_tid_info_region_rev1 {
 	struct cudbg_ver_hdr ver_hdr;
 	struct cudbg_tid_info_region tid;
 	u32 tid_start;
-	u32 reserved[16];
+	u32 nhash;
+	u32 reserved[15];
 };
 
 #define CUDBG_LOWMEM_MAX_CTXT_QIDS 256
 #define CUDBG_MAX_FL_QIDS 1024
 
-struct cudbg_ch_cntxt {
-	u32 cntxt_type;
-	u32 cntxt_id;
-	u32 data[SGE_CTXT_SIZE / 4];
+#define CUDBG_SGE_CTXT_REV 1
+#define CUDBG_SGE_CTXT_DATA_MAX 16
+
+struct sge_ctxt_rev1_data {
+	u8 ctxt_type;
+	u8 size;
+	u32 ctxt_id;
+	u32 data[CUDBG_SGE_CTXT_DATA_MAX];
+};
+
+struct sge_ctxt_rev1 {
+	struct cudbg_ver_hdr ver_hdr;
+	u32 nentries;
+	u8 data[]; /* Must be last */
 };
 
 #define CUDBG_MAX_RPLC_SIZE 128
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h b/drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h
index c84719e3ca08..4ee70831e224 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h
@@ -26,8 +26,8 @@ enum cudbg_dbg_entity_type {
 	CUDBG_CIM_IBQ_TP0 = 6,
 	CUDBG_CIM_IBQ_TP1 = 7,
 	CUDBG_CIM_IBQ_ULP = 8,
-	CUDBG_CIM_IBQ_SGE0 = 9,
-	CUDBG_CIM_IBQ_SGE1 = 10,
+	CUDBG_CIM_IBQ_SGE = 9,
+	CUDBG_CIM_IBQ_PCIE = 10,
 	CUDBG_CIM_IBQ_NCSI = 11,
 	CUDBG_CIM_OBQ_ULP0 = 12,
 	CUDBG_CIM_OBQ_ULP1 = 13,
@@ -71,7 +71,23 @@ enum cudbg_dbg_entity_type {
 	CUDBG_HMA = 68,
 	CUDBG_QDESC = 70,
 	CUDBG_FLASH = 71,
-	CUDBG_MAX_ENTITY = 72,
+	CUDBG_CIM_IBQ_TP2  = 73,
+	CUDBG_CIM_IBQ_TP3  = 74,
+	CUDBG_CIM_IBQ_IPC1 = 75,
+	CUDBG_CIM_IBQ_IPC2 = 76,
+	CUDBG_CIM_IBQ_IPC3 = 77,
+	CUDBG_CIM_IBQ_IPC4 = 78,
+	CUDBG_CIM_IBQ_IPC5 = 79,
+	CUDBG_CIM_IBQ_IPC6 = 80,
+	CUDBG_CIM_IBQ_IPC7 = 81,
+	CUDBG_CIM_OBQ_IPC1 = 82,
+	CUDBG_CIM_OBQ_IPC2 = 83,
+	CUDBG_CIM_OBQ_IPC3 = 84,
+	CUDBG_CIM_OBQ_IPC4 = 85,
+	CUDBG_CIM_OBQ_IPC5 = 86,
+	CUDBG_CIM_OBQ_IPC6 = 87,
+	CUDBG_CIM_OBQ_IPC7 = 88,
+	CUDBG_MAX_ENTITY,
 };
 
 struct cudbg_init {
@@ -79,6 +95,7 @@ struct cudbg_init {
 	void *outbuf; /* Output buffer */
 	u32 outbuf_size;  /* Output buffer size */
 	u8 compress_type; /* Type of compression to use */
+	u8 coreid; /* uP core for the per-core entities */
 	void *compress_buff; /* Compression buffer */
 	u32 compress_buff_size; /* Compression buffer size */
 	void *workspace; /* Workspace for zlib */
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.c b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.c
index a1f472dcaea7..2374811402a8 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.c
@@ -5,6 +5,7 @@
 
 #include <linux/sort.h>
 #include <linux/string.h>
+#include <linux/unaligned.h>
 
 #include "t4_regs.h"
 #include "cxgb4.h"
@@ -15,6 +16,7 @@
 #include "cudbg_lib.h"
 #include "cudbg_zlib.h"
 #include "cxgb4_tc_mqprio.h"
+#include "cudbg_indir_reg.h"
 
 static const u32 t6_tp_pio_array[][IREG_NUM_ELEM] = {
 	{0x7e40, 0x7e44, 0x020, 28}, /* t6_tp_pio_regs_20_to_3b */
@@ -178,10 +180,40 @@ static const u32 t6_hma_ireg_array[][IREG_NUM_ELEM] = {
 	{0x51320, 0x51324, 0xa000, 32} /* t6_hma_regs_a000_to_a01f */
 };
 
+/* Size of the T7 indirect register entities collected for @types */
+static u32 cudbg_indir_reg_len(struct adapter *adap,
+			       const enum cudbg_indir_type *types, int ntypes)
+{
+	u32 chip_ver = CHELSIO_CHIP_VERSION(adap->params.chip);
+	const struct cudbg_indir_type_entry *arr;
+	u32 len = 0;
+	int i;
+
+	for (i = 0; i < ntypes; i++) {
+		arr = cudbg_get_indir_reg_info(chip_ver, types[i]);
+		if (!arr)
+			continue;
+		len += sizeof(struct cudbg_indir_reg_entity) +
+		       sizeof(struct cudbg_indir_reg_data) * arr->nentries;
+	}
+	return len;
+}
+
+/* Length in bytes of a memory entity of @size_mb MB.  T7 memory BARs can
+ * describe 4GB or more, which does not fit the u32 entity length, so clamp
+ * it the way cudbg_fill_mem_desc() clamps the region it is collected from.
+ */
+static u32 cudbg_mem_entity_len(u32 size_mb)
+{
+	return min_t(u64, (u64)size_mb << 20, U32_MAX);
+}
+
 u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 {
+	u32 chip_ver = CHELSIO_CHIP_VERSION(adap->params.chip);
 	struct cudbg_tcam tcam_region = { 0 };
 	u32 value, n = 0, len = 0;
+	int ret;
 
 	switch (entity) {
 	case CUDBG_REG_DUMP:
@@ -193,6 +225,9 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		case CHELSIO_T6:
 			len = T5_REGMAP_SIZE;
 			break;
+		case CHELSIO_T7:
+			len = T7_REGMAP_SIZE;
+			break;
 		default:
 			break;
 		}
@@ -201,84 +236,121 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = adap->params.devlog[0].size;
 		break;
 	case CUDBG_CIM_LA:
-		if (is_t6(adap->params.chip)) {
-			len = adap->params.cim_la_size / 10 + 1;
-			len *= 10 * sizeof(u32);
-		} else {
-			len = adap->params.cim_la_size / 8;
-			len *= 8 * sizeof(u32);
-		}
-		len += sizeof(u32); /* for reading CIM LA configuration */
+		len = sizeof(struct cim_la_rev1) +
+		      adap->params.cim_la_size * sizeof(u32);
 		break;
 	case CUDBG_CIM_MA_LA:
 		len = 2 * CIM_MALA_SIZE * 5 * sizeof(u32);
 		break;
 	case CUDBG_CIM_QCFG:
-		len = sizeof(struct cudbg_cim_qcfg);
+		len = sizeof(struct cim_qcfg_rev1) +
+		      (t4_cim_num_ibq(adap) + t4_cim_num_obq(adap)) *
+		      sizeof(struct cim_qcfg_rev1_data);
 		break;
 	case CUDBG_CIM_IBQ_TP0:
 	case CUDBG_CIM_IBQ_TP1:
 	case CUDBG_CIM_IBQ_ULP:
-	case CUDBG_CIM_IBQ_SGE0:
-	case CUDBG_CIM_IBQ_SGE1:
+	case CUDBG_CIM_IBQ_SGE:
+	case CUDBG_CIM_IBQ_PCIE:
 	case CUDBG_CIM_IBQ_NCSI:
-		len = CIM_IBQ_SIZE * 4 * sizeof(u32);
+		len = sizeof(struct cim_ibq_rev1) +
+		      CIM_IBQ_SIZE * 4 * sizeof(u32);
+		break;
+	case CUDBG_CIM_IBQ_TP2:
+	case CUDBG_CIM_IBQ_TP3:
+	case CUDBG_CIM_IBQ_IPC1:
+	case CUDBG_CIM_IBQ_IPC2:
+	case CUDBG_CIM_IBQ_IPC3:
+	case CUDBG_CIM_IBQ_IPC4:
+	case CUDBG_CIM_IBQ_IPC5:
+	case CUDBG_CIM_IBQ_IPC6:
+	case CUDBG_CIM_IBQ_IPC7:
+		if (chip_ver < CHELSIO_T7)
+			break;			/* len stays 0 */
+		len = sizeof(struct cim_ibq_rev1) +
+		      CIM_IBQ_SIZE * 4 * sizeof(u32);
 		break;
 	case CUDBG_CIM_OBQ_ULP0:
-		len = cudbg_cim_obq_size(adap, 0);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 0, 0);
 		break;
 	case CUDBG_CIM_OBQ_ULP1:
-		len = cudbg_cim_obq_size(adap, 1);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 1, 0);
 		break;
 	case CUDBG_CIM_OBQ_ULP2:
-		len = cudbg_cim_obq_size(adap, 2);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 2, 0);
 		break;
 	case CUDBG_CIM_OBQ_ULP3:
-		len = cudbg_cim_obq_size(adap, 3);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 3, 0);
 		break;
 	case CUDBG_CIM_OBQ_SGE:
-		len = cudbg_cim_obq_size(adap, 4);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 4, 0);
 		break;
 	case CUDBG_CIM_OBQ_NCSI:
-		len = cudbg_cim_obq_size(adap, 5);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 5, 0);
 		break;
 	case CUDBG_CIM_OBQ_RXQ0:
-		len = cudbg_cim_obq_size(adap, 6);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 6, 0);
 		break;
 	case CUDBG_CIM_OBQ_RXQ1:
-		len = cudbg_cim_obq_size(adap, 7);
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap, 7, 0);
+		break;
+	case CUDBG_CIM_OBQ_IPC1:
+	case CUDBG_CIM_OBQ_IPC2:
+	case CUDBG_CIM_OBQ_IPC3:
+	case CUDBG_CIM_OBQ_IPC4:
+	case CUDBG_CIM_OBQ_IPC5:
+	case CUDBG_CIM_OBQ_IPC6:
+	case CUDBG_CIM_OBQ_IPC7:
+		if (chip_ver < CHELSIO_T7)
+			break;			/* len stays 0 */
+		/* IPC1..IPC7 are OBQ 9..15, see cudbg_collect_cim_obq_ipc*() */
+		len = sizeof(struct cim_obq_rev1) +
+		      cudbg_cim_obq_size(adap,
+					 9 + entity - CUDBG_CIM_OBQ_IPC1, 0);
 		break;
 	case CUDBG_EDC0:
 		value = t4_read_reg(adap, MA_TARGET_MEM_ENABLE_A);
 		if (value & EDRAM0_ENABLE_F) {
 			value = t4_read_reg(adap, MA_EDRAM0_BAR_A);
-			len = EDRAM0_SIZE_G(value);
+			len = chip_ver >= CHELSIO_T7 ? T7_EDRAM0_SIZE_G(value) :
+						       EDRAM0_SIZE_G(value);
 		}
-		len = cudbg_mbytes_to_bytes(len);
+		len = cudbg_mem_entity_len(len);
 		break;
 	case CUDBG_EDC1:
 		value = t4_read_reg(adap, MA_TARGET_MEM_ENABLE_A);
 		if (value & EDRAM1_ENABLE_F) {
 			value = t4_read_reg(adap, MA_EDRAM1_BAR_A);
-			len = EDRAM1_SIZE_G(value);
+			len = chip_ver >= CHELSIO_T7 ? T7_EDRAM1_SIZE_G(value) :
+						       EDRAM1_SIZE_G(value);
 		}
-		len = cudbg_mbytes_to_bytes(len);
+		len = cudbg_mem_entity_len(len);
 		break;
 	case CUDBG_MC0:
 		value = t4_read_reg(adap, MA_TARGET_MEM_ENABLE_A);
 		if (value & EXT_MEM0_ENABLE_F) {
 			value = t4_read_reg(adap, MA_EXT_MEMORY0_BAR_A);
-			len = EXT_MEM0_SIZE_G(value);
+			len = chip_ver >= CHELSIO_T7 ? T7_EXT_MEM0_SIZE_G(value) :
+						       EXT_MEM0_SIZE_G(value);
 		}
-		len = cudbg_mbytes_to_bytes(len);
+		len = cudbg_mem_entity_len(len);
 		break;
 	case CUDBG_MC1:
 		value = t4_read_reg(adap, MA_TARGET_MEM_ENABLE_A);
 		if (value & EXT_MEM1_ENABLE_F) {
 			value = t4_read_reg(adap, MA_EXT_MEMORY1_BAR_A);
-			len = EXT_MEM1_SIZE_G(value);
+			len = chip_ver >= CHELSIO_T7 ? T7_EXT_MEM1_SIZE_G(value) :
+						       EXT_MEM1_SIZE_G(value);
 		}
-		len = cudbg_mbytes_to_bytes(len);
+		len = cudbg_mem_entity_len(len);
 		break;
 	case CUDBG_RSS:
 		len = t4_chip_rss_size(adap) * sizeof(u16);
@@ -297,7 +369,17 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = sizeof(struct cudbg_hw_sched);
 		break;
 	case CUDBG_TP_INDIRECT:
-		switch (CHELSIO_CHIP_VERSION(adap->params.chip)) {
+		if (chip_ver >= CHELSIO_T7) {
+			static const enum cudbg_indir_type t[] = {
+				CUDBG_INDIR_TYPE_TP_TM_PIO_ADDR,
+				CUDBG_INDIR_TYPE_TP_PIO_ADDR,
+				CUDBG_INDIR_TYPE_TP_MIB_INDEX,
+			};
+
+			len = cudbg_indir_reg_len(adap, t, ARRAY_SIZE(t));
+			break;
+		}
+		switch (chip_ver) {
 		case CHELSIO_T5:
 			n = sizeof(t5_tp_pio_array) +
 			    sizeof(t5_tp_tm_pio_array) +
@@ -340,6 +422,15 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = sizeof(struct ireg_buf) * n * 2;
 		break;
 	case CUDBG_PM_INDIRECT:
+		if (chip_ver >= CHELSIO_T7) {
+			static const enum cudbg_indir_type t[] = {
+				CUDBG_INDIR_TYPE_PM_RX_DBG_CTRL,
+				CUDBG_INDIR_TYPE_PM_TX_DBG_CTRL,
+			};
+
+			len = cudbg_indir_reg_len(adap, t, ARRAY_SIZE(t));
+			break;
+		}
 		n = sizeof(t5_pm_rx_array) / (IREG_NUM_ELEM * sizeof(u32));
 		len = sizeof(struct ireg_buf) * n * 2;
 		break;
@@ -350,7 +441,11 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = sizeof(u32) * CUDBG_NUM_PCIE_CONFIG_REGS;
 		break;
 	case CUDBG_DUMP_CONTEXT:
-		len = cudbg_dump_context_size(adap);
+		ret = cudbg_dump_context_size(adap, chip_ver >= CHELSIO_T7 ?
+						    SGE_CTXT_SIZE_T7 :
+						    SGE_CTXT_SIZE);
+		if (ret > 0)
+			len = sizeof(struct sge_ctxt_rev1) + ret;
 		break;
 	case CUDBG_MPS_TCAM:
 		len = sizeof(struct cudbg_mps_tcam) *
@@ -368,7 +463,14 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = sizeof(u16) * NMTUS * NCCTRL_WIN;
 		break;
 	case CUDBG_MA_INDIRECT:
-		if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T5) {
+		if (chip_ver >= CHELSIO_T7) {
+			static const enum cudbg_indir_type t[] = {
+				CUDBG_INDIR_TYPE_MA_LOCAL_DEBUG_CFG,
+				CUDBG_INDIR_TYPE_MA_LOCAL_DEBUG_PERF_CFG,
+			};
+
+			len = cudbg_indir_reg_len(adap, t, ARRAY_SIZE(t));
+		} else if (chip_ver > CHELSIO_T5) {
 			n = sizeof(t6_ma_ireg_array) /
 			    (IREG_NUM_ELEM * sizeof(u32));
 			len = sizeof(struct ireg_buf) * n * 2;
@@ -379,6 +481,15 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		      sizeof(struct cudbg_ulptx_la);
 		break;
 	case CUDBG_UP_CIM_INDIRECT:
+		if (chip_ver >= CHELSIO_T7) {
+			static const enum cudbg_indir_type t[] = {
+				CUDBG_INDIR_TYPE_CIM_CTL,
+				CUDBG_INDIR_TYPE_UP,
+			};
+
+			len = cudbg_indir_reg_len(adap, t, ARRAY_SIZE(t));
+			break;
+		}
 		n = 0;
 		if (is_t5(adap->params.chip))
 			n = sizeof(t5_up_cim_reg_array) /
@@ -395,7 +506,13 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 		len = sizeof(struct cudbg_mbox_log) * adap->mbox_log->size;
 		break;
 	case CUDBG_HMA_INDIRECT:
-		if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T5) {
+		if (chip_ver >= CHELSIO_T7) {
+			static const enum cudbg_indir_type t[] = {
+				CUDBG_INDIR_TYPE_HMAT6_LOCAL_DEBUG_CFG,
+			};
+
+			len = cudbg_indir_reg_len(adap, t, ARRAY_SIZE(t));
+		} else if (chip_ver > CHELSIO_T5) {
 			n = sizeof(t6_hma_ireg_array) /
 			    (IREG_NUM_ELEM * sizeof(u32));
 			len = sizeof(struct ireg_buf) * n;
@@ -404,13 +521,18 @@ u32 cudbg_get_entity_length(struct adapter *adap, u32 entity)
 	case CUDBG_HMA:
 		value = t4_read_reg(adap, MA_TARGET_MEM_ENABLE_A);
 		if (value & HMA_MUX_F) {
-			/* In T6, there's no MC1.  So, HMA shares MC1
-			 * address space.
-			 */
-			value = t4_read_reg(adap, MA_EXT_MEMORY1_BAR_A);
-			len = EXT_MEM1_SIZE_G(value);
+			if (chip_ver >= CHELSIO_T7) {
+				value = t4_read_reg(adap, MA_HOST_MEMORY_BAR_A);
+				len = T7_HMA_SIZE_G(value);
+			} else {
+				/* In T6, there's no MC1.  So, HMA shares MC1
+				 * address space.
+				 */
+				value = t4_read_reg(adap, MA_EXT_MEMORY1_BAR_A);
+				len = EXT_MEM1_SIZE_G(value);
+			}
 		}
-		len = cudbg_mbytes_to_bytes(len);
+		len = cudbg_mem_entity_len(len);
 		break;
 	case CUDBG_QDESC:
 		cudbg_fill_qdesc_num_and_size(adap, NULL, &len);
@@ -534,13 +656,39 @@ static int cudbg_mem_desc_cmp(const void *a, const void *b)
 	       ((const struct cudbg_mem_desc *)b)->base;
 }
 
+/* Fill @md from a memory BAR's base and size, both in MB.  The T7 BARs
+ * have 16-bit MB fields that can describe memory above 4GB, but the
+ * meminfo dump keeps byte addresses in u32, so clamp rather than wrap.
+ */
+static void cudbg_fill_mem_desc(struct adapter *padap,
+				struct cudbg_mem_desc *md,
+				u32 base_mb, u32 size_mb, u32 idx)
+{
+	u64 base = (u64)base_mb << 20;
+	u64 limit = base + ((u64)size_mb << 20);
+
+	if (limit > U32_MAX) {
+		if (limit > BIT_ULL(32))
+			dev_warn_once(padap->pdev_dev,
+				      "memory %u ends above 4GB, meminfo is truncated\n",
+				      idx);
+		base = min_t(u64, base, U32_MAX);
+		limit = U32_MAX;
+	}
+
+	md->base = base;
+	md->limit = limit;
+	md->idx = idx;
+}
+
 int cudbg_fill_meminfo(struct adapter *padap,
 		       struct cudbg_meminfo *meminfo_buff)
 {
+	u32 lo, hi, used, alloc, chip_ver;
 	struct cudbg_mem_desc *md;
-	u32 lo, hi, used, alloc;
 	int n, i;
 
+	chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
 	memset(meminfo_buff->avail, 0,
 	       ARRAY_SIZE(meminfo_buff->avail) *
 	       sizeof(struct cudbg_mem_desc));
@@ -558,27 +706,57 @@ int cudbg_fill_meminfo(struct adapter *padap,
 	lo = t4_read_reg(padap, MA_TARGET_MEM_ENABLE_A);
 	if (lo & EDRAM0_ENABLE_F) {
 		hi = t4_read_reg(padap, MA_EDRAM0_BAR_A);
-		meminfo_buff->avail[i].base =
-			cudbg_mbytes_to_bytes(EDRAM0_BASE_G(hi));
-		meminfo_buff->avail[i].limit =
-			meminfo_buff->avail[i].base +
-			cudbg_mbytes_to_bytes(EDRAM0_SIZE_G(hi));
-		meminfo_buff->avail[i].idx = 0;
+		if (chip_ver >= CHELSIO_T7)
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    T7_EDRAM0_BASE_G(hi),
+					    T7_EDRAM0_SIZE_G(hi), 0);
+		else
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    EDRAM0_BASE_G(hi),
+					    EDRAM0_SIZE_G(hi), 0);
 		i++;
 	}
 
 	if (lo & EDRAM1_ENABLE_F) {
-		hi =  t4_read_reg(padap, MA_EDRAM1_BAR_A);
-		meminfo_buff->avail[i].base =
-			cudbg_mbytes_to_bytes(EDRAM1_BASE_G(hi));
-		meminfo_buff->avail[i].limit =
-			meminfo_buff->avail[i].base +
-			cudbg_mbytes_to_bytes(EDRAM1_SIZE_G(hi));
-		meminfo_buff->avail[i].idx = 1;
+		hi = t4_read_reg(padap, MA_EDRAM1_BAR_A);
+		if (chip_ver >= CHELSIO_T7)
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    T7_EDRAM1_BASE_G(hi),
+					    T7_EDRAM1_SIZE_G(hi), 1);
+		else
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    EDRAM1_BASE_G(hi),
+					    EDRAM1_SIZE_G(hi), 1);
 		i++;
 	}
 
-	if (is_t5(padap->params.chip)) {
+	if (chip_ver >= CHELSIO_T7) {
+		/* MC0:*/
+		if (lo & EXT_MEM0_ENABLE_F) {
+			hi = t4_read_reg(padap, MA_EXT_MEMORY0_BAR_A);
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    T7_EXT_MEM0_BASE_G(hi),
+					    T7_EXT_MEM0_SIZE_G(hi), 3);
+			i++;
+		}
+		/* MC1:*/
+		if (lo & EXT_MEM1_ENABLE_F) {
+			hi = t4_read_reg(padap, MA_EXT_MEMORY1_BAR_A);
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    T7_EXT_MEM1_BASE_G(hi),
+					    T7_EXT_MEM1_SIZE_G(hi), 4);
+			i++;
+		}
+		/* HMA: avail[] has room for 4 regions only */
+		if ((lo & HMA_MUX_F) && i < ARRAY_SIZE(meminfo_buff->avail)) {
+			hi = t4_read_reg(padap, MA_HOST_MEMORY_BAR_A);
+			cudbg_fill_mem_desc(padap, &meminfo_buff->avail[i],
+					    HMATARGETBASE_G(hi),
+					    T7_HMA_SIZE_G(hi), 5);
+			i++;
+		}
+
+	} else if (is_t5(padap->params.chip)) {
 		if (lo & EXT_MEM0_ENABLE_F) {
 			hi = t4_read_reg(padap, MA_EXT_MEMORY0_BAR_A);
 			meminfo_buff->avail[i].base =
@@ -612,6 +790,7 @@ int cudbg_fill_meminfo(struct adapter *padap,
 			i++;
 		}
 
+		/* In T6 there's no MC1, so HMA shares the MC1 address space */
 		if (lo & HMA_MUX_F) {
 			hi = t4_read_reg(padap, MA_EXT_MEMORY1_BAR_A);
 			meminfo_buff->avail[i].base =
@@ -820,10 +999,7 @@ int cudbg_collect_reg_dump(struct cudbg_init *pdbg_init,
 	u32 buf_size = 0;
 	int rc = 0;
 
-	if (is_t4(padap->params.chip))
-		buf_size = T4_REGMAP_SIZE;
-	else if (is_t5(padap->params.chip) || is_t6(padap->params.chip))
-		buf_size = T5_REGMAP_SIZE;
+	buf_size = t4_get_regs_len(padap);
 
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, buf_size, &temp_buff);
 	if (rc)
@@ -839,15 +1015,18 @@ int cudbg_collect_fw_devlog(struct cudbg_init *pdbg_init,
 	struct adapter *padap = pdbg_init->adap;
 	struct cudbg_buffer temp_buff = { 0 };
 	struct devlog_params *dparams;
+	u8 coreid = 0;
 	int rc = 0;
 
+	coreid = pdbg_init->coreid;
+
+	dparams = &padap->params.devlog[coreid];
 	rc = t4_init_devlog_params(padap);
 	if (rc < 0) {
 		cudbg_err->sys_err = rc;
 		return rc;
 	}
 
-	dparams = &padap->params.devlog[0];
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, dparams->size, &temp_buff);
 	if (rc)
 		return rc;
@@ -875,39 +1054,50 @@ int cudbg_collect_cim_la(struct cudbg_init *pdbg_init,
 			 struct cudbg_error *cudbg_err)
 {
 	struct adapter *padap = pdbg_init->adap;
+	struct cim_la_rev1 *cim_la_buff;
 	struct cudbg_buffer temp_buff = { 0 };
+	u8 ncol, coreid = 0;
 	int size, rc;
 	u32 cfg = 0;
+	u16 nrow;
 
-	if (is_t6(padap->params.chip)) {
-		size = padap->params.cim_la_size / 10 + 1;
-		size *= 10 * sizeof(u32);
-	} else {
-		size = padap->params.cim_la_size / 8;
-		size *= 8 * sizeof(u32);
-	}
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6)
+		ncol = 10;
+	else
+		ncol = 8;
 
-	size += sizeof(cfg);
+	coreid = pdbg_init->coreid;
+
+	nrow = padap->params.cim_la_size / ncol;
+	size = sizeof(*cim_la_buff) + padap->params.cim_la_size * sizeof(u32);
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
 	if (rc)
 		return rc;
 
-	rc = t4_cim_read(padap, UP_UP_DBG_LA_CFG_A, 1, &cfg);
+	cim_la_buff = (void *)temp_buff.data;
+	cim_la_buff->ver_hdr.signature = CUDBG_ENTITY_SIGNATURE;
+	cim_la_buff->ver_hdr.revision = CUDBG_CIM_LA_REV;
+	cim_la_buff->ver_hdr.size = sizeof(*cim_la_buff) -
+		sizeof(struct cudbg_ver_hdr);
+
+	rc = t4_cim_read_core(padap, 1, coreid, UP_UP_DBG_LA_CFG_A, 1, &cfg);
 	if (rc) {
 		cudbg_err->sys_err = rc;
 		cudbg_put_buff(pdbg_init, &temp_buff);
 		return rc;
 	}
 
-	memcpy((char *)temp_buff.data, &cfg, sizeof(cfg));
-	rc = t4_cim_read_la(padap,
-			    (u32 *)((char *)temp_buff.data + sizeof(cfg)),
-			    NULL);
+	rc = t4_cim_read_la_core(padap, coreid, cim_la_buff->data, NULL);
 	if (rc < 0) {
 		cudbg_err->sys_err = rc;
 		cudbg_put_buff(pdbg_init, &temp_buff);
 		return rc;
 	}
+
+	cim_la_buff->coreid = coreid;
+	cim_la_buff->config = cfg;
+	cim_la_buff->ncol = ncol;
+	cim_la_buff->nrow = nrow;
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
 
@@ -931,41 +1121,161 @@ int cudbg_collect_cim_ma_la(struct cudbg_init *pdbg_init,
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
 
+static void cudbg_cim_qcfg_copy(struct cim_qcfg_rev1_data *data, u8 num_cim_ibq,
+				u8 num_cim_obq, u16 *base, u16 *size,
+				u16 *thres, u32 *stat, u32 *obq_wr)
+{
+	u8 i = 0;
+
+	while (i < num_cim_ibq) {
+		data->qtype = CUDBG_ENTITY_CIM_QCFG_QTYPE_IBQ;
+		data->qid = i;
+		data->base = *base;
+		data->size = *size;
+		data->thres = *thres;
+		memcpy(data->stat, stat, sizeof(data->stat));
+
+		stat += ARRAY_SIZE(data->stat);
+		thres++;
+		size++;
+		base++;
+		data++;
+		i++;
+	}
+
+	while (i < num_cim_ibq + num_cim_obq) {
+		data->qtype = CUDBG_ENTITY_CIM_QCFG_QTYPE_OBQ;
+		data->qid = i - num_cim_ibq;
+		data->base = *base;
+		data->size = *size;
+		memcpy(data->stat, stat, sizeof(data->stat));
+		memcpy(data->obq_wr, obq_wr, sizeof(data->obq_wr));
+
+		obq_wr += ARRAY_SIZE(data->obq_wr);
+		stat += ARRAY_SIZE(data->stat);
+		size++;
+		base++;
+		data++;
+		i++;
+	}
+}
+
+static int cudbg_collect_cim_qcfg_t5(struct cudbg_init *pdbg_init,
+				     struct cim_qcfg_rev1_data *data,
+				     u8 num_cim_ibq, u8 num_cim_obq)
+{
+	u32 stat[4 * (CIM_NUM_IBQ + CIM_NUM_OBQ_T5)];
+	struct adapter *padap = pdbg_init->adap;
+	u16 base[CIM_NUM_IBQ + CIM_NUM_OBQ_T5];
+	u16 size[CIM_NUM_IBQ + CIM_NUM_OBQ_T5];
+	u32 obq_wr[2 * CIM_NUM_OBQ_T5];
+	u16 thres[CIM_NUM_IBQ];
+	int ret;
+
+	/* T5 and T6 read the shadow copies, T4 has no shadow registers */
+	ret = t4_cim_read(padap, is_t4(padap->params.chip) ?
+				 UP_IBQ_0_RDADDR_A : UP_IBQ_0_SHADOW_RDADDR_A,
+			  4 * (num_cim_ibq + num_cim_obq), stat);
+	if (ret < 0)
+		return ret;
+
+	ret = t4_cim_read(padap, is_t4(padap->params.chip) ?
+				 UP_OBQ_0_REALADDR_A : UP_OBQ_0_SHADOW_REALADDR_A,
+			  2 * num_cim_obq, obq_wr);
+	if (ret < 0)
+		return ret;
+
+	t4_read_cimq_cfg(padap, base, size, thres);
+
+	cudbg_cim_qcfg_copy(data, num_cim_ibq, num_cim_obq, base, size, thres,
+			    stat, obq_wr);
+	return 0;
+}
+
+static int cudbg_collect_cim_qcfg_t7(struct cudbg_init *pdbg_init, u8 coreid,
+				     struct cim_qcfg_rev1_data *data,
+				     u8 num_cim_ibq, u8 num_cim_obq)
+{
+	u32 stat[4 * (CIM_NUM_IBQ_T7 + CIM_NUM_OBQ_T7)];
+	u16 base[CIM_NUM_IBQ_T7 + CIM_NUM_OBQ_T7];
+	u16 size[CIM_NUM_IBQ_T7 + CIM_NUM_OBQ_T7];
+	struct adapter *padap = pdbg_init->adap;
+	u32 obq_wr[2 * CIM_NUM_OBQ_T7];
+	u16 thres[CIM_NUM_IBQ_T7];
+	u32 addr;
+	int ret;
+	u8 i;
+
+	ret = t4_cim_read_core(padap, 1, coreid, T7_UP_IBQ_0_SHADOW_RDADDR_A,
+			       4 * num_cim_ibq, stat);
+	if (ret < 0)
+		return ret;
+
+	ret = t4_cim_read_core(padap, 1, coreid, T7_UP_OBQ_0_SHADOW_RDADDR_A,
+			       4 * num_cim_obq, &stat[4 * num_cim_ibq]);
+	if (ret < 0)
+		return ret;
+
+	addr = T7_UP_OBQ_0_SHADOW_REALADDR_A;
+	for (i = 0; i < num_cim_obq * 2; i++, addr += 8) {
+		ret = t4_cim_read_core(padap, 1, coreid, addr, 1, &obq_wr[i]);
+		if (ret < 0)
+			return ret;
+	}
+
+	t4_read_cimq_cfg_core(padap, coreid, base, size, thres);
+
+	cudbg_cim_qcfg_copy(data, num_cim_ibq, num_cim_obq, base, size, thres,
+			    stat, obq_wr);
+	return 0;
+}
+
 int cudbg_collect_cim_qcfg(struct cudbg_init *pdbg_init,
 			   struct cudbg_buffer *dbg_buff,
 			   struct cudbg_error *cudbg_err)
 {
+	struct cim_qcfg_rev1 *cim_qcfg_buff;
+	u8 num_cim_ibq, num_cim_obq, coreid = 0;
 	struct adapter *padap = pdbg_init->adap;
+	struct cim_qcfg_rev1_data *data;
 	struct cudbg_buffer temp_buff = { 0 };
-	struct cudbg_cim_qcfg *cim_qcfg_data;
+	u32 size;
 	int rc;
 
-	rc = cudbg_get_buff(pdbg_init, dbg_buff, sizeof(struct cudbg_cim_qcfg),
-			    &temp_buff);
+	coreid = pdbg_init->coreid;
+
+	num_cim_ibq = t4_cim_num_ibq(padap);
+	num_cim_obq = t4_cim_num_obq(padap);
+	size = sizeof(*cim_qcfg_buff) +
+		((num_cim_ibq + num_cim_obq) * sizeof(*data));
+
+	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
 	if (rc)
 		return rc;
 
-	cim_qcfg_data = (struct cudbg_cim_qcfg *)temp_buff.data;
-	cim_qcfg_data->chip = padap->params.chip;
-	rc = t4_cim_read(padap, UP_IBQ_0_RDADDR_A,
-			 ARRAY_SIZE(cim_qcfg_data->stat), cim_qcfg_data->stat);
-	if (rc) {
-		cudbg_err->sys_err = rc;
-		cudbg_put_buff(pdbg_init, &temp_buff);
-		return rc;
-	}
+	cim_qcfg_buff = (void *)temp_buff.data;
+	cim_qcfg_buff->ver_hdr.signature = CUDBG_ENTITY_SIGNATURE;
+	cim_qcfg_buff->ver_hdr.revision = CUDBG_CIM_QCFG_REV;
+	cim_qcfg_buff->ver_hdr.size = sizeof(*cim_qcfg_buff) -
+		sizeof(struct cudbg_ver_hdr);
+
+	cim_qcfg_buff->num_cim_ibq = num_cim_ibq;
+	cim_qcfg_buff->num_cim_obq = num_cim_obq;
+	cim_qcfg_buff->coreid = coreid;
+	data = cim_qcfg_buff->data;
 
-	rc = t4_cim_read(padap, UP_OBQ_0_REALADDR_A,
-			 ARRAY_SIZE(cim_qcfg_data->obq_wr),
-			 cim_qcfg_data->obq_wr);
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		rc = cudbg_collect_cim_qcfg_t7(pdbg_init, coreid, data,
+					       num_cim_ibq, num_cim_obq);
+	else
+		rc = cudbg_collect_cim_qcfg_t5(pdbg_init, data, num_cim_ibq,
+					       num_cim_obq);
 	if (rc) {
 		cudbg_err->sys_err = rc;
 		cudbg_put_buff(pdbg_init, &temp_buff);
 		return rc;
 	}
 
-	t4_read_cimq_cfg(padap, cim_qcfg_data->base, cim_qcfg_data->size,
-			 cim_qcfg_data->thres);
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
 
@@ -973,21 +1283,37 @@ static int cudbg_read_cim_ibq(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err, int qid)
 {
+	struct cim_ibq_rev1 *cim_ibq_buff;
 	struct adapter *padap = pdbg_init->adap;
 	struct cudbg_buffer temp_buff = { 0 };
 	int no_of_read_words, rc = 0;
+	u8 coreid = 0;
 	u32 qsize;
 
+	if (qid >= t4_cim_num_ibq(padap))
+		return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+	coreid = pdbg_init->coreid;
+
 	/* collect CIM IBQ */
 	qsize = CIM_IBQ_SIZE * 4 * sizeof(u32);
-	rc = cudbg_get_buff(pdbg_init, dbg_buff, qsize, &temp_buff);
+	rc = cudbg_get_buff(pdbg_init, dbg_buff, sizeof(*cim_ibq_buff) + qsize,
+			    &temp_buff);
 	if (rc)
 		return rc;
+	cim_ibq_buff = (void *)temp_buff.data;
+	cim_ibq_buff->ver_hdr.signature = CUDBG_ENTITY_SIGNATURE;
+	cim_ibq_buff->ver_hdr.revision = CUDBG_CIM_IBQ_REV;
+	cim_ibq_buff->ver_hdr.size = sizeof(*cim_ibq_buff) -
+		sizeof(struct cudbg_ver_hdr);
+	cim_ibq_buff->qid = qid;
+	cim_ibq_buff->coreid = coreid;
 
 	/* t4_read_cim_ibq will return no. of read words or error */
-	no_of_read_words = t4_read_cim_ibq(padap, qid,
-					   (u32 *)temp_buff.data,
-					   qsize / sizeof(u32));
+	no_of_read_words = t4_read_cim_ibq_core(padap, coreid, qid,
+						cim_ibq_buff->data,
+						qsize / sizeof(u32));
+
 	/* no_of_read_words is less than or equal to 0 means error */
 	if (no_of_read_words <= 0) {
 		if (!no_of_read_words)
@@ -1015,24 +1341,63 @@ int cudbg_collect_cim_ibq_tp1(struct cudbg_init *pdbg_init,
 	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 1);
 }
 
+int cudbg_collect_cim_ibq_tp2(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err)
+{
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) <= CHELSIO_T6)
+		return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 2);
+}
+
+int cudbg_collect_cim_ibq_tp3(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err)
+{
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) <= CHELSIO_T6)
+		return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 3);
+}
+
 int cudbg_collect_cim_ibq_ulp(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err)
 {
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 4);
+
 	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 2);
 }
 
-int cudbg_collect_cim_ibq_sge0(struct cudbg_init *pdbg_init,
-			       struct cudbg_buffer *dbg_buff,
-			       struct cudbg_error *cudbg_err)
+int cudbg_collect_cim_ibq_sge(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err)
 {
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 5);
+
 	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 3);
 }
 
-int cudbg_collect_cim_ibq_sge1(struct cudbg_init *pdbg_init,
+int cudbg_collect_cim_ibq_pcie(struct cudbg_init *pdbg_init,
 			       struct cudbg_buffer *dbg_buff,
 			       struct cudbg_error *cudbg_err)
 {
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 6);
+
 	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 4);
 }
 
@@ -1040,17 +1405,84 @@ int cudbg_collect_cim_ibq_ncsi(struct cudbg_init *pdbg_init,
 			       struct cudbg_buffer *dbg_buff,
 			       struct cudbg_error *cudbg_err)
 {
+	struct adapter *padap = pdbg_init->adap;
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 7);
+
 	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 5);
 }
 
-u32 cudbg_cim_obq_size(struct adapter *padap, int qid)
+int cudbg_collect_cim_ibq_ipc1(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 9);
+}
+
+int cudbg_collect_cim_ibq_ipc2(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 10);
+}
+
+int cudbg_collect_cim_ibq_ipc3(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 11);
+}
+
+int cudbg_collect_cim_ibq_ipc4(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
 {
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 12);
+}
+
+int cudbg_collect_cim_ibq_ipc5(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 13);
+}
+
+int cudbg_collect_cim_ibq_ipc6(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 14);
+}
+
+int cudbg_collect_cim_ibq_ipc7(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_ibq(pdbg_init, dbg_buff, cudbg_err, 15);
+}
+
+u32 cudbg_cim_obq_size(struct adapter *padap, int qid, u8 coreid)
+{
+	unsigned int v, m;
 	u32 value;
 
-	t4_write_reg(padap, CIM_QUEUE_CONFIG_REF_A, OBQSELECT_F |
-		     QUENUMSELECT_V(qid));
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		v = T7_OBQSELECT_F | T7_QUENUMSELECT_V(qid) |
+		    CORESELECT_V(coreid);
+		/* value is in 512-byte units */
+		m = 128;
+	} else {
+		v = OBQSELECT_F | QUENUMSELECT_V(qid);
+		/* value is in 256-byte units */
+		m = 64;
+	}
+
+	mutex_lock(&padap->cim_lock);
+	t4_write_reg(padap, CIM_QUEUE_CONFIG_REF_A, v);
 	value = t4_read_reg(padap, CIM_QUEUE_CONFIG_CTRL_A);
-	value = CIMQSIZE_G(value) * 64; /* size in number of words */
+	mutex_unlock(&padap->cim_lock);
+	value = CIMQSIZE_G(value) * m; /* size in number of words */
 	return value * sizeof(u32);
 }
 
@@ -1058,20 +1490,37 @@ static int cudbg_read_cim_obq(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err, int qid)
 {
+	struct cim_obq_rev1 *cim_obq_buff;
 	struct adapter *padap = pdbg_init->adap;
 	struct cudbg_buffer temp_buff = { 0 };
 	int no_of_read_words, rc = 0;
+	u8 coreid = 0;
 	u32 qsize;
 
+	if (qid >= t4_cim_num_obq(padap))
+		return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+	coreid = pdbg_init->coreid;
+
 	/* collect CIM OBQ */
-	qsize =  cudbg_cim_obq_size(padap, qid);
-	rc = cudbg_get_buff(pdbg_init, dbg_buff, qsize, &temp_buff);
+	qsize = cudbg_cim_obq_size(padap, qid, coreid);
+	rc = cudbg_get_buff(pdbg_init, dbg_buff, sizeof(*cim_obq_buff) + qsize,
+			    &temp_buff);
 	if (rc)
 		return rc;
+	cim_obq_buff = (void *)temp_buff.data;
+	cim_obq_buff->ver_hdr.signature = CUDBG_ENTITY_SIGNATURE;
+	cim_obq_buff->ver_hdr.revision = CUDBG_CIM_OBQ_REV;
+	cim_obq_buff->ver_hdr.size = sizeof(*cim_obq_buff) -
+		sizeof(struct cudbg_ver_hdr);
+	cim_obq_buff->qid = qid;
+	cim_obq_buff->coreid = coreid;
 
 	/* t4_read_cim_obq will return no. of read words or error */
-	no_of_read_words = t4_read_cim_obq(padap, qid,
-					   (u32 *)temp_buff.data, qsize);
+	no_of_read_words = t4_read_cim_obq_core(padap, coreid, qid,
+						cim_obq_buff->data,
+						qsize / sizeof(u32));
+
 	/* no_of_read_words is less than or equal to 0 means error */
 	if (no_of_read_words <= 0) {
 		if (!no_of_read_words)
@@ -1141,6 +1590,55 @@ int cudbg_collect_obq_sge_rx_q1(struct cudbg_init *pdbg_init,
 	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 7);
 }
 
+int cudbg_collect_cim_obq_ipc1(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 9);
+}
+
+int cudbg_collect_cim_obq_ipc2(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 10);
+}
+
+int cudbg_collect_cim_obq_ipc3(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 11);
+}
+
+int cudbg_collect_cim_obq_ipc4(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 12);
+}
+
+int cudbg_collect_cim_obq_ipc5(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 13);
+}
+
+int cudbg_collect_cim_obq_ipc6(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 14);
+}
+
+int cudbg_collect_cim_obq_ipc7(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err)
+{
+	return cudbg_read_cim_obq(pdbg_init, dbg_buff, cudbg_err, 15);
+}
+
 static int cudbg_meminfo_get_mem_index(struct adapter *padap,
 				       struct cudbg_meminfo *mem_info,
 				       u8 mem_type, u8 *idx)
@@ -1155,8 +1653,10 @@ static int cudbg_meminfo_get_mem_index(struct adapter *padap,
 		flag = EDC1_FLAG;
 		break;
 	case MEM_MC0:
-		/* Some T5 cards have both MC0 and MC1. */
-		flag = is_t5(padap->params.chip) ? MC0_FLAG : MC_FLAG;
+		/* T5 may have both MC0 and MC1, T7 reports MC0 and MC1 */
+		flag = (is_t5(padap->params.chip) ||
+			CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) ?
+		       MC0_FLAG : MC_FLAG;
 		break;
 	case MEM_MC1:
 		flag = MC1_FLAG;
@@ -1655,6 +2155,33 @@ int cudbg_collect_hw_sched(struct cudbg_init *pdbg_init,
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
 
+static void *cudbg_collect_indir_reg_init(struct cudbg_indir_reg_entity *e,
+					  u16 rev, u32 indir_reg,
+					  u32 indir_data, u32 nentries)
+{
+	struct cudbg_ver_hdr *ver_hdr = &e->ver_hdr;
+
+	ver_hdr->signature = CUDBG_ENTITY_SIGNATURE;
+	ver_hdr->revision = rev;
+	ver_hdr->size = sizeof(*e) - sizeof(*ver_hdr);
+
+	e->indir_reg = indir_reg;
+	e->indir_data = indir_data;
+	e->nentries = nentries;
+	return e;
+}
+
+static void *cudbg_collect_indir_reg_init_next(struct cudbg_indir_reg_entity *e,
+					       u16 rev, u32 indir_reg,
+					       u32 indir_data, u32 nentries)
+{
+	struct cudbg_indir_reg_entity *n;
+
+	n = (void *)((u8 *)e + (sizeof(*e) + sizeof(e->data[0]) * e->nentries));
+	return cudbg_collect_indir_reg_init(n, rev, indir_reg, indir_data,
+					    nentries);
+}
+
 int cudbg_collect_tp_indirect(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err)
@@ -1665,6 +2192,77 @@ int cudbg_collect_tp_indirect(struct cudbg_init *pdbg_init,
 	int i, rc, n = 0;
 	u32 size;
 
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* T7 path - new indirect reg framework */
+		struct cudbg_indir_reg_entity *tp_tm_entity, *tp_pio_entity;
+		struct cudbg_indir_reg_entity *tp_mib_entity;
+		const struct cudbg_indir_type_entry *tp_tm_arr;
+		const struct cudbg_indir_type_entry *tp_pio_arr;
+		const struct cudbg_indir_type_entry *tp_mib_arr;
+		struct cudbg_indir_reg_data *reg_data;
+		u32 chip_ver;
+
+		chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
+		tp_tm_arr = cudbg_get_indir_reg_info(chip_ver, CUDBG_INDIR_TYPE_TP_TM_PIO_ADDR);
+		tp_pio_arr = cudbg_get_indir_reg_info(chip_ver, CUDBG_INDIR_TYPE_TP_PIO_ADDR);
+		tp_mib_arr = cudbg_get_indir_reg_info(chip_ver, CUDBG_INDIR_TYPE_TP_MIB_INDEX);
+
+		if (!tp_tm_arr || !tp_pio_arr || !tp_mib_arr)
+			return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+		size = sizeof(*tp_tm_entity) + sizeof(*tp_pio_entity) +
+			sizeof(*tp_mib_entity) + sizeof(*reg_data) *
+			(tp_tm_arr->nentries + tp_pio_arr->nentries +
+			 tp_mib_arr->nentries);
+
+		rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+		if (rc)
+			return rc;
+
+		tp_tm_entity = cudbg_collect_indir_reg_init((void *)temp_buff.data,
+							    CUDBG_TP_INDIR_REG_REV,
+							    TP_TM_PIO_ADDR_A,
+							    TP_TM_PIO_DATA_A,
+							    tp_tm_arr->nentries);
+
+		tp_pio_entity = cudbg_collect_indir_reg_init_next(tp_tm_entity,
+								  CUDBG_TP_INDIR_REG_REV,
+								  TP_PIO_ADDR_A,
+								  TP_PIO_DATA_A,
+								  tp_pio_arr->nentries);
+
+		tp_mib_entity = cudbg_collect_indir_reg_init_next(tp_pio_entity,
+								  CUDBG_TP_INDIR_REG_REV,
+								  TP_MIB_INDEX_A,
+								  TP_MIB_DATA_A,
+								  tp_mib_arr->nentries);
+
+		reg_data = tp_tm_entity->data;
+		for (i = 0; i < tp_tm_entity->nentries; i++, reg_data++) {
+			reg_data->offset = tp_tm_arr->reg_arr[i].addr;
+			t4_tp_tm_pio_read(pdbg_init->adap, &reg_data->data, 1,
+					  reg_data->offset, true);
+		}
+
+		reg_data = tp_pio_entity->data;
+		for (i = 0; i < tp_pio_entity->nentries; i++, reg_data++) {
+			reg_data->offset = tp_pio_arr->reg_arr[i].addr;
+			t4_tp_pio_read(pdbg_init->adap, &reg_data->data, 1,
+				       reg_data->offset, true);
+		}
+
+		reg_data = tp_mib_entity->data;
+		for (i = 0; i < tp_mib_entity->nentries; i++, reg_data++) {
+			reg_data->offset = tp_mib_arr->reg_arr[i].addr;
+			t4_tp_mib_read(pdbg_init->adap, &reg_data->data, 1,
+				       reg_data->offset, true);
+		}
+
+		return cudbg_write_and_release_buff(pdbg_init, &temp_buff,
+				dbg_buff);
+	}
+
+	/* T5/T6 path */
 	if (is_t5(padap->params.chip))
 		n = sizeof(t5_tp_pio_array) +
 		    sizeof(t5_tp_tm_pio_array) +
@@ -2063,6 +2661,36 @@ int cudbg_collect_pcie_indirect(struct cudbg_init *pdbg_init,
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
 
+static void cudbg_collect_indir_reg(struct adapter *padap,
+				    struct cudbg_indir_reg_entity *e,
+				    const struct cudbg_indir_type_entry *arr,
+				    u16 rev, u32 indir_reg, u32 indir_data)
+{
+	struct cudbg_indir_reg_entity *entity;
+	struct cudbg_indir_reg_data *reg_data;
+	u32 i;
+
+	entity = cudbg_collect_indir_reg_init(e, rev, indir_reg, indir_data,
+					      arr->nentries);
+	reg_data = entity->data;
+	for (i = 0; i < entity->nentries; i++, reg_data++) {
+		reg_data->offset = arr->reg_arr[i].addr;
+		t4_read_indirect(padap, entity->indir_reg, entity->indir_data,
+				 &reg_data->data, 1, reg_data->offset);
+	}
+}
+
+static void cudbg_collect_indir_reg_next(struct adapter *padap,
+					 struct cudbg_indir_reg_entity *e,
+					 const struct cudbg_indir_type_entry *arr,
+					 u16 rev, u32 indir_reg, u32 indir_data)
+{
+	struct cudbg_indir_reg_entity *n;
+
+	n = (void *)((u8 *)e + (sizeof(*e) + sizeof(e->data[0]) * e->nentries));
+	cudbg_collect_indir_reg(padap, n, arr, rev, indir_reg, indir_data);
+}
+
 int cudbg_collect_pm_indirect(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err)
@@ -2073,6 +2701,46 @@ int cudbg_collect_pm_indirect(struct cudbg_init *pdbg_init,
 	int i, rc, n;
 	u32 size;
 
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* T7 path - new indirect reg framework */
+		const struct cudbg_indir_type_entry *pm_rx_arr, *pm_tx_arr;
+		u32 chip_ver;
+
+		chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
+		pm_rx_arr = cudbg_get_indir_reg_info(chip_ver,
+						     CUDBG_INDIR_TYPE_PM_RX_DBG_CTRL);
+		pm_tx_arr = cudbg_get_indir_reg_info(chip_ver,
+						     CUDBG_INDIR_TYPE_PM_TX_DBG_CTRL);
+
+		if (!pm_rx_arr || !pm_tx_arr)
+			return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+		size = sizeof(struct cudbg_indir_reg_entity) +
+			sizeof(struct cudbg_indir_reg_data) *
+			pm_rx_arr->nentries;
+		size += sizeof(struct cudbg_indir_reg_entity) +
+			sizeof(struct cudbg_indir_reg_data) *
+			pm_tx_arr->nentries;
+
+		rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+		if (rc)
+			return rc;
+
+		cudbg_collect_indir_reg(padap, (void *)temp_buff.data,
+					pm_rx_arr, CUDBG_PM_INDIR_REG_REV,
+					PM_RX_DBG_CTRL_A,
+					PM_RX_DBG_CTRL_A + 4);
+
+		cudbg_collect_indir_reg_next(padap, (void *)temp_buff.data,
+					     pm_tx_arr, CUDBG_PM_INDIR_REG_REV,
+					     PM_TX_DBG_CTRL_A,
+					     PM_TX_DBG_CTRL_A + 4);
+
+		return cudbg_write_and_release_buff(pdbg_init, &temp_buff,
+						    dbg_buff);
+	}
+
+	/* T5/T6 path */
 	n = sizeof(t5_pm_rx_array) / (IREG_NUM_ELEM * sizeof(u32));
 	size = sizeof(struct ireg_buf) * n * 2;
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
@@ -2155,20 +2823,22 @@ int cudbg_collect_tid(struct cudbg_init *pdbg_init,
 	 FW_PARAMS_PARAM_Y_V(0) | \
 	 FW_PARAMS_PARAM_Z_V(0))
 
-	para[0] = FW_PARAM_PFVF_A(ETHOFLD_START);
-	para[1] = FW_PARAM_PFVF_A(ETHOFLD_END);
-	rc = t4_query_params(padap, padap->mbox, padap->pf, 0, 2, para, val);
-	if (rc <  0) {
-		cudbg_err->sys_err = rc;
-		cudbg_put_buff(pdbg_init, &temp_buff);
-		return rc;
+	if (padap->flags & CXGB4_FW_OK) {
+		para[0] = FW_PARAM_PFVF_A(ETHOFLD_START);
+		para[1] = FW_PARAM_PFVF_A(ETHOFLD_END);
+		rc = t4_query_params(padap, padap->mbox, padap->pf, 0, 2, para, val);
+		if (rc <  0) {
+			cudbg_err->sys_err = rc;
+			cudbg_put_buff(pdbg_init, &temp_buff);
+			return rc;
+		}
+		tid->uotid_base = val[0];
+		tid->nuotids = val[1] - val[0] + 1;
 	}
-	tid->uotid_base = val[0];
-	tid->nuotids = val[1] - val[0] + 1;
 
 	if (is_t5(padap->params.chip)) {
 		tid->sb = t4_read_reg(padap, LE_DB_SERVER_INDEX_A) / 4;
-	} else if (is_t6(padap->params.chip)) {
+	} else if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6) {
 		tid1->tid_start =
 			t4_read_reg(padap, LE_DB_ACTIVE_TABLE_START_INDEX_A);
 		tid->sb = t4_read_reg(padap, LE_DB_SRVR_START_INDEX_A);
@@ -2193,6 +2863,7 @@ int cudbg_collect_tid(struct cudbg_init *pdbg_init,
 	tid->nstids = padap->tids.nstids;
 	tid->stid_base = padap->tids.stid_base;
 	tid->hash_base = padap->tids.hash_base;
+	tid1->nhash = padap->tids.nhash;
 
 	tid->natids = padap->tids.natids;
 	tid->nftids = padap->tids.nftids;
@@ -2257,7 +2928,7 @@ static int cudbg_sge_ctxt_check_valid(u32 *buf, int type)
 	return buf[index] & (1U << bit);
 }
 
-static int cudbg_get_ctxt_region_info(struct adapter *padap,
+static int cudbg_get_ctxt_region_info(struct adapter *padap, u8 sge_ctxt_size,
 				      struct cudbg_region_info *ctx_info,
 				      u8 *mem_type)
 {
@@ -2305,7 +2976,7 @@ static int cudbg_get_ctxt_region_info(struct adapter *padap,
 	/* Get number of data freelist queues */
 	flq = HDRSTARTFLQ_G(value);
 	ctx_info[CTXT_FLM].exist = true;
-	ctx_info[CTXT_FLM].end = (CUDBG_MAX_FL_QIDS >> flq) * SGE_CTXT_SIZE;
+	ctx_info[CTXT_FLM].end = (CUDBG_MAX_FL_QIDS >> flq) * sge_ctxt_size;
 
 	/* The number of CONM contexts are same as number of freelist
 	 * queues.
@@ -2316,30 +2987,32 @@ static int cudbg_get_ctxt_region_info(struct adapter *padap,
 	return 0;
 }
 
-int cudbg_dump_context_size(struct adapter *padap)
+int cudbg_dump_context_size(struct adapter *padap, u8 sge_ctxt_size)
 {
-	struct cudbg_region_info region_info[CTXT_CNM + 1] = { {0} };
+	struct cudbg_region_info region_info[CTXT_MAX] = { {0} };
 	u8 mem_type[CTXT_INGRESS + 1] = { 0 };
-	u32 i, size = 0;
+	u32 i, nr_entries = 0;
 	int rc;
 
 	/* Get max valid qid for each type of queue */
-	rc = cudbg_get_ctxt_region_info(padap, region_info, mem_type);
+	rc = cudbg_get_ctxt_region_info(padap, sge_ctxt_size, region_info,
+					mem_type);
 	if (rc)
 		return rc;
 
-	for (i = 0; i < CTXT_CNM; i++) {
+	for (i = 0; i < CTXT_MAX; i++) {
 		if (!region_info[i].exist) {
 			if (i == CTXT_EGRESS || i == CTXT_INGRESS)
-				size += CUDBG_LOWMEM_MAX_CTXT_QIDS *
-					SGE_CTXT_SIZE;
+				nr_entries += CUDBG_LOWMEM_MAX_CTXT_QIDS;
 			continue;
 		}
 
-		size += (region_info[i].end - region_info[i].start + 1) /
-			SGE_CTXT_SIZE;
+		nr_entries += (region_info[i].end -
+			       region_info[i].start + 1) /
+			       sge_ctxt_size;
 	}
-	return size * sizeof(struct cudbg_ch_cntxt);
+
+	return nr_entries * sizeof(struct sge_ctxt_rev1_data);
 }
 
 static void cudbg_read_sge_ctxt(struct cudbg_init *pdbg_init, u32 cid,
@@ -2361,32 +3034,48 @@ static void cudbg_read_sge_ctxt(struct cudbg_init *pdbg_init, u32 cid,
 		t4_sge_ctxt_rd_bd(padap, cid, ctype, data);
 }
 
-static void cudbg_get_sge_ctxt_fw(struct cudbg_init *pdbg_init, u32 max_qid,
-				  u8 ctxt_type,
-				  struct cudbg_ch_cntxt **out_buff)
+static u32 cudbg_get_sge_ctxt_fw(struct cudbg_init *pdbg_init, u8 sge_ctxt_size,
+				 u32 max_qid, u8 ctxt_type,
+				 struct sge_ctxt_rev1 *ctxt_buff,
+				 struct sge_ctxt_rev1_data **out_buff)
 {
-	struct cudbg_ch_cntxt *buff = *out_buff;
+	struct sge_ctxt_rev1_data *buff;
+	u8 *out = (u8 *)*out_buff;
+	u32 j, total_size = 0;
+	u32 entry_size;
 	int rc;
-	u32 j;
+
+	entry_size = sizeof(struct sge_ctxt_rev1_data);
 
 	for (j = 0; j < max_qid; j++) {
+		buff = (struct sge_ctxt_rev1_data *)out;
+
 		cudbg_read_sge_ctxt(pdbg_init, j, ctxt_type, buff->data);
 		rc = cudbg_sge_ctxt_check_valid(buff->data, ctxt_type);
 		if (!rc)
 			continue;
 
-		buff->cntxt_type = ctxt_type;
-		buff->cntxt_id = j;
-		buff++;
+		buff->ctxt_type = ctxt_type;
+		buff->ctxt_id = j;
+		buff->size = sge_ctxt_size;
+		total_size += entry_size;
+		ctxt_buff->nentries++;
+		out += entry_size;
 		if (ctxt_type == CTXT_FLM) {
+			buff = (struct sge_ctxt_rev1_data *)out;
+
 			cudbg_read_sge_ctxt(pdbg_init, j, CTXT_CNM, buff->data);
-			buff->cntxt_type = CTXT_CNM;
-			buff->cntxt_id = j;
-			buff++;
+			buff->ctxt_type = CTXT_CNM;
+			buff->ctxt_id = j;
+			buff->size = sge_ctxt_size;
+			total_size += entry_size;
+			ctxt_buff->nentries++;
+			out += entry_size;
 		}
 	}
 
-	*out_buff = buff;
+	*out_buff = (struct sge_ctxt_rev1_data *)out;
+	return total_size;
 }
 
 int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
@@ -2395,27 +3084,39 @@ int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
 {
 	struct cudbg_region_info region_info[CTXT_CNM + 1] = { {0} };
 	struct adapter *padap = pdbg_init->adap;
+	struct sge_ctxt_rev1 *ctxt_buff;
+	struct sge_ctxt_rev1_data *buff;
 	u32 j, size, max_ctx_size, max_ctx_qid;
 	u8 mem_type[CTXT_INGRESS + 1] = { 0 };
 	struct cudbg_buffer temp_buff = { 0 };
-	struct cudbg_ch_cntxt *buff;
+	u8 i, k, sge_ctxt_size;
 	u8 *ctx_buf;
-	u8 i, k;
 	int rc;
 
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7)
+		sge_ctxt_size = SGE_CTXT_SIZE_T7;
+	else
+		sge_ctxt_size = SGE_CTXT_SIZE;
+
 	/* Get max valid qid for each type of queue */
-	rc = cudbg_get_ctxt_region_info(padap, region_info, mem_type);
+	rc = cudbg_get_ctxt_region_info(padap, sge_ctxt_size, region_info, mem_type);
 	if (rc)
 		return rc;
 
-	rc = cudbg_dump_context_size(padap);
+	rc = cudbg_dump_context_size(padap, sge_ctxt_size);
 	if (rc <= 0)
 		return CUDBG_STATUS_ENTITY_NOT_FOUND;
 
 	size = rc;
-	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+	rc = cudbg_get_buff(pdbg_init, dbg_buff, size + sizeof(*ctxt_buff), &temp_buff);
 	if (rc)
 		return rc;
+	ctxt_buff = (void *)temp_buff.data;
+	ctxt_buff->ver_hdr.signature = CUDBG_ENTITY_SIGNATURE;
+	ctxt_buff->ver_hdr.revision = CUDBG_SGE_CTXT_REV;
+	ctxt_buff->ver_hdr.size = sizeof(*ctxt_buff) -
+		sizeof(struct cudbg_ver_hdr);
+	ctxt_buff->nentries = 0;
 
 	/* Get buffer with enough space to read the biggest context
 	 * region in memory.
@@ -2425,13 +3126,17 @@ int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
 			   region_info[CTXT_INGRESS].end -
 			   region_info[CTXT_INGRESS].start + 1);
 
-	ctx_buf = kvzalloc(max_ctx_size, GFP_KERNEL);
-	if (!ctx_buf) {
-		cudbg_put_buff(pdbg_init, &temp_buff);
-		return -ENOMEM;
+	/* T7 reads the contexts one by one and needs no memory image */
+	ctx_buf = NULL;
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) < CHELSIO_T7) {
+		ctx_buf = kvzalloc(max_ctx_size, GFP_KERNEL);
+		if (!ctx_buf) {
+			cudbg_put_buff(pdbg_init, &temp_buff);
+			return -ENOMEM;
+		}
 	}
 
-	buff = (struct cudbg_ch_cntxt *)temp_buff.data;
+	buff = (struct sge_ctxt_rev1_data *)ctxt_buff->data;
 
 	/* Collect EGRESS and INGRESS context data.
 	 * In case of failures, fallback to collecting via FW or
@@ -2440,13 +3145,23 @@ int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
 	for (i = CTXT_EGRESS; i <= CTXT_INGRESS; i++) {
 		if (!region_info[i].exist) {
 			max_ctx_qid = CUDBG_LOWMEM_MAX_CTXT_QIDS;
-			cudbg_get_sge_ctxt_fw(pdbg_init, max_ctx_qid, i,
-					      &buff);
+			cudbg_get_sge_ctxt_fw(pdbg_init, sge_ctxt_size, max_ctx_qid, i,
+					      ctxt_buff, &buff);
 			continue;
 		}
 
 		max_ctx_size = region_info[i].end - region_info[i].start + 1;
-		max_ctx_qid = max_ctx_size / SGE_CTXT_SIZE;
+		max_ctx_qid = max_ctx_size / sge_ctxt_size;
+
+		/* T7 contexts are 28 bytes, which is not a whole number of
+		 * the 64-bit words the memory image is converted in below.
+		 * Read them one by one through firmware or backdoor access.
+		 */
+		if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+			cudbg_get_sge_ctxt_fw(pdbg_init, sge_ctxt_size,
+					      max_ctx_qid, i, ctxt_buff, &buff);
+			continue;
+		}
 
 		/* If firmware is not attached/alive, use backdoor register
 		 * access to collect dump.
@@ -2461,30 +3176,34 @@ int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
 
 		if (rc || !is_fw_attached(pdbg_init)) {
 			max_ctx_qid = CUDBG_LOWMEM_MAX_CTXT_QIDS;
-			cudbg_get_sge_ctxt_fw(pdbg_init, max_ctx_qid, i,
-					      &buff);
+			cudbg_get_sge_ctxt_fw(pdbg_init, sge_ctxt_size, max_ctx_qid, i,
+					      ctxt_buff, &buff);
 			continue;
 		}
 
 		for (j = 0; j < max_ctx_qid; j++) {
-			__be64 *dst_off;
 			u64 *src_off;
+			u8 *dst_off;
 
-			src_off = (u64 *)(ctx_buf + j * SGE_CTXT_SIZE);
-			dst_off = (__be64 *)buff->data;
+			src_off = (u64 *)(ctx_buf + j * sge_ctxt_size);
+			dst_off = (u8 *)buff->data;
 
 			/* The data is stored in 64-bit cpu order.  Convert it
-			 * to big endian before parsing.
+			 * to big endian before parsing.  buff->data is only
+			 * 4-byte aligned in the dump.
 			 */
-			for (k = 0; k < SGE_CTXT_SIZE / sizeof(u64); k++)
-				dst_off[k] = cpu_to_be64(src_off[k]);
+			for (k = 0; k < sge_ctxt_size / sizeof(u64); k++)
+				put_unaligned_be64(src_off[k],
+						   dst_off + k * sizeof(u64));
 
 			rc = cudbg_sge_ctxt_check_valid(buff->data, i);
 			if (!rc)
 				continue;
 
-			buff->cntxt_type = i;
-			buff->cntxt_id = j;
+			buff->ctxt_type = i;
+			buff->ctxt_id = j;
+			buff->size = sge_ctxt_size;
+			ctxt_buff->nentries++;
 			buff++;
 		}
 	}
@@ -2494,11 +3213,11 @@ int cudbg_collect_dump_context(struct cudbg_init *pdbg_init,
 	/* Collect FREELIST and CONGESTION MANAGER contexts */
 	max_ctx_size = region_info[CTXT_FLM].end -
 		       region_info[CTXT_FLM].start + 1;
-	max_ctx_qid = max_ctx_size / SGE_CTXT_SIZE;
+	max_ctx_qid = max_ctx_size / sge_ctxt_size;
 	/* Since FLM and CONM are 1-to-1 mapped, the below function
 	 * will fetch both FLM and CONM contexts.
 	 */
-	cudbg_get_sge_ctxt_fw(pdbg_init, max_ctx_qid, CTXT_FLM, &buff);
+	cudbg_get_sge_ctxt_fw(pdbg_init, sge_ctxt_size, max_ctx_qid, CTXT_FLM, ctxt_buff, &buff);
 
 	return cudbg_write_and_release_buff(pdbg_init, &temp_buff, dbg_buff);
 }
@@ -2546,7 +3265,72 @@ static int cudbg_collect_tcam_index(struct cudbg_init *pdbg_init,
 	u32 ctl, data2;
 	int rc = 0;
 
-	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6) {
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* CtlReqID   - 1: use Host Driver Requester ID
+		 * CtlCmdType - 0: Read, 1: Write
+		 * CtlXYBitSel- 0: Y bit, 1: X bit
+		 ####### for T6 ######
+		 * CtlTcamSel     -   26:25    Control bit. 0: TCAM0, 1: TCAM1.
+		 * CtlTcamIndex   -   24:17    Control bits. Index of TCAM location to be accessed.
+
+		 ####### for T7B ######
+		 * CtlTcamSel     -   27:26    Control bit. 0: TCAM0, 1: TCAM1, 2: TCAM2.
+		 * CtlTcamIndex   -   25:17    Control bits. Index of TCAM location to be accessed.
+		 */
+
+		/* Read tcamy */
+		ctl = (CTLREQID_V(1) | CTLCMDTYPE_V(0) | CTLXYBITSEL_V(0));
+		if (idx < 512)
+			ctl |= T7_1_CTLTCAMINDEX_V(idx) | T7_CTLTCAMSEL_V(0);
+		else if (idx < 1024)
+			ctl |= T7_1_CTLTCAMINDEX_V(idx - 512) |
+				T7_CTLTCAMSEL_V(1);
+		else /* idx 1024 to 1535 */
+			ctl |= T7_1_CTLTCAMINDEX_V(idx - 1024) |
+				T7_CTLTCAMSEL_V(2);
+
+		t4_write_reg(padap, MPS_CLS_TCAM_DATA2_CTL_A, ctl);
+		val = t4_read_reg(padap, MPS_CLS_TCAM0_RDATA1_REQ_ID1_A);
+		tcamy = DMACH_G(val) << 32;
+		tcamy |= t4_read_reg(padap, MPS_CLS_TCAM0_RDATA0_REQ_ID1_A);
+		data2 = t4_read_reg(padap, MPS_CLS_TCAM0_RDATA2_REQ_ID1_A);
+		tcam->lookup_type = DATALKPTYPE_G(data2);
+
+		/* 0 - Outer header, 1 - Inner header
+		 * [71:48] bit locations are overloaded for
+		 * outer vs. inner lookup types.
+		 */
+		if (tcam->lookup_type &&
+		    tcam->lookup_type != DATALKPTYPE_M) {
+			/* Inner header VNI */
+			tcam->vniy =
+				(((data2 & DATAVIDH2_F) | (DATAVIDH1_G(data2)))
+				 << 16) |
+				VIDL_G(val);
+			tcam->dip_hit = data2 & DATADIPHIT_F;
+		} else {
+			tcam->vlan_vld = data2 & DATAVIDH2_F;
+			tcam->ivlan = VIDL_G(val);
+		}
+
+		tcam->port_num = DATAPORTNUM_G(data2);
+
+		/* Read tcamx. Change the control param */
+		ctl |= CTLXYBITSEL_V(1);
+		t4_write_reg(padap, MPS_CLS_TCAM_DATA2_CTL_A, ctl);
+		val = t4_read_reg(padap, MPS_CLS_TCAM0_RDATA1_REQ_ID1_A);
+		tcamx = DMACH_G(val) << 32;
+		tcamx |= t4_read_reg(padap, MPS_CLS_TCAM0_RDATA0_REQ_ID1_A);
+		data2 = t4_read_reg(padap, MPS_CLS_TCAM0_RDATA2_REQ_ID1_A);
+		if (tcam->lookup_type &&
+		    tcam->lookup_type != DATALKPTYPE_M) {
+			/* Inner header VNI mask */
+			tcam->vnix =
+				(((data2 & DATAVIDH2_F) | (DATAVIDH1_G(data2)))
+				 << 16) |
+				VIDL_G(val);
+		}
+	} else if (CHELSIO_CHIP_VERSION(padap->params.chip) > CHELSIO_T5) {
 		/* CtlReqID   - 1: use Host Driver Requester ID
 		 * CtlCmdType - 0: Read, 1: Write
 		 * CtlTcamSel - 0: TCAM0, 1: TCAM1
@@ -2604,13 +3388,24 @@ static int cudbg_collect_tcam_index(struct cudbg_init *pdbg_init,
 	if (tcamx & tcamy)
 		return rc;
 
-	tcam->cls_lo = t4_read_reg(padap, MPS_CLS_SRAM_L(idx));
-	tcam->cls_hi = t4_read_reg(padap, MPS_CLS_SRAM_H(idx));
+	/* t7b changes MPS_T5_CLS_SRAM_H_A to indirect register */
+	if (is_t7(padap->params.chip)) {
+		u32 tmp_ctl = 0;
 
-	if (is_t5(padap->params.chip))
-		tcam->repli = (tcam->cls_lo & REPLICATE_F);
-	else if (is_t6(padap->params.chip))
+		tmp_ctl |= SRAMWRN_V(0) |
+			SRAMINDEX_V(idx & SRAMINDEX_M);
+		t4_write_reg(padap, MPS_T5_CLS_SRAM_H_A, tmp_ctl);
+		tcam->cls_lo = t4_read_reg(padap, MPS_T5_CLS_SRAM_L_A);
+		tcam->cls_hi = t4_read_reg(padap, MPS_T5_CLS_SRAM_H_A);
+	} else {
+		tcam->cls_lo = t4_read_reg(padap, MPS_CLS_SRAM_L(idx));
+		tcam->cls_hi = t4_read_reg(padap, MPS_CLS_SRAM_H(idx));
+	}
+
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) > CHELSIO_T5)
 		tcam->repli = (tcam->cls_lo & T6_REPLICATE_F);
+	else
+		tcam->repli = (tcam->cls_lo & REPLICATE_F);
 
 	if (tcam->repli) {
 		struct fw_ldst_cmd ldst_cmd;
@@ -2848,8 +3643,8 @@ void cudbg_fill_le_tcam_info(struct adapter *padap,
 	value = t4_read_reg(padap, LE_DB_ROUTING_TABLE_INDEX_A);
 	tcam_region->routing_start = value;
 
-	/* Get clip table index. For T6 there is separate CLIP TCAM */
-	if (is_t6(padap->params.chip))
+	/* Get clip table index. T6 and later have a separate CLIP TCAM */
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6)
 		value = t4_read_reg(padap, LE_DB_CLCAM_TID_BASE_A);
 	else
 		value = t4_read_reg(padap, LE_DB_CLIP_TABLE_INDEX_A);
@@ -2877,7 +3672,7 @@ void cudbg_fill_le_tcam_info(struct adapter *padap,
 					       tcam_region->tid_hash_base;
 		}
 	} else { /* hash not enabled */
-		if (is_t6(padap->params.chip))
+		if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6)
 			tcam_region->max_tid = (value & ASLIPCOMPEN_F) ?
 					       CUDBG_MAX_TID_COMP_EN :
 					       CUDBG_MAX_TID_COMP_DIS;
@@ -2885,7 +3680,7 @@ void cudbg_fill_le_tcam_info(struct adapter *padap,
 			tcam_region->max_tid = CUDBG_MAX_TCAM_TID;
 	}
 
-	if (is_t6(padap->params.chip))
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T6)
 		tcam_region->max_tid += CUDBG_T6_CLIP;
 }
 
@@ -2968,20 +3763,62 @@ int cudbg_collect_ma_indirect(struct cudbg_init *pdbg_init,
 {
 	struct adapter *padap = pdbg_init->adap;
 	struct cudbg_buffer temp_buff = { 0 };
-	struct ireg_buf *ma_indr;
-	int i, rc, n;
-	u32 size, j;
+	int i, j, rc, n;
+	u32 size;
 
 	if (CHELSIO_CHIP_VERSION(padap->params.chip) < CHELSIO_T6)
 		return CUDBG_STATUS_ENTITY_NOT_FOUND;
 
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* T7 path - new indirect reg framework */
+		const struct cudbg_indir_type_entry *ma_arr, *ma_perf_arr;
+		u32 chip_ver;
+
+		chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
+		ma_arr = cudbg_get_indir_reg_info(chip_ver,
+						  CUDBG_INDIR_TYPE_MA_LOCAL_DEBUG_CFG);
+		ma_perf_arr = cudbg_get_indir_reg_info(chip_ver,
+						       CUDBG_INDIR_TYPE_MA_LOCAL_DEBUG_PERF_CFG);
+
+		if (!ma_arr)
+			return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+		size = sizeof(struct cudbg_indir_reg_entity) +
+			sizeof(struct cudbg_indir_reg_data) * ma_arr->nentries;
+
+		if (ma_perf_arr)
+			size += sizeof(struct cudbg_indir_reg_entity) +
+				sizeof(struct cudbg_indir_reg_data) *
+				ma_perf_arr->nentries;
+
+		rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+		if (rc)
+			return rc;
+
+		cudbg_collect_indir_reg(padap, (void *)temp_buff.data,
+					ma_arr, CUDBG_MA_INDIR_REG_REV,
+					MA_LOCAL_DEBUG_CFG_A,
+					MA_LOCAL_DEBUG_CFG_A + 4);
+
+		if (ma_perf_arr)
+			cudbg_collect_indir_reg_next(padap, (void *)temp_buff.data, ma_perf_arr,
+						     CUDBG_MA_INDIR_REG_REV,
+						     MA_LOCAL_DEBUG_PERF_CFG_A,
+						     MA_LOCAL_DEBUG_PERF_CFG_A + 4);
+
+		return cudbg_write_and_release_buff(pdbg_init, &temp_buff,
+						    dbg_buff);
+	}
+
+	/* T6 path */
 	n = sizeof(t6_ma_ireg_array) / (IREG_NUM_ELEM * sizeof(u32));
 	size = sizeof(struct ireg_buf) * n * 2;
+
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
 	if (rc)
 		return rc;
 
-	ma_indr = (struct ireg_buf *)temp_buff.data;
+	struct ireg_buf *ma_indr = (struct ireg_buf *)temp_buff.data;
 	for (i = 0; i < n; i++) {
 		struct ireg_field *ma_fli = &ma_indr->tp_pio;
 		u32 *buff = ma_indr->outbuf;
@@ -3096,9 +3933,75 @@ int cudbg_collect_up_cim_indirect(struct cudbg_init *pdbg_init,
 	else if (is_t6(padap->params.chip))
 		n = sizeof(t6_up_cim_reg_array) /
 		    ((IREG_NUM_ELEM + 1) * sizeof(u32));
-	else
+	else if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* T7 path - new indirect reg framework */
+		const struct cudbg_indir_type_entry *cim_arr, *up_arr;
+		struct cudbg_indir_reg_entity *cim_entity, *up_entity;
+		struct cudbg_indir_reg_data *reg_data;
+		u8 coreid = 0, groupid = 0;
+		u32 chip_ver;
+
+		chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
+		cim_arr = cudbg_get_indir_reg_info(chip_ver, CUDBG_INDIR_TYPE_CIM_CTL);
+		up_arr = cudbg_get_indir_reg_info(chip_ver, CUDBG_INDIR_TYPE_UP);
+
+		if (!cim_arr || !up_arr)
+			return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+		coreid = pdbg_init->coreid;
+
+		size = sizeof(*cim_entity) + sizeof(*up_entity) +
+		       sizeof(*reg_data) * (cim_arr->nentries + up_arr->nentries);
+
+		rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+		if (rc)
+			return rc;
+
+		cim_entity = cudbg_collect_indir_reg_init((void *)temp_buff.data,
+							  CUDBG_UP_CIM_INDIR_REG_REV,
+							  CIM_HOST_ACC_CTRL_A,
+							  CIM_HOST_ACC_DATA_A,
+							  cim_arr->nentries);
+
+		up_entity = cudbg_collect_indir_reg_init_next(cim_entity,
+							      CUDBG_UP_CIM_INDIR_REG_REV,
+							      CIM_HOST_ACC_CTRL_A,
+							      CIM_HOST_ACC_DATA_A,
+							      up_arr->nentries);
+
+		reg_data = cim_entity->data;
+		for (i = 0; i < cim_entity->nentries; i++, reg_data++) {
+			reg_data->offset = cim_arr->reg_arr[i].addr;
+			rc = t4_cim_read_core(padap, groupid, coreid,
+					      reg_data->offset, 1,
+					      &reg_data->data);
+			if (rc) {
+				cudbg_put_buff(pdbg_init, &temp_buff);
+				return rc;
+			}
+		}
+
+		groupid = 1; /* T7 UP uses groupid 1 */
+
+		reg_data = up_entity->data;
+		for (i = 0; i < up_entity->nentries; i++, reg_data++) {
+			reg_data->offset = up_arr->reg_arr[i].addr;
+			rc = t4_cim_read_core(padap, groupid, coreid,
+					      reg_data->offset, 1,
+					      &reg_data->data);
+			if (rc) {
+				cudbg_put_buff(pdbg_init, &temp_buff);
+				return rc;
+			}
+		}
+
+		return cudbg_write_and_release_buff(pdbg_init, &temp_buff,
+						    dbg_buff);
+	} else {
 		return CUDBG_STATUS_NOT_IMPLEMENTED;
+	}
 
+	/* T5/T6 path */
 	size = sizeof(struct ireg_buf) * n;
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
 	if (rc)
@@ -3277,20 +4180,47 @@ int cudbg_collect_hma_indirect(struct cudbg_init *pdbg_init,
 {
 	struct adapter *padap = pdbg_init->adap;
 	struct cudbg_buffer temp_buff = { 0 };
-	struct ireg_buf *hma_indr;
 	int i, rc, n;
 	u32 size;
 
 	if (CHELSIO_CHIP_VERSION(padap->params.chip) < CHELSIO_T6)
 		return CUDBG_STATUS_ENTITY_NOT_FOUND;
 
+	if (CHELSIO_CHIP_VERSION(padap->params.chip) >= CHELSIO_T7) {
+		/* T7 path - new indirect reg framework */
+		const struct cudbg_indir_type_entry *hma_arr;
+		u32 chip_ver;
+
+		chip_ver = CHELSIO_CHIP_VERSION(padap->params.chip);
+		hma_arr = cudbg_get_indir_reg_info(chip_ver,
+						   CUDBG_INDIR_TYPE_HMAT6_LOCAL_DEBUG_CFG);
+		if (!hma_arr)
+			return CUDBG_STATUS_ENTITY_NOT_FOUND;
+
+		size = sizeof(struct cudbg_indir_reg_entity) +
+		       sizeof(struct cudbg_indir_reg_data) * hma_arr->nentries;
+
+		rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
+		if (rc)
+			return rc;
+
+		cudbg_collect_indir_reg(padap, (void *)temp_buff.data,
+					hma_arr, CUDBG_HMA_INDIR_REG_REV,
+					HMA_LOCAL_DEBUG_CFG_A,
+					HMA_LOCAL_DEBUG_CFG_A + 4);
+
+		return cudbg_write_and_release_buff(pdbg_init, &temp_buff,
+						    dbg_buff);
+	}
+
+	/* T6 path */
 	n = sizeof(t6_hma_ireg_array) / (IREG_NUM_ELEM * sizeof(u32));
 	size = sizeof(struct ireg_buf) * n;
 	rc = cudbg_get_buff(pdbg_init, dbg_buff, size, &temp_buff);
 	if (rc)
 		return rc;
 
-	hma_indr = (struct ireg_buf *)temp_buff.data;
+	struct ireg_buf *hma_indr = (struct ireg_buf *)temp_buff.data;
 	for (i = 0; i < n; i++) {
 		struct ireg_field *hma_fli = &hma_indr->tp_pio;
 		u32 *buff = hma_indr->outbuf;
@@ -3583,7 +4513,8 @@ int cudbg_collect_flash(struct cudbg_init *pdbg_init,
 	u32 addr, i;
 	int rc;
 
-	addr = FLASH_EXP_ROM_START;
+	/* Dump the whole flash, from its first byte */
+	addr = 0;
 
 	for (i = 0; i < count; i += SF_PAGE_SIZE) {
 		n = min_t(u32, count - i, SF_PAGE_SIZE);
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.h b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.h
index d6d6cd298930..d92a445bf3b5 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib.h
@@ -30,10 +30,10 @@ int cudbg_collect_cim_ibq_tp1(struct cudbg_init *pdbg_init,
 int cudbg_collect_cim_ibq_ulp(struct cudbg_init *pdbg_init,
 			      struct cudbg_buffer *dbg_buff,
 			      struct cudbg_error *cudbg_err);
-int cudbg_collect_cim_ibq_sge0(struct cudbg_init *pdbg_init,
-			       struct cudbg_buffer *dbg_buff,
-			       struct cudbg_error *cudbg_err);
-int cudbg_collect_cim_ibq_sge1(struct cudbg_init *pdbg_init,
+int cudbg_collect_cim_ibq_sge(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_pcie(struct cudbg_init *pdbg_init,
 			       struct cudbg_buffer *dbg_buff,
 			       struct cudbg_error *cudbg_err);
 int cudbg_collect_cim_ibq_ncsi(struct cudbg_init *pdbg_init,
@@ -165,13 +165,61 @@ int cudbg_collect_qdesc(struct cudbg_init *pdbg_init,
 int cudbg_collect_flash(struct cudbg_init *pdbg_init,
 			struct cudbg_buffer *dbg_buff,
 			struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_tp2(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_tp3(struct cudbg_init *pdbg_init,
+			      struct cudbg_buffer *dbg_buff,
+			      struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc1(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc2(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc3(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc4(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc5(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc6(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_ibq_ipc7(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc1(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc2(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc3(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc4(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc5(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc6(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
+int cudbg_collect_cim_obq_ipc7(struct cudbg_init *pdbg_init,
+			       struct cudbg_buffer *dbg_buff,
+			       struct cudbg_error *cudbg_err);
 
 u32 cudbg_get_entity_length(struct adapter *adap, u32 entity);
 struct cudbg_entity_hdr *cudbg_get_entity_hdr(void *outbuf, int i);
 void cudbg_align_debug_buffer(struct cudbg_buffer *dbg_buff,
 			      struct cudbg_entity_hdr *entity_hdr);
-u32 cudbg_cim_obq_size(struct adapter *padap, int qid);
-int cudbg_dump_context_size(struct adapter *padap);
+u32 cudbg_cim_obq_size(struct adapter *padap, int qid, u8 coreid);
+int cudbg_dump_context_size(struct adapter *padap, u8 sge_ctxt_size);
 
 int cudbg_fill_meminfo(struct adapter *padap,
 		       struct cudbg_meminfo *meminfo_buff);
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib_common.h b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib_common.h
index 9fac777b0b24..65543ee9f5f2 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib_common.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cudbg_lib_common.h
@@ -44,6 +44,7 @@ struct cudbg_entity_hdr {
 	u8 reserved1[2];
 	u32 next_ext_offset; /* pointer to next extended entity meta data */
 	u32 reserved[5];
+	u8 per_core_flag;    /* entity is repeated in the next record */
 };
 
 struct cudbg_ver_hdr {
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c
index dd66b244466d..1ab63de30aa2 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c
@@ -27,8 +27,8 @@ static const struct cxgb4_collect_entity cxgb4_collect_hw_dump[] = {
 	{ CUDBG_CIM_IBQ_TP0, cudbg_collect_cim_ibq_tp0 },
 	{ CUDBG_CIM_IBQ_TP1, cudbg_collect_cim_ibq_tp1 },
 	{ CUDBG_CIM_IBQ_ULP, cudbg_collect_cim_ibq_ulp },
-	{ CUDBG_CIM_IBQ_SGE0, cudbg_collect_cim_ibq_sge0 },
-	{ CUDBG_CIM_IBQ_SGE1, cudbg_collect_cim_ibq_sge1 },
+	{ CUDBG_CIM_IBQ_SGE, cudbg_collect_cim_ibq_sge },
+	{ CUDBG_CIM_IBQ_PCIE, cudbg_collect_cim_ibq_pcie },
 	{ CUDBG_CIM_IBQ_NCSI, cudbg_collect_cim_ibq_ncsi },
 	{ CUDBG_CIM_OBQ_ULP0, cudbg_collect_cim_obq_ulp0 },
 	{ CUDBG_CIM_OBQ_ULP1, cudbg_collect_cim_obq_ulp1 },
@@ -64,16 +64,77 @@ static const struct cxgb4_collect_entity cxgb4_collect_hw_dump[] = {
 	{ CUDBG_UP_CIM_INDIRECT, cudbg_collect_up_cim_indirect },
 	{ CUDBG_PBT_TABLE, cudbg_collect_pbt_tables },
 	{ CUDBG_HMA_INDIRECT, cudbg_collect_hma_indirect },
+	{ CUDBG_CIM_IBQ_TP2, cudbg_collect_cim_ibq_tp2 },
+	{ CUDBG_CIM_IBQ_TP3, cudbg_collect_cim_ibq_tp3 },
+	{ CUDBG_CIM_IBQ_IPC1, cudbg_collect_cim_ibq_ipc1 },
+	{ CUDBG_CIM_IBQ_IPC2, cudbg_collect_cim_ibq_ipc2 },
+	{ CUDBG_CIM_IBQ_IPC3, cudbg_collect_cim_ibq_ipc3 },
+	{ CUDBG_CIM_IBQ_IPC4, cudbg_collect_cim_ibq_ipc4 },
+	{ CUDBG_CIM_IBQ_IPC5, cudbg_collect_cim_ibq_ipc5 },
+	{ CUDBG_CIM_IBQ_IPC6, cudbg_collect_cim_ibq_ipc6 },
+	{ CUDBG_CIM_IBQ_IPC7, cudbg_collect_cim_ibq_ipc7 },
+	{ CUDBG_CIM_OBQ_IPC1, cudbg_collect_cim_obq_ipc1 },
+	{ CUDBG_CIM_OBQ_IPC2, cudbg_collect_cim_obq_ipc2 },
+	{ CUDBG_CIM_OBQ_IPC3, cudbg_collect_cim_obq_ipc3 },
+	{ CUDBG_CIM_OBQ_IPC4, cudbg_collect_cim_obq_ipc4 },
+	{ CUDBG_CIM_OBQ_IPC5, cudbg_collect_cim_obq_ipc5 },
+	{ CUDBG_CIM_OBQ_IPC6, cudbg_collect_cim_obq_ipc6 },
+	{ CUDBG_CIM_OBQ_IPC7, cudbg_collect_cim_obq_ipc7 },
 };
 
 static const struct cxgb4_collect_entity cxgb4_collect_flash_dump[] = {
 	{ CUDBG_FLASH, cudbg_collect_flash },
 };
 
+/* uP core state collected again, in its own record, for every additional
+ * uP core.  The viewer follows per_core_flag to the next record.
+ */
+static const struct cxgb4_collect_entity cxgb4_collect_core_dump[] = {
+	{ CUDBG_DEV_LOG, cudbg_collect_fw_devlog },
+	{ CUDBG_CIM_LA, cudbg_collect_cim_la },
+	{ CUDBG_CIM_QCFG, cudbg_collect_cim_qcfg },
+	{ CUDBG_CIM_IBQ_TP0, cudbg_collect_cim_ibq_tp0 },
+	{ CUDBG_CIM_IBQ_TP1, cudbg_collect_cim_ibq_tp1 },
+	{ CUDBG_CIM_IBQ_TP2, cudbg_collect_cim_ibq_tp2 },
+	{ CUDBG_CIM_IBQ_TP3, cudbg_collect_cim_ibq_tp3 },
+	{ CUDBG_CIM_IBQ_ULP, cudbg_collect_cim_ibq_ulp },
+	{ CUDBG_CIM_IBQ_SGE, cudbg_collect_cim_ibq_sge },
+	{ CUDBG_CIM_IBQ_IPC1, cudbg_collect_cim_ibq_ipc1 },
+	{ CUDBG_CIM_OBQ_ULP0, cudbg_collect_cim_obq_ulp0 },
+	{ CUDBG_CIM_OBQ_ULP1, cudbg_collect_cim_obq_ulp1 },
+	{ CUDBG_CIM_OBQ_ULP2, cudbg_collect_cim_obq_ulp2 },
+	{ CUDBG_CIM_OBQ_ULP3, cudbg_collect_cim_obq_ulp3 },
+	{ CUDBG_CIM_OBQ_SGE, cudbg_collect_cim_obq_sge },
+	{ CUDBG_CIM_OBQ_RXQ0, cudbg_collect_obq_sge_rx_q0 },
+	{ CUDBG_CIM_OBQ_IPC1, cudbg_collect_cim_obq_ipc1 },
+};
+
+static bool cxgb4_cudbg_is_core_entity(u32 entity)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(cxgb4_collect_core_dump); i++)
+		if (cxgb4_collect_core_dump[i].entity == entity)
+			return true;
+
+	return false;
+}
+
+static u32 cxgb4_cudbg_record_hdr_size(void)
+{
+	return sizeof(struct cudbg_hdr) +
+	       sizeof(struct cudbg_entity_hdr) * CUDBG_MAX_ENTITY;
+}
+
+static u32 cxgb4_cudbg_num_cores(struct adapter *adap)
+{
+	return clamp_t(u32, adap->params.num_up_cores, 1, MAX_UP_CORES);
+}
+
 u32 cxgb4_get_dump_length(struct adapter *adap, u32 flag)
 {
 	u32 i, entity;
-	u32 len = 0;
+	u64 len = 0;
 	u32 wsize;
 
 	if (flag & CXGB4_ETH_DUMP_HW) {
@@ -93,6 +154,19 @@ u32 cxgb4_get_dump_length(struct adapter *adap, u32 flag)
 	if (flag & CXGB4_ETH_DUMP_FLASH)
 		len += adap->params.sf_size;
 
+	if ((flag & CXGB4_ETH_DUMP_HW) && cxgb4_cudbg_num_cores(adap) > 1) {
+		u32 core_len = cxgb4_cudbg_record_hdr_size();
+
+		for (i = 0; i < ARRAY_SIZE(cxgb4_collect_core_dump); i++) {
+			entity = cxgb4_collect_core_dump[i].entity;
+			core_len += cudbg_get_entity_length(adap, entity);
+		}
+		len += (u64)core_len * (cxgb4_cudbg_num_cores(adap) - 1);
+	}
+
+	/* The dump length is a u32: do not let large T7 memories wrap it */
+	len = min_t(u64, len, U32_MAX);
+
 	/* If compression is enabled, a smaller destination buffer is enough */
 	wsize = cudbg_get_workspace_size();
 	if (wsize && len > CUDBG_DUMP_BUFF_SIZE)
@@ -133,6 +207,7 @@ static void cxgb4_cudbg_collect_entity(struct cudbg_init *pdbg_init,
 		entity_hdr->hdr_flags = ret;
 		entity_hdr->sys_err = cudbg_err.sys_err;
 		entity_hdr->sys_warn = cudbg_err.sys_warn;
+		entity_hdr->per_core_flag = cxgb4_cudbg_is_core_entity(e->entity);
 		total_size += entity_hdr->size;
 	}
 
@@ -160,6 +235,47 @@ static void cudbg_free_compress_buff(struct cudbg_init *pdbg_init)
 	vfree(pdbg_init->compress_buff);
 }
 
+/* Append one record per additional uP core after record 0.  Each record
+ * has its own cudbg_hdr and entity table and holds only the per-core
+ * entities.  Returns the total length of the appended records.
+ */
+static u32 cxgb4_cudbg_collect_cores(struct cudbg_init *pdbg_init,
+				     struct cudbg_hdr *hdr0, u32 offset,
+				     u32 size)
+{
+	u32 hdr_size = cxgb4_cudbg_record_hdr_size();
+	struct adapter *adap = pdbg_init->adap;
+	u32 start = offset;
+	u8 coreid;
+
+	for (coreid = 1; coreid < cxgb4_cudbg_num_cores(adap); coreid++) {
+		struct cudbg_buffer dbg_buff = { 0 };
+		void *rec = (u8 *)hdr0 + offset;
+		struct cudbg_hdr *hdr = rec;
+		u32 rec_size = hdr_size;
+
+		if (size - offset < hdr_size)
+			break;
+
+		memset(rec, 0, hdr_size);
+		memcpy(hdr, hdr0, sizeof(*hdr));
+		dbg_buff.data = rec;
+		dbg_buff.size = size - offset;
+		dbg_buff.offset = hdr_size;
+
+		pdbg_init->coreid = coreid;
+		cxgb4_cudbg_collect_entity(pdbg_init, &dbg_buff,
+					   cxgb4_collect_core_dump,
+					   ARRAY_SIZE(cxgb4_collect_core_dump),
+					   rec, &rec_size);
+		hdr->data_len = rec_size;
+		offset += rec_size;
+	}
+	pdbg_init->coreid = 0;
+
+	return offset - start;
+}
+
 int cxgb4_cudbg_collect(struct adapter *adap, void *buf, u32 *buf_size,
 			u32 flag)
 {
@@ -237,8 +353,13 @@ int cxgb4_cudbg_collect(struct adapter *adap, void *buf, u32 *buf_size,
 					   buf,
 					   &total_size);
 
-	cudbg_free_compress_buff(&cudbg_init);
 	cudbg_hdr->data_len = total_size;
+
+	if (flag & CXGB4_ETH_DUMP_HW)
+		total_size += cxgb4_cudbg_collect_cores(&cudbg_init, cudbg_hdr,
+							total_size, size);
+
+	cudbg_free_compress_buff(&cudbg_init);
 	if (cudbg_init.compress_type != CUDBG_COMPRESSION_NONE)
 		*buf_size = size;
 	else
@@ -266,8 +387,8 @@ int cxgb4_cudbg_vmcore_add_dump(struct adapter *adap)
 	struct vmcoredd_data *data = &adap->vmcoredd;
 	u32 len;
 
-	len = sizeof(struct cudbg_hdr) +
-	      sizeof(struct cudbg_entity_hdr) * CUDBG_MAX_ENTITY;
+	/* One header per uP core record; the core count is not known yet */
+	len = cxgb4_cudbg_record_hdr_size() * MAX_UP_CORES;
 	len += CUDBG_DUMP_BUFF_SIZE;
 
 	data->size = len;
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_hw.h b/drivers/net/ethernet/chelsio/cxgb4/t4_hw.h
index 13c56fedfc5c..6f45f68e4299 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_hw.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_hw.h
@@ -80,6 +80,7 @@ enum ctxt_type {
 	CTXT_INGRESS,
 	CTXT_FLM,
 	CTXT_CNM,
+	CTXT_MAX,
 };
 
 enum {
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
index 137d4e3c204e..4032bbf6a8bf 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
@@ -1811,6 +1811,10 @@
 #define T7_EDRAM0_SIZE_M    0xffffU
 #define T7_EDRAM0_SIZE_G(x) (((x) >> T7_EDRAM0_SIZE_S) & T7_EDRAM0_SIZE_M)
 
+#define T7_EDRAM0_BASE_S    16
+#define T7_EDRAM0_BASE_M    0xffffU
+#define T7_EDRAM0_BASE_G(x) (((x) >> T7_EDRAM0_BASE_S) & T7_EDRAM0_BASE_M)
+
 #define MA_EDRAM1_BAR_A 0x77c4
 
 #define EDRAM1_BASE_S    16
@@ -1821,6 +1825,14 @@
 #define EDRAM1_SIZE_M    0xfffU
 #define EDRAM1_SIZE_G(x) (((x) >> EDRAM1_SIZE_S) & EDRAM1_SIZE_M)
 
+#define T7_EDRAM1_SIZE_S    0
+#define T7_EDRAM1_SIZE_M    0xffffU
+#define T7_EDRAM1_SIZE_G(x) (((x) >> T7_EDRAM1_SIZE_S) & T7_EDRAM1_SIZE_M)
+
+#define T7_EDRAM1_BASE_S    16
+#define T7_EDRAM1_BASE_M    0xffffU
+#define T7_EDRAM1_BASE_G(x) (((x) >> T7_EDRAM1_BASE_S) & T7_EDRAM1_BASE_M)
+
 #define MA_EXT_MEMORY_BAR_A 0x77c8
 
 #define EXT_MEM_BASE_S    16
@@ -1845,6 +1857,24 @@
 #define EXT_MEM1_SIZE_M    0xfffU
 #define EXT_MEM1_SIZE_G(x) (((x) >> EXT_MEM1_SIZE_S) & EXT_MEM1_SIZE_M)
 
+#define T7_EXT_MEM1_SIZE_S    0
+#define T7_EXT_MEM1_SIZE_M    0xffffU
+#define T7_EXT_MEM1_SIZE_G(x) (((x) >> T7_EXT_MEM1_SIZE_S) & T7_EXT_MEM1_SIZE_M)
+
+#define T7_EXT_MEM1_BASE_S    16
+#define T7_EXT_MEM1_BASE_M    0xffffU
+#define T7_EXT_MEM1_BASE_G(x) (((x) >> T7_EXT_MEM1_BASE_S) & T7_EXT_MEM1_BASE_M)
+
+#define MA_HOST_MEMORY_BAR_A 0x77cc
+
+#define HMATARGETBASE_S    16
+#define HMATARGETBASE_M    0xffffU
+#define HMATARGETBASE_G(x) (((x) >> HMATARGETBASE_S) & HMATARGETBASE_M)
+
+#define T7_HMA_SIZE_S    0
+#define T7_HMA_SIZE_M    0xffffU
+#define T7_HMA_SIZE_G(x) (((x) >> T7_HMA_SIZE_S) & T7_HMA_SIZE_M)
+
 #define MA_EXT_MEMORY0_BAR_A 0x77c8
 
 #define EXT_MEM0_SIZE_S    0
@@ -1855,6 +1885,10 @@
 #define T7_EXT_MEM0_SIZE_M    0xffffU
 #define T7_EXT_MEM0_SIZE_G(x) (((x) >> T7_EXT_MEM0_SIZE_S) & T7_EXT_MEM0_SIZE_M)
 
+#define T7_EXT_MEM0_BASE_S    16
+#define T7_EXT_MEM0_BASE_M    0xffffU
+#define T7_EXT_MEM0_BASE_G(x) (((x) >> T7_EXT_MEM0_BASE_S) & T7_EXT_MEM0_BASE_M)
+
 #define MA_TARGET_MEM_ENABLE_A 0x77d8
 
 #define EXT_MEM_ENABLE_S    2
@@ -1935,6 +1969,9 @@
 #define ARB4_PAR_RDQUEUE_ERROR_V(x) ((x) << ARB4_PAR_RDQUEUE_ERROR_S)
 #define ARB4_PAR_RDQUEUE_ERROR_F    ARB4_PAR_RDQUEUE_ERROR_V(1U)
 
+#define MA_LOCAL_DEBUG_CFG_A 0x78f8
+#define MA_LOCAL_DEBUG_PERF_CFG_A 0x7914
+
 #define MA_WRITE_TIMEOUT_ERROR_ENABLE_A 0x78d4
 #define MA_WRITE_TIMEOUT_ERROR_STATUS_A 0x78d8
 #define MA_READ_TIMEOUT_ERROR_ENABLE_A 0x78dc
@@ -6033,6 +6070,12 @@
 #define MPS_CLS_TCAM_X_L(idx) (MPS_CLS_TCAM_X_L_A + (idx) * 16)
 #define NUM_MPS_CLS_TCAM_X_L_INSTANCES 512
 
+#define T7_CTLTCAMSEL_S    26
+#define T7_CTLTCAMSEL_V(x) ((x) << T7_CTLTCAMSEL_S)
+
+#define T7_1_CTLTCAMINDEX_S    17
+#define T7_1_CTLTCAMINDEX_V(x) ((x) << T7_1_CTLTCAMINDEX_S)
+
 #define MPS_CLS_SRAM_L_A 0xe000
 
 #define T6_MULTILISTEN0_S    26
@@ -6899,6 +6942,10 @@
 
 #define ULP_RX_TDDP_PSZ_A 0x19178
 
+#define MPS_CLS_TCAM0_RDATA1_REQ_ID1_A 0xf020
+#define MPS_CLS_TCAM0_RDATA0_REQ_ID1_A 0xf01c
+#define MPS_CLS_TCAM0_RDATA2_REQ_ID1_A 0xf024
+
 /* registers for module SF */
 #define SF_DATA_A 0x193f8
 #define SF_OP_A 0x193fc
@@ -7892,6 +7939,16 @@
 
 #define NUM_MPS_T5_CLS_SRAM_L_INSTANCES 512
 
+#define MPS_T5_CLS_SRAM_L_A 0xe000
+#define MPS_T5_CLS_SRAM_H_A 0xe004
+
+#define SRAMWRN_S    31
+#define SRAMWRN_V(x) ((x) << SRAMWRN_S)
+
+#define SRAMINDEX_S    16
+#define SRAMINDEX_M    0x7ffU
+#define SRAMINDEX_V(x) ((x) << SRAMINDEX_S)
+
 #define T5_PORT0_BASE 0x30000
 #define T5_PORT_STRIDE 0x4000
 #define T5_PORT_BASE(idx) (T5_PORT0_BASE + (idx) * T5_PORT_STRIDE)
@@ -8510,6 +8567,9 @@
 #define QUENUMSELECT_S    0
 #define QUENUMSELECT_V(x) ((x) << QUENUMSELECT_S)
 
+/* registers for module HMA */
+#define HMA_LOCAL_DEBUG_CFG_A 0x51320
+
 #define HMA_INT_ENABLE_A 0x51304
 #define HMA_INT_CAUSE_A 0x51308
 
@@ -8537,4 +8597,9 @@
 #define MAMST_INT_CAUSE_V(x) ((x) << MAMST_INT_CAUSE_S)
 #define MAMST_INT_CAUSE_F    MAMST_INT_CAUSE_V(1U)
 
+/* registers for module UP */
+#define T7_UP_IBQ_0_SHADOW_RDADDR_A 0x400
+#define T7_UP_OBQ_0_SHADOW_RDADDR_A 0x600
+#define T7_UP_OBQ_0_SHADOW_REALADDR_A 0x704
+
 #endif /* __T4_REGS_H */
-- 
2.39.1

