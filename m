Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606576;
	b=EFI4R8qKJkSy4ZEevVryxJmPEgGIzFOAtksxLCtvufqbQgTVkozcrpCcrinGOeqvg7AM
	 CXOjVpCqeEnhwqpCeykIlFshreNTG15pZ+V2SAG4ky8p+yX1169vG2m1jLnomtNIqnp45
	 xMPKPLAvaMDsQTy9WoxlL3SPf1vVJctrBmRWMRdBEMyskZwmd0xbtAewvg++/wG2ipCxv
	 8KAQYJh0BfzuYmHdHJOwOVUFncZlaxTzAoBVI8ULuQ97Kj/jA7k0S913ksey7Fu0TMJOt
	 AbdfrEE1pP2I1fpr+SfI8bvJImGFzC5BHzwBjkfjUOxiuRpWn4FaFI63z3tBwPmUJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606576;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zWDw/ky26tnfJwTFL2nKLwaS4RKZklZXou7sEUSx1WI=;
	b=EPHDUb3B05UMMQl9l7r08mJrX1RY7havh+2bp4aktXDK93eglDhren0SddiKB+fmDsAD
	 bom4kRhKnL5e5caF3qSiEOLVvOXDaW8hfuGBYcCW1HK3ZevpYMKp5rnjx8PL8EQs57OQS
	 oopmB4zUVuppkdjpGTtC7aTguG9Fy+YboQzKN23bkUYL4PDZj/DL0jCsoQ/txOVwJo+q0
	 VYNR+SRufvr+4I0Xv/LqGdGBzlJtv4DQt1xW1mRsP+X3NmFd/YaSjTL1qly9/4RQ62es5
	 3zbRroWIwkVytlGQbzi1hF8cCM0OpFpK094XbKVLMZ3CgR6CxdKQRQuED/VAhIpTc5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC80A606A6AE;
	Fri, 18 Dec 2026 15:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC80A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from mehrangarh-blr-asicdesigners-com.asicdesigners.com (mehrangarh.blr.asicdesigners.com [10.193.185.169])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIF8OqD010982;
	Fri, 18 Dec 2026 07:09:06 -0800
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
        ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com,
        horms@kernel.org, linux-kernel@vger.kernel.org, bharat@chelsio.com,
        harshitha.vr@chelsio.com
Subject: [PATCH net-next v7 03/15] cxgb4: classify T4-T6 interrupt causes by their hardware severity
Date: Fri, 18 Dec 2026 19:40:30 -0500
Message-Id: <20261219004042.1464496-4-bharat@chelsio.com>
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

Make the fatal masks of the T4, T5 and T6 interrupt cause registers
follow the hardware classification of each cause bit, and decode the
cause registers that the driver did not look at.

The following change which causes are fatal:

  - SGE_INT_CAUSE3: a CPL exceeding the IQE size is no longer fatal;
    the packet is dropped and the error is reported.
  - ULP_TX_INT_CAUSE: bits 3:0 are no longer fatal.
  - CPL_INTR_CAUSE: the CIM overflow is no longer fatal; the CPL
    128-to-128 FIFO parity errors (T5/T6) are fatal.
  - PM_RX_INT_CAUSE: the T5/T6 parity errors in bits 28:23 are fatal.
  - MPS: all MPS_STAT_PERR_INT_CAUSE_SRAM and _TX_FIFO parity bits are
    fatal (bits 28:21 and 23:20 used to be ignored), as is the internal
    error in MPS_RX_PERR_INT_CAUSE (T6).
  - PCIE_INT_CAUSE: the IP group parity error (bit 31, T5/T6) is fatal.
  - CIM_HOST_INT_CAUSE: the interface and SGE Rx queue parity errors
    in bits 29:21 are fatal, like the other CIM parity errors.  A CIM
    interrupt seen while PCIE_FW.ERR is set is fatal whatever the error
    code, not only for a firmware crash reported through TIMER0, so
    TIMER0 itself is no longer a fatal cause.
  - CIM_HOST_UPACC_INT_CAUSE: bit 31 is fatal.
  - LE_DB_INT_CAUSE: the VF parity error (T5) and, on T6, all parity,
    CRC and access failure errors and the CLIP CAM FIFO and reverse
    substitution errors are fatal; the incorrect TID error (T6) is no
    longer fatal.
  - MA_INT_CAUSE: only the parity error, and on T4/T5 the timeout, are
    fatal: the address wrap is no longer fatal, and on T6 the timeout
    is no longer fatal.
  - PL_PL_INT_CAUSE: the VFID map parity error is fatal on T4 only.

Other changes for these chips:

  - Cause registers that were not looked at before are now decoded:
    SGE_INT_CAUSE4/6, ULP_RX_INT_CAUSE_2, ULP_TX_INT_CAUSE_2,
    MPS_RX_FUNC_INT_CAUSE, MPS_STAT_INT_CAUSE,
    MPS_STAT_PERR_INT_CAUSE_SRAM1, MC_P_PAR_CAUSE (MC_PAR_CAUSE on T4),
    HMA_INT_CAUSE, CIM_PF_HOST_INT_CAUSE, the MAC parity error cause
    registers and the MA timeout status registers on T5 and later.
    Their parity, framing and internal errors are fatal, as are all
    HMA causes; SGE_INT_CAUSE4, MPS_STAT_INT_CAUSE,
    CIM_PF_HOST_INT_CAUSE and the MA timeout status are informational.
  - PL_PERR_CAUSE is decoded, and a module whose parity error is
    flagged there is handled as if its PL_INT_CAUSE bit were set; a MAC
    parity error runs the handlers of all MAC ports.  PL_PERR_CAUSE is
    cleared after the module handlers.
  - A PM_TX interrupt dumps the PM_TX debug statistics, and a PL bus
    timeout (T5 and later) dumps PL_TIMEOUT_STATUS0/1.  As the PM_TX
    debug registers are now also read from interrupt context, each
    address/data access of t4_read_indirect() and t4_write_indirect()
    is serialised by a spinlock.
  - The EDC/MC ECC status is read on every EDC/MC interrupt: both the
    uncorrectable and the correctable error counts are reported, and
    the counters are cleared.
  - An MA address wrap is reported as a rate limited warning and
    MA_INT_WRAP_STATUS is cleared.
  - On T5 and T6, MPS_INT_CAUSE is cleared by writing back the value
    read rather than 0.
  - On T6, t4_intr_enable() also enables ERR_PCIE_ERROR0 and
    ERR_PCIE_ERROR1 in SGE_INT_ENABLE3.  It names FATAL_WRE_LEN as
    well, which was already enabled: it is bit 7, DBFIFO_LP_INT.
  - t4_intr_enable() clears SF and I2CM in PL_INT_ENABLE.  These are
    raised by normal flash and I2C accesses and are not errors.

Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
---
 drivers/net/ethernet/chelsio/cxgb4/t4_hw.c   | 620 ++++++++++++++++---
 drivers/net/ethernet/chelsio/cxgb4/t4_regs.h | 551 ++++++++++++++++
 2 files changed, 1098 insertions(+), 73 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_hw.c b/drivers/net/ethernet/chelsio/cxgb4/t4_hw.c
index c4ea7cc792ea..9c4cdaf1b43a 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_hw.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_hw.c
@@ -99,6 +99,16 @@ void t4_set_reg_field(struct adapter *adapter, unsigned int addr, u32 mask,
 	(void) t4_read_reg(adapter, addr);      /* flush */
 }
 
+/*
+ * Serialises each address/data access of t4_{read,write}_indirect().  Some
+ * pairs are also used from interrupt context (e.g. PM_TX/PM_RX DBG_CTRL/
+ * DBG_DATA by the PM interrupt handlers), so a reader in process context
+ * could otherwise have its address overwritten between the two accesses.
+ * It is held for one address/data access only, so it is shared by all
+ * adapters.
+ */
+static DEFINE_SPINLOCK(t4_indir_lock);
+
 /**
  *	t4_read_indirect - read indirectly addressed registers
  *	@adap: the adapter
@@ -115,9 +125,13 @@ void t4_read_indirect(struct adapter *adap, unsigned int addr_reg,
 			     unsigned int data_reg, u32 *vals,
 			     unsigned int nregs, unsigned int start_idx)
 {
+	unsigned long flags;
+
 	while (nregs--) {
+		spin_lock_irqsave(&t4_indir_lock, flags);
 		t4_write_reg(adap, addr_reg, start_idx);
 		*vals++ = t4_read_reg(adap, data_reg);
+		spin_unlock_irqrestore(&t4_indir_lock, flags);
 		start_idx++;
 	}
 }
@@ -138,9 +152,13 @@ void t4_write_indirect(struct adapter *adap, unsigned int addr_reg,
 		       unsigned int data_reg, const u32 *vals,
 		       unsigned int nregs, unsigned int start_idx)
 {
+	unsigned long flags;
+
 	while (nregs--) {
+		spin_lock_irqsave(&t4_indir_lock, flags);
 		t4_write_reg(adap, addr_reg, start_idx++);
 		t4_write_reg(adap, data_reg, *vals++);
+		spin_unlock_irqrestore(&t4_indir_lock, flags);
 	}
 }
 
@@ -4520,7 +4538,7 @@ static bool pcie_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "PCIE_INT_CAUSE",
 		.cause_reg = PCIE_INT_CAUSE_A,
 		.enable_reg = PCIE_INT_ENABLE_A,
-		.fatal = 0x1fffffff,
+		.fatal = 0x9fffffff,
 		.details = NULL,
 		.actions = NULL,
 	};
@@ -4761,10 +4779,48 @@ static bool sge_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "SGE_INT_CAUSE3",
 		.cause_reg = SGE_INT_CAUSE3_A,
 		.enable_reg = SGE_INT_ENABLE3_A,
-		.fatal = ERR_CPL_EXCEED_IQE_SIZE_F,
+		.fatal = 0,
 		.details = NULL,
 		.actions = NULL,
 	};
+	static const struct intr_details sge_int4_details[] = {
+		{ ERR_ISHIFT_UR1_F | ERR_ISHIFT_UR0_F, "SGE ishift underrun" },
+		{ BAR2_EGRESS_LEN_OR_ADDR_ERR_F, "SGE BAR2 PL access length or alignment error" },
+		{ ERR_CPL_EXCEED_MAX_IQE_SIZE1_F | ERR_CPL_EXCEED_MAX_IQE_SIZE0_F,
+		  "SGE CPL exceeds max IQE size" },
+		{ ERR_WR_LEN_TOO_LARGE3_F | ERR_WR_LEN_TOO_LARGE2_F |
+		  ERR_WR_LEN_TOO_LARGE1_F | ERR_WR_LEN_TOO_LARGE0_F,
+		  "SGE WR length too large" },
+		{ ERR_LARGE_MINFETCH_WITH_TXCOAL3_F | ERR_LARGE_MINFETCH_WITH_TXCOAL2_F |
+		  ERR_LARGE_MINFETCH_WITH_TXCOAL1_F | ERR_LARGE_MINFETCH_WITH_TXCOAL0_F,
+		  "SGE invalid MinFetchBurst with TxCoalesce" },
+		{ COAL_WITH_HP_DISABLE_ERR_F, "SGE coalesce with HP disable error" },
+		{ BAR2_EGRESS_COAL0_ERR_F, "SGE BAR2 PL access addr offset 0" },
+		{ BAR2_EGRESS_SIZE_ERR_F, "SGE BAR2 illegal egress QID access" },
+		{ FLM_PC_RSP_ERR_F, "SGE FLM PC response error" },
+		{ ERR_TH3_MAX_FETCH_F | ERR_TH2_MAX_FETCH_F |
+		  ERR_TH1_MAX_FETCH_F | ERR_TH0_MAX_FETCH_F,
+		  "SGE max fetch violation" },
+		{ ERR_RX_CPL_PACKET_SIZE1_F | ERR_RX_CPL_PACKET_SIZE0_F,
+		  "SGE CPL length mismatch error" },
+		{ ERR_BAD_UPFL_INC_CREDIT3_F | ERR_BAD_UPFL_INC_CREDIT2_F |
+		  ERR_BAD_UPFL_INC_CREDIT1_F | ERR_BAD_UPFL_INC_CREDIT0_F,
+		  "SGE upfl credit wrap error" },
+		{ ERR_PHYSADDR_LEN0_IDMA1_F | ERR_PHYSADDR_LEN0_IDMA0_F,
+		  "SGE CPL_RX_PHYS_ADDR length 0 error" },
+		{ ERR_FLM_INVALID_PKT_DROP1_F | ERR_FLM_INVALID_PKT_DROP0_F,
+		  "SGE IDMA packet drop due to invalid FLM context" },
+		{ ERR_UNEXPECTED_TIMER_F, "SGE unexpected timer error" },
+		{ 0 }
+	};
+	static const struct intr_info sge_int4_info = {
+		.name = "SGE_INT_CAUSE4",
+		.cause_reg = SGE_INT_CAUSE4_A,
+		.enable_reg = SGE_INT_ENABLE4_A,
+		.fatal = 0,
+		.details = sge_int4_details,
+		.actions = NULL,
+	};
 	static const struct intr_details t6_sge_int5_details[] = {
 		{ ERR_T_RXCRC_F, "SGE T RxCRC parity error" },
 		{ PERR_MC_RSPDATA_F, "SGE MC response data parity error" },
@@ -4804,6 +4860,36 @@ static bool sge_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.details = NULL,
 		.actions = NULL,
 	};
+	static const struct intr_details sge_int6_details[] = {
+		{ ERR_DB_SYNC_F, "SGE doorbell sync failed" },
+		{ ERR_GTS_SYNC_F, "SGE GTS sync failed" },
+		{ FATAL_LARGE_COAL_F, "SGE BAR2 payload too large" },
+		{ PL_BAR2_FRM_ERR_F, "SGE BAR2 framing error" },
+		{ SILENT_DROP_TX_COAL_F, "SGE silent drop of Tx coal WR" },
+		{ ERR_INV_CTXT4_F, "SGE context access for invalid queue thread 4" },
+		{ ERR_BAD_DB_PIDX4_F, "SGE doorbell pidx too large thread 4" },
+		{ ERR_BAD_UPFL_INC_CREDIT4_F, "SGE upfl credit wrap thread 4" },
+		{ FATAL_TAG_MISMATCH_F, "SGE doorbell tag mismatch" },
+		{ FATAL_ENQ_CTL_RDY_F, "SGE enq_ctl_fifo overflow" },
+		{ ERR_PC_RSP_LEN3_F | ERR_PC_RSP_LEN2_F |
+		  ERR_PC_RSP_LEN1_F | ERR_PC_RSP_LEN0_F,
+		  "SGE PCIe response error for DBP threads" },
+		{ FATAL_ENQ2LL_VLD_F, "SGE tbuf fatal_enq2ll_vld" },
+		{ FATAL_LL_EMPTY_F, "SGE tbuf fatal_ll_empty" },
+		{ FATAL_OFF_WDENQ_F, "SGE tbuf fatal_off_wdenq" },
+		{ 0x00000018, "SGE tbuf fatal_deq1_drdy" },
+		{ 0x00000006, "SGE tbuf fatal_out1_drdy" },
+		{ FATAL_DEQ_F, "SGE tbuf fatal_deq" },
+		{ 0 }
+	};
+	static const struct intr_info sge_int6_info = {
+		.name = "SGE_INT_CAUSE6",
+		.cause_reg = SGE_INT_CAUSE6_A,
+		.enable_reg = SGE_INT_ENABLE6_A,
+		.fatal = 0x3c30ff,
+		.details = sge_int6_details,
+		.actions = NULL,
+	};
 	bool fatal;
 	u32 v;
 
@@ -4831,8 +4917,11 @@ static bool sge_intr_handler(struct adapter *adap, int arg, bool verbose)
 	fatal |= t4_handle_intr(adap, &sge_int1_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &sge_int2_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &sge_int3_info, 0, verbose);
+	fatal |= t4_handle_intr(adap, &sge_int4_info, 0, verbose);
 	if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T5)
 		fatal |= t4_handle_intr(adap, &sge_int5_info, 0, verbose);
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T6)
+		fatal |= t4_handle_intr(adap, &sge_int6_info, 0, verbose);
 
 	v = t4_read_reg(adap, SGE_ERROR_STATS_A);
 	if (v & ERROR_QID_VALID_F) {
@@ -4845,11 +4934,6 @@ static bool sge_intr_handler(struct adapter *adap, int arg, bool verbose)
 	return fatal;
 }
 
-#define CIM_OBQ_INTR (OBQULP0PARERR_F | OBQULP1PARERR_F | OBQULP2PARERR_F |\
-		      OBQULP3PARERR_F | OBQSGEPARERR_F | OBQNCSIPARERR_F)
-#define CIM_IBQ_INTR (IBQTP0PARERR_F | IBQTP1PARERR_F | IBQULPPARERR_F |\
-		      IBQSGEHIPARERR_F | IBQSGELOPARERR_F | IBQNCSIPARERR_F)
-
 /*
  * CIM interrupt handler.
  */
