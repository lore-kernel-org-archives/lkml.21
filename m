Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167453;
	b=HqbRB3SO339EPxYjcYEx8tijlRcAPpN6C3J3KKfZu7bNRwn4K5FJTMjA+6YIvTeLR85p
	 AuO85cDd055BX5kagZOb8FdcV6zrzGd7Il00P6CFhOBLZptFMct5IMe4fc2bGmU3gYJr2
	 sWCwNGO2qUw7ZIMa9OmHMAB3mne3UG2yO8kkV9ZTJEoInpuuGJxmQenQF5kZOBqLFR45Q
	 cdq2iJ446BWyePrnSzFog/9Nkst+yZZK329dJfLy+bAp6QX/ukALJnJOPDSuwEAjoU8lJ
	 2U74iu20sbiHWdT20fBkmxTewfW30Z4mVfxhxCuGM9t8MSM2VA0RiMNGlTFj0Lt8kAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=;
	b=K/9vaZ6UtKj/MOc9Ryk0NaQiwIAo2r/TY0ZxSGW6Ydie4d03rpKbvVrihwAM4z+9m0zc
	 LyznhoajdY8d29mVBQljbWZHJErU2uSM57kEn/1IQ0zAB/e8za2HX+tUXlSYE9ciux8/X
	 BTbx1udPmpC+10ShTLH1yHt/QtZpdfmnT4VeJ00Ff709cRk8WzdHjbOKMuTIgn7DDm346
	 eHmV2l6pN5AL88zoSkYKNAnbzvNy4Q4WZ3Ru6ou1ZnKuVIJYOXt6KppBnHvTsqzNQbVTv
	 fPFsZlAiVc8xAka/IsWpyOjjAr/W03LxskjkiGK1n23zlX+SDkQzh3fZnqPXcy1kPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6bzEL6F;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C888606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C888606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6bzEL6F
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so3912241c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167452; x=1798772252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=;
        b=K6bzEL6FTdcvKs/L45ybcnLLQeaTMv3fRqMQIovhof29a4K1W0r9pTgMBfJIBxur2N
         GLpbsMom1spBWfTNvkBjQOKF03Rj4NQgjj91CJK/v05gF9XBPl4EnFcQkx6vBVXoHAi4
         wpcqaBCEgiX3L8PCxW+SZFAORRYkUKPYQlaRTws+yxgQ2w1ALMDAc2UbYnDyxjTjdFXb
         KWsB/TaVqauat//bp1PISnTc3/prIMhIXuak9us1KIBfeYzazQcvgWdKBJCWklYrYZUA
         CVfD3F/YhDzysxW58vblerqyLDwhU9kGPdGc0UtBthm8W65o7YVLJdIw7vu+t608D8C2
         DAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167452; x=1798772252;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=;
        b=EpToBMxaX6b6y0yKY6/lxYsmCZdb4RUcNAaLhtw1qSJJXT++3fUOhdRgWuT23KXvtk
         4vCx16tFIzW7IVSxbeOzBEYBR+98HyGnSbtJhnC2Cj9gWC7f27BKTEmoFDreKQzd0nFQ
         YT4SsdGSvvdYOh5s3+DpHqC3/fUfI7v06rZZSpP88EI27oo54mtop6FNqm8pj4hsqrz2
         bhyle84nlVdLZF6NpZznoOb4YcHhtT2NUM3xtbXSoVsPETRZKNfI7QNR1IE04yg/rAmG
         Ai9n81fUPlHDrtNIrFO8Phspdc9tdMc6u2pAOoew4eIJg93avLn0rAAMh5KomgjL3jfE
         cVTA==
X-Forwarded-Encrypted: i=1; AL+hErHsPfmQ+9bFG8Qk2F26FkVzR33vMkNRnq4MNGTuy069vSiHIcWTzrNck3o3rtYhlNvaFR59Z8a777hA0OU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKe3/CZ/7QnQHylWUGKk9m5hWa4IOdXYgQvlKiwXRZ6/V41pPv
	q6M70hU55n4ro7wsYXhoN7WGQ8gtsAejpk+VCf82Jyfqz5R1kdxqNF1occ5vsA==
