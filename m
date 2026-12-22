Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946672;
	b=P17NvJFz9DwvzznbJWUKXpSB2KyzIXF8bKShZInzkbPBYhflpSAAOXsvl9aJMht5Ueb9
	 Qk4OD2EjR63OIKwLigBDxu/32R0EmZlf438ygIlllEgk5i5+kGRiHa0kNgjmi6hWr6HTA
	 73xfTuEg/9aJi9R6M08R/bAC1FrNVXF9e58HZ5qjYCjEmsoeH3sfs5nVfvoNAkdWwZhkB
	 HZhnuBH7Ytf4QNo22T1hNzr7LKHSsRL7SF1goJ02Fb7wzzBRufsuNz1f7S9EUEIyZxI08
	 cXKNaTopxiqhENkKCftv9Q4gskfMpnGwWOw6JXfIEZDzZSfx8XM1uP/h6ZoD0mwndSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+67UmbICbDNmuRl3osoToDGOtoClMUpKM29k/PBXOl8=;
	b=ZiFcmYbHv/QmnNmvcNyZ4MA7uPDHT8M4eJVh+qn3YplHo9F0CzQ8XxhG9yGLqHC1DxEt
	 /JBKAVCnA3AfoQYQ6ytKJS1vKQifH/iemP3l+hhJ/t3v2j7z4I5SVyVYYsBbbxsxvVsQM
	 oAOh5wT4UmkkJp1d2a8n+gH7nJroaHSBJfvMZ96E942iR3R29dC+LUCVhNhRbZeK6MyHa
	 1Fz7P8Pzp6Cjgal0RhLdYz3cG08I4hnmxYea9DCYFtvu+xHnlfIuDFPAqya2YZ2lGPG6v
	 AqH6H8i+aS6+qhMZIFUlmLFxcwJ/qSqmAitydCs0S9qM6+PypsYbB7lZmpfT5VFvX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WnS0bmh2;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E788606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E788606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WnS0bmh2
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXUOd584958;
	Tue, 22 Dec 2026 13:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=+67UmbICbDNmuRl3osoToDGOtoClMUpKM29k/PBXO
	l8=; b=WnS0bmh2z9iDf3kk6edHiihVm2ulojlGyqc2IUOgpfNX7G0Qg1Pwy6gr5
	Sz1s7Xf0iFneoCYNNVCwtaMjLh2K96v+67sqgyCSeDVGmGFh/utOy6V2U353AhfJ
	cTv0SUhJ2/kJ4M+Sx9Lz/2W4+ZmTYpoTbfuVWjfCEfhGPs4Aqxir5hSd4PHQqgXw
	ODQzjUpSfw5K5MNw/m+J8pw379VF3FKkUzSaGgcdTRxFMFl6gIsBYdRaphHZkjv2
	w5JB9FivkPxdhPCFZl/W+n8vjpg0HV2aUsTw3C/7DaluD9RJGKLJqlTzeBDyKyvZ
	ePRfxssS7Biz4D47Zp7gw1869B/iw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjets-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYMsS822678;
	Tue, 22 Dec 2026 13:37:33 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xygmc0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:33 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbWWX29491766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:32 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 169145803F;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F01AE58056;
	Tue, 22 Dec 2026 13:37:28 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:28 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 00/11] powerpc: cleanup of few dead code blocks
Date: Tue, 22 Dec 2026 19:07:15 +0530
Message-ID: <20261222133726.206675-1-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d1e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=GnpX5iO4Y8zVe-6n8eoA:9
X-Proofpoint-ORIG-GUID: aGnGHleajWoYRlBU2HhsiAxlWGlrI08W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8lDbUiS7escw
 48rqlOPQ0ltBHjj1Lneh2F7kW7iOrjKO2B8R7seC1zppZO8MN2tFMd+vZmFCk9Tsl/z2WyfnbhX
 mYxKFsopuWeiC3GL90uBEm+Drf6D2dEwB9XXxgz3b0Crm+wCZrB2Ci3yzXaXhQkkCKDquJ8I1PM
 jaZ2jYpXv8cihkRhPuWSDRLEKIU0ZZWk3V5HpLooJja0OzyPwJ4idxae0xgZBIEXyFD7rjifWQx
 wF/GbkV54cyaAAYX9H9Ceb09HaQLw/SmBUwjo4x9YfOBV3OExnEynV38+JWXDRXZRleGGhAGmGo
 jijwW+8eJKFLpKJzXyxr6yF0YFxmkuM9xMOmpEIIl+bs/0dtd5KRILfOx66D2t98w4YsN4y+Dak
 L+3ZP3kBkfBxo+grsAghxtf3ZkAG4V/ZdVii2kQV2vRKV+HyFmSzPPrCmIRbw9UCfnraug5uENN
 Y8gJBKH9ZX3fqDMO4xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX4dftpBj0eOAV
 b0eu5pPPZl2ydkE8BhPxKGbB8aOnI/LINWHyJMOkRJcVtF9iHBUVveXQNCGdfqCs1obxjq1tEHt
 FxeIjgI1916CCE6ptJc45MRNn3VcfVM=
X-Proofpoint-GUID: ePixs9jbW6nFSgkLEl7AZmSlhccuy2aT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

While going through the code noticed a few places where code
is effectively dead and not being used for quite some time.
For example, topology_inited, smt-snooze-delay= etc.

That prompted to do a few more checks across the arch/powerpc/.
Most were manually found and a few were identified by LLM.
Also fix the coding style where it is appropriate.

No changes to the underlying PowerPC functionality are intended.

Note: 
1. This is not a exhaustive cleanup of all such callsites.
2. None of them carry fixes tag, since it is not worth the backport
   effort.

Shrikanth Hegde (11):
  powerpc/numa: Remove stale topology_inited
  powerpc/sysfs: Remove stale smt-snooze-delay=
  powerpc/setup: Remove stale ppc_do_canonicalize_irqs
  ppc32/mm: Remove stale agp_special_page
  pseries: Remove redundant CONFIG_SMP checks
  powernv: Remove redundant CONFIG_SMP checks
  pseries: Remove redundant CONFIG_HOTPLUG_CPU checks
  powernv: Remove redundant CONFIG_PCI checks
  powerpc: Cleanup stale comments in __cpu_die
  powerpc/udbg: Remove functionally stale #if 0 referrences
  powerpc/eeh: Remove unused eeh_addr_cache_print

 arch/powerpc/kernel/eeh_cache.c          | 23 ----------
 arch/powerpc/kernel/setup-common.c       |  6 ---
 arch/powerpc/kernel/smp.c                |  4 --
 arch/powerpc/kernel/sysfs.c              | 58 ------------------------
 arch/powerpc/kernel/udbg.c               |  9 ----
 arch/powerpc/mm/init_32.c                |  5 --
 arch/powerpc/mm/numa.c                   |  9 ----
 arch/powerpc/platforms/powernv/Makefile  |  5 +-
 arch/powerpc/platforms/powernv/powernv.h | 13 ------
 arch/powerpc/platforms/powernv/subcore.h |  4 --
 arch/powerpc/platforms/pseries/Makefile  |  4 +-
 arch/powerpc/platforms/pseries/pseries.h | 13 ------
 12 files changed, 3 insertions(+), 150 deletions(-)

-- 
2.52.0