@@ -4898,13 +4982,11 @@ static bool cim_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.cause_reg = CIM_HOST_INT_CAUSE_A,
 		.enable_reg = CIM_HOST_INT_ENABLE_A,
 		/*
-		 * Queue, mailbox and TIEQ parity errors, the control register
-		 * prefetch drop and TIMER0, which is left set only for a
-		 * firmware crash (see below).
+		 * IBQ/OBQ/TIEQ/mailbox and interface parity errors (bits 29:5)
+		 * and the control register prefetch drop.  TIMER0 is fatal only
+		 * as a firmware crash notification, which is handled below.
 		 */
-		.fatal = PREFDROPINT_F | CIM_OBQ_INTR | CIM_IBQ_INTR |
-			 MBUPPARERR_F | MBHOSTPARERR_F | TIEQINPARERRINT_F |
-			 TIEQOUTPARERRINT_F | TIMER0INT_F,
+		.fatal = GENMASK(29, 5) | PREFDROPINT_F,
 		.details = cim_host_intr_details,
 		.actions = NULL,
 	};
@@ -4955,10 +5037,18 @@ static bool cim_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "CIM_HOST_UPACC_INT_CAUSE",
 		.cause_reg = CIM_HOST_UPACC_INT_CAUSE_A,
 		.enable_reg = CIM_HOST_UPACC_INT_ENABLE_A,
-		.fatal = 0x3fffeeff,
+		.fatal = 0xbfffeeff,
 		.details = cim_host_upacc_intr_details,
 		.actions = NULL,
 	};
+	static const struct intr_info cim_pf_host_intr_info = {
+		.name = "CIM_PF_HOST_INT_CAUSE",
+		.cause_reg = MYPF_REG(CIM_PF_HOST_INT_CAUSE_A),
+		.enable_reg = MYPF_REG(CIM_PF_HOST_INT_ENABLE_A),
+		.fatal = 0,
+		.details = NULL,
+		.actions = NULL,
+	};
 	u32 val, fw_err;
 	bool fatal;
 
@@ -4979,8 +5069,10 @@ static bool cim_intr_handler(struct adapter *adap, int arg, bool verbose)
 		t4_write_reg(adap, CIM_HOST_INT_CAUSE_A, TIMER0INT_F);
 	}
 
-	fatal = t4_handle_intr(adap, &cim_host_intr_info, 0, verbose);
+	fatal = (fw_err & PCIE_FW_ERR_F) != 0;
+	fatal |= t4_handle_intr(adap, &cim_host_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &cim_host_upacc_intr_info, 0, verbose);
+	fatal |= t4_handle_intr(adap, &cim_pf_host_intr_info, 0, verbose);
 
 	return fatal;
 }
@@ -5043,12 +5135,40 @@ static bool ulprx_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.details = NULL,
 		.actions = NULL,
 	};
+	static const struct intr_details ulprx_int_cause_2_details[] = {
+		{ ULPRX2MA_INTFPERR_F, "SDC error reported by ULPRX2MA interface parity checker" },
+		{ ALN_SDC_ERR_1_F, "SDC error reported by aligner in channel 1" },
+		{ ALN_SDC_ERR_0_F, "SDC error reported by aligner in channel 0" },
+		{ PF_UNTAGGED_TPT_1_F, "Parity error from Untagged TPT prefetch fifo channel 1" },
+		{ PF_UNTAGGED_TPT_0_F, "Parity error from Untagged TPT prefetch fifo channel 0" },
+		{ PF_PBL_1_F, "Parity error from PBL prefetch fifo channel 1" },
+		{ PF_PBL_0_F, "Parity error from PBL prefetch fifo channel 0" },
+		{ DDP_HINT_1_F, "DDP hint fifo Perr in channel 1" },
+		{ DDP_HINT_0_F, "DDP hint fifo Perr in channel 0" },
+		{ 0 }
+	};
+	static const struct intr_info ulprx_intr2_info = {
+		.name = "ULP_RX_INT_CAUSE_2",
+		.cause_reg = ULP_RX_INT_CAUSE_2_A,
+		.enable_reg = ULP_RX_INT_ENABLE_2_A,
+		/* SDC errors (8:6) and prefetch/hint FIFO parity errors (5:0) */
+		.fatal = GENMASK(8, 0),
+		.details = ulprx_int_cause_2_details,
+		.actions = NULL,
+	};
+	bool fatal = false;
+
 	if (CHELSIO_CHIP_VERSION(adap->params.chip) <= CHELSIO_T5)
 		ulprx_intr_info.details = ulprx_intr_details;
 	else
 		ulprx_intr_info.details = t6_ulprx_int_cause_details;
 
-	return t4_handle_intr(adap, &ulprx_intr_info, 0, verbose);
+	fatal |= t4_handle_intr(adap, &ulprx_intr_info, 0, verbose);
+	/* ULP_RX_INT_CAUSE_2 is new in T5 */
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4)
+		fatal |= t4_handle_intr(adap, &ulprx_intr2_info, 0, verbose);
+
+	return fatal;
 }
 
 /*
@@ -5092,17 +5212,99 @@ static bool ulptx_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "ULP_TX_INT_CAUSE",
 		.cause_reg = ULP_TX_INT_CAUSE_A,
 		.enable_reg = ULP_TX_INT_ENABLE_A,
-		/* FIFO/SRAM parity errors (27:0) */
-		.fatal = 0x0fffffff,
+		/* FIFO/SRAM parity errors (27:4).  The PBL bound errors
+		 * (31:28) are caused by a single request and are reported
+		 * only, as on T7 (ULP_TX_INT_CAUSE_1).
+		 */
+		.fatal = GENMASK(27, 4),
 		.details = NULL,
 		.actions = NULL,
 	};
+	static const struct intr_details ulptx_int_cause_2_details[] = {
+		{ EDMA_IN_FIFO_PERR_SET3_F | EDMA_IN_FIFO_PERR_SET2_F |
+		  EDMA_IN_FIFO_PERR_SET1_F | EDMA_IN_FIFO_PERR_SET0_F,
+		  "EDMA input FIFO parity error" },
+		{ ALIGN_CTL_FIFO_PERR_SET3_F | ALIGN_CTL_FIFO_PERR_SET2_F |
+		  ALIGN_CTL_FIFO_PERR_SET1_F | ALIGN_CTL_FIFO_PERR_SET0_F,
+		  "Align control FIFO parity error" },
+		{ SGE_FIFO_PERR_SET3_F | SGE_FIFO_PERR_SET2_F |
+		  SGE_FIFO_PERR_SET1_F | SGE_FIFO_PERR_SET0_F,
+		  "SGE FIFO parity error" },
+		{ STAG_FIFO_PERR_SET3_F | STAG_FIFO_PERR_SET2_F |
+		  STAG_FIFO_PERR_SET1_F | STAG_FIFO_PERR_SET0_F,
+		  "STAG FIFO parity error" },
+		{ MAP_FIFO_PERR_SET3_F | MAP_FIFO_PERR_SET2_F |
+		  MAP_FIFO_PERR_SET1_F | MAP_FIFO_PERR_SET0_F,
+		  "MAP FIFO parity error" },
+		{ DMA_FIFO_PERR_SET3_F | DMA_FIFO_PERR_SET2_F |
+		  DMA_FIFO_PERR_SET1_F | DMA_FIFO_PERR_SET0_F,
+		  "DMA FIFO parity error" },
+		{ FSO_HDR_SRAM_PERR_SET3_F | FSO_HDR_SRAM_PERR_SET2_F |
+		  FSO_HDR_SRAM_PERR_SET1_F | FSO_HDR_SRAM_PERR_SET0_F,
+		  "FSO HDR memory parity error" },
+		{ T10_PI_SRAM_PERR_SET3_F | T10_PI_SRAM_PERR_SET2_F |
+		  T10_PI_SRAM_PERR_SET1_F | T10_PI_SRAM_PERR_SET0_F,
+		  "T10 PI memory parity error" },
+		{ 0 }
+	};
+	/* T5: bits 12:8 are interface data parity errors (MAP/DMA FIFO on T6) */
+	static const struct intr_details t5_ulptx_int_cause_2_details[] = {
+		{ SMARBT2ULP_DATA_PERR_SET_F,
+		  "smarbt2ulp response data parity error" },
+		{ ULP2TP_DATA_PERR_SET_F, "ulp2tp data parity error" },
+		{ MA2ULP_DATA_PERR_SET_F, "ma2ulp response data parity error" },
+		{ SGE2ULP_DATA_PERR_SET_F, "sge2ulp data parity error" },
+		{ CIM2ULP_DATA_PERR_SET_F, "cim2ulp data parity error" },
+		{ FSO_HDR_SRAM_PERR_SET3_F | FSO_HDR_SRAM_PERR_SET2_F |
+		  FSO_HDR_SRAM_PERR_SET1_F | FSO_HDR_SRAM_PERR_SET0_F,
+		  "FSO HDR memory parity error" },
+		{ T10_PI_SRAM_PERR_SET3_F | T10_PI_SRAM_PERR_SET2_F |
+		  T10_PI_SRAM_PERR_SET1_F | T10_PI_SRAM_PERR_SET0_F,
+		  "T10 PI memory parity error" },
+		{ 0 }
+	};
+	struct intr_info ulptx_intr_info2 = {
+		.name = "ULP_TX_INT_CAUSE_2",
+		.cause_reg = ULP_TX_INT_CAUSE_2_A,
+		.enable_reg = ULP_TX_INT_ENABLE_2_A,
+		/* the T10 PI SRAM bits (3:0) are not error causes */
+		.fatal = GENMASK(31, 4),
+		.details = ulptx_int_cause_2_details,
+		.actions = NULL,
+	};
+	bool fatal = false;
+
 	if (CHELSIO_CHIP_VERSION(adap->params.chip) == CHELSIO_T6)
 		ulptx_intr_info.details = t6_ulptx_int_cause_details;
 	else
 		ulptx_intr_info.details = ulptx_intr_details;
 