X-Gm-Gg: AZFdTZe9tTzwe+8UCCrwxO22KLg0YE848MWf4ULzVD+l1qEIsXiVKn23on2AatESD38
	sCF1zecXdEUiHtNo0PdjdqtkCnu/b8rpMtDpNvmkQtW9T7vYVqh5eCZz+bp4n06gKOrqzQllALJ
	zRGmqGU2H8d6aMTgxdPdyLpx9XZh06Hpek4dBdRY995jNruo/Gfc9WjXHBiD75tw+/Pa5zLjsFL
	bmP5xAx1gVgGCO880/V3Jh4CbEkTfLKoYS6ZALNZdbqsnAsffDpwsAKGNlBYvNT/CWswU/JGoUp
	Woj93Yl+pP77x3sAiJrB5xMKnYktd+/xCcPJT6EfHBnMtOcF4uaITkKYE8/5hMdMV5FmYZJPJlo
	gGG4J+Pyz4d0BA44+ITH/heBxrIzjWFET1n7wz168t3SyceDUqpBkVZ6udnr7SRxVUHUvQBpTpu
	qpVxQPYPCTxSSkiiYVa5F9b5v5wmcWpC4RuLQxrdKTQ+z6zPKbeG9XtmZODr/dMjm1tiyl9g6CN
	HMyUvfDlBH3eQ2xy+msRFtk55DWSEa1C02gL1o7KlkIq29DbGWgdcT6oXb6HdRngWpCF/tfV0+A
	LcHQZK0/nkhflN4Q00W4YLqCgVw7WMOHv13q/dU/d6V1lI57zZTvrBngNS2duiqaBlFwzW8srpW
	+
X-Received: by 2002:a05:7022:b1a2:20b0:1c9:88ba:1d3f with SMTP id a92af1059eb24-1c9b7db111cmr9584860c88.22.1798167451580;
        Thu, 24 Dec 2026 18:57:31 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm54476517c88.7.2026.12.24.18.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: track PPE flow slot ownership
Date: Thu, 24 Dec 2026 18:57:25 -0800
Message-ID: <20261225025725.103374-1-yyh94306@gmail.com>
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

When a hardware PPE entry ages out and transitions out of BIND, a new L3
flow or L2 subflow can reuse the same hardware slot while the previous
software flow entry still caches that slot index in e->hash.

This causes three bugs:
1. When the stale software entry is torn down,
   airoha_ppe_foe_remove_flow() unconditionally invalidates e->hash and
   clobbers the active flow that reused the slot.
2. In airoha_ppe_foe_flow_l2_entry_update(), a stale FLOW_TYPE_L2_SUBFLOW
   (whose software e->data is zeroed and cannot be verified with
   airoha_ppe_foe_compare_entry()) reads the replacement flow's BIND
   state and fresh timestamp, keeping the dead subflow alive.
3. In airoha_ppe_flow_update_stats() (called from both
   airoha_ppe_flow_offload_stats() and airoha_ppe_flow_offload_destroy()),
   e->hash is read without ppe_lock and without verifying ownership (or
   FLOW_TYPE_L4), so concurrent slot reassignment can attribute a
   replacement flow's counters or read an invalidated sentinel.

In addition, airoha_ppe_foe_commit_entry() mutates hwe before checking
whether eth->npu is still present, and its callers ignore commit errors.

Track the active software owner of each hardware PPE slot in
ppe->foe_owner[] under ppe_lock:
- Check eth->npu before mutating hwe for non-INVALID commits in
  airoha_ppe_foe_commit_entry() (while still allowing INVALID teardown
  writes when eth->npu is absent), and report whether hardware flow
  stats were reset.
