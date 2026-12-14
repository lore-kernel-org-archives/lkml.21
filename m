Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222195;
	b=SX2oSXtkm/djGBsy4pIfF3AeFitBOUohP0/3lEbhcnBaftftTcFSoYKJEzi5JLDjrg1h
	 Uxcl2aeqr0PYsV/4yE8svZgDSQbFk2YwJ5yFdnH5/5am7jrudrLt2zgrtrxSpNJHNdpuw
	 m3wo4y9aUe65SrwXpWzoCQv34LSFFl7GMjom+ssZOs82XRUHUvbCjF2WZzzRUa+i1v8Lf
	 unoZ8eC+9x8wmeni2ybnQWIK1evjJuNzNWqW90p/J/opg0fgeiljUoo3POneSS/1BLXO4
	 IC/JPCRaJYJP3BpxsjTfjv79fgNagmIRAUTLr32BzormXhjNQdyiJw3P0LDs5vqIKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ghXEbGRQrf7hI2evMWbq9I20gqrblcQWsra28o8BMUA=;
	b=HW5f8hnfRFqT3M6ei+dG058LDEE/LVAvb+h31sZAXP5Favs1JD2C30fmpCZG1uKasXk8
	 0UqZOWS67T94FxBrnAOgS6ae5Ki+YQliNLbT116RHejJrYWJCNWsBqlQSCIZTzyI2YvGv
	 Nae/38nCu611SFY5dkokK9owsJoxdAY00+mSQbgiWAL1F7sNC0DYt2oMrJlZU5lUHVjnz
	 ii3G0VsUqZ5vZqoHSlF2+Ae65qiDgUIEi4kIJEMfSE88AkcLXC/qkVxfdh+X2zReVDeRU
	 4t4h/s86P8l17qrQ/tcGpofe9Oz02+cGW5sEKNRvtn+qA2/qorLJwEtFoQ+5vrEu3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Zob++JlX;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61E9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Zob++JlX
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40FUa555113;
	Mon, 14 Dec 2026 04:23:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ghXEbGRQrf7hI2evM
	Wbq9I20gqrblcQWsra28o8BMUA=; b=Zob++JlX+7pMdiJR0DjNsp/HmdwyJe2TZ
	BxKQuQ4Ere6wFDEFt4hA0jiKsmkuVeWQpARTkrs2f/K8Uc39w/Pdeob1sZZmPgm5
	amrYMJwrXBLaDn7feqknGu/N0YPk6v2iL6Wl+TYrfUK6+9ReCBLUzWNN+Uvkmzuc
	xC1rsIyWz5AHDxPQHepqHvOd1LXMB3sCKHlu71unDaMje4IjloE/YFDeI4BkEJPK
	iT23shlchAegMgjBzBphufQs/+4LdgVMWOXnYAs0aHPvgcjN4XRkJCe9d6t3F7wy
	9FtAY8ks/xPQ/J45D37InickwF6RySw7o2ruqqHAd7EOmDCfgft5Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpc0bg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:23:00 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nQKh3389775;
	Mon, 14 Dec 2026 04:23:00 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgb9vb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:23:00 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE4Mxx65636760
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 04:22:59 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE2EC5804B;
	Mon, 14 Dec 2026 04:22:58 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 650EE58059;
	Mon, 14 Dec 2026 04:22:54 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.123.7.94])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 04:22:54 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v3 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
Date: Mon, 14 Dec 2026 09:51:56 +0530
Message-ID: <20261214042153.1520534-11-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214042153.1520534-7-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: 1keKMaSCexah_ilqLxaR_79jMjwl88wS
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1f6f25 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=UiIhwAt2Cc2f1gSrlzkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXzc7wupv3uojB
 4UxnX2RgEqw+kMDEnhQ/IEDKE6Edw/mU8B7AhPKWgyC3SnfsclTKrcQxgAZGNMjeTJSfCna6bjV
 1UtAji9urvvWJ9Im2MgTnODXa8boM/g=
X-Proofpoint-ORIG-GUID: ScRkNNj7ItTtDRXCtcZnRJjoAKAgFISO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXyIr71E9jC4UI
 ni6h696GdFo+fUHu0jUz7ME8oeQAeRNgiAixFeZrzo72D3F0892fWVpDRiBVWbON+tsZmZHzIz3
 VheRtmzv2rxvzVneYda8Luimpo+kUsdWxtH0rgivFBLD4MDu/GKFHQCrS0x3uzrO+EjLkboO0UE
 4tAz3IB7WebhpRKUgTV/yd6Qd7NqerXdOXGy/w0wr6naBihGRVdDl5SXJ5tpi3lcWIO28LFpDeX
 lRgvBuGdYGOktGTMFU3peFLaxlay40YJXMor8svw18F46mtcdxh+AeN4VLUOdDKxzrkevjYRo3j
 5pLjTQCtE4/seEtwGK97NPWKpQha1K9pQRXpbi5YvQLpvOpxFi+C2AY44SDM8lDzTRpzBkNCfiF
 6rGnjH4LqlJnOgPodn83mBuOJsdbce2VaKU2pQE2Lns4bFKm/eQAf2ZJ8O24SyT7326/zAMrGQ5
 nfSwYDMfqDEnui040dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

