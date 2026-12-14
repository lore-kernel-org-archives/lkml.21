Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245103;
	b=p8esXBazS56/Zol332zJLXaFIX/fR6P991LhhQb1jtbdS/PLiEudX7JwEX94PpbgFgOy
	 vmQT3ZHe0D23vrqfYSL3KWqz0ji6/sk0f5FRPdDbxYs7bRYI7eCLGgEdPHkrtQM8rEIzH
	 g3e+t6ch4m7mmYEK9PqnE8WNmMiRE54Sk4CFdQ49k+Io1pynPKzc0mBYpL/Rq00kvNvAX
	 s6vgQ/D6vok4eSd7gO5vdc9pS7TGOm7njOLs6cQrM7+QHGmlRe8D53d4iaTMM/ax2wcFY
	 PS+F0YItLocyneKpIcF3QNzH4+xyh4Bax5Ly3pxliUpAK4MUmXwcm7prP35nw3qJo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dDrZZSiKsO1Ke13szCMTBix4RWGcY5wm3XbP3OseJ10=;
	b=rWXD6Z1rTe8bTwfe3v50e3ItPgANFclT/cHQZw8plfJq6ZCVebMAyyReKP935eqY9pMH
	 fglPydOBC25JsrRWBKFiAFaGIt+W0uXtLNQDIQkb6km36iHtlFsHZlbuXiWk8G9pqS3IV
	 GktzUfMg64eSa5KYkxBVnhW0CIVWr9LFeY0QjOsDEvjsF/nMG5kRZ67zCYLxO9rGue+XD
	 Is945CSu2qHi9WrtGqc7AxRDEJli2qKNweB55AKy2z/W5Lnxf0vlz6ZHXkN0j+V22Lz9o
	 2JIqGyk6mwR5kS4lnodkXu9d3WYfJ773JnHnGYwilj/r4swspZKVquUjvrj/f2ObrsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W8sd4mmM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C003C606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C003C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W8sd4mmM
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UffJ901302;
	Mon, 14 Dec 2026 10:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dDrZZSiKsO1Ke13sz
	CMTBix4RWGcY5wm3XbP3OseJ10=; b=W8sd4mmMGtgptjvxq4U/YfJTuHqUWudFn
	YqhTIUh/kjFrRHOuVLMsvFTzBSWii2n/Z8Tt6DsxIiXnZi6o46DuB+oh/tTNhdno
	A2VRIsk7kqYyowVAQTmm2vX19EDwYDU5KYlbaGGjXEG0XswTA/t302NY8JAqiKUl
	FY2Ww4mPUOVxlCAqIgUyiEcLdnTdH22a+R/hqq+TA9odLu7ROFNr0IGMc6/ZMAoA
	gx6PAmQQyNL2eEzziML8GVPGcqFiMfbrhVQaaplKhSQBTXo2vdTK94sCqLBxI/jU
	kQjgFWSGHkSsEP+vBm0N1F3iNzjwhQc12E67Hs+9nNSCCgP2l4yXA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0rcf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:44 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHTD569220;
	Mon, 14 Dec 2026 10:44:44 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yc9w8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:44 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAig3a21168892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:43 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C16535804B;
	Mon, 14 Dec 2026 10:44:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6BFF258063;
	Mon, 14 Dec 2026 10:44:32 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:32 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org,
        mattst88@gmail.com, venkat88@linux.ibm.com, samir@linux.ibm.com
Subject: [PATCH v4 3/9] cacheinfo: Get index once while setting the cache properties
Date: Mon, 14 Dec 2026 16:13:47 +0530
Message-ID: <20261214104354.200832-4-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fc89d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=jLnQcKTUVioEG8CEEokA:9
X-Proofpoint-ORIG-GUID: b91eTA5xa5OqoxlNcC0Swutr-XxvA1Uc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXzUJ2ce5NHpkE
 E5AIpV/zYvZBElIFrzMvzrtR6cItnrBXWipvpXUkWnYzoBjT/veVA8uLN7KnJPGiaaMx+IEXzNz
 HXNW7Yo0U0j+Vplt8UOK0u3+mCoNSrI=