- In airoha_ppe_foe_insert_entry(), check slot ownership and the
  subflow's own hardware slot state before retiring a stale subflow
  (clearing ppe->foe_owner[] before resetting e->hash so removal never
  leaves a dangling owner pointer), preserve upstream oldest-match L4
  rule selection and commit the selected entry once. When moving an L4
  entry to a new hash, invalidate any still-BIND old slot first and
  abort on failure so the old slot remains tracked for teardown.
- Claim ownership whenever a hardware commit was actually issued (i.e.
  err != -ENODEV, including an SRAM ACK timeout whose write may still
  complete late), detaching any displaced prior owner, starting
  e->stats at zero when hardware counters were reset (avoiding lost
  early packets or post-reset underflow) or snapshotting the current
  counter baseline when they were not reset, and freeing a subflow
  entry on -ENODEV.
- Invalidate hardware state in airoha_ppe_foe_remove_flow() only when
  the entry still owns ppe->foe_owner[e->hash] (always clearing the
  pointer before the caller frees e).
- Verify ownership under ppe_lock in airoha_ppe_foe_flow_l2_entry_update()
  and airoha_ppe_foe_flow_entry_update(), collecting the final L4
  counter delta for a matching tuple before detaching aged-out non-BIND
  entries without overwriting e->data.ib1 with UNBIND.

The slot-reuse race was spotted by code inspection while auditing
Airoha AN7581 PPE offload lifetimes; compile-tested against net with
aarch64 GCC 15.3.0 -Werror and hardware-verified on an Airoha AN7581
board (Gemtek XR1710G, Linux 6.18.68) with 61 bidirectional IPv4 NAT
flowtable-offloaded flows (122 hardware BND PPE entries, 39k+ packets
sustained plus 60-flow churn) binding, updating, and tearing down
cleanly to 0 entries without kernel warnings.

Fixes: 00a7678310fe ("net: airoha: Introduce flowtable offload support")
Fixes: cd53f622611f ("net: airoha: Add L2 hw acceleration support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_eth.h |   1 +
 drivers/net/ethernet/airoha/airoha_ppe.c | 211 ++++++++++++++++++-----
 2 files changed, 166 insertions(+), 46 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ethernet/airoha/airoha_eth.h
index d270729..5699b4d 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -637,6 +637,7 @@ struct airoha_ppe {
 
 	struct rhashtable l2_flows;
 
+	struct airoha_flow_table_entry **foe_owner;
 	struct hlist_head *foe_flow;
 	u16 *foe_check_time;
 
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..ee1550a 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -630,7 +630,7 @@ static void airoha_ppe_foe_flow_stats_reset(struct airoha_ppe *ppe,
 		airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, i);
 }
 
-static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
+static bool airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 					     struct airoha_npu *npu,
 					     struct airoha_foe_entry *hwe,
 					     u32 hash)
@@ -642,13 +642,13 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 
 	ppe_num_stats_entries = airoha_ppe_get_total_num_stats_entries(ppe);
 	if (ppe_num_stats_entries < 0)
-		return;
+		return false;
 
 	if (airoha_ppe_foe_get_flow_stats_index(ppe, hash, &index))
-		return;
+		return false;
 
 	if (index >= ppe_num_stats_entries)
-		return;
+		return false;
 
 	if (type == PPE_PKT_TYPE_BRIDGE) {
 		data = &hwe->bridge.data;
@@ -666,7 +666,7 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 
 	pse_port = FIELD_GET(AIROHA_FOE_IB2_PSE_PORT, *ib2);
 	if (pse_port == FE_PSE_PORT_CDM4)
-		return;
+		return false;
 
 	airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, index);
 
@@ -683,6 +683,8 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 		  AIROHA_FOE_IB2_PSE_QOS);
 	*ib2 |= FIELD_PREP(AIROHA_FOE_IB2_PSE_PORT, 6) |
 		FIELD_PREP(AIROHA_FOE_IB2_NBQ, nbq);
+
+	return true;
 }
 
 static struct airoha_foe_entry *
