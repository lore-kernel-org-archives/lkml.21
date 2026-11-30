Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009108;
	b=eP+lNlRZuggn+YAqt3XraXHElHSljDfOC0iclBsGPBJATygJbR3KyvyIN2LOFg+BZNIu
	 ltvYZGt8OOVMz8D3mNAUzlFBUS6+t4Xrr2NcQte2zFDWvlYAsqS4vmGUleQ6Ab5Rfa/MO
	 FLf7D/tLFQZkv4bH5mQrRIh6pFVNmTC0Mjhr38zFjnFhZbCLtZFb1UeGnUpsJOtVlka1o
	 ASS9xj/7EKkOGcgyjgN5X4WCR7QgFHs2IMAbU/evqyv1oIFInQN774FjaSDOCSX3BcwbZ
	 LoOKB4JyxsBzxmPS0F63BhwBG+ARlDNx31IHZnz94g69WNTIWDuUuXpXYaOsk3aOyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009108;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BmIZY9W1Zpi+dDNRiNebCtu2jjmlrlSmrBb1MqenUNs=;
	b=XzSIej3vENvgXK/NWr6A9T9157kUjm18H4GoPaMYfbkEAopjqSBDVJdekEYJUNLqQpb0
	 DP/ljSx7SQs3hiM04j/hSbPS8mXaRqomRN7AX2qSahukhTH0uEnAwoc55xsLLZkw6zrfF
	 7dd1fqSjT75frxwAkIvDcEMR9dS+PmUlhNnUzAJb5SjT28q+IGrYDMgux7Fa39qSAaEVH
	 MUdrB5Xv1dbfN/zlPcTiJ0rxiYfiyeA2zoODKAHPDMlUCaKs+7lT30rH0C9Pu2SZu/qLs
	 HNS4wQsSnfrC0XLkLHi3qO9lz6G1vgpI7b0cDGeOJAQVzR2iT4BRipju0KL1cSFiR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WyV5AIhY;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DF9606A33C;
	Mon, 30 Nov 2026 03:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DF9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WyV5AIhY
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BmIZY9W1Zpi+dDNRiNebCtu2jjmlrlSmrBb1MqenUNs=;
	b=WyV5AIhYW7Ek9JxZxVUXHu8Ll6FCQ0GZkCub0D0Mos37a3RnMqvXlueS05h8x7dEFgZgL9d/a
	zA+QCs+z7nEU1qiBODRUc0LLs++ZSFFDc9ryOpT7WeeFjAMXPfWDzmex6JWWPU09gS2IAISsX6O
	wnpS/kSRnm+07gTN8pshuf4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jd8WB3CNmzcZxt;
	Mon, 30 Nov 2026 11:23:50 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A24D240591;
	Mon, 30 Nov 2026 11:25:04 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:03 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 06/12] x86,fs/resctrl: Let the architecture refuse RMIDs
Date: Mon, 30 Nov 2026 11:24:41 +0800
Message-ID: <20261130032447.3400694-7-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

resctrl allocates an RMID by walking a free list over the whole rmid_idx
space. An architecture that assigns the counters from a shared pool caps
the monitoring groups to the number of counters while the default
assignment mode is used, and needs a way to tell resctrl which RMIDs are
beyond the cap. The rmid_idx space itself cannot change: rmid_ptrs[] is
set up on the first mount, and RMIDs in limbo outlive an unmount.

Add resctrl_arch_rmid_valid() and skip the RMIDs the architecture
refuses in resctrl_find_free_rmid().

resctrl_find_cleanest_closid() only considers the CLOSIDs that can
allocate one of the remaining RMIDs, so a CLOSID whose allowed RMIDs
are all in limbo does not hide another one that has a free RMID. When
no CLOSID can, the first unusable one is returned, and alloc_rmid()
then reports why the RMID allocation failed. A CLOSID with no RMID in
limbo has all its RMIDs on the free list, so it is taken without
scanning the list.