-	return t4_handle_intr(adap, &ulptx_intr_info, 0, verbose);
+	fatal |= t4_handle_intr(adap, &ulptx_intr_info, 0, verbose);
+	if (is_t5(adap->params.chip))
+		ulptx_intr_info2.details = t5_ulptx_int_cause_2_details;
+	/* ULP_TX_INT_CAUSE_2 is new in T5 */
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4)
+		fatal |= t4_handle_intr(adap, &ulptx_intr_info2, 0, verbose);
+	return fatal;
+}
+
+static bool pmtx_dump_dbg_stats(struct adapter *adap, int arg, bool verbose)
+{
+	unsigned int base = PM_TX_DBG_STAT0_A;
+	int i;
+	u32 data[17];
+
+	if (!verbose || !__ratelimit(&t4_intr_rs))
+		return false;
+
+	t4_read_indirect(adap, PM_TX_DBG_CTRL_A, PM_TX_DBG_DATA_A, &data[0],
+			 ARRAY_SIZE(data), base);
+	for (i = 0; i < ARRAY_SIZE(data); i++) {
+		dev_warn(adap->pdev_dev, "  - PM_TX_DBG_STAT%u (0x%x) = 0x%08x\n", i,
+			 base + i, data[i]);
+	}
+
+	return false;
 }
 
 /*
@@ -5127,6 +5329,10 @@ static bool pmtx_intr_handler(struct adapter *adap, int arg, bool verbose)
 		{ C_PCMD_PAR_ERROR_F, "PMTX c_pcmd parity error" },
 		{ 0 }
 	};
+	static const struct intr_action pmtx_int_cause_actions[] = {
+		{ 0x7fffffff, -1, pmtx_dump_dbg_stats },
+		{ 0 },
+	};
 	static const struct intr_info pmtx_int_cause = {
 		.name = "PM_TX_INT_CAUSE",
 		.cause_reg = PM_TX_INT_CAUSE_A,
@@ -5135,7 +5341,7 @@ static bool pmtx_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.fatal = 0xffffffff,
 		.skip_clear = 1,
 		.details = pmtx_int_cause_fields,
-		.actions = NULL,
+		.actions = pmtx_int_cause_actions,
 	};
 	bool fatal;
 	u32 cause;
@@ -5178,7 +5384,7 @@ static bool pmrx_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "PM_RX_INT_CAUSE",
 		.cause_reg = PM_RX_INT_CAUSE_A,
 		.enable_reg = PM_RX_INT_ENABLE_A,
-		.fatal = 0x007fffff,
+		.fatal = 0xffffffff,
 		.skip_clear = 1,
 		.details = pmrx_int_cause_fields,
 		.actions = NULL,
@@ -5216,9 +5422,9 @@ static bool cplsw_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "CPL_INTR_CAUSE",
 		.cause_reg = CPL_INTR_CAUSE_A,
 		.enable_reg = CPL_INTR_ENABLE_A,
-		.fatal = CIM_OP_MAP_PERR_F | CIM_OVFL_ERROR_F | TP_FRAMING_ERROR_F |
-			 SGE_FRAMING_ERROR_F | CIM_FRAMING_ERROR_F |
-			 ZERO_SWITCH_ERROR_F,
+		.fatal = PERR_CPL_128TO128_1_F | PERR_CPL_128TO128_0_F |
+			 CIM_OP_MAP_PERR_F | TP_FRAMING_ERROR_F | SGE_FRAMING_ERROR_F |
+			 CIM_FRAMING_ERROR_F | ZERO_SWITCH_ERROR_F,
 		.details = cplsw_int_cause_fields,
 		.actions = NULL,
 	};
@@ -5226,6 +5432,8 @@ static bool cplsw_intr_handler(struct adapter *adap, int arg, bool verbose)
 	return t4_handle_intr(adap, &cplsw_int_cause, 0, verbose);
 }
 
+#define T5_LE_FATAL_MASK (PARITYERR_F | UNKNOWNCMD_F | REQQPARERR_F | \
+			  VFPARERR_F)
 #define T6_LE_PERRCRC_MASK (PIPELINEERR_F | CLIPTCAMACCFAIL_F | \
 			    SRVSRAMACCFAIL_F | CLCAMCRCPARERR_F | \
 			    CLCAMINTPERR_F | SSRAMINTPERR_F | \
@@ -5233,6 +5441,9 @@ static bool cplsw_intr_handler(struct adapter *adap, int arg, bool verbose)
 			    TCAMINTPERR_F | TCAMCRCERR_F | \
 			    HASHTBLMEMACCERR_F | MAIFWRINTPERR_F | \
 			    HASHTBLMEMCRCERR_F)
+#define T6_LE_FATAL_MASK (T6_LE_PERRCRC_MASK | T6_UNKNOWNCMD_F | \
+			  TCAMACCFAIL_F | HASHTBLACCFAIL_F | \
+			  CLCAMFIFOERR_F | CLIPSUBERR_F)
 
 /*
  * LE interrupt handler.
@@ -5281,11 +5492,10 @@ static bool le_intr_handler(struct adapter *adap, int arg, bool verbose)
 
 	if (CHELSIO_CHIP_VERSION(adap->params.chip) <= CHELSIO_T5) {
 		le_intr_info.details = le_intr_details;
-		le_intr_info.fatal = PARITYERR_F | UNKNOWNCMD_F | REQQPARERR_F;
+		le_intr_info.fatal = T5_LE_FATAL_MASK;
 	} else {
 		le_intr_info.details = t6_le_intr_details;
-		le_intr_info.fatal = CMDTIDERR_F | TCAMINTPERR_F |
-				     T6_UNKNOWNCMD_F | SSRAMINTPERR_F;
+		le_intr_info.fatal = T6_LE_FATAL_MASK;
 	}
 
 	return t4_handle_intr(adap, &le_intr_info, 0, verbose);
@@ -5309,10 +5519,31 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "MPS_RX_PERR_INT_CAUSE",
 		.cause_reg = MPS_RX_PERR_INT_CAUSE_A,
 		.enable_reg = MPS_RX_PERR_INT_ENABLE_A,
-		.fatal = 0x00ffffff,
+		.fatal = 0xffffffff,
 		.details = mps_rx_perr_intr_details,
 		.actions = NULL,
 	};
+	static const struct intr_details t5_mps_rx_func_intr_details[] = {
+		{ MTU_ERR3_F | MTU_ERR2_F | MTU_ERR1_F | MTU_ERR0_F,
+		  "MPS Rx MTU error" },
+		{ SE_CNT_ERR_INT_F, "MPS Rx SOP/EOP count error" },
+		{ FRM_ERR_INT_F, "MPS Rx framing error" },
+		{ LEN_ERR_INT_F, "MPS Rx length error" },
+		{ INT_ERR_INT_V(INT_ERR_INT_M), "MPS Rx internal error" },
+		{ PG_TH_INT7_F | PG_TH_INT6_F | PG_TH_INT5_F | PG_TH_INT4_F |
+		  PG_TH_INT3_F | PG_TH_INT2_F | PG_TH_INT1_F | PG_TH_INT0_F,
+		  "MPS Rx page threshold reached" },
+		{ 0 }
+	};
+	static const struct intr_info mps_rx_func_intr_info = {
+		.name = "MPS_RX_FUNC_INT_CAUSE",
+		.cause_reg = MPS_RX_FUNC_INT_CAUSE_A,
+		.enable_reg = MPS_RX_FUNC_INT_ENABLE_A,
+		/* framing and internal errors are E10 */
+		.fatal = FRM_ERR_INT_F | INT_ERR_INT_V(INT_ERR_INT_M),
+		.details = t5_mps_rx_func_intr_details,
+		.actions = NULL,
+	};
 	static const struct intr_details mps_tx_intr_details[] = {
 		{ PORTERR_F, "MPS Tx destination port is disabled" },
 		{ FRMERR_F, "MPS Tx framing error" },
@@ -5351,6 +5582,18 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.details = mps_trc_intr_details,
 		.actions = NULL,
 	};
+	static const struct intr_details mps_stat_intr_details[] = {
+		{ PLREADSYNCERR_F, "MPS pl read sync error" },
+		{ 0 }
+	};
+	static const struct intr_info mps_stat_intr_info = {
+		.name = "MPS_STAT_INT_CAUSE",
+		.cause_reg = MPS_STAT_INT_CAUSE_A,
+		.enable_reg = MPS_STAT_INT_ENABLE_A,
+		.fatal = 0,
+		.details = mps_stat_intr_details,
+		.actions = NULL,
+	};
 	static const struct intr_details mps_stat_sram_intr_details[] = {
 		{ 0xffffffff, "MPS statistics SRAM parity error" },
 		{ 0 }
@@ -5359,7 +5602,7 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "MPS_STAT_PERR_INT_CAUSE_SRAM",
 		.cause_reg = MPS_STAT_PERR_INT_CAUSE_SRAM_A,
 		.enable_reg = MPS_STAT_PERR_INT_ENABLE_SRAM_A,
-		.fatal = 0x001fffff,
+		.fatal = 0xffffffff,
 		.details = mps_stat_sram_intr_details,
 		.actions = NULL,
 	};
@@ -5371,7 +5614,7 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.name = "MPS_STAT_PERR_INT_CAUSE_TX_FIFO",
 		.cause_reg = MPS_STAT_PERR_INT_CAUSE_TX_FIFO_A,
 		.enable_reg = MPS_STAT_PERR_INT_ENABLE_TX_FIFO_A,
-		.fatal = 0x0fffff,
+		.fatal = 0xffffff,
 		.details = mps_stat_tx_intr_details,
 		.actions = NULL,
 	};
@@ -5402,6 +5645,22 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.details = mps_cls_intr_details,
 		.actions = NULL,
 	};
+	static const struct intr_details mps_stat_sram1_intr_details[] = {
+		{ RXVF_CERR_V(RXVF_CERR_M) | TXVF_CERR_V(TXVF_CERR_M),
+		  "MPS statistics SRAM1 ECC error" },
+		{ 0xff, "MPS statistics SRAM1 parity error" },
+		{ 0 }
+	};
+	static const struct intr_info mps_stat_sram1_intr_info = {
+		.name = "MPS_STAT_PERR_INT_CAUSE_SRAM1",
+		.cause_reg = MPS_STAT_PERR_INT_CAUSE_SRAM1_A,
+		.enable_reg = MPS_STAT_PERR_INT_ENABLE_SRAM1_A,
+		/* parity and ECC errors (RXVF/TXVF_CERR) are both classified E1 */
+		.fatal = 0xffff,
+		.details = mps_stat_sram1_intr_details,
+		.actions = NULL,
+	};
+
 	bool fatal = false;
 
 	if (CHELSIO_CHIP_VERSION(adap->params.chip) == CHELSIO_T6) {
@@ -5410,26 +5669,68 @@ static bool mps_intr_handler(struct adapter *adap, int arg, bool verbose)
 	}
 
 	fatal |= t4_handle_intr(adap, &mps_rx_perr_intr_info, 0, verbose);
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4)
+		fatal |= t4_handle_intr(adap, &mps_rx_func_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_tx_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_trc_intr_info, 0, verbose);
+	fatal |= t4_handle_intr(adap, &mps_stat_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_stat_sram_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_stat_tx_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_stat_rx_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &mps_cls_intr_info, 0, verbose);
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4) {
+		fatal |= t4_handle_intr(adap, &mps_stat_sram1_intr_info, 0,
+				verbose);
+	}
 
-	t4_write_reg(adap, MPS_INT_CAUSE_A, 0);
+	t4_write_reg(adap, MPS_INT_CAUSE_A, is_t4(adap->params.chip) ? 0 :
+		     t4_read_reg(adap, MPS_INT_CAUSE_A));
 	t4_read_reg(adap, MPS_INT_CAUSE_A);     /* flush */
 
 	return fatal;
 }
 
