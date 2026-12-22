Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946675;
	b=ryKcSqKypMqY/olUUSzJ80hv6k2BG645kywQhD44vGR+pnCCStLL2b616xgOHpPlhMdu
	 jcjFCp/+9FoRhEzHb83oWUoVQKwMBtIHeS643twrceTopmg3NK+h5S2hAZDHa+OvTlhVs
	 P5GSYd70gKbLp4iHUeIvHWfAaTfXSKn8dm5VzDjC3GECzu/SEg2H8jglO93Ldt1BUdMhm
	 rsk0nd0nbsmfRhqC4N6zOUj1GJTFo3HxHWhcW+IY7osl34wYwJroToVtempCDSJTqWbWb
	 hR0qPOwJMScOhwchC06eRY+34nyoSiGGrlpsegokuNyaAFolVAnJAbagYegD4Uwk9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hLQQewvoAgOeKn6Un6Py9kYSEUQE1QoEXkmH8eKN8D0=;
	b=uz5s6rs+6Hc5pgKHNKD0yKJdGIG5AaE7rhmP+CJpoSgYUqVOc9DH3nmmC5AKydcA251i
	 X1uivEw2qSjrJ/4RdFS7uBuRxQxQikjEbBByQuGNvhTzT5dTdw7pDVgI6zQqYQhb2hplS
	 NvlefJzgfzn09fjfWk+DBJMIey1ygtpiErSIZQS++dooICW2xlKHzz+TxajOxzISFly9j
	 F6kPq1uV/2Kcy2UPqmmoXyVBwVKhqO4huWdI6kAkquJMQwLhaGrVLjj8/5AogmuZFDmOB
	 uTAQn9/sEdgZ1yluHAlcPLWk848SKWHu05TnoBUbPw9hAjdY9hBb5oUpV/goo5javLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISIg+MX;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFD7606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFD7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISIg+MX
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXVWD584976;
	Tue, 22 Dec 2026 13:37:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=hLQQewvoAgOeKn6Un
	6Py9kYSEUQE1QoEXkmH8eKN8D0=; b=FISIg+MXw01q9svRfdAxlhEEowQz5aGJ2
	xE+HSOX8afUEiS9hJI/AJ5EX4o8e3lypP/SROIFAW04Ftk5Ib6RwR/EO44ijqtCp
	Rfkz/ugDleUBG8TRySXKCAZlNZYm4AWAQVaB3HdyM+freJ+jaImyYrp37Igp0N6w
	s/N44Q3hnSRwN2jTOGjiPA3LohmW5lSZdZA/IPkf/TKJ4c8BF/nqqqsJosRKTRva
	WI5lhqjy/hiX4N3iwGIgWOuTupfpBZdiUH1G3RCzcN7Nxh0ZqFbxD5hBlQ4wAFEx
	mBTs7gHZSFMlSIIp2Vz8VbcjVzdtE2K3icAbd0qMtzjInDSl+LWQQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjeu6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYTfR2328658;
	Tue, 22 Dec 2026 13:37:37 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19g90y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbZQS30212692
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:35 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEF245803F;
	Tue, 22 Dec 2026 13:37:35 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACAEB58056;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 01/11] powerpc/numa: Remove stale topology_inited
Date: Tue, 22 Dec 2026 19:07:16 +0530
Message-ID: <20261222133726.206675-2-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d22 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=-zJfSTzR8IqYpNJqM6EA:9
X-Proofpoint-ORIG-GUID: q6a0ZoD_e-VEgnXqaF2c1Xpvr6pENADr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX15qlF/VxtjaV
 76TOOZZ72waQnxGSt8Cl6PutkoLr/XApG1Lar7sfkEO6YDPAl6DO42FUgOiDNyk+mhM7YSEKc7l
 e+14OnZ52Jgg1/aGE+xIdJy5g0DPKpOgwfLTKnhQc6cLnQ4f42Wmh2+HgyMABJsdBBQqRMWcoNu
 cw223EtVAynDBwg6/PLWDDfdRl90uE86aMndt0vQSonozHuz6AdnWRiIxeFzzV6TVNJsADcwmOR
 Ax8lTVIV7xwH+awswjdqG6gHSoVlMJDGXq+VQpZ6BQ5lJ2o76holgVPpEx3uqG1v1d5xKV4B15w
 cCxEmSoVZu2LgBis8QnzUb9oCbSEiPo+lm5IYXdTMO7rQoy0nq1iR3kZvGni2sbPaGZn2ISnPoE
 gqxRgRnaH0ZU9pVIZycvrBOTxJ9uZSQ0B2uqEiucj9a/gSNi73WSvGF8O9R0hU3guLi9Mw4+D/7
 E30SoTKW0jO+QT8tkog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8r3F2ZbpcYw9
 FDi/uxWQjZwXtyX15pPjshzV21Mqa1KiPG+5ZjVAboMVFoACrcsRsU2PZ+x36rzenAGONgPftq3
 s/7MYryUHc30TsGKX1khR/18wu0JyVU=
X-Proofpoint-GUID: 5cN4Pmsg28QO35naJceZNVEEiFFpqsXu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

topology_inited is set to 1 by topology_update_init(), but is never
read anywhere.

Since topology_update_init() has no other side effects, the initcall
does not do anything meaningful.

Remove the unused variable and its associated initcall.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/mm/numa.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 489f9cbc0b76..33ee9cf3ac88 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1420,8 +1420,6 @@ u64 memory_hotplug_max(void)
 
 /* Virtual Processor Home Node (VPHN) support */
 #ifdef CONFIG_PPC_SPLPAR
-static int topology_inited;
-
 void find_and_update_cpu_nid(int cpu)
 {
 	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
@@ -1443,13 +1441,6 @@ void find_and_update_cpu_nid(int cpu)
 
 	pr_debug("%s:%d cpu %d nid %d\n", __func__, __LINE__, cpu, new_nid);
 }
-
-static int topology_update_init(void)
-{
-	topology_inited = 1;
-	return 0;
-}
-device_initcall(topology_update_init);
 #endif /* CONFIG_PPC_SPLPAR */
 
 int cpu_to_coregroup_id(int cpu)
-- 
2.52.0

