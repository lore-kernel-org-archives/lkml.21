Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520766;
	b=uSjUIJFsc4rRed3PI9MF0qPj9ohzH/R1RHDNcNJCDEbjKWP6S1vT9argK4Iso3C2UreP
	 ff3PIGwokObip7Ausl18H/RkqkJq1rieSIOc8jqcn0SkcaiZyMBBXqKpz1scpZqhhqZWd
	 58AsHJF7XU+h/fd279kMNWt9Kpb1oyFXciUyu7zZ6sx+daxAdapOetaIUtyVl6+mbkBL7
	 CNclatRi/fF0Ry39WwbvdDIbNgNxkuSZTmFXvhKfKEAobof8sY1qrUw5xRKtYb0E5WXXY
	 r6DI3GDFmfGsfO+4RWpk1JjlJjNaD13mMMft1FmH48FPpUGxqBBUsRXbpcxF8PHaw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3R6WPzKPS1qVxMmsGG6Q8rAjWMbL0UmmOf/1iQ69r7U=;
	b=Le/Wfg3XRoIJY2hFTwosDQe3MlyegSKIKoZ7yrn5ByLvEKTYw2cHwGe6l77/lSGX8ac9
	 K/9ZMOF/GSFvbxlTzKb6ON3z93rhroCfD7a3OISePEJAHsXBbVQvJTiIPatw1we7Bf07o
	 zaTHYku6RCb9hqxLvmGYs3n0QjLMtCyy52xhSJi9yAgW2+DzGKZQ6eF0I0VeiIvnCLM+C
	 FUFeGqiiGi3u+MkQ6MyDRF0ueFoVGiZG73bib9pnsyWJbk4ZdD30jP6pfL/Teb2U8bfjn
	 esy/ebDtz8UJOAdqE1ZVc0X5Z7zBzaaDqT0xMcyhfWomkfa+IyFYSYGHZe6lBbIW2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UdhbSane;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E932B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E932B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UdhbSane
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFG9jt2827373;
	Thu, 17 Dec 2026 15:19:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=3R6WPzKPS1qVxMmsG
	G6Q8rAjWMbL0UmmOf/1iQ69r7U=; b=UdhbSanekM2FkiPLjBDfvRrw7uUXZycbp
	0W0pXLjKG20Xo/Rhwa/79DZ+Rpxy7541gC3YybttB7f4vRyPfTdLJXIVcwmFw82U
	hCSFmEPygJFEWyHvQsCypuihmSNitIyztiUAzpRXAyYRRn9Uwj2BAY1f2IL/Z8b8
	6GicJNVS+qkOKF566UG0MUyKkEcLAuKGwLLacrzv9TYlhPNqchxSETP5B1dfbJiT
	QH66117rG8BBWrfYEJlF+0IPvssWrVLI7sOa14mJu3OTIvlUy1MedtOGItVatGV4
	kiKk7VbRV5ydA/koqh0qzBIBv9T8WBL+mFZ33lHj0wgmmaSoY4vqA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbtxu1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBYMb0279479;
	Thu, 17 Dec 2026 15:19:05 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbfrvx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHFJ3nQ14156524
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 15:19:04 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 96A075805A;
	Thu, 17 Dec 2026 15:19:03 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0798158052;
	Thu, 17 Dec 2026 15:19:01 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.124.210.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 15:19:00 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: linux-kernel@vger.kernel.org, tglx@kernel.org, peterz@infradead.org
Cc: sshegde@linux.ibm.com, mpe@ellerman.id.au, nysal@linux.ibm.com
Subject: [PATCH 2/3] cpu/hotplug: Extend CPU maps locking in SMT control
Date: Thu, 17 Dec 2026 20:48:31 +0530
Message-ID: <20261217151832.648950-3-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217151832.648950-1-sshegde@linux.ibm.com>
References: <20261217151832.648950-1-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: QV_00uTl0bEARNO9RuxkGytLDQZGToMK
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b23fd6a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=lfIDUSQHK-lHLacAcVUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX1LgY4XGT4BAh
 lK71t3Bxl4/VxSjNHZos3Mfu7T7yP/fHQlmN/RG3rUoTRUK/ObnJzgpTG5ct4VU3AYsFRMfx5j/
 iiBvQGZhJzHmfIf03VFSxjomwhALeDnipQ/nUvtZcR/qYCj2WIPkPz5ZwD8Q8tnPMQPbq15fksK
 gAbJt63UeYV3T2owoDkKvFyrcLk5qGX5HH/J7/0a0io+gLB61wQx/KzWyGQjiPtmgeFUHN9wMGu
 2Wtqz7mlUNz6g+2Dx5bvOgtAiTkUqYiH3aPLubW98BmfAvNvBJhxtuvU+itGMlY9XPue3x+B93P
 BfhjL97XQgrKFTcwYPgsGmDwZS8GtsOZRFDASEocrD5jhRzDA68TaaUTwVJ2OAA4lqfjkC215DB
 mFyB8lisAnL9e3w6N8gaalPK0KW+LFan4WMXYSclHcxqLZo6q+EXN0NsYyHvb009Jy4EiouZ9nz
 bG96HbQcTF/0oA7WtnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX6LvF+6NDabam
 B+HE4+UnK/242pEXvnUxoORT5VVsPa0UAPSP6JusuxvnqunlVRNzxM6hiQ3l/JmkrwsidyKmDIb
 ISst8SMK6HBZ9IQSzjnMIRv+z0BF6K0=
X-Proofpoint-GUID: QV_00uTl0bEARNO9RuxkGytLDQZGToMK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

Hoist the CPUs maps aquistion up and use the newly introduced
internal helpers.

No functional change intended.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 kernel/cpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index e7c8ced62ebb..c55718fa48d7 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -2946,16 +2946,19 @@ __store_smt_control(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
+	cpu_maps_update_begin();
+
 	orig_threads = cpu_smt_num_threads;
 	cpu_smt_num_threads = num_threads;
 
 	force_off = ctrlval != cpu_smt_control && ctrlval == CPU_SMT_FORCE_DISABLED;
 
 	if (num_threads > orig_threads)
-		ret = cpuhp_smt_enable();
+		ret = __cpuhp_smt_enable();
 	else if (num_threads < orig_threads || force_off)
-		ret = cpuhp_smt_disable(ctrlval);
+		ret = __cpuhp_smt_disable(ctrlval);
 
+	cpu_maps_update_done();
 	unlock_device_hotplug();
 	return ret ? ret : count;
 }
-- 
2.52.0