+static bool mc_perr_intr_handler(struct adapter *adap, int i, bool verbose)
+{
+	static const struct intr_details mc_p_par_intr_details[] = {
+		{ ECC_UE_PAR_CAUSE_F, "MC UE ECC Error on Read data Interrupt Cause status" },
+		{ ECC_CE_PAR_CAUSE_F, "MC CE ECC Error on Read data Interrupt Cause status" },
+		{ FIFOR_PAR_CAUSE_F, "LOGIC (register)FIFOR parity error" },
+		{ RDATA_FIFOR_PAR_CAUSE_F, "Read data fifo block parity error" },
+		{ 0 }
+	};
+	bool fatal;
+	char rname[32];
+	struct intr_info ii = {
+		.name = &rname[0],
+		.fatal = 0xffffffff,
+		.details = NULL,
+		.actions = NULL,
+	};
+
+	snprintf(rname, sizeof(rname), "MC%u_PAR_CAUSE", i);
+	if (is_t4(adap->params.chip)) {
+		ii.details = mc_p_par_intr_details;
+		ii.cause_reg = MC_PAR_CAUSE_A;
+		ii.enable_reg = MC_PAR_ENABLE_A;
+	} else {
+		ii.details = mc_p_par_intr_details;
+		ii.cause_reg = MC_REG(MC_P_PAR_CAUSE_A, i);
+		ii.enable_reg = MC_REG(MC_P_PAR_ENABLE_A, i);
+	}
+	fatal = t4_handle_intr(adap, &ii, 0, verbose);
+
+	return fatal;
+}
+
 /*
  * EDC/MC interrupt handler.
  */
 static bool mem_intr_handler(struct adapter *adap, int idx, bool verbose)
 {
 	static const char name[4][5] = { "EDC0", "EDC1", "MC0", "MC1" };
-	/* MC/EDC instance */
+	unsigned int count_reg, v;
+	/* MC/EDC instance; must be set before the action tables below use it. */
 	int i = (idx == MEM_MC0 || idx == MEM_MC1) ? idx - 2 : idx;
 	static const struct intr_details mem_intr_details[] = {
 		{ ECC_UE_INT_CAUSE_F, "Uncorrectable ECC data error(s)" },
@@ -5437,15 +5738,19 @@ static bool mem_intr_handler(struct adapter *adap, int idx, bool verbose)
 		{ PERR_INT_CAUSE_F, "FIFO parity error" },
 		{ 0 }
 	};
+	struct intr_action mc_intr_actions[] = {
+		{ PERR_INT_CAUSE_F, i, mc_perr_intr_handler },
+		{ 0 }
+	};
+
 	char rname[32];
 	struct intr_info ii = {
 		.name = &rname[0],
 		.fatal = PERR_INT_CAUSE_F | ECC_UE_INT_CAUSE_F,
-		.details = mem_intr_details,
+		.details = NULL,
 		.actions = NULL,
 	};
-	unsigned int count_reg;
-	bool fatal;
+	bool fatal = false;
 	u32 cause;
 
 	switch (idx) {
@@ -5456,12 +5761,17 @@ static bool mem_intr_handler(struct adapter *adap, int idx, bool verbose)
 		if (is_t4(adap->params.chip)) {
 			ii.cause_reg = EDC_REG(EDC_INT_CAUSE_A, i);
 			ii.enable_reg = EDC_REG(EDC_INT_ENABLE_A, i);
+			ii.details = mem_intr_details;
 			count_reg = EDC_REG(EDC_ECC_STATUS_A, i);
 		} else {
 			ii.cause_reg = EDC_T5_REG(EDC_H_INT_CAUSE_A, i);
 			ii.enable_reg = EDC_T5_REG(EDC_H_INT_ENABLE_A, i);
+			ii.details = mem_intr_details;
 			count_reg = EDC_T5_REG(EDC_H_ECC_STATUS_A, i);
 		}
+		ii.skip_clear = 1;
+		cause = t4_read_reg(adap, ii.cause_reg);
+		fatal |= t4_handle_intr(adap, &ii, 0, verbose);
 		break;
 	case MEM_MC1:
 		if (is_t4(adap->params.chip) || is_t6(adap->params.chip))
@@ -5472,39 +5782,52 @@ static bool mem_intr_handler(struct adapter *adap, int idx, bool verbose)
 		if (is_t4(adap->params.chip)) {
 			ii.cause_reg = MC_INT_CAUSE_A;
 			ii.enable_reg = MC_INT_ENABLE_A;
+			ii.details = mem_intr_details;
+			ii.actions = mc_intr_actions;
 			count_reg = MC_ECC_STATUS_A;
 		} else {
 			ii.cause_reg = MC_REG(MC_P_INT_CAUSE_A, i);
 			ii.enable_reg = MC_REG(MC_P_INT_ENABLE_A, i);
+			ii.details = mem_intr_details;
+			ii.actions = mc_intr_actions;
 			count_reg = MC_REG(MC_P_ECC_STATUS_A, i);
 		}
+		ii.skip_clear = 1;
+		cause = t4_read_reg(adap, ii.cause_reg);
+		fatal |= t4_handle_intr(adap, &ii, 0, verbose);
+
 		break;
-	default:
-		return false;
 	}
-
-	cause = t4_read_reg(adap, ii.cause_reg);
-	fatal = t4_handle_intr(adap, &ii, 0, verbose);
-	if (cause & ECC_CE_INT_CAUSE_F) {
-		u32 cnt = ECC_CECNT_G(t4_read_reg(adap, count_reg));
-
-		t4_edc_err_read(adap, idx);
-		t4_write_reg(adap, count_reg, ECC_CECNT_V(ECC_CECNT_M));
-		dev_warn_ratelimited(adap->pdev_dev,
-				     "%s: %u correctable ECC data error(s)\n",
-				     name[idx], cnt);
+	v = t4_read_reg(adap, count_reg);
+	if (v != 0) {
+		if (ECC_UECNT_G(v) != 0) {
+			dev_alert(adap->pdev_dev,
+				  "%s: %u uncorrectable ECC data error(s)\n",
+				  name[idx], ECC_UECNT_G(v));
+		}
+		if (ECC_CECNT_G(v) != 0) {
+			if (idx <= MEM_EDC1)
+				t4_edc_err_read(adap, idx);
+			dev_warn_ratelimited(adap->pdev_dev,
+					     "%s: %u correctable ECC data error(s)\n",
+					     name[idx], ECC_CECNT_G(v));
+		}
+		t4_write_reg(adap, count_reg, 0xffffffff);
 	}
+	clear_int_cause_reg(adap, &ii, cause);
 	return fatal;
 }
 
 static bool ma_wrap_status(struct adapter *adap, int arg, bool verbose)
 {
+	/* the wrap is informational, see ma_intr_handler() */
 	u32 v = t4_read_reg(adap, MA_INT_WRAP_STATUS_A);
 
-	if (verbose)
-		dev_alert(adap->pdev_dev,
-			  "MA address wrap-around error by client %u to address %#x\n",
-			  MEM_WRAP_CLIENT_NUM_G(v), MEM_WRAP_ADDRESS_G(v) << 4);
+	if (verbose && __ratelimit(&t4_intr_rs))
+		dev_warn(adap->pdev_dev,
+			 "MA address wrap-around error by client %u to address %#x\n",
+			 MEM_WRAP_CLIENT_NUM_G(v), MEM_WRAP_ADDRESS_G(v) << 4);
+	t4_write_reg(adap, MA_INT_WRAP_STATUS_A, v);
 
 	return false;
 }
@@ -5524,11 +5847,11 @@ static bool ma_intr_handler(struct adapter *adap, int arg, bool verbose)
 		{ MEM_WRAP_INT_CAUSE_F, "MA Address WRAP Around Interrupt Cause status" },
 		{ 0 }
 	};
-	static const struct intr_info ma_intr_info = {
+	struct intr_info ma_intr_info = {
 		.name = "MA_INT_CAUSE",
 		.cause_reg = MA_INT_CAUSE_A,
 		.enable_reg = MA_INT_ENABLE_A,
-		.fatal = 0xffffffff,	/* any MA interrupt is fatal */
+		.fatal = 0,	/* per chip, set below */
 		.skip_clear = 1,
 		.details = ma_int_cause_details,
 		.actions = ma_intr_actions,
@@ -5563,17 +5886,59 @@ static bool ma_intr_handler(struct adapter *adap, int arg, bool verbose)
 		.details = ma_parity_error_status2_details,
 		.actions = NULL,
 	};
+	static const struct intr_details ma_write_error_details[] = {
+		{ 0xffff0000, "Client write command timeout error" },
+		{ 0x00007fff, "Client write data queue timeout error" },
+		{ 0 }
+	};
+	static const struct intr_info ma_write_error_info = {
+		.name = "MA_WRITE_TIMEOUT_ERROR_STATUS",
+		.cause_reg = MA_WRITE_TIMEOUT_ERROR_STATUS_A,
+		.enable_reg = MA_WRITE_TIMEOUT_ERROR_ENABLE_A,
+		.fatal = 0,	/* unclassified in the RTL, as is the read timeout */
+		.details = ma_write_error_details,
+		.actions = NULL,
+	};
+	static const struct intr_details ma_read_error_details[] = {
+		{ 0xffff0000, "Client read command timeout error" },
+		{ 0x00007fff, "Client read data queue timeout error" },
+		{ 0 }
+	};
+	static const struct intr_info ma_read_error_info = {
+		.name = "MA_READ_TIMEOUT_ERROR_STATUS",
+		.cause_reg = MA_READ_TIMEOUT_ERROR_STATUS_A,
+		.enable_reg = MA_READ_TIMEOUT_ERROR_ENABLE_A,
+		.fatal = 0,
+		.details = ma_read_error_details,
+		.actions = NULL,
+	};
+
 	bool fatal;
 	u32 cause;
 
 	fatal = false;
 
+	/*
+	 * MA_INT_CAUSE: the parity error is fatal on all chips.  The timeout
+	 * is fatal only on T4/T5 (unclassified on T6), and the address wrap
+	 * is informational.
+	 */
+	ma_intr_info.fatal = MEM_PERR_INT_CAUSE_F;
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) <= CHELSIO_T5)
+		ma_intr_info.fatal |= MEM_TO_INT_CAUSE_F;
+
 	cause = t4_read_reg(adap, ma_intr_info.cause_reg);
 	fatal |= t4_handle_intr(adap, &ma_intr_info, 0, verbose);
 	fatal |= t4_handle_intr(adap, &ma_perr_status1, 0, verbose);
-	/* PARITY_ERROR_STATUS2 is new in T5 */
-	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4)
+	/*
+	 * PARITY_ERROR_STATUS2 and the timeout status registers are new in T5
+	 * (the T4 MA register block ends at 0x77fc).
+	 */
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) > CHELSIO_T4) {
 		fatal |= t4_handle_intr(adap, &ma_perr_status2, 0, verbose);
+		fatal |= t4_handle_intr(adap, &ma_write_error_info, 0, verbose);
+		fatal |= t4_handle_intr(adap, &ma_read_error_info, 0, verbose);
+	}
 
 	clear_int_cause_reg(adap, &ma_intr_info, cause);
 	return fatal;
@@ -5683,10 +6048,42 @@ static bool mac_intr_handler(struct adapter *adap, int port, bool verbose)
 		ii.actions = NULL;
 	}
 	fatal |= t4_handle_intr(adap, &ii, 0, verbose);
+	if (is_t4(adap->params.chip))
+		return fatal;
+
+	ii.not_owned = 0;
+	snprintf(name, sizeof(name), "MAC_PORT%u_PERR_INT_CAUSE", port);
+	ii.name = &name[0];
+	ii.cause_reg = T5_PORT_REG(port, MAC_PORT_PERR_INT_CAUSE_A);
+	ii.enable_reg = T5_PORT_REG(port, MAC_PORT_PERR_INT_EN_A);
+	ii.fatal = 0xffffffff;
+	ii.details = NULL;
+	ii.actions = NULL;
+	fatal |= t4_handle_intr(adap, &ii, 0, verbose);
+	if (is_t5(adap->params.chip))
+		return fatal;
+
+	snprintf(name, sizeof(name), "MAC_PORT%u_PERR_INT_CAUSE_100G", port);
+	ii.cause_reg = T5_PORT_REG(port, MAC_PORT_PERR_INT_CAUSE_100G_A);
+	ii.enable_reg = T5_PORT_REG(port, MAC_PORT_PERR_INT_EN_100G_A);
+	fatal |= t4_handle_intr(adap, &ii, 0, verbose);
 
 	return fatal;
 }
 
+static bool pl_timeout_status(struct adapter *adap, int arg, bool verbose)
+{
+	/* a bus timeout is not fatal */
+	if (!verbose || !__ratelimit(&t4_intr_rs))
+		return false;
+
+	dev_warn(adap->pdev_dev, "    PL_TIMEOUT_STATUS 0x%08x 0x%08x\n",
+		 t4_read_reg(adap, PL_TIMEOUT_STATUS0_A),
+		 t4_read_reg(adap, PL_TIMEOUT_STATUS1_A));
+
+	return false;
+}
+
 /*
  * PL interrupt handler.
  */
@@ -5705,28 +6102,62 @@ static bool plpl_intr_handler(struct adapter *adap, int arg, bool verbose)
 		{ PLERR_F, "Module reserved access" },
 		{ 0 }
 	};
