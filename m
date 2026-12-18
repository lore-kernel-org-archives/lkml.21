Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569065;
	b=p8lAVokMDz+UIi06cxomd1t4sFjIsX21liO3ogQ2PjJ+ma5VJol2nT3N9McxvaURM11O
	 KQaRp7s2aVNbniPsYDBuMIy3+a6ZcHkTpns0g58HJOVaExxeI9j74N6SXkiKILYAJtpcr
	 oyVvby812DYP+hQnUt5JWrup0vd2nb7WMVPI0vBajrpsOE57pbgoI8GT0TYR35tWQca4z
	 y8ULd8oUmYsoVgJ9r7bXSkjxbrmDbfvFP0BMHlyFuu9qT+ogIHospV33XLWJ02Vboijqf
	 5Dly2cZ/IOW+7y1JwIi+BaXdkbpesXRiE0nKhXcG8EMnKGkadNHNHkS1k0qLp4oSPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q8rB7UdLtshrDURzoVIiab1hnjAltXQ5W6U3E6a08/s=;
	b=gLSiy4e5PcN6Rj94rrmbQivPeYh+/WbKsG4qQg+u8I8n73xRqynhtNXkovissV0AU+GU
	 Mzxt9yq9SenE/nKB8oWY+P7p/1nv0hXgC/7xcbmNyGm4NCV41tlCXow/DCqFNFYSAs2K/
	 NTQAWuZ22H+I4Ak4TCUqpOYgxfGe+a+sIZQwAKw4Q7/i0wUFuTZ1bJZZwwRkYek9CnMBl
	 Vc5S/QEB2w8+BsKmED8HFcTnaCv/IEjttWKeuzdo+xKYVE8tUlL0n81yugFS2S4ew5xpN
	 APr2hvijxXrRwOryF3xdNVaqHFgdVxmr2RN0XyeOegCLlw78z4JgSz6zPSASTZr5NfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H2oBjts1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3093606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3093606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H2oBjts1
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40HMg3178767;
	Fri, 18 Dec 2026 04:43:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Q8rB7UdLtshrDURzoVIiab1hnjAltXQ5W6U3E6a08
	/s=; b=H2oBjts1Ndo8JG9nNJYSqgNMe79Mx+ZsatvERo1hydLwAB5nCanamS/wV
	pvunitIDycA9ukimdMToDT6PVtJm0NX6RoJy9eVCUPS6wezrxfrmKlJUrc5rLZkZ
	OXyc8decKWnFHrp+4d4oUqu8pImhET+tWy/VM4QWs14g1kkPlgluEL2LGSVwPG7x
	5yr+vZgOEnv8liti3M45tIF6bp2NCm8OdErxHoXPMdhKgzOyj9f/eDHs3DSRmgVp
	ACqBFT9nTFjDhgGWgXotVePvZ72yvBTklmLotxlualZjxJcJ4msXN/yGeaNZqXoo
	NAqxwJZtoAfHyl5HcIkXGCBITr5xQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg5hn0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:43:51 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nfxS1366904;
	Fri, 18 Dec 2026 04:43:51 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmw5x852m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:43:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4hnLC21496480
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:43:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 134D458059;
	Fri, 18 Dec 2026 04:43:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F420E58058;
	Fri, 18 Dec 2026 04:43:35 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:43:35 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Fri, 18 Dec 2026 10:12:02 +0530
Message-ID: <20261218044203.685330-7-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: _9xK9mCEN4ovypc-vMEcL2toTIpz-ICl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX0FT6tNhy0k91
 ujyWG9abuzPhazbV0b5XfB5+RwsTc881Zhv7GLK77LHN0Obuzt2Q016eVsJ1qPYDzlZNtWY9O7m
 kM7/0vKXAmBIw+hd9PmEOYRaDfZ4OKg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX9vZ2MbBWFBdq
 iPjJ1ezrXBIZeAm2L/wIMtynspmICFd2G4G3gxzbOSGJJ1ahrzXaURb98EfGjG3BD2wh63kdI5T
 IfqMm8H0cmq7EbaKBSwEG10dEGDyo03ezGz9QBpHpk+Df9176gBa7KuGkmGnq7AAH9QEf3p8UFr
 CbTJaUgUWzNDyLm8EThgWWoshh7p3XL1wVQALgKClWm9h71f6opzxwVGJCvBe7AZwYpVo5NmHrc
 OB3XI5LExF7TAbEAYbc9Vz1bjrLMUGCWJAcptGJfRSe4fnNs34CYcWYFxhvZ6xsd6kW05sczhn4
 8dPX4NpldQLdKeAlLMHSEsnF0nLhmvbbosyVhG08pnMb6O9V9LZDoBFRSZ4fG3pF/VtuGXC0Eeb
 baKoifz/tnrey9fiwr1t4/pGbJVGgP0zv8QbOS9oXJHgc98aAdqNi4RR5xLYYjEuWoU59DXWYsl
 ZmoFM2dmeF/a/hipWJw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24ba08 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=WKvwF5RHa5WKWevANA8A:9
X-Proofpoint-GUID: yQkwkWzIPemnvs2HHJIVqT_BqQLbfXnZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

