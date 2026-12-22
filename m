Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946673;
	b=NgX+cMcrovK0yFIpBeFO4VIsh6wYEa6tCObYCmWsSqJGxCOmQ+RApmiXFJe3vuR7YsH7
	 F6l1yynZj67HWzDkMFl6WHrFta+lPbiKkKlH9wjdhIG46A9EfhuF7igeDpYqilDokCP74
	 IXEcIOWJ88WtPy35u+T1hbcGjPI0UqlW/usGOXDcOxk7XtteuEvrbQMuAA7hrKiGVT0Dh
	 VY6yCftwWKGvdiaQ50d9/8K877YIxlpgW2/DHdBJ6/ErQ/8npT/FX4zL3xXnozXiNHZHh
	 qOjaeHpNvGfNKxM2cSTgJtVS9LVNkhDF4v8QyY9Xs1UVYV3OD3clqMRvqzWBQ5ce9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MC3U06ezKKvRyv6g44bI3SLGmCiwkckshJ8b4uTTG3c=;
	b=RwFv6zU0lByGdD8eUdzdjtjThjpZFt+Nw0eRsKdFMc9DhFoirj1v4H2h8hjtvesfZN3P
	 pvoe11L/O69/y7HcoVtWuyDumfwAvVrG4jPyFsr4bTq+XT81Npyg27qmHa6zCLTaU1XH+
	 EsIoEDfMVv+lsTHoRn3V6ComSlEX9dre07SOPfbDNJqfWPMALuKb44PeY3B79wHHE8xUv
	 8KGjuBfOabvjOzegOgWwdkIPk6cohFfo5FenCZHEEr3TCpT7Jre/5tBhFKoRsG8jZOeXC
	 vf/113bJs0qbdmXkhtxF2cfGhmTNTkjxQg8CDcQVBVN1nmbaZpr1DncaYDo+G7ZXP4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HFPYBB1K;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73556606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73556606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HFPYBB1K
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXWfN3180463;
	Tue, 22 Dec 2026 13:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MC3U06ezKKvRyv6g4
	4bI3SLGmCiwkckshJ8b4uTTG3c=; b=HFPYBB1KdOfWhxNfNC27m9j8CelYJvcjl
	XFI5WJCFbBCMgTdrCkHw9r+4GvknOf+fWuF1oC38HXPWG6B5NN6L8IHqC0dF4CM4
	PHpSmhIbEBMMeJ6sg0aN5Z/QSAVLL84rocDJFicuy2/l8YxWrmxNAj8t8OWRw+Ln
	9DMb0YTaeGwW3wvY09P6shGrqaUl9kxwH23yABupYRMo2dd3NN1dOk3fLcqyWfi0
	XY8clNWgti1+ak0VcT23D/NIbNj99vHsIkP6g+icIgpJoIbsR9XU0sCylZ4S0Fpy
	oQWNS4IDbQ6JHU3zpzui91ARaJTkWQaa3UovEDDmIHxALc0mF5H8w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm690t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:42 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYQFs086991;
	Tue, 22 Dec 2026 13:37:41 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgydf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDajQZ48759058
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:36:45 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 89EE05803F;
	Tue, 22 Dec 2026 13:37:39 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6059C5805A;
	Tue, 22 Dec 2026 13:37:36 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:36 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 02/11] powerpc/sysfs: Remove stale smt-snooze-delay=
Date: Tue, 22 Dec 2026 19:07:17 +0530
Message-ID: <20261222133726.206675-3-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX0b3VHN119UwY
 CFRBRQqK1okMRz2uUg0HpIfhmEKM3rdIVC/ZLSrFYqUNK/IempeShXSFOUsAHv9gDyHbBSyoXdb
 DfnPAm69fh1JphOOjs0tHQnEgc+gyJLR3dzNu/rWqTzRQAaUj+2htozrIIa6m/Ht6p/x3kp8+OP
 2zXJcuBB9trf5yLS9QBYIRFz11vPrEbhghoG6BGc98HjfScb5GTZU3e1aFLU8K7a2Bqh2KKOUuf
 v96NhC4SEJhRxeWi/mHb29IpuV8IUj6KDMA8bWdVHidzwZoooX9Y+VnVFTsHRL8Z697G2CogDcd
 /9Ai2zc3DT3WPsvErOhTcYc5rgJiOJNT96ZHD7KkBPGT7rQyRkonZhadcyJ4CTmteuNge0NYiHm
 XcgDLIWxYmbujE3ZabWFeuE0uSsdi/pQ96V0FqwtlQjJgM1h29AZuKPd3s02BrtBsbZcr5+S9oa
 xBILhVg+FaZJNCQbwRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX1jkaNr012OMK
 tX+1GJr44NeHw1UHRBkuei67iFwm8+mhmFepQVrILzjDv73m96JrA4D58mzSDXS8iiwYJxV8mVi
 PxzfEy9Vcz+1kSVrIHB2tHWA5GEuKtE=