+	static const struct intr_action plpl_int_cause_actions[] = {
+		{ TIMEOUT_F, 0, pl_timeout_status },
+		{ 0 },
+	};
 	struct intr_info plpl_int_cause = {
 		.name = "PL_PL_INT_CAUSE",
 		.cause_reg = PL_PL_INT_CAUSE_A,
 		.enable_reg = PL_PL_INT_ENABLE_A,
-		.fatal = FATALPERR_F | PERRVFID_F,
+		.fatal = FATALPERR_F,
 		.details = NULL,
 		.actions = NULL,
 	};
 
-	if (is_t4(adap->params.chip))
+	if (is_t4(adap->params.chip)) {
+		plpl_int_cause.fatal |= PERRVFID_F;
 		plpl_int_cause.details = plpl_int_cause_fields;
-	else
+	} else {
 		plpl_int_cause.details = t5_plpl_int_cause_fields;
+		plpl_int_cause.actions = plpl_int_cause_actions;
+	}
 
 	return t4_handle_intr(adap, &plpl_int_cause, 0, verbose);
 }
 
+/*
+ * hma interrupt handler.
+ */
+static bool hma_intr_handler(struct adapter *adap, int idx, bool verbose)
+{
+	static const struct intr_details hma_int_cause_fields[] = {
+		{ GK_UF_INT_CAUSE_F, "Gatekeeper underflow" },
+		{ IDTF_INT_CAUSE_F, "Invalid descriptor fault" },
+		{ OTF_INT_CAUSE_F, "Offset translation fault" },
+		{ RTF_INT_CAUSE_F, "Region translation fault" },
+		{ PCIEMST_INT_CAUSE_F, "PCIe master access error" },
+		{ MAMST_INT_CAUSE_F, "MA master access error" },
+		{ PERR_INT_CAUSE_F, "FIFO parity error" },
+		{ 0 }
+	};
+	static const struct intr_info hma_int_cause = {
+		.name = "HMA_INT_CAUSE",
+		.cause_reg = HMA_INT_CAUSE_A,
+		.enable_reg = HMA_INT_ENABLE_A,
+		.fatal = 0xffff,
+		.details = hma_int_cause_fields,
+		.actions = NULL,
+	};
+
+	return t4_handle_intr(adap, &hma_int_cause, 0, verbose);
+}
+
 /*
  * Return the enabled causes of @ii.  With MSI/INTx this runs on every
  * interrupt, so skip the enable read when nothing is latched.
  */
-static u32 get_intr_ucause(struct adapter *adap, const struct intr_info *ii)
+static u32 get_perr_ucause(struct adapter *adap, const struct intr_info *ii)
 {
 	u32 cause;
 
@@ -5736,7 +6167,17 @@ static u32 get_intr_ucause(struct adapter *adap, const struct intr_info *ii)
 	return cause;
 }
 
-#define PF_INTR_MASK (PFSW_F)
+static uint32_t
+t4_perr_to_ic(struct adapter *adap, uint32_t perr)
+{
+	u32 mask;
+
+	if (adap->params.arch.nchan > 2)
+		mask = MAC0_F | MAC1_F | MAC2_F | MAC3_F;
+	else
+		mask = MAC0_F | MAC1_F;
+	return (perr & mask ? perr | mask : perr);
+}
 
 /**
  *	t4_slow_intr_handler - control path interrupt handler
@@ -5791,6 +6232,7 @@ int t4_slow_intr_handler(struct adapter *adap, bool verbose)
 	static const struct intr_action pl_int_cause_actions[] = {
 		{ ULP_TX_F, -1, ulptx_intr_handler },
 		{ SGE_F, -1, sge_intr_handler },
+		{ HMA_F, -1, hma_intr_handler },
 		{ CPL_SWITCH_F, -1, cplsw_intr_handler },
 		{ ULP_RX_F, -1, ulprx_intr_handler },
 		{ PM_RX_F, -1, pmrx_intr_handler },
@@ -5824,9 +6266,30 @@ int t4_slow_intr_handler(struct adapter *adap, bool verbose)
 		.details = pl_int_cause_fields,
 		.actions = pl_int_cause_actions,
 	};
-	if (!get_intr_ucause(adap, &pl_int_cause))
+	static const struct intr_info pl_perr_cause = {
+		.name = "PL_PERR_CAUSE",
+		.cause_reg = PL_PERR_CAUSE_A,
+		.enable_reg = PL_PERR_ENABLE_A,
+		.fatal = 0,	/* concentrator: the module handlers classify */
+		.skip_clear = 1,	/* cleared after the module handlers */
+		.details = pl_int_cause_fields,
+		.actions = NULL,
+	};
+	bool fatal = false;
+	u32 perr, pending;
+
+	/* Sample the enabled causes before the handlers below clear them. */
+	perr = get_perr_ucause(adap, &pl_perr_cause);
+	pending = perr | get_perr_ucause(adap, &pl_int_cause);
+	if (!pending)
 		return 0;
-	if (t4_handle_intr(adap, &pl_int_cause, 0, verbose))
+	fatal |= t4_handle_intr(adap, &pl_perr_cause, 0, verbose);
+	fatal |= t4_handle_intr(adap, &pl_int_cause,
+			t4_perr_to_ic(adap, perr), verbose);
+	t4_write_reg(adap, pl_perr_cause.cause_reg, perr);
+	(void)t4_read_reg(adap, pl_perr_cause.cause_reg);
+
+	if (fatal)
 		t4_fatal_err(adap);
 
 	return 1;
@@ -5849,19 +6312,30 @@ void t4_intr_enable(struct adapter *adapter)
 {
 	u32 val = 0;
 	u32 whoami = t4_read_reg(adapter, PL_WHOAMI_A);
-	u32 pf = CHELSIO_CHIP_VERSION(adapter->params.chip) <= CHELSIO_T5 ?
-			SOURCEPF_G(whoami) : T6_SOURCEPF_G(whoami);
+	u32 pf = (CHELSIO_CHIP_VERSION(adapter->params.chip) <= CHELSIO_T5
+		  ? SOURCEPF_G(whoami)
+		  : T6_SOURCEPF_G(whoami));
 
 	if (CHELSIO_CHIP_VERSION(adapter->params.chip) <= CHELSIO_T5)
 		val = ERR_DROPPED_DB_F | ERR_EGR_CTXT_PRIO_F | DBFIFO_HP_INT_F;
-	t4_write_reg(adapter, SGE_INT_ENABLE3_A, ERR_CPL_EXCEED_IQE_SIZE_F |
-		     ERR_INVALID_CIDX_INC_F | ERR_CPL_OPCODE_0_F |
-		     ERR_DATA_CPL_ON_HIGH_QID1_F | INGRESS_SIZE_ERR_F |
-		     ERR_DATA_CPL_ON_HIGH_QID0_F | ERR_BAD_DB_PIDX3_F |
-		     ERR_BAD_DB_PIDX2_F | ERR_BAD_DB_PIDX1_F |
-		     ERR_BAD_DB_PIDX0_F | ERR_ING_CTXT_PRIO_F |
-		     DBFIFO_LP_INT_F | EGRESS_SIZE_ERR_F | val);
-	t4_write_reg(adapter, MYPF_REG(PL_PF_INT_ENABLE_A), PF_INTR_MASK);
+	else
+		val = ERR_PCIE_ERROR0_F | ERR_PCIE_ERROR1_F | FATAL_WRE_LEN_F;
+
+	val |=	ERR_CPL_EXCEED_IQE_SIZE_F |
+		ERR_INVALID_CIDX_INC_F | ERR_CPL_OPCODE_0_F |
+		ERR_DATA_CPL_ON_HIGH_QID1_F | INGRESS_SIZE_ERR_F |
+		ERR_DATA_CPL_ON_HIGH_QID0_F | ERR_BAD_DB_PIDX3_F |
+		ERR_BAD_DB_PIDX2_F | ERR_BAD_DB_PIDX1_F |
+		ERR_BAD_DB_PIDX0_F | ERR_ING_CTXT_PRIO_F |
+		DBFIFO_LP_INT_F | EGRESS_SIZE_ERR_F;
+
+	t4_write_reg(adapter, SGE_INT_ENABLE3_A, val);
+	/*
+	 * Only the software interrupt: nothing acknowledges PFCIM (the per-PF
+	 * CIM_PF_HOST_INT_CAUSE), and the mailbox is polled.
+	 */
+	t4_write_reg(adapter, MYPF_REG(PL_PF_INT_ENABLE_A), PFSW_F);
+	t4_set_reg_field(adapter, PL_INT_ENABLE_A, SF_F | I2CM_F, 0);
 	t4_set_reg_field(adapter, PL_INT_MAP0_A, 0, 1 << pf);
 }
 
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
index 114d56c1446c..74fcfdaf0896 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
@@ -505,6 +505,137 @@
 #define EGRESS_SIZE_ERR_V(x) ((x) << EGRESS_SIZE_ERR_S)
 #define EGRESS_SIZE_ERR_F    EGRESS_SIZE_ERR_V(1U)
 