CPU online/offline transitions (which trigger KEXEC_CRASH_HP_ADD_CPU and
KEXEC_CRASH_HP_REMOVE_CPU in arch_crash_handle_hotplug_event()) do not
change the set of CPU nodes present in the device tree. FDT /cpus
entries only change when CPU cores are added to or removed from the
partition via DLPAR.

Now that crash FDT CPU node additions and removals are handled directly
during DLPAR CPU hotplug via crash_update_hotplug(), remove the obsolete
update_crash_fdt() and get_fdt_index() helpers from crash.c and skip
CPU hotplug events in arch_crash_handle_hotplug_event().

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/crash.c | 77 ++++----------------------------------
 1 file changed, 8 insertions(+), 69 deletions(-)

diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
index 775895f31037..605cd5e095d9 100644
--- a/arch/powerpc/kexec/crash.c
+++ b/arch/powerpc/kexec/crash.c
@@ -16,7 +16,6 @@
 #include <linux/delay.h>
 #include <linux/irq.h>
 #include <linux/types.h>
-#include <linux/libfdt.h>
 #include <linux/memory.h>
 
 #include <asm/processor.h>
@@ -555,63 +554,6 @@ static void update_crash_elfcorehdr(struct kimage *image, struct memory_notify *
 	kvfree(elfbuf);
 }
 
-/**
- * get_fdt_index - Loop through the kexec segment array and find
- *		   the index of the FDT segment.
- * @image: a pointer to kexec_crash_image
- *
- * Returns the index of FDT segment in the kexec segment array
- * if found; otherwise -1.
- */
-static int get_fdt_index(struct kimage *image)
-{
-	void *ptr;
-	unsigned long mem;
-	int i, fdt_index = -1;
-
-	/* Find the FDT segment index in kexec segment array. */
-	for (i = 0; i < image->nr_segments; i++) {
-		mem = image->segment[i].mem;
-		ptr = __va(mem);
-
-		if (ptr && fdt_magic(ptr) == FDT_MAGIC) {
-			fdt_index = i;
-			break;
-		}
-	}
-
-	return fdt_index;
-}
-
-/**
- * update_crash_fdt - updates the cpus node of the crash FDT.
- *
- * @image: a pointer to kexec_crash_image
- */
-static void update_crash_fdt(struct kimage *image)
-{
-	void *fdt;
-	int fdt_index;
-
-	fdt_index = get_fdt_index(image);
-	if (fdt_index < 0) {
-		pr_err("Unable to locate FDT segment.\n");
-		return;
-	}
-
-	fdt = __va((void *)image->segment[fdt_index].mem);
-
-	/* Temporarily invalidate the crash image while it is replaced */
-	xchg(&kexec_crash_image, NULL);
-
-	/* update FDT to reflect changes in CPU resources */
-	if (update_cpus_node(fdt))
-		pr_err("Failed to update crash FDT");
-
-	/* The crash image is now valid once again */
-	xchg(&kexec_crash_image, image);
-}
-
 int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 {
 #ifdef CONFIG_KEXEC_FILE
@@ -622,16 +564,12 @@ int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 }
 
 /**
- * arch_crash_handle_hotplug_event - Handle crash CPU/Memory hotplug events to update the
+ * arch_crash_handle_hotplug_event - Handle crash Memory hotplug events to update the
  *				     necessary kexec segments based on the hotplug event.
  * @image: a pointer to kexec_crash_image
- * @arg: struct memory_notify handler for memory hotplug case and NULL for CPU hotplug case.
+ * @arg: struct memory_notify handler for memory hotplug.
  *
- * Update the kdump image based on the type of hotplug event, represented by image->hp_action.
- * CPU add: Update the FDT segment to include the newly added CPU.
- * CPU remove: No action is needed, with the assumption that it's okay to have offline CPUs
- *	       part of the FDT.
- * Memory add/remove: No action is taken as this is not yet supported.
+ * Update the kdump image.
  */
 void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 {
@@ -639,11 +577,12 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 
 	switch (image->hp_action) {
 	case KEXEC_CRASH_HP_REMOVE_CPU:
-		return;
-
 	case KEXEC_CRASH_HP_ADD_CPU:
-		update_crash_fdt(image);
-		break;
+		/*
+		 * /cpus device-tree nodes only change via DLPAR, which is
+		 * handled directly by crash_update_hotplug().
+		 */
+		return;
 
 	case KEXEC_CRASH_HP_REMOVE_MEMORY:
 	case KEXEC_CRASH_HP_ADD_MEMORY:
-- 
2.52.0