@@ -769,32 +771,39 @@ static int airoha_ppe_foe_commit_sram_entry(struct airoha_ppe *ppe, u32 hash)
 
 static int airoha_ppe_foe_commit_entry(struct airoha_ppe *ppe,
 				       struct airoha_foe_entry *e,
-				       u32 hash, bool rx_wlan)
+				       u32 hash, bool rx_wlan,
+				       bool *stats_reset)
 {
 	u32 sram_num_entries = airoha_ppe_get_total_sram_num_entries(ppe);
 	struct airoha_foe_entry *hwe = ppe->foe + hash * sizeof(*hwe);
 	u32 ts = airoha_ppe_get_timestamp(ppe);
 	struct airoha_eth *eth = ppe->eth;
 	struct airoha_npu *npu;
+	bool invalid = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, e->ib1) ==
+		       AIROHA_FOE_STATE_INVALID;
+	bool reset = false;
 	int err = 0;
 
-	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
-	wmb();
-
-	e->ib1 &= ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
-	e->ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
-	hwe->ib1 = e->ib1;
-
 	rcu_read_lock();
 
 	npu = rcu_dereference(eth->npu);
-	if (!npu) {
+	if (!npu && !invalid) {
 		err = -ENODEV;
 		goto unlock;
 	}
 
-	if (!rx_wlan)
-		airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
+	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
+	/* Ensure entry payload is visible before publishing ib1. */
+	wmb();
+
+	e->ib1 &= ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
+	e->ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
+	hwe->ib1 = e->ib1;
+
+	if (npu && !rx_wlan)
+		reset = airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
+	if (stats_reset)
+		*stats_reset = reset;
 
 	if (hash < sram_num_entries)
 		err = airoha_ppe_foe_commit_sram_entry(ppe, hash);
@@ -804,6 +813,61 @@ unlock:
 	return err;
 }
 
+static int airoha_ppe_foe_invalidate_old_slot(struct airoha_ppe *ppe,
+					      struct airoha_flow_table_entry *e,
+					      u32 new_hash)
+{
+	struct airoha_foe_entry *old_hwe;
+
+	lockdep_assert_held(&ppe_lock);
+
+	if (e->hash == 0xffff || e->hash == new_hash ||
+	    ppe->foe_owner[e->hash] != e)
+		return 0;
+
+	old_hwe = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
+	if (!old_hwe)
+		return -EIO;
+
+	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, old_hwe->ib1) ==
+	    AIROHA_FOE_STATE_BIND) {
+		struct airoha_foe_entry invalid = *old_hwe;
+		int err;
+
+		invalid.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
+		invalid.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
+					  AIROHA_FOE_STATE_INVALID);
+		err = airoha_ppe_foe_commit_entry(ppe, &invalid, e->hash,
+						  true, NULL);
+		if (err)
+			return err;
+	}
+
+	ppe->foe_owner[e->hash] = NULL;
+	e->hash = 0xffff;
+
+	return 0;
+}
+
+static void airoha_ppe_foe_set_owner(struct airoha_ppe *ppe,
+				     struct airoha_flow_table_entry *e,
+				     u32 hash, bool stats_reset)
+{
+	struct airoha_flow_table_entry *prev;
+
+	lockdep_assert_held(&ppe_lock);
+
+	prev = ppe->foe_owner[hash];
+	if (prev && prev != e)
+		prev->hash = 0xffff;
+
+	ppe->foe_owner[hash] = e;
+	e->hash = hash;
+	memset(&e->stats, 0, sizeof(e->stats));
+	if (e->type == FLOW_TYPE_L4 && !stats_reset)
+		airoha_ppe_foe_entry_get_stats(ppe, hash, &e->stats);
+}
+
 static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
 				       struct airoha_flow_table_entry *e)
 {
@@ -811,10 +875,15 @@ static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
 
 	hlist_del_init(&e->list);
 	if (e->hash != 0xffff) {
-		e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
-		e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
-					  AIROHA_FOE_STATE_INVALID);
-		airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash, false);
+		if (ppe->foe_owner[e->hash] == e) {
+			e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
+			e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
+						  AIROHA_FOE_STATE_INVALID);
+			airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash,
+						    false, NULL);
+			/* Always detach owner before the caller frees e. */
+			ppe->foe_owner[e->hash] = NULL;
+		}
 		e->hash = 0xffff;
 	}
 	if (e->type == FLOW_TYPE_L2_SUBFLOW) {
@@ -858,7 +927,8 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	u32 mask = AIROHA_FOE_IB1_BIND_PACKET_TYPE | AIROHA_FOE_IB1_BIND_UDP;
 	struct airoha_foe_entry *hwe_p, hwe;
 	struct airoha_flow_table_entry *f;
-	int type;
+	bool stats_reset;
+	int type, err;
 
 	hwe_p = airoha_ppe_foe_get_entry_locked(ppe, hash);
 	if (!hwe_p)
@@ -868,10 +938,6 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	if (!f)
 		return -ENOMEM;
 
-	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
-	f->type = FLOW_TYPE_L2_SUBFLOW;
-	f->hash = hash;
-
 	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
 	hwe.ib1 = (hwe.ib1 & mask) | (e->data.ib1 & ~mask);
 
@@ -894,19 +960,28 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	}
 
 	hwe.bridge.data = e->data.bridge.data;