+#define SGE_INT_ENABLE4_A 0x10e0
+#define SGE_INT_CAUSE4_A	0x10dc
+
+#define ERR_BAD_UPFL_INC_CREDIT3_S    8
+#define ERR_BAD_UPFL_INC_CREDIT3_V(x) ((x) << ERR_BAD_UPFL_INC_CREDIT3_S)
+#define ERR_BAD_UPFL_INC_CREDIT3_F    ERR_BAD_UPFL_INC_CREDIT3_V(1U)
+
+#define ERR_BAD_UPFL_INC_CREDIT2_S    7
+#define ERR_BAD_UPFL_INC_CREDIT2_V(x) ((x) << ERR_BAD_UPFL_INC_CREDIT2_S)
+#define ERR_BAD_UPFL_INC_CREDIT2_F    ERR_BAD_UPFL_INC_CREDIT2_V(1U)
+
+#define ERR_BAD_UPFL_INC_CREDIT1_S    6
+#define ERR_BAD_UPFL_INC_CREDIT1_V(x) ((x) << ERR_BAD_UPFL_INC_CREDIT1_S)
+#define ERR_BAD_UPFL_INC_CREDIT1_F    ERR_BAD_UPFL_INC_CREDIT1_V(1U)
+
+#define ERR_BAD_UPFL_INC_CREDIT0_S    5
+#define ERR_BAD_UPFL_INC_CREDIT0_V(x) ((x) << ERR_BAD_UPFL_INC_CREDIT0_S)
+#define ERR_BAD_UPFL_INC_CREDIT0_F    ERR_BAD_UPFL_INC_CREDIT0_V(1U)
+
+#define ERR_PHYSADDR_LEN0_IDMA1_S    4
+#define ERR_PHYSADDR_LEN0_IDMA1_V(x) ((x) << ERR_PHYSADDR_LEN0_IDMA1_S)
+#define ERR_PHYSADDR_LEN0_IDMA1_F    ERR_PHYSADDR_LEN0_IDMA1_V(1U)
+
+#define ERR_PHYSADDR_LEN0_IDMA0_S    3
+#define ERR_PHYSADDR_LEN0_IDMA0_V(x) ((x) << ERR_PHYSADDR_LEN0_IDMA0_S)
+#define ERR_PHYSADDR_LEN0_IDMA0_F    ERR_PHYSADDR_LEN0_IDMA0_V(1U)
+
+#define ERR_FLM_INVALID_PKT_DROP1_S    2
+#define ERR_FLM_INVALID_PKT_DROP1_V(x) ((x) << ERR_FLM_INVALID_PKT_DROP1_S)
+#define ERR_FLM_INVALID_PKT_DROP1_F    ERR_FLM_INVALID_PKT_DROP1_V(1U)
+
+#define ERR_FLM_INVALID_PKT_DROP0_S    1
+#define ERR_FLM_INVALID_PKT_DROP0_V(x) ((x) << ERR_FLM_INVALID_PKT_DROP0_S)
+#define ERR_FLM_INVALID_PKT_DROP0_F    ERR_FLM_INVALID_PKT_DROP0_V(1U)
+
+#define ERR_UNEXPECTED_TIMER_S    0
+#define ERR_UNEXPECTED_TIMER_V(x) ((x) << ERR_UNEXPECTED_TIMER_S)
+#define ERR_UNEXPECTED_TIMER_F    ERR_UNEXPECTED_TIMER_V(1U)
+
+#define BAR2_EGRESS_LEN_OR_ADDR_ERR_S    29
+#define BAR2_EGRESS_LEN_OR_ADDR_ERR_V(x) ((x) << BAR2_EGRESS_LEN_OR_ADDR_ERR_S)
+#define BAR2_EGRESS_LEN_OR_ADDR_ERR_F    BAR2_EGRESS_LEN_OR_ADDR_ERR_V(1U)
+
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE1_S    28
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE1_V(x) ((x) << ERR_CPL_EXCEED_MAX_IQE_SIZE1_S)
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE1_F    ERR_CPL_EXCEED_MAX_IQE_SIZE1_V(1U)
+
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE0_S    27
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE0_V(x) ((x) << ERR_CPL_EXCEED_MAX_IQE_SIZE0_S)
+#define ERR_CPL_EXCEED_MAX_IQE_SIZE0_F    ERR_CPL_EXCEED_MAX_IQE_SIZE0_V(1U)
+
+#define ERR_WR_LEN_TOO_LARGE3_S    26
+#define ERR_WR_LEN_TOO_LARGE3_V(x) ((x) << ERR_WR_LEN_TOO_LARGE3_S)
+#define ERR_WR_LEN_TOO_LARGE3_F    ERR_WR_LEN_TOO_LARGE3_V(1U)
+
+#define ERR_WR_LEN_TOO_LARGE2_S    25
+#define ERR_WR_LEN_TOO_LARGE2_V(x) ((x) << ERR_WR_LEN_TOO_LARGE2_S)
+#define ERR_WR_LEN_TOO_LARGE2_F    ERR_WR_LEN_TOO_LARGE2_V(1U)
+
+#define ERR_WR_LEN_TOO_LARGE1_S    24
+#define ERR_WR_LEN_TOO_LARGE1_V(x) ((x) << ERR_WR_LEN_TOO_LARGE1_S)
+#define ERR_WR_LEN_TOO_LARGE1_F    ERR_WR_LEN_TOO_LARGE1_V(1U)
+
+#define ERR_WR_LEN_TOO_LARGE0_S    23
+#define ERR_WR_LEN_TOO_LARGE0_V(x) ((x) << ERR_WR_LEN_TOO_LARGE0_S)
+#define ERR_WR_LEN_TOO_LARGE0_F    ERR_WR_LEN_TOO_LARGE0_V(1U)
+
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL3_S    22
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL3_V(x) ((x) << ERR_LARGE_MINFETCH_WITH_TXCOAL3_S)
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL3_F    ERR_LARGE_MINFETCH_WITH_TXCOAL3_V(1U)
+
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL2_S    21
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL2_V(x) ((x) << ERR_LARGE_MINFETCH_WITH_TXCOAL2_S)
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL2_F    ERR_LARGE_MINFETCH_WITH_TXCOAL2_V(1U)
+
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL1_S    20
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL1_V(x) ((x) << ERR_LARGE_MINFETCH_WITH_TXCOAL1_S)
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL1_F    ERR_LARGE_MINFETCH_WITH_TXCOAL1_V(1U)
+
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL0_S    19
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL0_V(x) ((x) << ERR_LARGE_MINFETCH_WITH_TXCOAL0_S)
+#define ERR_LARGE_MINFETCH_WITH_TXCOAL0_F    ERR_LARGE_MINFETCH_WITH_TXCOAL0_V(1U)
+
+#define COAL_WITH_HP_DISABLE_ERR_S    18
+#define COAL_WITH_HP_DISABLE_ERR_V(x) ((x) << COAL_WITH_HP_DISABLE_ERR_S)
+#define COAL_WITH_HP_DISABLE_ERR_F    COAL_WITH_HP_DISABLE_ERR_V(1U)
+
+#define BAR2_EGRESS_COAL0_ERR_S    17
+#define BAR2_EGRESS_COAL0_ERR_V(x) ((x) << BAR2_EGRESS_COAL0_ERR_S)
+#define BAR2_EGRESS_COAL0_ERR_F    BAR2_EGRESS_COAL0_ERR_V(1U)
+
+#define BAR2_EGRESS_SIZE_ERR_S    16
+#define BAR2_EGRESS_SIZE_ERR_V(x) ((x) << BAR2_EGRESS_SIZE_ERR_S)
+#define BAR2_EGRESS_SIZE_ERR_F    BAR2_EGRESS_SIZE_ERR_V(1U)
+
+#define FLM_PC_RSP_ERR_S    15
+#define FLM_PC_RSP_ERR_V(x) ((x) << FLM_PC_RSP_ERR_S)
+#define FLM_PC_RSP_ERR_F    FLM_PC_RSP_ERR_V(1U)
+
+#define ERR_RX_CPL_PACKET_SIZE1_S    10
+#define ERR_RX_CPL_PACKET_SIZE1_V(x) ((x) << ERR_RX_CPL_PACKET_SIZE1_S)
+#define ERR_RX_CPL_PACKET_SIZE1_F    ERR_RX_CPL_PACKET_SIZE1_V(1U)
+
+#define ERR_RX_CPL_PACKET_SIZE0_S    9
+#define ERR_RX_CPL_PACKET_SIZE0_V(x) ((x) << ERR_RX_CPL_PACKET_SIZE0_S)
+#define ERR_RX_CPL_PACKET_SIZE0_F    ERR_RX_CPL_PACKET_SIZE0_V(1U)
+
+#define ERR_ISHIFT_UR1_S    31
+#define ERR_ISHIFT_UR1_V(x) ((x) << ERR_ISHIFT_UR1_S)
+#define ERR_ISHIFT_UR1_F    ERR_ISHIFT_UR1_V(1U)
+
+#define ERR_ISHIFT_UR0_S    30
+#define ERR_ISHIFT_UR0_V(x) ((x) << ERR_ISHIFT_UR0_S)
+#define ERR_ISHIFT_UR0_F    ERR_ISHIFT_UR0_V(1U)
+
+#define ERR_TH3_MAX_FETCH_S    14
+#define ERR_TH3_MAX_FETCH_V(x) ((x) << ERR_TH3_MAX_FETCH_S)
+#define ERR_TH3_MAX_FETCH_F    ERR_TH3_MAX_FETCH_V(1U)
+
+#define ERR_TH2_MAX_FETCH_S    13
+#define ERR_TH2_MAX_FETCH_V(x) ((x) << ERR_TH2_MAX_FETCH_S)
+#define ERR_TH2_MAX_FETCH_F    ERR_TH2_MAX_FETCH_V(1U)
+
+#define ERR_TH1_MAX_FETCH_S    12
+#define ERR_TH1_MAX_FETCH_V(x) ((x) << ERR_TH1_MAX_FETCH_S)
+#define ERR_TH1_MAX_FETCH_F    ERR_TH1_MAX_FETCH_V(1U)
+
+#define ERR_TH0_MAX_FETCH_S    11
+#define ERR_TH0_MAX_FETCH_V(x) ((x) << ERR_TH0_MAX_FETCH_S)
+#define ERR_TH0_MAX_FETCH_F    ERR_TH0_MAX_FETCH_V(1U)
+
 #define SGE_INT_ENABLE5_A 0x1110
 #define SGE_INT_CAUSE5_A        0x110c
 
@@ -636,6 +767,81 @@
 #define PERR_IDMA_SWITCH_OUTPUT_FIFO0_V(x) ((x) << PERR_IDMA_SWITCH_OUTPUT_FIFO0_S)
 #define PERR_IDMA_SWITCH_OUTPUT_FIFO0_F    PERR_IDMA_SWITCH_OUTPUT_FIFO0_V(1U)
 
+#define SGE_INT_ENABLE6_A 0x112c
+#define SGE_INT_CAUSE6_A	0x1128
+
+#define FATAL_TAG_MISMATCH_S    13
+#define FATAL_TAG_MISMATCH_V(x) ((x) << FATAL_TAG_MISMATCH_S)
+#define FATAL_TAG_MISMATCH_F    FATAL_TAG_MISMATCH_V(1U)
+
+#define FATAL_ENQ_CTL_RDY_S    12
+#define FATAL_ENQ_CTL_RDY_V(x) ((x) << FATAL_ENQ_CTL_RDY_S)
+#define FATAL_ENQ_CTL_RDY_F    FATAL_ENQ_CTL_RDY_V(1U)
+
+#define ERR_DB_SYNC_S    21
+#define ERR_DB_SYNC_V(x) ((x) << ERR_DB_SYNC_S)
+#define ERR_DB_SYNC_F    ERR_DB_SYNC_V(1U)
+
+#define ERR_GTS_SYNC_S    20
+#define ERR_GTS_SYNC_V(x) ((x) << ERR_GTS_SYNC_S)
+#define ERR_GTS_SYNC_F    ERR_GTS_SYNC_V(1U)
+
+#define FATAL_LARGE_COAL_S    19
+#define FATAL_LARGE_COAL_V(x) ((x) << FATAL_LARGE_COAL_S)
+#define FATAL_LARGE_COAL_F    FATAL_LARGE_COAL_V(1U)
+
+#define PL_BAR2_FRM_ERR_S    18
+#define PL_BAR2_FRM_ERR_V(x) ((x) << PL_BAR2_FRM_ERR_S)
+#define PL_BAR2_FRM_ERR_F    PL_BAR2_FRM_ERR_V(1U)
+
+#define SILENT_DROP_TX_COAL_S    17
+#define SILENT_DROP_TX_COAL_V(x) ((x) << SILENT_DROP_TX_COAL_S)
+#define SILENT_DROP_TX_COAL_F    SILENT_DROP_TX_COAL_V(1U)
+
+#define ERR_INV_CTXT4_S    16
+#define ERR_INV_CTXT4_V(x) ((x) << ERR_INV_CTXT4_S)
+#define ERR_INV_CTXT4_F    ERR_INV_CTXT4_V(1U)
+
+#define ERR_BAD_DB_PIDX4_S    15
+#define ERR_BAD_DB_PIDX4_V(x) ((x) << ERR_BAD_DB_PIDX4_S)
+#define ERR_BAD_DB_PIDX4_F    ERR_BAD_DB_PIDX4_V(1U)
+
+#define ERR_BAD_UPFL_INC_CREDIT4_S    14
+#define ERR_BAD_UPFL_INC_CREDIT4_V(x) ((x) << ERR_BAD_UPFL_INC_CREDIT4_S)
+#define ERR_BAD_UPFL_INC_CREDIT4_F    ERR_BAD_UPFL_INC_CREDIT4_V(1U)
+
+#define ERR_PC_RSP_LEN3_S    11
+#define ERR_PC_RSP_LEN3_V(x) ((x) << ERR_PC_RSP_LEN3_S)
+#define ERR_PC_RSP_LEN3_F    ERR_PC_RSP_LEN3_V(1U)
+
+#define ERR_PC_RSP_LEN2_S    10
+#define ERR_PC_RSP_LEN2_V(x) ((x) << ERR_PC_RSP_LEN2_S)
+#define ERR_PC_RSP_LEN2_F    ERR_PC_RSP_LEN2_V(1U)
+
+#define ERR_PC_RSP_LEN1_S    9
+#define ERR_PC_RSP_LEN1_V(x) ((x) << ERR_PC_RSP_LEN1_S)
+#define ERR_PC_RSP_LEN1_F    ERR_PC_RSP_LEN1_V(1U)
+
+#define ERR_PC_RSP_LEN0_S    8
+#define ERR_PC_RSP_LEN0_V(x) ((x) << ERR_PC_RSP_LEN0_S)
+#define ERR_PC_RSP_LEN0_F    ERR_PC_RSP_LEN0_V(1U)
+
+#define FATAL_ENQ2LL_VLD_S    7
+#define FATAL_ENQ2LL_VLD_V(x) ((x) << FATAL_ENQ2LL_VLD_S)
+#define FATAL_ENQ2LL_VLD_F    FATAL_ENQ2LL_VLD_V(1U)
+
+#define FATAL_LL_EMPTY_S    6
+#define FATAL_LL_EMPTY_V(x) ((x) << FATAL_LL_EMPTY_S)
+#define FATAL_LL_EMPTY_F    FATAL_LL_EMPTY_V(1U)
+
+#define FATAL_OFF_WDENQ_S    5
+#define FATAL_OFF_WDENQ_V(x) ((x) << FATAL_OFF_WDENQ_S)
+#define FATAL_OFF_WDENQ_F    FATAL_OFF_WDENQ_V(1U)
+
+#define FATAL_DEQ_S    0
+#define FATAL_DEQ_V(x) ((x) << FATAL_DEQ_S)
+#define FATAL_DEQ_F    FATAL_DEQ_V(1U)
+
 #define ERR_TIMER_ABOVE_MAX_QID_S    23
 #define ERR_TIMER_ABOVE_MAX_QID_V(x) ((x) << ERR_TIMER_ABOVE_MAX_QID_S)
 #define ERR_TIMER_ABOVE_MAX_QID_F    ERR_TIMER_ABOVE_MAX_QID_V(1U)
@@ -1179,6 +1385,26 @@
  */
 #define PCIE_STATIC_SPARE2_A	0x5bfc
 
+/* registers for module MC */
+#define MC_PAR_ENABLE_A 0x750c
+#define MC_PAR_CAUSE_A 0x7510
+
+#define ECC_UE_PAR_CAUSE_S    3
+#define ECC_UE_PAR_CAUSE_V(x) ((x) << ECC_UE_PAR_CAUSE_S)
+#define ECC_UE_PAR_CAUSE_F    ECC_UE_PAR_CAUSE_V(1U)
+
+#define ECC_CE_PAR_CAUSE_S    2
+#define ECC_CE_PAR_CAUSE_V(x) ((x) << ECC_CE_PAR_CAUSE_S)
+#define ECC_CE_PAR_CAUSE_F    ECC_CE_PAR_CAUSE_V(1U)
+
+#define FIFOR_PAR_CAUSE_S    1
+#define FIFOR_PAR_CAUSE_V(x) ((x) << FIFOR_PAR_CAUSE_S)
+#define FIFOR_PAR_CAUSE_F    FIFOR_PAR_CAUSE_V(1U)
+
+#define RDATA_FIFOR_PAR_CAUSE_S    0
+#define RDATA_FIFOR_PAR_CAUSE_V(x) ((x) << RDATA_FIFOR_PAR_CAUSE_S)
+#define RDATA_FIFOR_PAR_CAUSE_F    RDATA_FIFOR_PAR_CAUSE_V(1U)
+
 #define MC_INT_ENABLE_A 0x7514
 #define MC_INT_CAUSE_A		0x7518
 
