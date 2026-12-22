Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944183;
	b=tql7GUVr0VHiU4SEHYQYewdfKlst3rRrs7og+JO/Z7FeerHtVw/udopB8qvCubtP7bOF
	 7yiOovCBToDL7xgRVwZZzIrCWfZKXmwzP8C1NZMW+8If3tW6gqxSGXSsDXrrYqDAh39Ai
	 PEw1Q6jWFp08zhYhLzwnjufUpXCWZvDUPQ6BtDW9XB9djl5aQEAL7wiOeMMkYAUsJkPlg
	 IgtY24nGBiV35C2gaJ2fgwAzejHjx3P0wWTZJ7/cbS3yNNhY6JU4Dj3tDV5ozpd+X61Fb
	 XPxXJqyFXzmRPAEx5IzDERW1ejgYyGS7U0eQMeFCiZkwfTnajwQucH95+X+CFhPndRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944183;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=taVWfQrcz9kjom92WE9uiNBMXb95C5wpxMOxOBjAb9E=;
	b=caA5J40/IdO+oHJb0b46TRYdM13T2Y+TnEQgVA72hnGtZ4W3wUuEEDa/sS3Tw28Cr7u+
	 FMgsdEiNoY5SinUM0nHfrmg4oo+jjNX9Kb9pPnrBJd+bqPTiyJHUfReZd05EchPWCeSEL
	 sVl5S4wCn8eXJONYYYuYcy3g9KlcexYvcYazmjhv38WfrN+/Y7gweggmMabZXvdrquLhv
	 t5ZOy61ntVLgzGa0wxH+7u6YovAM6srySCHq485cobmPKcE2SY4hq2tL985r5EKqs7gPd
	 Pjs4VmMKVqIGNlOYop3MIuNsiHS9vpzIi3yG4+OQ8+Yyeazuucr7tHgALGBeDEtrcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EC9606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EC9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 10be3404fe0711f19a56ed5b684f684d-20261222
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ebe8b638-cdef-44c1-aca8-b99330bf31e5,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:ebe8b638-cdef-44c1-aca8-b99330bf31e5,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:4313bc7b48f4777949e33c0efa170865,BulkI
	D:261222205616GPA1AGOA,BulkQuantity:0,SF:10|66|78|102|127|136|153|865|898,
	TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 10be3404fe0711f19a56ed5b684f684d-20261222
X-User: sunshaojie@kylinos.cn
Received: from sunshaojie-pc [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <sunshaojie@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1632094948; Tue, 22 Dec 2026 20:56:12 +0800
From: Shaojie Sun <sunshaojie@kylinos.cn>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shaojie Sun <sunshaojie@kylinos.cn>
Subject: [PATCH] sched_ext: Document SCX_SUB_MAX_DEPTH
Date: Tue, 22 Dec 2026 20:55:44 +0800
Message-ID: <20261222125544.345111-1-sunshaojie@kylinos.cn>
X-Mailer: git-send-email 2.50.1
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

SCX_SUB_MAX_DEPTH limits how deep sub-schedulers can nest, but the
constant carries no comment explaining its meaning or the fact that the
limit includes the root scheduler. This makes the off-by-one semantics
easy to misread.

The root scheduler is at level 0 and a sub-scheduler's level is its
parent's level + 1. scx_sub_enable_workfn() rejects attaching a
sub-scheduler at level SCX_SUB_MAX_DEPTH or deeper with -EINVAL, so the
hierarchy holds at most four scheduler levels in total: the root plus up
to three levels of sub-schedulers.

Comment the constant to document this.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
---
 kernel/sched/ext/types.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
index 943d8d429a2c..4fc93dfb12be 100644
--- a/kernel/sched/ext/types.h
+++ b/kernel/sched/ext/types.h
@@ -55,6 +55,12 @@ enum scx_consts {
 
 	SCX_REENQ_MAX_REPEAT		= 256,
 
+	/*
+	 * Maximum nesting depth of the sub-scheduler hierarchy, including
+	 * the root. The root is at level 0 and each sub-scheduler is at
+	 * parent level + 1; attaching at level SCX_SUB_MAX_DEPTH or deeper
+	 * fails with -EINVAL.
+	 */
 	SCX_SUB_MAX_DEPTH		= 4,
 };
 
-- 
2.50.1