-	airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan);
+	err = airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan,
+					  &stats_reset);
+	if (err == -ENODEV) {
+		kfree(f);
+		return err;
+	}
 
-	return 0;
+	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
+	f->type = FLOW_TYPE_L2_SUBFLOW;
+	f->hash = 0xffff;
+	airoha_ppe_foe_set_owner(ppe, f, hash, stats_reset);
+
+	return err;
 }
 
 static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 					struct sk_buff *skb,
 					u32 hash, bool rx_wlan)
 {
-	struct airoha_flow_table_entry *e;
+	struct airoha_flow_table_entry *e, *target = NULL;
 	struct airoha_foe_bridge br = {};
 	struct airoha_foe_entry *hwe;
-	bool commit_done = false;
 	struct hlist_node *n;
 	u32 index, state;
 
@@ -923,8 +998,21 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 	index = airoha_ppe_foe_get_entry_hash(ppe, hwe);
 	hlist_for_each_entry_safe(e, n, &ppe->foe_flow[index], list) {
 		if (e->type == FLOW_TYPE_L2_SUBFLOW) {
-			state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe->ib1);
+			struct airoha_foe_entry *sub_hwe;
+
+			if (e->hash == 0xffff ||
+			    ppe->foe_owner[e->hash] != e) {
+				airoha_ppe_foe_remove_flow(ppe, e);
+				continue;
+			}
+			sub_hwe = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
+			if (!sub_hwe)
+				continue;
+
+			state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE,
+					  READ_ONCE(sub_hwe->ib1));
 			if (state != AIROHA_FOE_STATE_BIND) {
+				ppe->foe_owner[e->hash] = NULL;
 				e->hash = 0xffff;
 				airoha_ppe_foe_remove_flow(ppe, e);
 			}
@@ -934,13 +1022,19 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 		if (!airoha_ppe_foe_compare_entry(e, hwe))
 			continue;
 
-		airoha_ppe_foe_commit_entry(ppe, &e->data, hash, rx_wlan);
-		commit_done = true;
-		e->hash = hash;
+		target = e;
 	}
 
-	if (commit_done)
+	if (target) {
+		bool stats_reset;
+
+		if (!airoha_ppe_foe_invalidate_old_slot(ppe, target, hash) &&
+		    airoha_ppe_foe_commit_entry(ppe, &target->data, hash,
+						rx_wlan, &stats_reset) != -ENODEV)
+			airoha_ppe_foe_set_owner(ppe, target, hash,
+						 stats_reset);
 		goto unlock;
+	}
 
 	airoha_ppe_foe_set_bridge_addrs(&br, eth_hdr(skb));
 	e = rhashtable_lookup_fast(&ppe->l2_flows, &br,
@@ -1025,6 +1119,12 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 		u32 ib1, state;
 		int idle;
 
+		if (iter->hash == 0xffff ||
+		    ppe->foe_owner[iter->hash] != iter) {
+			airoha_ppe_foe_remove_flow(ppe, iter);
+			continue;
+		}
+
 		hwe = airoha_ppe_foe_get_entry_locked(ppe, iter->hash);
 		if (!hwe)
 			continue;
@@ -1032,6 +1132,7 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 		ib1 = READ_ONCE(hwe->ib1);
 		state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, ib1);
 		if (state != AIROHA_FOE_STATE_BIND) {
+			ppe->foe_owner[iter->hash] = NULL;
 			iter->hash = 0xffff;
 			airoha_ppe_foe_remove_flow(ppe, iter);
 			continue;
@@ -1048,9 +1149,11 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 }
 
 static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
