Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647980;
	b=BJsUntKex1xWPtLWovQ++KQPu04Wnoexmqi5bNt/Uyq2UdjpAKeqi2SCIEnuuS8ZPX+C
	 XUOic8IBbXidRCSpj3zICui9FTy73mU2hEPDhwm2zzBShNsZg0277CnGO9i0ijQUGWkr+
	 fmUI8p0V6rIhcO78373fRDdE7R3bsJegMuv98i9HzWmQVc6k8DUuKADxHYJC+o6/sCQ/U
	 Nzr5vHo/MYCS0vf8xk9UQsGTSN47l67DEnI0GlArwqRBkedvwsb/Bhy+UVAmC9pcSxcJb
	 LKmvNAAIqwXxofmbuczDla1JRNNlgNG1p7eXtAlS4+eDMpMcAUBOmKb6cswugezeR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ukuUG3gBcbY3aftvXcn8SGcZm/63wW0/T3oqMtoBuHM=;
	b=HzdT3x8uKpxaQw1JDZF6YvTB2s0ooN5CO2872hPA7stOk71zApXEDEOlgTOvxIa2lR2U
	 BmsgwL+JIBZHyQv45z7AvAEJ8k8KFXGoLT0ezeNm1Su4HgVBhvffJDpKkQLZUF3hadAGc
	 A9IKBVfhZeUk0MzzOtaTV8d8C5um16VO7n05DXphroow9ouOQ/xgzlX36M0ZWhIWItuJt
	 1pQ5VbVDDLrCLWqkGWTm2jhnRxLngwK8pwgVDei4n0cPwF228Zpom98B1H0Cdt6WqfowC
	 APmwhYCXe9x07+X8E2BX4hI9d9eSCKiK0jp3tTOmNjUyBf3+EpmEXPpSZ971AJTY7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U2bi7uvH;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394F2606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U2bi7uvH
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINUKx82792934;
	Sat, 19 Dec 2026 02:39:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=ukuUG3gBcbY3aftvXcn8SGcZm/63wW0/T3oqMtoBu
	HM=; b=U2bi7uvHlRz77AvbBMbtGjklx1tEpkUw7FGZEk5Qd58Pf+9UDa829rxsz
	5LuYBLK4Nj74DANwktP5JGGV/kkMFzLcn5j4eriYS64/iTRq+v1lPVurkQPXPiu9
	oeKX/aU/O83dnKrLqBxwuiAZnnlgTCeOZQaI2iDH1fq8pQpHtU5RfDUdS4dRf2hP
	EKw5AYaN2rncpTQaxuBvmlrAIZ5nWDl1o6GwEt+vpr1UP1Gng5wQhLPnK/J0DZKN
	kfc7D+BZVwTBVlA9Tw1m6LInXjaxMFsolO94zayEhhHtPTY1Xj4pQs+FvQKsiK+Z
	+dznJDr3oMAoC3O1PvbzCrnbRaCJQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6uct39-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 02:39:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINYM8a1069925;
	Sat, 19 Dec 2026 02:39:26 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg67jna-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 02:39:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BJ2dPOu65601798
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 19 Dec 2026 02:39:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 02D9B58056;
	Sat, 19 Dec 2026 02:39:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D35B15803F;
	Sat, 19 Dec 2026 02:39:19 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.134.175])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 19 Dec 2026 02:39:19 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR operations
Date: Sat, 19 Dec 2026 08:09:10 +0530
Message-ID: <20261219023909.859278-2-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOSBTYWx0ZWRfX0f8it59YnwMY
 nlyvwEuyD7EPOC4mhRwUb4x0UBGLcIIj+WuAqcykz7GSrXmlnoeyEFCbxbBbH/BEnQ3YeF2ptB4
 clc6avzrJWZGyRVHuHtVKxYuh+tG8OwkVt8LYZnrmo4OcXfZ76EuAI6Q7198ZpIaHsS9dKyzOAN
 K6W4LohSOwo7LUXuFnW2ucj0/8wW7e20Wbtw2Y1lNHmqG9nYuFaO4Q9MO77BxpD2zS58KFz/69w
 Gk2rqaveQgZgYZwToNzHtX5xBZu1JpMmvsU4lcGbn3fxZOE/djxQgqOc7P2bAF7D6gpV8/26YpA
 M1hAD3QN8S8BJpyCDkIMlRFcczfNtIxzWNG0FLDHGqUY8TMbZ8H+IPIvZAnWuZKAigIgnoHSlxd
 wjOKXCnPf1LfXgLX25NxjVIE7kPTvIXgIfQdg1WILH5PE5usw+mHLgMAu40zyK0WhgzbgV1jfSA
 YNDr42xOvGow6zpVqow==