X-Proofpoint-GUID: G27x64fJm08AxDSOWmkp3pVvEq_UfPbh
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a7d26 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=WA9w_dwk129Nrbticr0A:9
X-Proofpoint-ORIG-GUID: P-T7BiwFywm77zTSCnKUDhdpOWULW7it
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037

The SMT snooze delay has not been functional since commit
3fa8cad82b94 ("powerpc/pseries/cpuidle: smt-snooze-delay cleanup").

The sysfs attribute currently returns a fixed value of 100 on reads
and ignores writes, while the kernel command-line parameter has no
effect.

power-utils too have deprecated the support with commit
c788e48 ("ppc64_cpu: Remove smt_snooze_delay"). That was the only user
of it.

Remove the obsolete sysfs attribute and command-line parameter
handling.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/sysfs.c | 58 -------------------------------------
 1 file changed, 58 deletions(-)

diff --git a/arch/powerpc/kernel/sysfs.c b/arch/powerpc/kernel/sysfs.c
index 2100c5e2c821..9fa12e0a2a25 100644
--- a/arch/powerpc/kernel/sysfs.c
+++ b/arch/powerpc/kernel/sysfs.c
@@ -34,54 +34,6 @@
 
 static DEFINE_PER_CPU(struct cpu, cpu_devices);
 
-#ifdef CONFIG_PPC64
-
-/*
- * Snooze delay has not been hooked up since 3fa8cad82b94 ("powerpc/pseries/cpuidle:
- * smt-snooze-delay cleanup.") and has been broken even longer. As was foretold in
- * 2014:
- *
- *  "ppc64_util currently utilises it. Once we fix ppc64_util, propose to clean
- *  up the kernel code."
- *
- * powerpc-utils stopped using it as of 1.3.8. At some point in the future this
- * code should be removed.
- */
-
-static ssize_t store_smt_snooze_delay(struct device *dev,
-				      struct device_attribute *attr,
-				      const char *buf,
-				      size_t count)
-{
-	pr_warn_once("%s (%d) stored to unsupported smt_snooze_delay, which has no effect.\n",
-		     current->comm, current->pid);
-	return count;
-}
-
-static ssize_t show_smt_snooze_delay(struct device *dev,
-				     struct device_attribute *attr,
-				     char *buf)
-{
-	pr_warn_once("%s (%d) read from unsupported smt_snooze_delay\n",
-		     current->comm, current->pid);
-	return sysfs_emit(buf, "100\n");
-}
-
-static DEVICE_ATTR(smt_snooze_delay, 0644, show_smt_snooze_delay,
-		   store_smt_snooze_delay);
-
-static int __init setup_smt_snooze_delay(char *str)
-{
-	if (!cpu_has_feature(CPU_FTR_SMT))
-		return 1;
-
-	pr_warn("smt-snooze-delay command line option has no effect\n");
-	return 1;
-}
-__setup("smt-snooze-delay=", setup_smt_snooze_delay);
-
-#endif /* CONFIG_PPC64 */
-
 #define __SYSFS_SPRSETUP_READ_WRITE(NAME, ADDRESS, EXTRA) \
 static void read_##NAME(void *val) \
 { \
@@ -845,11 +797,6 @@ static int register_cpu_online(unsigned int cpu)
 	if (!s->of_node)
 		s->of_node = of_get_cpu_node(cpu, NULL);
 
-#ifdef CONFIG_PPC64
-	if (cpu_has_feature(CPU_FTR_SMT))
-		device_create_file(s, &dev_attr_smt_snooze_delay);
-#endif
-
 	/* PMC stuff */
 	switch (cur_cpu_spec->pmc_type) {
 #ifdef HAS_PPC_PMC_IBM
@@ -943,11 +890,6 @@ static int unregister_cpu_online(unsigned int cpu)
 	if (WARN_RATELIMIT(!c->hotpluggable, "cpu %d can't be offlined\n", cpu))
 		return -EBUSY;
 
-#ifdef CONFIG_PPC64
-	if (cpu_has_feature(CPU_FTR_SMT))
-		device_remove_file(s, &dev_attr_smt_snooze_delay);
-#endif
-
 	/* PMC stuff */
 	switch (cur_cpu_spec->pmc_type) {
 #ifdef HAS_PPC_PMC_IBM
-- 
2.52.0