On 64-bit PowerPC platforms (both pseries and PowerNV), building and
updating the kexec/kdump Flattened Device Tree (FDT) currently ends up
reversing the order of CPU subnodes under /cpus. During kexec_file_load
(kexec -s), update_cpus_node() deletes every CPU subnode under /cpus and
re-adds them sequentially from the live device tree. Because
fdt_add_subnode() inserts each new subnode at the head of the parent's
child list, rebuilding /cpus this way reverses the order of all CPU nodes
in the FDT. Furthermore, DLPAR CPU add/remove operations prepend newly
attached CPU nodes to the head of the live /cpus child list.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec or kdump kernel subsequently boots from
a reversed or reordered FDT, logical CPU numbering and NUMA node
mappings end up inverted or shifted.

For example, on a 12-core (96-CPU) system across 3 NUMA nodes:

At initial boot (and with this series):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this series:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Additionally, update_crash_fdt() in crash.c was previously triggered from
arch_crash_handle_hotplug_event() on KEXEC_CRASH_HP_ADD_CPU /
KEXEC_CRASH_HP_REMOVE_CPU notifications. Those generic notifications
fire on logical CPU online/offline transitions, which do not alter the
/cpus entries in the device tree. FDT /cpus nodes only change when CPU
cores are added to or removed from the partition via DLPAR
(pseries_add_processor() and pseries_remove_processor()).

This series fixes both issues by:
1. Adding a generic crash_update_hotplug() helper and ppc_crash_update_fdt()
   hook in crash_core under crash_hotplug_lock() and kexec_trylock().
2. Implementing incremental per-CPU FDT node addition/removal helpers
   (add_cpu_node_fdt() / remove_cpu_node_fdt()) and
   ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
3. Invoking crash_update_hotplug() from pseries_add_processor() and
   pseries_remove_processor() on DLPAR CPU core add/remove events.
4. Removing the obsolete update_crash_fdt() path from crash.c and making
   logical CPU online/offline events a no-op for the crash FDT.
5. Updating update_cpus_node() (used during kexec_file_load FDT setup on
   both pseries and PowerNV) to sort the live /cpus CPU nodes by base
   hardware CPU ID in descending order before inserting them via
   add_cpu_node_fdt(), ensuring fdt_add_subnode() places them in
   ascending order matching initial boot.

Changes since v3:
v3: https://lore.kernel.org/all/20261214042153.1520534-7-srikar@linux.ibm.com
- Documented caller preconditions and locking expectations on
  ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
- Guarded update_cpus_node() with CONFIG_KEXEC_FILE instead of
  CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP, and placed add_node_props()
  under CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG.
- Rebased to powerpc/next to handle a recent merge.

Changes since v2:
v2: https://lore.kernel.org/all/20261209092837.707973-7-srikar@linux.ibm.com
- Replaced the FDT-specific crash_update_fdt() / arch_crash_update_fdt()
  hook with a generic callback runner crash_update_hotplug() in
  kernel/crash_core.c and ppc_crash_update_fdt() in arch/powerpc,
  releasing crash_hotplug_lock() between bounded kexec_trylock()
  retries to avoid lock-order inversions with CPU hotplug.
- Dropped the duplicate linux/crash_core.h include in
  arch/powerpc/platforms/pseries/hotplug-cpu.c to fix CONFIG_KEXEC_CORE=n
  builds.

Changes since v1:
v1: https://lore.kernel.org/all/20261208062522.536576-7-srikar@linux.ibm.com
- Retried kexec_trylock() in crash_update_fdt() while !kexec_in_progress
  so concurrent kexec_load, kexec_file_load, or memory size queries do
  not drop FDT updates, simplified the hotplug check to
  !image->hotplug_support, and added kernel-doc comments on
  crash_update_fdt() and arch_crash_update_fdt().
- Added a static inline crash_update_fdt() stub to the !CONFIG_KEXEC_CORE
  section of include/linux/kexec.h and placed the declaration/stub
  outside #ifdef CONFIG_CRASH_DUMP in include/linux/crash_core.h.
- Validated FDT segment bounds (sizeof(struct fdt_header) and
  fdt_totalsize()) in get_fdt_index(), checked specifically for
  -FDT_ERR_NOTFOUND in add_cpu_node_fdt() and remove_cpu_node_fdt(),
  and wrapped the in-place FDT update in arch_crash_update_fdt() with
  xchg(&kexec_crash_image, NULL) / xchg(&kexec_crash_image, image) to
  protect lockless panic-path readers.
- Included <linux/kexec.h> before <linux/crash_core.h> (alongside
  <asm/kexec.h>) in hotplug-cpu.c, and moved crash_update_fdt(&arg)
  before cpu_maps_update_done() in pseries_remove_processor().
- Dropped the unused <linux/libfdt.h> include and added an inline
  comment explaining why CPU hotplug actions are skipped in
  arch_crash_handle_hotplug_event().
- Minimized unrelated line rewraps and declaration diffs in
  update_cpus_node(), and documented reusing add_cpu_node_fdt().

Srikar Dronamraju (5):
  crash: Add crash_update_hotplug() helper for arch specific image
    updates
  powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT
    helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  15 +-
 arch/powerpc/kexec/core_64.c                 | 252 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  75 +-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
 include/linux/crash_core.h                   |   6 +
 include/linux/kexec.h                        |   1 +
 kernel/crash_core.c                          |  48 ++++
 7 files changed, 315 insertions(+), 91 deletions(-)


base-commit: 315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398
-- 
2.52.0