X-Proofpoint-GUID: nUx-Uai3RsZ3Lp0DIKBQikk84eB48Ng9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4nIXmmr+eEGe
 TNve1XFf5FOTaXpX1C+/6zodmsxgD1+oMDsKJWpLhzIs6nIChDLVXLQADZE+wvUSdKzCTh5D5uB
 9VlAItMQJqOiG949VPe5IqcRnHhqVD//LxwDcl99bRWNAzJoRYcRCZ7J4ua+z/5qh3dT2/0BpXK
 87uThB5DofNeOR+SEINvDmNoehU8WOHChf/jZZQ3uT3Ar+nRCUcfe1IyYFaVWt6/90k99jiVTmF
 YSqNxd9UIAlxUXhpFA/C3I61Diqiks/fmGdu1bM4iPIhKkSB4+KEXeO/aSV0PcQZW1pz1OU/fTN
 cA3JQ71MlQa8OelsVeuJLTMQKX7ES0xE93Bn3WEwGKwhpY1umEtkP6Uq/caCoixgd0cboj4e6q2
 MPIxJmoXVO97/8C5q4Vi+S/KIKbIcvU6pFXwnob127QTp2Kewm3IDo+GBeu6tQg/QX1NojWdPSu
 a7ZtZ3D12BlyDB+M+kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

Instead of querying the index for the cacheinfo leave, query
it once and use it in subsequent APIs.

Since powerpc uses device tree property check to check the type
this helps to avoid repeated checks.

No functional change.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c | 31 +++++++++++++------------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 4a23377e9312..5c65ae978635 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -165,24 +165,19 @@ static inline int get_cacheinfo_idx(enum cache_type type, struct device_node *np
 	return 0;
 }
 
-static void cache_size(struct cacheinfo *this_leaf, struct device_node *np)
+static void cache_size(struct cacheinfo *this_leaf, struct device_node *np, int ct_idx)
 {
-	const char *propname;
-	int ct_idx;
-
-	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
-	propname = cache_type_info[ct_idx].size_prop;
+	const char *propname = cache_type_info[ct_idx].size_prop;
 
 	of_property_read_u32(np, propname, &this_leaf->size);
 }
 
 /* not cache_line_size() because that's a macro in include/linux/cache.h */
 static void cache_get_line_size(struct cacheinfo *this_leaf,
-				struct device_node *np)
+				struct device_node *np, int ct_idx)
 {
-	int i, lim, ct_idx;
+	int i, lim;
 
-	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
 	lim = ARRAY_SIZE(cache_type_info[ct_idx].line_size_props);
 
 	for (i = 0; i < lim; i++) {
@@ -199,13 +194,9 @@ static void cache_get_line_size(struct cacheinfo *this_leaf,
 	}
 }
 
-static void cache_nr_sets(struct cacheinfo *this_leaf, struct device_node *np)
+static void cache_nr_sets(struct cacheinfo *this_leaf, struct device_node *np, int ct_idx)
 {
-	const char *propname;
-	int ct_idx;
-
-	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
-	propname = cache_type_info[ct_idx].nr_sets_prop;
+	const char *propname = cache_type_info[ct_idx].nr_sets_prop;
 
 	of_property_read_u32(np, propname, &this_leaf->number_of_sets);
 }
@@ -306,6 +297,8 @@ static void cache_of_set_props(struct cacheinfo *this_leaf,
 			       struct device_node *np,
 			       unsigned int cpu)
 {
+	int ct_idx;
+
 	/*
 	 * init_cache_level must setup the cache level correctly
 	 * overriding the architecturally specified levels, so
@@ -314,9 +307,11 @@ static void cache_of_set_props(struct cacheinfo *this_leaf,
 	if (this_leaf->type == CACHE_TYPE_NOCACHE &&
 	    cache_node_is_unified(this_leaf, np))
 		this_leaf->type = CACHE_TYPE_UNIFIED;
-	cache_size(this_leaf, np);
-	cache_get_line_size(this_leaf, np);
-	cache_nr_sets(this_leaf, np);
+
+	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
+	cache_size(this_leaf, np, ct_idx);
+	cache_get_line_size(this_leaf, np, ct_idx);
+	cache_nr_sets(this_leaf, np, ct_idx);
 	cache_associativity(this_leaf);
 	cache_of_set_id(this_leaf, np, cpu);
 }
-- 
2.52.0

