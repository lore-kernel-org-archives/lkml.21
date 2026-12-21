Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845394;
	b=g55bcwEq+LqRoI6PEDBE6/x2HENUiZx/I8c5SZ4Y15l+GKYZrhbNZFwh4SgQi2/xQ1Zj
	 KFgOgh8vQ+dd0bAkllPdUVF/5gTACLa0xpkSs+pVQ3xkqKcYB6BKVWKgIhEX0ov0tC4KC
	 v9WaqDAE0KOGovEdW5yb34K/Bn47uczREVrpJF3vIcXiIgwAZFyygW32l0Yg4jw7Fst/R
	 MgxSQU5qP0Jo+oYIztJPik8W/sE6J6Sfoq+hD9OquUTTRaNdUPcSL7W0clAiguFDHCRD5
	 dddCWwglLxl8LeeB+8U+87Un0l/rpMPGrlnYchbbswt9AzcWHZ2+hytXqrD0YsO63Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845394;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WE8IFxyTBRwCLjnjYsAX4PTXiTxccKig4wQIcnbJ9ds=;
	b=O5Q9QWEphqsPG7qGChEZL9hCbpFco6W+0VS4WewxbIshjH5WVM+kJFe6cEoR1UXSrmyA
	 1hq/0HWYt7TamK5xNERV3ozOITb53XklryKzprWfz7W2B/eRpd2lhnDp1wzpbg7YdJLvt
	 tv808fzPbjVXeKIkVDOCn+21DXn6DP4KJwSoOQ0igPfW/IiMRJjlHVFwUZNUSnqJZDgF9
	 ZitCd6LZuIAHJ4Tv/Zap/hBEFHM99b/kiDt585Vw5FTxXKohnhaweNoVUe4vEkgnLIPqI
	 /eYl51xSwlMZgpdhJXMajb9IUjyMkf5xLkLoaDz5sHuYQp0npYl14MWNU9KF9JSWfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497CC606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497CC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2168585|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00583829-9.86187e-05-0.994063;FP=14259654301639649567|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=fuhao@open-hieco.net;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kShyaJT_1797845384;
Received: from higon..(mailfrom:fuhao@open-hieco.net fp:SMTPD_---.kShyaJT_1797845384 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:29:50 +0800
From: Fu Hao <fuhao@open-hieco.net>
To: puwen@hygon.cn,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com
Cc: linux-kernel@vger.kernel.org,
	tingyin.duan@gmail.com,
	Fu Hao <fuhao@open-hieco.net>
Subject: [PATCH v6 1/3] x86/cpu/hygon: Adjust the die_id and logical_die_id for Hygon models 0x4 through 0x8
Date: Mon, 21 Dec 2026 17:29:39 +0800
Message-Id: <1b96bc98f33f3e017cf4c880627599f2916844f4.1797842595.git.fuhao@open-hieco.net>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797842595.git.fuhao@open-hieco.net>
References: <cover.1797842595.git.fuhao@open-hieco.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

For Hygon processor models 0x4–0x8, the die ID should be obtained
from the NodeId field in ECX of CPUID leaf 0x8000001e.

Starting with these models, Hygon CPUs support CPUID leaf 0xb but
do not support leaf 0x80000026. Consequently, the die ID and
logical die ID cannot be derived from the APIC ID space.
CPUID leaf 0xb only supports core and package levels, it cannot
enumerate die IDs within a socket.

However, we found that CPUID leaf 0x8000001e (ECX) provides the
necessary information. In Hygon CPU design, the NodeId field [7:0]
encodes both Socket and Die IDs in the format:
   Bits [7:4]: Socket ID
   Bits [3:0]: Die ID

We can calculate the correct IDs(die_id and logical_die_id) by parsing
this field.

Signed-off-by: Fu Hao <fuhao@open-hieco.net>
---
 arch/x86/kernel/cpu/hygon.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index ec51c2b9a..aa3c835ed 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -193,6 +193,20 @@ static void init_hygon(struct cpuinfo_x86 *c)
 
 	init_hygon_cacheinfo(c);
 
+	/*
+	 * Adjust the die_id and logical_die_id for Hygon models 0x4-0x8.
+	 * In Hygon CPU design, the NodeId field of CPUID leaf 0x8000001e (ECX)
+	 * is now fixed to represent the socket ID and die ID, allocated as
+	 * 4 bits each: socket ID = NodeId[7:4], die ID = NodeId[3:0].
+	 */
+	if (!boot_cpu_has(X86_FEATURE_HYPERVISOR) &&
+	    c->x86_model >= 0x4 && c->x86_model <= 0x8) {
+		c->topo.die_id = cpuid_ecx(0x8000001e) & 0xff;
+		c->topo.logical_die_id = (c->topo.die_id >> 4) *
+					 topology_amd_nodes_per_pkg() +
+					 (c->topo.die_id & 0xf);
+	}
+
 	if (cpu_has(c, X86_FEATURE_SVM)) {
 		rdmsrq(MSR_VM_CR, vm_cr);
 		if (vm_cr & SVM_VM_CR_SVM_DIS_MASK) {
-- 
2.34.1