-					     struct airoha_flow_table_entry *e)
+					     struct airoha_flow_table_entry *e,
+					     struct flow_cls_offload *f)
 {
 	struct airoha_foe_entry *hwe_p, hwe = {};
+	struct airoha_foe_stats64 stats = {};
 
 	spin_lock_bh(&ppe_lock);
 
@@ -1062,12 +1165,30 @@ static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
 	if (e->hash == 0xffff)
 		goto unlock;
 
+	if (ppe->foe_owner[e->hash] != e) {
+		e->hash = 0xffff;
+		goto unlock;
+	}
+
 	hwe_p = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
 	if (!hwe_p)
 		goto unlock;
 
 	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
 	if (!airoha_ppe_foe_compare_entry(e, &hwe)) {
+		ppe->foe_owner[e->hash] = NULL;
+		e->hash = 0xffff;
+		goto unlock;
+	}
+
+	airoha_ppe_foe_entry_get_stats(ppe, e->hash, &stats);
+	f->stats.pkts += (stats.packets - e->stats.packets);
+	f->stats.bytes += (stats.bytes - e->stats.bytes);
+	e->stats = stats;
+
+	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe.ib1) !=
+	    AIROHA_FOE_STATE_BIND) {
+		ppe->foe_owner[e->hash] = NULL;
 		e->hash = 0xffff;
 		goto unlock;
 	}
@@ -1078,9 +1199,10 @@ unlock:
 }
 
 static int airoha_ppe_entry_idle_time(struct airoha_ppe *ppe,
-				      struct airoha_flow_table_entry *e)
+				      struct airoha_flow_table_entry *e,
+				      struct flow_cls_offload *f)
 {
-	airoha_ppe_foe_flow_entry_update(ppe, e);
+	airoha_ppe_foe_flow_entry_update(ppe, e, f);
 
 	return airoha_ppe_get_entry_idle_time(ppe, e->data.ib1);
 }
@@ -1289,17 +1411,9 @@ static void airoha_ppe_flow_update_stats(struct airoha_eth *eth,
 					 struct flow_cls_offload *f,
 					 struct airoha_flow_table_entry *e)
 {
-	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e);
+	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e, f);
 
 	f->stats.lastused = jiffies - idle * HZ;
-	if (e->hash != 0xffff) {
-		struct airoha_foe_stats64 stats = {};
-
-		airoha_ppe_foe_entry_get_stats(eth->ppe, e->hash, &stats);
-		f->stats.pkts += (stats.packets - e->stats.packets);
-		f->stats.bytes += (stats.bytes - e->stats.bytes);
-		e->stats = stats;
-	}
 }
 
 static int airoha_ppe_flow_offload_destroy(struct airoha_eth *eth,
@@ -1625,6 +1739,11 @@ int airoha_ppe_init(struct airoha_eth *eth)
 	if (!ppe->foe)
 		return -ENOMEM;
 
+	ppe->foe_owner = devm_kcalloc(eth->dev, ppe_num_entries,
+				      sizeof(*ppe->foe_owner), GFP_KERNEL);
+	if (!ppe->foe_owner)
+		return -ENOMEM;
+
 	ppe->foe_flow = devm_kzalloc(eth->dev,
 				     ppe_num_entries * sizeof(*ppe->foe_flow),
 				     GFP_KERNEL);
-- 
2.43.0