@@ -1349,6 +1575,11 @@
 #define ARB4_PAR_RDQUEUE_ERROR_V(x) ((x) << ARB4_PAR_RDQUEUE_ERROR_S)
 #define ARB4_PAR_RDQUEUE_ERROR_F    ARB4_PAR_RDQUEUE_ERROR_V(1U)
 
+#define MA_WRITE_TIMEOUT_ERROR_ENABLE_A 0x78d4
+#define MA_WRITE_TIMEOUT_ERROR_STATUS_A 0x78d8
+#define MA_READ_TIMEOUT_ERROR_ENABLE_A 0x78dc
+#define MA_READ_TIMEOUT_ERROR_STATUS_A 0x78e0
+
 /* registers for module EDC_0 */
 #define EDC_0_BASE_ADDR                0x7900
 
@@ -1956,6 +2187,158 @@
 
 #define TP_MIB_RQE_DFR_PKT_A	0x64
 
+#define ULP_TX_INT_ENABLE_2_A 0x8e7c
+#define ULP_TX_INT_CAUSE_2_A 0x8e80
+
+#define FSO_HDR_SRAM_PERR_SET3_S    7
+#define FSO_HDR_SRAM_PERR_SET3_V(x) ((x) << FSO_HDR_SRAM_PERR_SET3_S)
+#define FSO_HDR_SRAM_PERR_SET3_F    FSO_HDR_SRAM_PERR_SET3_V(1U)
+
+#define FSO_HDR_SRAM_PERR_SET2_S    6
+#define FSO_HDR_SRAM_PERR_SET2_V(x) ((x) << FSO_HDR_SRAM_PERR_SET2_S)
+#define FSO_HDR_SRAM_PERR_SET2_F    FSO_HDR_SRAM_PERR_SET2_V(1U)
+
+#define FSO_HDR_SRAM_PERR_SET1_S    5
+#define FSO_HDR_SRAM_PERR_SET1_V(x) ((x) << FSO_HDR_SRAM_PERR_SET1_S)
+#define FSO_HDR_SRAM_PERR_SET1_F    FSO_HDR_SRAM_PERR_SET1_V(1U)
+
+#define FSO_HDR_SRAM_PERR_SET0_S    4
+#define FSO_HDR_SRAM_PERR_SET0_V(x) ((x) << FSO_HDR_SRAM_PERR_SET0_S)
+#define FSO_HDR_SRAM_PERR_SET0_F    FSO_HDR_SRAM_PERR_SET0_V(1U)
+
+#define T10_PI_SRAM_PERR_SET3_S    3
+#define T10_PI_SRAM_PERR_SET3_V(x) ((x) << T10_PI_SRAM_PERR_SET3_S)
+#define T10_PI_SRAM_PERR_SET3_F    T10_PI_SRAM_PERR_SET3_V(1U)
+
+#define T10_PI_SRAM_PERR_SET2_S    2
+#define T10_PI_SRAM_PERR_SET2_V(x) ((x) << T10_PI_SRAM_PERR_SET2_S)
+#define T10_PI_SRAM_PERR_SET2_F    T10_PI_SRAM_PERR_SET2_V(1U)
+
+#define T10_PI_SRAM_PERR_SET1_S    1
+#define T10_PI_SRAM_PERR_SET1_V(x) ((x) << T10_PI_SRAM_PERR_SET1_S)
+#define T10_PI_SRAM_PERR_SET1_F    T10_PI_SRAM_PERR_SET1_V(1U)
+
+#define T10_PI_SRAM_PERR_SET0_S    0
+#define T10_PI_SRAM_PERR_SET0_V(x) ((x) << T10_PI_SRAM_PERR_SET0_S)
+#define T10_PI_SRAM_PERR_SET0_F    T10_PI_SRAM_PERR_SET0_V(1U)
+
+#define EDMA_IN_FIFO_PERR_SET3_S    31
+#define EDMA_IN_FIFO_PERR_SET3_V(x) ((x) << EDMA_IN_FIFO_PERR_SET3_S)
+#define EDMA_IN_FIFO_PERR_SET3_F    EDMA_IN_FIFO_PERR_SET3_V(1U)
+
+#define EDMA_IN_FIFO_PERR_SET2_S    30
+#define EDMA_IN_FIFO_PERR_SET2_V(x) ((x) << EDMA_IN_FIFO_PERR_SET2_S)
+#define EDMA_IN_FIFO_PERR_SET2_F    EDMA_IN_FIFO_PERR_SET2_V(1U)
+
+#define EDMA_IN_FIFO_PERR_SET1_S    29
+#define EDMA_IN_FIFO_PERR_SET1_V(x) ((x) << EDMA_IN_FIFO_PERR_SET1_S)
+#define EDMA_IN_FIFO_PERR_SET1_F    EDMA_IN_FIFO_PERR_SET1_V(1U)
+
+#define EDMA_IN_FIFO_PERR_SET0_S    28
+#define EDMA_IN_FIFO_PERR_SET0_V(x) ((x) << EDMA_IN_FIFO_PERR_SET0_S)
+#define EDMA_IN_FIFO_PERR_SET0_F    EDMA_IN_FIFO_PERR_SET0_V(1U)
+
+#define ALIGN_CTL_FIFO_PERR_SET3_S    27
+#define ALIGN_CTL_FIFO_PERR_SET3_V(x) ((x) << ALIGN_CTL_FIFO_PERR_SET3_S)
+#define ALIGN_CTL_FIFO_PERR_SET3_F    ALIGN_CTL_FIFO_PERR_SET3_V(1U)
+
+#define ALIGN_CTL_FIFO_PERR_SET2_S    26
+#define ALIGN_CTL_FIFO_PERR_SET2_V(x) ((x) << ALIGN_CTL_FIFO_PERR_SET2_S)
+#define ALIGN_CTL_FIFO_PERR_SET2_F    ALIGN_CTL_FIFO_PERR_SET2_V(1U)
+
+#define ALIGN_CTL_FIFO_PERR_SET1_S    25
+#define ALIGN_CTL_FIFO_PERR_SET1_V(x) ((x) << ALIGN_CTL_FIFO_PERR_SET1_S)
+#define ALIGN_CTL_FIFO_PERR_SET1_F    ALIGN_CTL_FIFO_PERR_SET1_V(1U)
+
+#define ALIGN_CTL_FIFO_PERR_SET0_S    24
+#define ALIGN_CTL_FIFO_PERR_SET0_V(x) ((x) << ALIGN_CTL_FIFO_PERR_SET0_S)
+#define ALIGN_CTL_FIFO_PERR_SET0_F    ALIGN_CTL_FIFO_PERR_SET0_V(1U)
+
+#define SGE_FIFO_PERR_SET3_S    23
+#define SGE_FIFO_PERR_SET3_V(x) ((x) << SGE_FIFO_PERR_SET3_S)
+#define SGE_FIFO_PERR_SET3_F    SGE_FIFO_PERR_SET3_V(1U)
+
+#define SGE_FIFO_PERR_SET2_S    22
+#define SGE_FIFO_PERR_SET2_V(x) ((x) << SGE_FIFO_PERR_SET2_S)
+#define SGE_FIFO_PERR_SET2_F    SGE_FIFO_PERR_SET2_V(1U)
+
+#define SGE_FIFO_PERR_SET1_S    21
+#define SGE_FIFO_PERR_SET1_V(x) ((x) << SGE_FIFO_PERR_SET1_S)
+#define SGE_FIFO_PERR_SET1_F    SGE_FIFO_PERR_SET1_V(1U)
+
+#define SGE_FIFO_PERR_SET0_S    20
+#define SGE_FIFO_PERR_SET0_V(x) ((x) << SGE_FIFO_PERR_SET0_S)
+#define SGE_FIFO_PERR_SET0_F    SGE_FIFO_PERR_SET0_V(1U)
+
+#define STAG_FIFO_PERR_SET3_S    19
+#define STAG_FIFO_PERR_SET3_V(x) ((x) << STAG_FIFO_PERR_SET3_S)
+#define STAG_FIFO_PERR_SET3_F    STAG_FIFO_PERR_SET3_V(1U)
+
+#define STAG_FIFO_PERR_SET2_S    18
+#define STAG_FIFO_PERR_SET2_V(x) ((x) << STAG_FIFO_PERR_SET2_S)
+#define STAG_FIFO_PERR_SET2_F    STAG_FIFO_PERR_SET2_V(1U)
+
+#define STAG_FIFO_PERR_SET1_S    17
+#define STAG_FIFO_PERR_SET1_V(x) ((x) << STAG_FIFO_PERR_SET1_S)
+#define STAG_FIFO_PERR_SET1_F    STAG_FIFO_PERR_SET1_V(1U)
+
+#define STAG_FIFO_PERR_SET0_S    16
+#define STAG_FIFO_PERR_SET0_V(x) ((x) << STAG_FIFO_PERR_SET0_S)
+#define STAG_FIFO_PERR_SET0_F    STAG_FIFO_PERR_SET0_V(1U)
+
+#define MAP_FIFO_PERR_SET3_S    15
+#define MAP_FIFO_PERR_SET3_V(x) ((x) << MAP_FIFO_PERR_SET3_S)
+#define MAP_FIFO_PERR_SET3_F    MAP_FIFO_PERR_SET3_V(1U)
+
+#define MAP_FIFO_PERR_SET2_S    14
+#define MAP_FIFO_PERR_SET2_V(x) ((x) << MAP_FIFO_PERR_SET2_S)
+#define MAP_FIFO_PERR_SET2_F    MAP_FIFO_PERR_SET2_V(1U)
+
+#define MAP_FIFO_PERR_SET1_S    13
+#define MAP_FIFO_PERR_SET1_V(x) ((x) << MAP_FIFO_PERR_SET1_S)
+#define MAP_FIFO_PERR_SET1_F    MAP_FIFO_PERR_SET1_V(1U)
+
+#define MAP_FIFO_PERR_SET0_S    12
+#define MAP_FIFO_PERR_SET0_V(x) ((x) << MAP_FIFO_PERR_SET0_S)
+#define MAP_FIFO_PERR_SET0_F    MAP_FIFO_PERR_SET0_V(1U)
+
+#define DMA_FIFO_PERR_SET3_S    11
+#define DMA_FIFO_PERR_SET3_V(x) ((x) << DMA_FIFO_PERR_SET3_S)
+#define DMA_FIFO_PERR_SET3_F    DMA_FIFO_PERR_SET3_V(1U)
+
+#define DMA_FIFO_PERR_SET2_S    10
+#define DMA_FIFO_PERR_SET2_V(x) ((x) << DMA_FIFO_PERR_SET2_S)
+#define DMA_FIFO_PERR_SET2_F    DMA_FIFO_PERR_SET2_V(1U)
+
+#define DMA_FIFO_PERR_SET1_S    9
+#define DMA_FIFO_PERR_SET1_V(x) ((x) << DMA_FIFO_PERR_SET1_S)
+#define DMA_FIFO_PERR_SET1_F    DMA_FIFO_PERR_SET1_V(1U)
+
+#define DMA_FIFO_PERR_SET0_S    8
+#define DMA_FIFO_PERR_SET0_V(x) ((x) << DMA_FIFO_PERR_SET0_S)
+#define DMA_FIFO_PERR_SET0_F    DMA_FIFO_PERR_SET0_V(1U)
+
+/* T5 only: bits 12:8 of ULP_TX_INT_CAUSE_2 */
+#define SMARBT2ULP_DATA_PERR_SET_S    12
+#define SMARBT2ULP_DATA_PERR_SET_V(x) ((x) << SMARBT2ULP_DATA_PERR_SET_S)
+#define SMARBT2ULP_DATA_PERR_SET_F    SMARBT2ULP_DATA_PERR_SET_V(1U)
+
+#define ULP2TP_DATA_PERR_SET_S    11
+#define ULP2TP_DATA_PERR_SET_V(x) ((x) << ULP2TP_DATA_PERR_SET_S)
+#define ULP2TP_DATA_PERR_SET_F    ULP2TP_DATA_PERR_SET_V(1U)
+
+#define MA2ULP_DATA_PERR_SET_S    10
+#define MA2ULP_DATA_PERR_SET_V(x) ((x) << MA2ULP_DATA_PERR_SET_S)
+#define MA2ULP_DATA_PERR_SET_F    MA2ULP_DATA_PERR_SET_V(1U)
+
+#define SGE2ULP_DATA_PERR_SET_S    9
+#define SGE2ULP_DATA_PERR_SET_V(x) ((x) << SGE2ULP_DATA_PERR_SET_S)
+#define SGE2ULP_DATA_PERR_SET_F    SGE2ULP_DATA_PERR_SET_V(1U)
+
+#define CIM2ULP_DATA_PERR_SET_S    8
+#define CIM2ULP_DATA_PERR_SET_V(x) ((x) << CIM2ULP_DATA_PERR_SET_S)
+#define CIM2ULP_DATA_PERR_SET_F    CIM2ULP_DATA_PERR_SET_V(1U)
+
 #define ULP_TX_INT_ENABLE_A 0x8dc8
 #define ULP_TX_INT_CAUSE_A	0x8dcc
 
