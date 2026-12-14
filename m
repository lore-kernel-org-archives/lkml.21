Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222177;
	b=QEs4IzG1KpwEaL32vAqliQmAQ7dhSb9jzxo7DnjlWbrEFa7cogUZvtl38QqpazPRiete
	 BcZSTXCaTPicfm3lyI8Ht89KeceLJyrfefWhySdznReL+ClLxHG/oNFwWEs06oMMw+gnG
	 c61jvJ6F+J6Da6hu5phiHNqqO1yrw4gY22qe473ipHwWYMR7btZp4BG2o4qwygJsXYXr6
	 91aIjtVLP7t/Gv9zi1psrp9CYDcsmJPUt2Q85Hs+XsyU1WyMSpTxkaIPPvc7UHYUI8sKj
	 rPmV2PELKxBIlMoqTMLtUK79farmfiR52T0jbFJlTjGxKg9qqjEJ6269xI8WSIeHz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tMkyMNhQ9O6KIcFKGM8JRBAFivmxJJQ05+lXgRjJGxA=;
	b=gEq6zTxmK0GWjqGUow47dIDWEeAmp9VDqEwPkjjInH36YWoc0yv+wS8FSMV/Dl3YePjI
	 gaLNI9bs6qEcaqJV0/icee0Xrs+iFYwQlUxKlB4U8BLOeV3iEg2ga8kwOZoABdDJFMsBr
	 W7UAfDedyQ340wAzpTXNSBEbAsTkr7FyAscK94UbTDHkPz42KED6gmEApp1FzDi+ygLc3
	 QM7ZuGM6me0R7dCrpQhG8CKBRNlew/Gy+jNu3aLq0Vd95wWv7LftmDjFbUGXFmI6Ti6yH
	 dRcklb2ybaFnk+jpuZz9s4FplZnGEu4zXKGQyJUKsxofKVsppAUUZ6ogIQiQYo8H8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FJ+XUdyr;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61DC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FJ+XUdyr
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40JAQ415523;
	Mon, 14 Dec 2026 04:22:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=tMkyMNhQ9O6KIcFKGM8JRBAFivmxJJQ05+lXgRjJG
	xA=; b=FJ+XUdyrVR83Heyi5gC5wiGfPYDs17FsQIT7l4ekaG6b6Jkz95As3Drvv
	7OtLyIaByjb/d9BYVm64s3+oNXMd9rCffNoqwMQ5oYhNnSyaCXt3yUSe7BjL/elU
	rOUo6MPDOKJqWTZ5D1uIaGiAZqPxrRQXXee57Mm7AFiilRHdtQmAMAChnFWqQk64
	8Hd7++uzFfPDETkloFmn0MbnZQVX52rheq1pvBRY5Ed4poev/PtyOth50Zy99Kpb
	Gj7Mdn+JNZUbsfuz+cQvs3dAHBWKtQclbzNq1grts03d5mo66tkuXMqlfUT/nvon
	PN5i0J3H/yg68MD5LFGakCD/WS4NQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb75vu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nKUT3788232;
	Mon, 14 Dec 2026 04:22:35 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvbjre-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:35 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE4LeOw6947416
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 04:21:41 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 782B858059;
	Mon, 14 Dec 2026 04:22:34 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 58C985804B;
	Mon, 14 Dec 2026 04:22:28 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.123.7.94])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 04:22:28 +0000 (GMT)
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
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v3 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Mon, 14 Dec 2026 09:51:52 +0530
Message-ID: <20261214042153.1520534-7-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: myYN5O8bNV11KS5UzQzvUOFBGXo7NCOe
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1f6f0c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=TjuPn-KrJM2HqDsiq60A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX9dkjyLYuF9ea
 Toipfs+zPwzzGanG7QyTfpqLd8duaS38ELwV9Wk695lBqM3hIYEnSbFoJLlO5PRCXYFmMerx7wX
 PxJCROeU9PTgUObLDSr51j4zSExAb+9BOGKMPSp/FMbi8PWATzs3eJQGdZKlFq2e2CTPliInqrB
 B38n3mVVm3rx6BboK6u16j9q9zXaWo4jLx/9MOpWO+EKqrqR2ip9l8tB1JHbgWwW6Ho9KtfFDzm
 qKwFxsDn05KWkP5r04NPjK2iFRb0cEzDx3E7V6yHSztiiYUgeFuZsWmUXxCB8s/IqfZShKSXTKW
 x7C64VNeoLBMKCBDHiD6fh1tXuSZb8HjHSZu6UEpYoB6g0p2th97oX8i3uAV7pxyFt9DLd05Slr
 bA9um+8anCfwFvFDan/N5yb71+Zxpp5vKZiQC6pAFzHBd1lRtmkmtige3EcB9HYCbfboDxKHpJg
 TxryAufoW9irrSxcQIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXzSw2JquqlPbx
 YS41y3vFXK6BJ+bgnD3uwk9ETOTxF5EoW/bwBXaQ5Z5QDlyxo8u1EfrHdb9FGQMODZ3cn+b/O7I
 0Im+91HzwRcXH9IgrLKX1PX/W3UhOPM=
X-Proofpoint-GUID: W4GBdYxkUkiKALguyXgk-7gvIQY3DojD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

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

Changes since v1:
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

Changes since v2:
- Replaced the FDT-specific crash_update_fdt() / arch_crash_update_fdt()
  hook with a generic callback runner crash_update_hotplug() in
  kernel/crash_core.c and ppc_crash_update_fdt() in arch/powerpc,
  releasing crash_hotplug_lock() between bounded kexec_trylock()
  retries to avoid lock-order inversions with CPU hotplug.
- Dropped the duplicate linux/crash_core.h include in
  arch/powerpc/platforms/pseries/hotplug-cpu.c to fix CONFIG_KEXEC_CORE=n
  builds.

Srikar Dronamraju (5):
  crash: Add crash_update_hotplug() helper for arch specific image updates
  powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  14 +-
 arch/powerpc/kexec/core_64.c                 | 237 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  77 +-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
 include/linux/crash_core.h                   |   6 +
 include/linux/kexec.h                        |   1 +
 kernel/crash_core.c                          |  48 ++++
 7 files changed, 303 insertions(+), 89 deletions(-)

-- 
2.52.0