The hook is a no-op on x86 and, for now, on MPAM.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/x86/include/asm/resctrl.h |  6 ++++++
 fs/resctrl/monitor.c           | 29 +++++++++++++++++++++++------
 include/linux/arm_mpam.h       |  6 ++++++
 3 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcdcfd87..0cd5e17857a4 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -181,6 +181,12 @@ static inline u32 resctrl_arch_rmid_idx_encode(u32 ignored, u32 rmid)
 	return rmid;
 }
 
+/* x86 can use every RMID */
+static inline bool resctrl_arch_rmid_valid(u32 closid, u32 rmid)
+{
+	return true;
+}
+
 /* x86 can always read an rmid, nothing needs allocating */
 struct rdt_resource;
 static inline void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r,
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 6da838a41200..b9896a0df35b 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -216,12 +216,13 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 		 * to be if it were used with this CLOSID.
 		 * If the CLOSID is irrelevant on this architecture, the two
 		 * index values are always the same on every entry and thus the
-		 * very first entry will be returned.
+		 * very first entry will be returned. Skip the RMIDs the
+		 * architecture does not allow.
 		 */
 		itr_idx = resctrl_arch_rmid_idx_encode(itr->closid, itr->rmid);
 		cmp_idx = resctrl_arch_rmid_idx_encode(closid, itr->rmid);
 
-		if (itr_idx == cmp_idx)
+		if (itr_idx == cmp_idx && resctrl_arch_rmid_valid(closid, itr->rmid))
 			return itr;
 	}
 
@@ -235,7 +236,9 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
- * choose the CLOSID with the most clean RMID.
+ * choose the CLOSID with the most clean RMID. A CLOSID the architecture
+ * cannot allocate an RMID for is skipped: some of its RMIDs may be refused,
+ * and the rest may all be in limbo.
  *
  * When the CLOSID and RMID are independent numbers, the first free CLOSID will
  * be returned.
@@ -245,6 +248,7 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 int resctrl_find_cleanest_closid(void)
 {
 	u32 cleanest_closid = ~0;
+	u32 unusable_closid = ~0;
 	int i = 0;
 
 	lockdep_assert_held(&rdtgroup_mutex);
@@ -262,6 +266,16 @@ int resctrl_find_cleanest_closid(void)
 		if (num_dirty == 0)
 			return i;
 
+		/*
+		 * Leave a CLOSID that cannot allocate for last so that
+		 * alloc_rmid() can still report why the RMID allocation failed.
+		 */
+		if (IS_ERR(resctrl_find_free_rmid(i))) {
+			if (unusable_closid == ~0)
+				unusable_closid = i;
+			continue;
+		}
+
 		if (cleanest_closid == ~0)
 			cleanest_closid = i;
 
@@ -269,10 +283,13 @@ int resctrl_find_cleanest_closid(void)
 			cleanest_closid = i;
 	}
 
-	if (cleanest_closid == ~0)
-		return -ENOSPC;
+	if (cleanest_closid != ~0)
+		return cleanest_closid;
+
+	if (unusable_closid != ~0)
+		return unusable_closid;
 
-	return cleanest_closid;
+	return -ENOSPC;
 }
 
 /*
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..76c192302bc6 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -63,6 +63,12 @@ u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid);
 void resctrl_arch_rmid_idx_decode(u32 idx, u32 *closid, u32 *rmid);
 u32 resctrl_arch_system_num_rmid_idx(void);
 
+/* MPAM does not limit the RMIDs yet. */
+static inline bool resctrl_arch_rmid_valid(u32 closid, u32 rmid)
+{
+	return true;
+}
+
 struct rdt_resource;
 void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r, enum resctrl_event_id evtid);
 void resctrl_arch_mon_ctx_free(struct rdt_resource *r, enum resctrl_event_id evtid, void *ctx);
-- 
2.34.1

