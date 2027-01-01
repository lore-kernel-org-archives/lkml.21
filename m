Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812242;
	b=DTltTA83PbdhlLn2FQTQmLckvmasGrDa0tqOr86AW9LE/ZuaOVj7o38sQvQp/Hu+BJF8
	 MvnBo4NfNtu1fEDtL4MwPpv7IQMOJNhwmbxczUw+QcSjhuw3HgQqFXHfTyMnu3lRDuh5c
	 QhNcmJjyW22g5PZ0A6Is63efqKen3+LYjR/nqn4m3w1bR8eK6IkAC/yuLKWgf458RQQMo
	 86w8RsgfJvjFLwRTbR2KvcugQoi3vhAY2xTwfo6Zr9P9Yv6WgTZ9rgnwZJ5P8EjocmWd9
	 BNUWlz4pdhpBwdFw5sCw5SRKdlWmrqPIeUrldDNSvc1bCHEsRY5yhPTdxDiy8maF/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812242;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vu02wvHJN6xU+LWinpcNAuBtRn1uK7dnIulED3ZG7As=;
	b=qMat+GsFf/bOdH8LAF6r0mG+eBVUgzVL34YqapgwkqhgqHAyRNHMAM3RjZDaOQqrM2ec
	 Dt2KwkDEksgvEpwwsQg3+apABVuZP/4ewuM6eEugzxLresWXCShTZhHiYecLKQLqpYfd/
	 O07sJoJqqbJoTUb7QwOVjavpIQSFZ5f1De5dsCAcv/aX1gYgBSWk97Yc9Ms5ALW9oNbiz
	 cTCHoEhQjBtIZDb5dhMettYzbANwOK73emHadq0SyiyM9X5cLOXZ2lRaIAPl89YGS62gF
	 rLqhbdxnXvZix03N6RUKy8BtYnW4fXrucKZVYJrIsJ6tBKapYFuTZYPG8dq0Df1Lhag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="WuFbfQ/t";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA61606A31F;
	Fri,  1 Jan 2027 14:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WuFbfQ/t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vu
	02wvHJN6xU+LWinpcNAuBtRn1uK7dnIulED3ZG7As=; b=WuFbfQ/tX7wUor3sBF
	sUkK3EvnKfTHPjOhQ17KFR+QEMfpj/somAMIjSqJya900p6b0dsBnNtEz8Vixl31
	DJqHSJZ5CkjNpveHbsCTxTWu8GcJgDOAswbPuvjkUDzL7fLD4pqam+myNwYNvzo7
	PWAYvfj2EhbR+NnaG3ZOQM0qk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wCnz5kTsjdrng5vRw--.45610S2;
	Fri, 01 Jan 2027 22:03:00 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: sgoutham@marvell.com,
	rkannoth@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: sumang@marvell.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] octeontx2-af: Fix NPC MCAM resource double-free and reinit rollback
Date: Fri,  1 Jan 2027 22:02:59 +0800
Message-ID: <20270101140259.3171257-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wCnz5kTsjdrng5vRw--.45610S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kw45KF1rXFyDKF4UtF4xZwb_yoW8WF47Wo
	WfXFW5Zr48CryDAr1DJrn7Xrn2qFZay3y8Xr47Ja1UuFZIyF1UZ34xJa1xG343KFWrKF43
	Z347Xw4DGFsaqr1Dn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUfHUqUUUUU
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BZa7Ws3shZylgAA3F

On allocation failure, npc_mcam_rsrcs_init() frees its MCAM bitmaps and
mapping arrays without clearing pointers in struct npc_mcam. The error
propagates to rvu_setup_hw_resources(), where rvu_npc_freemem() calls
npc_mcam_rsrcs_deinit() and double-frees every freed buffer.

rvu_af_dl_nix_maxlf_set() frees active MCAM tables without clearing
pointers, writes block->lf.max without holding rvu->rsrc_lock, and
ignores npc_mcam_rsrcs_init() errors. On reinit failure, devlink
returns success with dangling MCAM table pointers.

