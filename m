Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845523;
	b=ix5hHlMKG5tW6Zh12Sf72LMkB4i3RpHrxjbDon3cpd2uRhniXPyysClQPIU6QNsXnSBi
	 wWf5RmVOUy35utPnO1Z8Zgt9k58rzIrP6RxBhMsl3fBde0tmBaPYGcF0Z0OpDsBoC5oWV
	 aW4/b0FrjK/2vqLUNqBqwKMRbtmSPf9RZCAPTGjfqDrUrRuaiQzhagJp6BR1RrGL3d5gH
	 hJSlKyV7T4inIAPIWragWYshygjvTY8sdyIrYMfl3P6VY/LC2eAqxKn1bCBQWPsGj9dge
	 VoL9AVTrsSWDbp81WaudrKA3mYR0flBPglXXQRqZSdCwlGEiTByEbxkYuQdG3ZT0Oug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845523;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2zyYIqH6eNerb0mbM03DSVh3FKM2CRkILNXAtbCeCKc=;
	b=E46XYEo0rDH8KNsQWWBiSy1N/g6QVjyRtj9ZRjUnUoqCpvCNqujCChcu2njGkoz1PO4p
	 SdWW+Uj5alvqAE9NJ7qtEnEjHId3rsrsfMcAo/M/la3l2tD+Fun9LKYGv39/S/hcifQbE
	 qGX5Qucs6jObvQf7BU9MKQqfJ+P0u2jUyxoMgllj+fMLbgkrtdGgj/3k92a/Notb5VO1h
	 8nZwn+1yP1CfaI9I6WKxP2fcLbmUCEfIRnCphi9Fsl+FocCdJwcqztgNAb/wVL4H2TREL
	 K6TzsgFwt7QOY5rYP7X8hpJUq1bh3quiFIKq6RfGIxBxX9WKHxclXmmuDL5Di+lRJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F73606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F73606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07453671|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0304843-0.000394835-0.969121;FP=5184585697391641790|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=fuhao@open-hieco.net;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kSk07y4_1797845508;
Received: from higon..(mailfrom:fuhao@open-hieco.net fp:SMTPD_---.kSk07y4_1797845508 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:31:52 +0800
From: Fu Hao <fuhao@open-hieco.net>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com
Cc: linux-kernel@vger.kernel.org,
	tingyin.duan@gmail.com,
	Fu Hao <fuhao@open-hieco.net>
Subject: [PATCH v6 2/3] x86/cpu: Get LLC ID for Hygon family 18h model 4h
Date: Mon, 21 Dec 2026 17:31:49 +0800
Message-Id: <a81396fa5af209facdbe07346d437cb96a2b62d0.1797842595.git.fuhao@open-hieco.net>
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
Content-Transfer-Encoding: 8bit

Add support to calculate LLC ID from the number of threads sharing
the cache for Hygon family 18h model 4h processor.

Signed-off-by: Fu Hao <fuhao@open-hieco.net>
---
 arch/x86/kernel/cpu/cacheinfo.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/arch/x86/kernel/cpu/cacheinfo.c b/arch/x86/kernel/cpu/cacheinfo.c
index 13ed16527..4d8833c15 100644
--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -305,10 +305,19 @@ static unsigned int get_cache_id(u32 apicid, const struct _cpuid4_info *id4)
 	return apicid >> index_msb;
 }
 
+/* LLC ID is calculated from the number of threads sharing the L3 cache. */
+static void __calc_llc_id(struct cpuinfo_x86 *c)
+{
+	u32 llc_index = find_num_cache_leaves(c) - 1;
+	struct _cpuid4_info id4 = {};
+
+	if (!amd_fill_cpuid4_info(llc_index, &id4))
+		c->topo.llc_id = get_cache_id(c->topo.apicid, &id4);
+}
+
 /*
  * AMD/Hygon CPUs may have multiple LLCs if L3 caches exist.
  */
-
 void cacheinfo_amd_init_llc_id(struct cpuinfo_x86 *c, u16 die_id)
 {
 	if (!cpuid_amd_hygon_has_l3_cache())
@@ -324,15 +333,7 @@ void cacheinfo_amd_init_llc_id(struct cpuinfo_x86 *c, u16 die_id)
 		 */
 		c->topo.llc_id = c->topo.apicid >> 3;
 	} else {
-		/*
-		 * Newer families: LLC ID is calculated from the number
-		 * of threads sharing the L3 cache.
-		 */
-		u32 llc_index = find_num_cache_leaves(c) - 1;
-		struct _cpuid4_info id4 = {};
-
-		if (!amd_fill_cpuid4_info(llc_index, &id4))
-			c->topo.llc_id = get_cache_id(c->topo.apicid, &id4);
+		__calc_llc_id(c);
 	}
 }
 
@@ -342,10 +343,14 @@ void cacheinfo_hygon_init_llc_id(struct cpuinfo_x86 *c)
 		return;
 
 	/*
-	 * Hygons are similar to AMD Family 17h up to 1F models: LLC is
-	 * at the core complex level.  Core complex ID is ApicId[3].
+	 * Hygon model 4h and later: LLC ID is calculated from the
+	 * number of threads sharing the L3 cache.
+	 * Other models: ApicId[3].
 	 */
-	c->topo.llc_id = c->topo.apicid >> 3;
+	if (c->x86_model >= 0x4)
+		__calc_llc_id(c);
+	else
+		c->topo.llc_id = c->topo.apicid >> 3;
 }
 
 void init_amd_cacheinfo(struct cpuinfo_x86 *c)
-- 
2.34.1