X-Proofpoint-ORIG-GUID: fyCSZ8R503jHGxxDB-rRfhAE8gv20-0D
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b25ee60 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=pbWkTwT_rW4pqxI2ma4A:9
X-Proofpoint-GUID: f6aIsru5Mny_GLnsYjyfCXnVgnG6MBJS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOSBTYWx0ZWRfX0HRI2eW0H+pC
 QR4dKLHNtu8zi1JZ1LsE6utdGxE6hOHX870/aIjq+oD4hgzJOYvSejx6XoPdf3irLjoD+mH/QGs
 kHOVrq3vRR/fZAIsLtOkqXekG2N3yeQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190009

In pseries DLPAR CPU add and remove paths, finds the logical CPU
corresponding to each interrupt server by walking cpu_present_mask.
Currently, the lookup starts from the beginning of the mask for every
thread.

Avoid repeatedly searching from the beginning of cpu_present_mask.
Remember the previously matched CPU and use it as the starting point
for the next lookup. Use for_each_cpu_wrap() so that the entire
cpu_present_mask is still searched if necessary.

This reduces repeated traversal of cpu_present_mask while preserving
the existing lookup semantics.

Also add few changes to maintain consistency like pr_warn instead of
printk, check for nr_cpu_ids instead of num_possible_cpus(), return
-EINVAL, if property not available.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes since v1:
v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
- pseries_add_processor() now returns -EINVAL if property is not
  available or or not enough length. (Shrikanth)
- Use pr_warn instead of printk for consistency (Shrikanth)
- Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)

 arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index 640f52b799ab..7dd44acf9a26 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
-		return 0;
+		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return -EINVAL;
 
 	if (!alloc_cpumask_var(&cpu_mask, GFP_KERNEL))
 		return -ENOMEM;
@@ -300,6 +302,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -310,9 +313,11 @@ static void pseries_remove_processor(struct device_node *np)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
+
+			start_cpu = cpu + 1;
 			BUG_ON(cpu_online(cpu));
 			set_cpu_present(cpu, false);
 			set_hard_smp_processor_id(cpu, -1);
@@ -321,7 +326,7 @@ static void pseries_remove_processor(struct device_node *np)
 			break;
 		}
 		if (cpu >= nr_cpu_ids)
-			printk(KERN_WARNING "Could not find cpu to remove "
+			pr_warn("Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
 	cpu_maps_update_done();
@@ -334,6 +339,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -344,10 +350,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!cpu_online(cpu))
 				break;
 
@@ -371,7 +378,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 			cpu_maps_update_begin();
 			break;
 		}
-		if (cpu == num_possible_cpus()) {
+		if (cpu >= nr_cpu_ids) {
 			pr_warn("Could not find cpu to offline with physical id 0x%x\n",
 				thread);
 		}
@@ -390,6 +397,7 @@ static int dlpar_online_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -400,10 +408,11 @@ static int dlpar_online_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!topology_is_primary_thread(cpu)) {
 				if (cpu_smt_control != CPU_SMT_ENABLED)
 					break;
@@ -421,8 +430,8 @@ static int dlpar_online_cpu(struct device_node *dn)
 
 			break;
 		}
-		if (cpu == num_possible_cpus())
-			printk(KERN_WARNING "Could not find cpu to online "
+		if (cpu >= nr_cpu_ids)
+			pr_warn("Could not find cpu to online "
 			       "with physical id 0x%x\n", thread);
 	}
 	cpu_maps_update_done();

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0