@@ -2077,6 +2460,8 @@
 #define ULP_TX_PBL_ULIMIT_A	0x8de0
 #define ULP_TX_ERR_TABLE_BASE_A 0x8e04
 
+#define PM_TX_DBG_STAT0_A 0x1002c
+
 #define PM_TX_INT_ENABLE_A 0x8ff8
 #define PM_TX_INT_CAUSE_A 0x8ffc
 
@@ -2390,6 +2775,13 @@
 #define TPFIFO_M    0xfU
 #define TPFIFO_V(x) ((x) << TPFIFO_S)
 
+#define MPS_STAT_INT_ENABLE_A 0x9608
+#define MPS_STAT_INT_CAUSE_A 0x960c
+
+#define PLREADSYNCERR_S    0
+#define PLREADSYNCERR_V(x) ((x) << PLREADSYNCERR_S)
+#define PLREADSYNCERR_F    PLREADSYNCERR_V(1U)
+
 #define MPS_STAT_PERR_INT_ENABLE_SRAM_A 0x9610
 #define MPS_STAT_PERR_INT_CAUSE_SRAM_A		0x9614
 
@@ -2430,6 +2822,18 @@
 #define MPS_STAT_RX_BG_2_LB_TRUNC_FRAME_H 0x96b4
 #define MPS_STAT_RX_BG_3_LB_TRUNC_FRAME_L 0x96b8
 #define MPS_STAT_RX_BG_3_LB_TRUNC_FRAME_H 0x96bc
+#define MPS_STAT_PERR_INT_ENABLE_SRAM1_A 0x96c0
+#define MPS_STAT_PERR_INT_CAUSE_SRAM1_A 0x96c4
+
+#define RXVF_CERR_S    12
+#define RXVF_CERR_V(x) ((x) << RXVF_CERR_S)
+#define RXVF_CERR_M    0xfU
+#define RXVF_CERR_G(x) (((x) >> RXVF_CERR_S) & RXVF_CERR_M)
+
+#define TXVF_CERR_S    8
+#define TXVF_CERR_V(x) ((x) << TXVF_CERR_S)
+#define TXVF_CERR_M    0xfU
+#define TXVF_CERR_G(x) (((x) >> TXVF_CERR_S) & TXVF_CERR_M)
 
 #define MPS_TRC_CFG_A 0x9800
 
@@ -2989,6 +3393,74 @@
 #define MATCHSRAM_F    MATCHSRAM_V(1U)
 
 #define MPS_RX_PERR_INT_ENABLE_A 0x11078
+#define MPS_RX_FUNC_INT_CAUSE_A 0x11084
+
+#define SE_CNT_ERR_INT_S    15
+#define SE_CNT_ERR_INT_V(x) ((x) << SE_CNT_ERR_INT_S)
+#define SE_CNT_ERR_INT_F    SE_CNT_ERR_INT_V(1U)
+
+#define FRM_ERR_INT_S    14
+#define FRM_ERR_INT_V(x) ((x) << FRM_ERR_INT_S)
+#define FRM_ERR_INT_F    FRM_ERR_INT_V(1U)
+
+#define LEN_ERR_INT_S    13
+#define LEN_ERR_INT_V(x) ((x) << LEN_ERR_INT_S)
+#define LEN_ERR_INT_F    LEN_ERR_INT_V(1U)
+
+#define INT_ERR_INT_S    8
+#define INT_ERR_INT_V(x) ((x) << INT_ERR_INT_S)
+#define INT_ERR_INT_M    0x1fU
+#define INT_ERR_INT_G(x) (((x) >> INT_ERR_INT_S) & INT_ERR_INT_M)
+
+#define PG_TH_INT7_S    7
+#define PG_TH_INT7_V(x) ((x) << PG_TH_INT7_S)
+#define PG_TH_INT7_F    PG_TH_INT7_V(1U)
+
+#define PG_TH_INT6_S    6
+#define PG_TH_INT6_V(x) ((x) << PG_TH_INT6_S)
+#define PG_TH_INT6_F    PG_TH_INT6_V(1U)
+
+#define PG_TH_INT5_S    5
+#define PG_TH_INT5_V(x) ((x) << PG_TH_INT5_S)
+#define PG_TH_INT5_F    PG_TH_INT5_V(1U)
+
+#define PG_TH_INT4_S    4
+#define PG_TH_INT4_V(x) ((x) << PG_TH_INT4_S)
+#define PG_TH_INT4_F    PG_TH_INT4_V(1U)
+
+#define PG_TH_INT3_S    3
+#define PG_TH_INT3_V(x) ((x) << PG_TH_INT3_S)
+#define PG_TH_INT3_F    PG_TH_INT3_V(1U)
+
+#define PG_TH_INT2_S    2
+#define PG_TH_INT2_V(x) ((x) << PG_TH_INT2_S)
+#define PG_TH_INT2_F    PG_TH_INT2_V(1U)
+
+#define PG_TH_INT1_S    1
+#define PG_TH_INT1_V(x) ((x) << PG_TH_INT1_S)
+#define PG_TH_INT1_F    PG_TH_INT1_V(1U)
+
+#define PG_TH_INT0_S    0
+#define PG_TH_INT0_V(x) ((x) << PG_TH_INT0_S)
+#define PG_TH_INT0_F    PG_TH_INT0_V(1U)
+
+#define MTU_ERR3_S    19
+#define MTU_ERR3_V(x) ((x) << MTU_ERR3_S)
+#define MTU_ERR3_F    MTU_ERR3_V(1U)
+
+#define MTU_ERR2_S    18
+#define MTU_ERR2_V(x) ((x) << MTU_ERR2_S)
+#define MTU_ERR2_F    MTU_ERR2_V(1U)
+
+#define MTU_ERR1_S    17
+#define MTU_ERR1_V(x) ((x) << MTU_ERR1_S)
+#define MTU_ERR1_F    MTU_ERR1_V(1U)
+
+#define MTU_ERR0_S    16
+#define MTU_ERR0_V(x) ((x) << MTU_ERR0_S)
+#define MTU_ERR0_F    MTU_ERR0_V(1U)
+
+#define MPS_RX_FUNC_INT_ENABLE_A 0x11088
 
 #define MPS_RX_PG_RSV0_A 0x11010
 #define MPS_RX_PG_RSV4_A 0x11020
@@ -3460,6 +3932,45 @@
 #define ULP_RX_TLS_KEY_LLIMIT_A 0x192ac
 #define ULP_RX_TLS_KEY_ULIMIT_A 0x192b0
 
+#define ULP_RX_INT_ENABLE_2_A 0x1926c
+#define ULP_RX_INT_CAUSE_2_A 0x19270
+
+#define ULPRX2MA_INTFPERR_S    8
+#define ULPRX2MA_INTFPERR_V(x) ((x) << ULPRX2MA_INTFPERR_S)
+#define ULPRX2MA_INTFPERR_F    ULPRX2MA_INTFPERR_V(1U)
+
+#define ALN_SDC_ERR_1_S    7
+#define ALN_SDC_ERR_1_V(x) ((x) << ALN_SDC_ERR_1_S)
+#define ALN_SDC_ERR_1_F    ALN_SDC_ERR_1_V(1U)
+
+#define ALN_SDC_ERR_0_S    6
+#define ALN_SDC_ERR_0_V(x) ((x) << ALN_SDC_ERR_0_S)
+#define ALN_SDC_ERR_0_F    ALN_SDC_ERR_0_V(1U)
+
+#define PF_UNTAGGED_TPT_1_S    5
+#define PF_UNTAGGED_TPT_1_V(x) ((x) << PF_UNTAGGED_TPT_1_S)
+#define PF_UNTAGGED_TPT_1_F    PF_UNTAGGED_TPT_1_V(1U)
+
+#define PF_UNTAGGED_TPT_0_S    4
+#define PF_UNTAGGED_TPT_0_V(x) ((x) << PF_UNTAGGED_TPT_0_S)
+#define PF_UNTAGGED_TPT_0_F    PF_UNTAGGED_TPT_0_V(1U)
+
+#define PF_PBL_1_S    3
+#define PF_PBL_1_V(x) ((x) << PF_PBL_1_S)
+#define PF_PBL_1_F    PF_PBL_1_V(1U)
+
+#define PF_PBL_0_S    2
+#define PF_PBL_0_V(x) ((x) << PF_PBL_0_S)
+#define PF_PBL_0_F    PF_PBL_0_V(1U)
+
+#define DDP_HINT_1_S    1
+#define DDP_HINT_1_V(x) ((x) << DDP_HINT_1_S)
+#define DDP_HINT_1_F    DDP_HINT_1_V(1U)
+
+#define DDP_HINT_0_S    0
+#define DDP_HINT_0_V(x) ((x) << DDP_HINT_0_S)
+#define DDP_HINT_0_F    DDP_HINT_0_V(1U)
+
 #define HPZ3_S    24
 #define HPZ3_V(x) ((x) << HPZ3_S)
 
@@ -3511,6 +4022,7 @@
 #define PL_PF_CTL_A 0x3c8
 
 #define PL_WHOAMI_A 0x19400
+#define PL_PERR_CAUSE_A 0x19404
 
 #define UART_S    28
 #define UART_V(x) ((x) << UART_S)
@@ -3636,6 +4148,7 @@
 #define T6_SOURCEPF_M    0x7U
 #define T6_SOURCEPF_G(x) (((x) >> T6_SOURCEPF_S) & T6_SOURCEPF_M)
 
+#define PL_PERR_ENABLE_A 0x19408
 #define PL_INT_ENABLE_A 0x19410
 #define PL_INT_CAUSE_A 0x1940c
 
@@ -3968,6 +4481,11 @@
 
 #define MAC_PORT_INT_CAUSE_A 0x8dc
 
+#define MAC_PORT_PERR_INT_EN_A 0x8e0
+#define MAC_PORT_PERR_INT_CAUSE_A 0x8e4
+#define MAC_PORT_PERR_INT_EN_100G_A 0x884
+#define MAC_PORT_PERR_INT_CAUSE_100G_A 0x888
+
 #define XGMAC_PORT_INT_EN_A 0x10d8
 #define XGMAC_PORT_INT_CAUSE_A 0x10dc
 
@@ -4036,8 +4554,14 @@
 #define PL_VF_WHOAMI_A 0x0
 #define PL_VF_REVISION_A 0x8
 
+#define PL_TIMEOUT_STATUS0_A 0x194f4
+#define PL_TIMEOUT_STATUS1_A 0x194f8
+
 /* registers for module CRYPTO_KEY */
 
+#define MC_P_PAR_ENABLE_A 0x4130c
+#define MC_P_PAR_CAUSE_A 0x41310
+
 /* registers for module CIM */
 #define CIM_HOST_ACC_CTRL_A	0x7b50
 #define CIM_HOST_ACC_DATA_A	0x7b54
@@ -4188,4 +4712,31 @@
 #define QUENUMSELECT_S    0
 #define QUENUMSELECT_V(x) ((x) << QUENUMSELECT_S)
 
+#define HMA_INT_ENABLE_A 0x51304
+#define HMA_INT_CAUSE_A 0x51308
+
+#define GK_UF_INT_CAUSE_S    6
+#define GK_UF_INT_CAUSE_V(x) ((x) << GK_UF_INT_CAUSE_S)
+#define GK_UF_INT_CAUSE_F    GK_UF_INT_CAUSE_V(1U)
+
+#define IDTF_INT_CAUSE_S    5
+#define IDTF_INT_CAUSE_V(x) ((x) << IDTF_INT_CAUSE_S)
+#define IDTF_INT_CAUSE_F    IDTF_INT_CAUSE_V(1U)
+
+#define OTF_INT_CAUSE_S    4
+#define OTF_INT_CAUSE_V(x) ((x) << OTF_INT_CAUSE_S)
+#define OTF_INT_CAUSE_F    OTF_INT_CAUSE_V(1U)
+
+#define RTF_INT_CAUSE_S    3
+#define RTF_INT_CAUSE_V(x) ((x) << RTF_INT_CAUSE_S)
+#define RTF_INT_CAUSE_F    RTF_INT_CAUSE_V(1U)
+
+#define PCIEMST_INT_CAUSE_S    2
+#define PCIEMST_INT_CAUSE_V(x) ((x) << PCIEMST_INT_CAUSE_S)
+#define PCIEMST_INT_CAUSE_F    PCIEMST_INT_CAUSE_V(1U)
+
+#define MAMST_INT_CAUSE_S    1
+#define MAMST_INT_CAUSE_V(x) ((x) << MAMST_INT_CAUSE_S)
+#define MAMST_INT_CAUSE_F    MAMST_INT_CAUSE_V(1U)
+
 #endif /* __T4_REGS_H */
-- 
2.39.1