Allocate new MCAM tables into locals and swap them under mcam->lock.
Initialize mcam->lock once in rvu_npc_init() and NULL all freed
pointers in npc_mcam_rsrcs_deinit(). Hold rvu->rsrc_lock in
rvu_af_dl_nix_maxlf_{get,set,validate}() (following the rsrc_lock ->
mcam->lock order established by commit 303361bf04e4 ("octeontx2-af:
npc: Fix lock order in the MCAM read and write handlers")), recheck
that no NIX LFs are assigned, and restore block->lf.max on failure.

Clear entry2target_pffunc under mcam->lock in
rvu_mbox_handler_npc_delete_flow() so table swaps cannot race with the
write. In rvu_probe(), read block[BLKADDR_NIX0].lf.max under
rvu->rsrc_lock before calling rvu_alloc_cint_qint_mem(), keeping that
call at the end of probe to preserve ALTAF_RDY signaling order.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real octeontx2
hardware.

Fixes: f92749586176 ("octeontx2-af: NPC MCAM entry alloc/free support")
Fixes: dd7842878633 ("octeontx2-af: Add new devlink param to configure maximum usable NIX block LFs")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Rebase onto current mainline (4282ca8931bb), which already fixes the
  rsrc_lock <-> mcam->lock inversion in commit 303361bf04e4 (reported
  by Sashiko AI review).
- Clear mcam->entry2target_pffunc[] while holding mcam->lock in
  rvu_mbox_handler_npc_delete_flow() to prevent UAF/NULL writes during
  table swap (reported by Sashiko AI review).
- Read block[BLKADDR_NIX0].lf.max under rvu->rsrc_lock in rvu_probe()
  while keeping rvu_alloc_cint_qint_mem() in place to preserve its
  ALTAF_RDY signaling order (reported by Sashiko AI review).

v1: https://lore.kernel.org/r/20261230133601.2637549-1-junlin_0118@163.com
 .../net/ethernet/marvell/octeontx2/af/rvu.c   |   6 +-
 .../marvell/octeontx2/af/rvu_devlink.c        |  41 ++++-
 .../ethernet/marvell/octeontx2/af/rvu_npc.c   | 157 +++++++++++-------
 .../marvell/octeontx2/af/rvu_npc_fs.c         |   7 +-
 4 files changed, 141 insertions(+), 70 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
index cb82ef2ec0e4..4da791c8bf40 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
@@ -3560,6 +3560,7 @@ static int rvu_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct device *dev = &pdev->dev;
 	struct rvu *rvu;
+	u16 nix_maxlf;
 	int    err;
 
 	if (atomic_cmpxchg(&device_bound, 0, 1) != 0) {
@@ -3681,8 +3682,11 @@ static int rvu_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 			  rvu->fwdata->ptp_ext_tstamp);
 
 	/* Alloc CINT and QINT memory */
+	mutex_lock(&rvu->rsrc_lock);
+	nix_maxlf = rvu->hw->block[BLKADDR_NIX0].lf.max;
+	mutex_unlock(&rvu->rsrc_lock);
 	rvu_alloc_cint_qint_mem(rvu, &rvu->pf[RVU_AFPF], BLKADDR_NIX0,
-				(rvu->hw->block[BLKADDR_NIX0].lf.max));
+				nix_maxlf);
 	return 0;
 err_dl:
 	rvu_unregister_dl(rvu);
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
index 8b6df7ab3985..f554f3a0ebb8 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
@@ -1520,7 +1520,9 @@ static int rvu_af_dl_nix_maxlf_get(struct devlink *devlink, u32 id,
 	struct rvu_devlink *rvu_dl = devlink_priv(devlink);
 	struct rvu *rvu = rvu_dl->rvu;
 
+	mutex_lock(&rvu->rsrc_lock);
 	ctx->val.vu16 = (u16)rvu_get_nixlf_count(rvu);
+	mutex_unlock(&rvu->rsrc_lock);
 
 	return 0;
 }
@@ -1531,21 +1533,49 @@ static int rvu_af_dl_nix_maxlf_set(struct devlink *devlink, u32 id,
 {
 	struct rvu_devlink *rvu_dl = devlink_priv(devlink);
 	struct rvu *rvu = rvu_dl->rvu;
+	u16 old_max[MAX_NIX_BLKS];
 	struct rvu_block *block;
 	int blkaddr = 0;
+	int err, i = 0;
 
-	npc_mcam_rsrcs_deinit(rvu);
+	mutex_lock(&rvu->rsrc_lock);
 	blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
-	while (blkaddr) {
+	while (blkaddr && i < MAX_NIX_BLKS) {
+		block = &rvu->hw->block[blkaddr];
+		if (rvu_rsrc_free_count(&block->lf) != block->lf.max) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "NIX LFs already assigned, can't resize");
+			err = -EPERM;
+			goto unlock;
+		}
+		old_max[i++] = block->lf.max;
+		blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
+	}
+
+	blkaddr = rvu_get_next_nix_blkaddr(rvu, 0);
+	i = 0;
+	while (blkaddr && i < MAX_NIX_BLKS) {
 		block = &rvu->hw->block[blkaddr];
 		block->lf.max = ctx->val.vu16;
+		i++;
 		blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
 	}
 
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
-	npc_mcam_rsrcs_init(rvu, blkaddr);
+	err = npc_mcam_rsrcs_init(rvu, blkaddr);
+	if (err) {
+		blkaddr = rvu_get_next_nix_blkaddr(rvu, 0);
+		i = 0;
+		while (blkaddr && i < MAX_NIX_BLKS) {
+			block = &rvu->hw->block[blkaddr];
+			block->lf.max = old_max[i++];
+			blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
+		}
+	}
 
-	return 0;
+unlock:
+	mutex_unlock(&rvu->rsrc_lock);
+	return err;
 }
 
 static int rvu_af_dl_nix_maxlf_validate(struct devlink *devlink, u32 id,
@@ -1570,12 +1600,14 @@ static int rvu_af_dl_nix_maxlf_validate(struct devlink *devlink, u32 id,
 	 * can be done only before any LF attach requests from PFs and VFs
 	 * and not later or concurrently.
 	 */
+	mutex_lock(&rvu->rsrc_lock);
 	blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
 	while (blkaddr) {
 		block = &rvu->hw->block[blkaddr];
 
 		free_lfs = rvu_rsrc_free_count(&block->lf);
 		if (free_lfs != block->lf.max) {
+			mutex_unlock(&rvu->rsrc_lock);
 			NL_SET_ERR_MSG_MOD(extack,
 					   "NIX LFs already assigned, can't resize");
 			return -EPERM;
@@ -1583,6 +1615,7 @@ static int rvu_af_dl_nix_maxlf_validate(struct devlink *devlink, u32 id,
 
 		blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
 	}
+	mutex_unlock(&rvu->rsrc_lock);
 
 	if (max_nix0_lf && val->vu16 > max_nix0_lf) {
 		NL_SET_ERR_MSG_MOD(extack,
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
index 696cc0a848d1..d93d9a636e89 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
@@ -2362,19 +2362,37 @@ void npc_mcam_rsrcs_deinit(struct rvu *rvu)
 	struct npc_mcam *mcam = &rvu->hw->mcam;
 
 	bitmap_free(mcam->bmap);
+	mcam->bmap = NULL;
 	bitmap_free(mcam->bmap_reverse);
+	mcam->bmap_reverse = NULL;
 	kfree(mcam->entry2pfvf_map);
+	mcam->entry2pfvf_map = NULL;
 	kfree(mcam->cntr2pfvf_map);
+	mcam->cntr2pfvf_map = NULL;
 	kfree(mcam->entry2cntr_map);
+	mcam->entry2cntr_map = NULL;
 	kfree(mcam->cntr_refcnt);
+	mcam->cntr_refcnt = NULL;
 	kfree(mcam->entry2target_pffunc);
+	mcam->entry2target_pffunc = NULL;
 	kfree(mcam->counters.bmap);
+	mcam->counters.bmap = NULL;
 }
 
 int npc_mcam_rsrcs_init(struct rvu *rvu, int blkaddr)
 {
 	int nixlf_count = rvu_get_nixlf_count(rvu);
 	struct npc_mcam *mcam = &rvu->hw->mcam;
+	u16 total_entries, bmap_entries;
+	struct rsrc_bmap counters = {};
+	unsigned long *bmap_reverse;
+	u16 *entry2target_pffunc;
+	unsigned long *bmap;
+	u16 *entry2pfvf_map;
+	u16 *entry2cntr_map;
+	u16 *cntr2pfvf_map;
+	u8 banks_per_entry;
+	u16 *cntr_refcnt;
 	int rsvd, err;
 	u16 index;
 	int cntr;
@@ -2382,30 +2400,29 @@ int npc_mcam_rsrcs_init(struct rvu *rvu, int blkaddr)
 
 	cfg = (rvu_read64(rvu, blkaddr,
 			  NPC_AF_INTFX_KEX_CFG(0)) >> 32) & 0x07;
-	mcam->keysize = cfg;
 
 	/* Number of banks combined per MCAM entry */
 	if (is_cn20k(rvu->pdev)) {
 		/* In cn20k, x2 entries is allowed for x4 profile.
 		 * set total_entries as 8192 * 2 and key size as x2.
 		 */
-		mcam->total_entries = mcam->banks * mcam->banksize;
+		total_entries = mcam->banks * mcam->banksize;
 		if (cfg == NPC_MCAM_KEY_X2)
-			mcam->banks_per_entry = 1;
+			banks_per_entry = 1;
 		else
-			mcam->banks_per_entry = 2;
+			banks_per_entry = 2;
 
 		rsvd = 0;
 	} else {
-		mcam->total_entries = (mcam->banks / BIT_ULL(cfg)) *
-						mcam->banksize;
+		total_entries = (mcam->banks / BIT_ULL(cfg)) *
+					mcam->banksize;
 
 		if (cfg == NPC_MCAM_KEY_X4)
-			mcam->banks_per_entry = 4;
+			banks_per_entry = 4;
 		else if (cfg == NPC_MCAM_KEY_X2)
-			mcam->banks_per_entry = 2;
+			banks_per_entry = 2;
 		else
-			mcam->banks_per_entry = 1;
+			banks_per_entry = 1;
 
 		/* Reserve one MCAM entry for each of the NIX LF to
 		 * guarantee space to install default matching DMAC rule.
@@ -2416,106 +2433,118 @@ int npc_mcam_rsrcs_init(struct rvu *rvu, int blkaddr)
 		 */
 		rsvd = (nixlf_count * RSVD_MCAM_ENTRIES_PER_NIXLF) +
 			((rvu->hw->total_pfs - 1) * RSVD_MCAM_ENTRIES_PER_PF);
-		if (mcam->total_entries <= rsvd) {
+		if (total_entries <= rsvd) {
 			dev_warn(rvu->dev,
 				 "Insufficient NPC MCAM size %d for pkt I/O, exiting\n",
-				 mcam->total_entries);
+				 total_entries);
 			return -ENOMEM;
 		}
 	}
 
-	mcam->bmap_entries = mcam->total_entries - rsvd;
-	/* cn20k does not need offsets to alloc mcam entries */
-	if (!is_cn20k(rvu->pdev)) {
-		mcam->nixlf_offset = mcam->bmap_entries;
-		mcam->pf_offset = mcam->nixlf_offset + nixlf_count;
-	}
+	bmap_entries = total_entries - rsvd;
 
 	/* Allocate bitmaps for managing MCAM entries */
-	mcam->bmap = bitmap_zalloc(mcam->bmap_entries, GFP_KERNEL);
-	if (!mcam->bmap)
+	bmap = bitmap_zalloc(bmap_entries, GFP_KERNEL);
+	if (!bmap)
 		return -ENOMEM;
 
-	mcam->bmap_reverse = bitmap_zalloc(mcam->bmap_entries, GFP_KERNEL);
-	if (!mcam->bmap_reverse)
+	bmap_reverse = bitmap_zalloc(bmap_entries, GFP_KERNEL);
+	if (!bmap_reverse)
 		goto free_bmap;
 
-	mcam->bmap_fcnt = mcam->bmap_entries;
-
 	/* Alloc memory for saving entry to RVU PFFUNC allocation mapping */
-	mcam->entry2pfvf_map = kzalloc_objs(u16, mcam->bmap_entries);
-
-	if (!mcam->entry2pfvf_map)
+	entry2pfvf_map = kzalloc_objs(u16, bmap_entries);
+	if (!entry2pfvf_map)
 		goto free_bmap_reverse;
 
-	/* Reserve 1/8th of MCAM entries at the bottom for low priority
-	 * allocations and another 1/8th at the top for high priority
-	 * allocations.
-	 */
-	if (!is_cn20k(rvu->pdev)) {
-		mcam->lprio_count = mcam->bmap_entries / 8;
-		if (mcam->lprio_count > BITS_PER_LONG)
-			mcam->lprio_count = round_down(mcam->lprio_count,
-						       BITS_PER_LONG);
-		mcam->lprio_start = mcam->bmap_entries - mcam->lprio_count;
-		mcam->hprio_count = mcam->lprio_count;
-		mcam->hprio_end = mcam->hprio_count;
-	}
-
 	/* Allocate bitmap for managing MCAM counters and memory
 	 * for saving counter to RVU PFFUNC allocation mapping.
 	 */
-	err = rvu_alloc_bitmap(&mcam->counters);
+	counters.max = mcam->counters.max;
+	err = rvu_alloc_bitmap(&counters);
 	if (err)
 		goto free_entry_map;
 
-	mcam->cntr2pfvf_map = kzalloc_objs(u16, mcam->counters.max);
-	if (!mcam->cntr2pfvf_map)
+	cntr2pfvf_map = kzalloc_objs(u16, counters.max);
+	if (!cntr2pfvf_map)
 		goto free_cntr_bmap;
 
 	/* Alloc memory for MCAM entry to counter mapping and for tracking
 	 * counter's reference count.
 	 */
-	mcam->entry2cntr_map = kzalloc_objs(u16, mcam->total_entries);
-	if (!mcam->entry2cntr_map)
+	entry2cntr_map = kzalloc_objs(u16, total_entries);
+	if (!entry2cntr_map)
 		goto free_cntr_map;
 
-	mcam->cntr_refcnt = kzalloc_objs(u16, mcam->counters.max);
-	if (!mcam->cntr_refcnt)
+	cntr_refcnt = kzalloc_objs(u16, counters.max);
+	if (!cntr_refcnt)
 		goto free_entry_cntr_map;
 
 	/* Alloc memory for saving target device of mcam rule */
-	mcam->entry2target_pffunc = kzalloc_objs(u16, mcam->total_entries);
-	if (!mcam->entry2target_pffunc)
+	entry2target_pffunc = kzalloc_objs(u16, total_entries);
+	if (!entry2target_pffunc)
 		goto free_cntr_refcnt;
 
-	for (index = 0; index < mcam->bmap_entries; index++)
-		mcam->entry2pfvf_map[index] = NPC_MCAM_INVALID_MAP;
+	for (index = 0; index < bmap_entries; index++)
+		entry2pfvf_map[index] = NPC_MCAM_INVALID_MAP;
 
-	for (index = 0; index < mcam->total_entries; index++)
-		mcam->entry2cntr_map[index] = NPC_MCAM_INVALID_MAP;
+	for (index = 0; index < total_entries; index++)
+		entry2cntr_map[index] = NPC_MCAM_INVALID_MAP;
 
-	for (cntr = 0; cntr < mcam->counters.max; cntr++)
-		mcam->cntr2pfvf_map[cntr] = NPC_MCAM_INVALID_MAP;
+	for (cntr = 0; cntr < counters.max; cntr++)
+		cntr2pfvf_map[cntr] = NPC_MCAM_INVALID_MAP;
 
-	mutex_init(&mcam->lock);
+	mutex_lock(&mcam->lock);
+	npc_mcam_rsrcs_deinit(rvu);
+
+	mcam->keysize = cfg;
+	mcam->total_entries = total_entries;
+	mcam->banks_per_entry = banks_per_entry;
+	mcam->bmap_entries = bmap_entries;
+	mcam->bmap_fcnt = bmap_entries;
+
+	/* Reserve 1/8th of MCAM entries at the bottom for low priority
+	 * allocations and another 1/8th at the top for high priority
+	 * allocations. cn20k does not need offsets to alloc mcam entries.
+	 */
+	if (!is_cn20k(rvu->pdev)) {
+		mcam->nixlf_offset = bmap_entries;
+		mcam->pf_offset = mcam->nixlf_offset + nixlf_count;
+		mcam->lprio_count = bmap_entries / 8;
+		if (mcam->lprio_count > BITS_PER_LONG)
+			mcam->lprio_count = round_down(mcam->lprio_count,
+						       BITS_PER_LONG);
+		mcam->lprio_start = bmap_entries - mcam->lprio_count;
+		mcam->hprio_count = mcam->lprio_count;
+		mcam->hprio_end = mcam->hprio_count;
+	}
+
+	mcam->bmap = bmap;
+	mcam->bmap_reverse = bmap_reverse;
+	mcam->entry2pfvf_map = entry2pfvf_map;
+	mcam->counters.bmap = counters.bmap;
+	mcam->cntr2pfvf_map = cntr2pfvf_map;
+	mcam->entry2cntr_map = entry2cntr_map;
+	mcam->cntr_refcnt = cntr_refcnt;
+	mcam->entry2target_pffunc = entry2target_pffunc;
+	mutex_unlock(&mcam->lock);
 
 	return 0;
 
 free_cntr_refcnt:
-	kfree(mcam->cntr_refcnt);
+	kfree(cntr_refcnt);
 free_entry_cntr_map:
-	kfree(mcam->entry2cntr_map);
+	kfree(entry2cntr_map);
 free_cntr_map:
-	kfree(mcam->cntr2pfvf_map);
+	kfree(cntr2pfvf_map);
 free_cntr_bmap:
-	kfree(mcam->counters.bmap);
+	kfree(counters.bmap);
 free_entry_map:
-	kfree(mcam->entry2pfvf_map);
+	kfree(entry2pfvf_map);
 free_bmap_reverse:
-	bitmap_free(mcam->bmap_reverse);
+	bitmap_free(bmap_reverse);
 free_bmap:
-	bitmap_free(mcam->bmap);
+	bitmap_free(bmap);
 
 	return -ENOMEM;
 }
@@ -2675,6 +2704,8 @@ int rvu_npc_init(struct rvu *rvu)
 	struct npc_mcam *mcam = &rvu->hw->mcam;
 	int blkaddr, entry, bank, err;
 
+	mutex_init(&mcam->lock);
+
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
 	if (blkaddr < 0) {
 		dev_err(rvu->dev, "%s: NPC block not implemented\n", __func__);
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
index 30bf66b4038b..7d2500247d03 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c
@@ -1966,13 +1966,16 @@ int rvu_mbox_handler_npc_delete_flow(struct rvu *rvu,
 			}
 		}
 	}
+	/* Clear entry2target_pffunc while holding mcam->lock so runtime
+	 * table swaps in npc_mcam_rsrcs_init() cannot race with this write.
+	 */
+	list_for_each_entry(iter, &del_list, list)
+		mcam->entry2target_pffunc[iter->entry] = 0x0;
 	mutex_unlock(&mcam->lock);
 
 	list_for_each_entry_safe(iter, tmp, &del_list, list) {
 		u16 entry = iter->entry;
 
-		/* clear the mcam entry target pcifunc */
-		mcam->entry2target_pffunc[entry] = 0x0;
 		if (npc_delete_flow(rvu, iter, pcifunc))
 			dev_err(rvu->dev, "rule deletion failed for entry:%u",
 				entry);
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4

-- 
2.54.0 (Apple Git-157)

