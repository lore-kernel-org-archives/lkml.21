Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711245;
	b=l+guC8fNuTVRNXzXg8ZfCkGdN3nX08/pi9T5kcRivge1hXcc9ehiZNy+Qk0Fn5vyNGAB
	 6STXmoJxP60fSVZD2FMEuithbuCrwp5n+k7kYSmkL5DyZn/bHLAgcZeupnkyEnjqLChjd
	 uekYUS+N1JVtIC4218JwVulIo5YmOVnVomxLwPPOqI2Umaq3zdurKqwWlmcUqkIuIYHGk
	 llCTYsaxgvGdyAC//mMeGgxFM1nBy41x34v+Yv1/rKd0yGgnEXzf8jOoT0bTxQcvx7pqJ
	 qRAv4CSb2NZXzZbEOwEeBnKSBlCjJ80cMYxjpc1CffS8wbHWbqcJfRjalU1vuI6UqBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OIbLVskfXAr7D6Ct0BguI8MRKR7DuCXtUgqNKjJUi+o=;
	b=01BH0xD0G4hewTCJxQ0YR9x9Cn86l63zXBT5MA/jTkV3RiaNDEtL4v8C9IEB5EABob+6
	 judJdZwv8Wa8V9DtOb4PFN12wGTUjs6MPgrw5LRPtswwqG4JrBlNtpvEEMP8WAKgA+p8W
	 tjqSRN1gHx8E4newoHeF6J8awgo8S8utxAG4ElF8BXjV4xnzISHErZFNDI1POK3QY3uSZ
	 AXgOchqLk5RhzRp2ZUR3t+Pg4Z2js/3BRrf1WNEcVVoDRgp9dNxI4t21T9Yh4JlS3RWHM
	 HdUNJHMk/rYA4m0saQMXTHN/oYLyPEcy6nl9U2YrYSjeTrYmOTumJR03+ng+kSqZvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YfmwK6KA;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF84606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YfmwK6KA
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KD4B3601630;
	Tue, 8 Dec 2026 06:27:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OIbLVskfXAr7D6Ct0
	BguI8MRKR7DuCXtUgqNKjJUi+o=; b=YfmwK6KAMrpydcy9g+UCSLokf7s3XLOLF
	YAeshCwJdx52dcLHwceh/WFSfpH2k2VftfdoqQHBwPKKh2ATvqlQfn5aDiZpToWq
	u/CWoAFAK/r+dFyygn8d5VAKwMI1qfeQVPDIXkCpCl/835Fl8UwxHnQGupJhrcrh
	vyOYLYfpG7Ad0XrG+ZG9pGtXOxp0Ec8ZQKrNV1pu7qDMRhLDeiaX3KpZBkGBUsXc
	PIJwDW/xJ6MawiOxXIWAteBDIWF2fub8HuVMMGTe2RC6eZk66f1hZuWKio+Tjqwq
	v5UxmeRGHdIccz5bD+TAWrheRZuhVFaCKdOTE0y8rIof1gOt79Ufw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u94c7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:27:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83FAj12906804;
	Tue, 8 Dec 2026 06:27:08 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpsdha-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:27:08 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86R7fH24117940
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:27:07 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB33258051;
	Tue,  8 Dec 2026 06:27:07 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CA845805A;
	Tue,  8 Dec 2026 06:27:03 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:27:03 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
Date: Tue,  8 Dec 2026 11:55:27 +0530
Message-ID: <20261208062522.536576-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208062522.536576-7-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXxAEhQBaEIGm0
 meqV3LH+DawMq4RCijMSdUvJgsMqKRBGpcT/XsvVdz9ZeM4YuQagAfiyknknspQS012oup7VBxq
 BcXdamHdtUNtITVql+ozdWlmgYIaxyb99BIE3Zif55NoIsfWlGDC8fOzsk7ixmRi9AfyKgK42cg
 F8JpsaA9ngZ1G2IRHR73ynozPmc1sELJVIkVDP+rIXtaFDvC2u7rnGr8CQjGW2fdPBip9yaPTxH
 olmA+AsZkqSS/wKE9ISGkU5U/edsNh4XeSIaYgmFrRXxjHnFlxOpM/kbIT1AmNAP3y5aswes6i+
 LYI7GbAf3pxAf7u3bn9ITGRqHSNRYdryZAcjuERg/VVjU4jiWvlqLh6OuFDQ65P+FK2dSDxRWa5
 5RySX0c7MKDhJ085iQo1uI+aaA6MOjGfCvHOBdHEDUvBV7TgPC9LdvkF7Y6sBXz/tchBDLvlApV
 FeBuxRNsZeKPiCbfMvQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17a33d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=oWdaRRApBtYsR92SPjgA:9
X-Proofpoint-GUID: mV-a5CUFC9xaC8nSZnfvUaB3abgkIIlB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX6b7Zta51lftK
 +qm/pyCHL1Xs7ji43pwPxyQFTIdfBTHkB7Vq7wD1WLCqstHAVPvgdTck+699D/2aWokcA/VxGz4
 fFmemkcc5C4sGqW++ihGUW4vCOQs9Fk=
X-Proofpoint-ORIG-GUID: IZK2xgQmLv17hGy3oVGHHkvz_xRRYDaF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022

During kexec_file_load (kexec -s) on 64-bit PowerPC platforms (both
pseries and PowerNV), update_cpus_node() deletes all CPU subnodes under
/cpus in the FDT and re-adds them sequentially from the live device
tree. Because fdt_add_subnode() inserts each new subnode at the head of
the parent's child list, rebuilding /cpus this way reverses the order of
all CPU nodes in the FDT. Additionally, prior DLPAR CPU add/remove
operations prepend newly attached CPU nodes to the head of the live
device tree's /cpus child list, altering their relative order.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec/kdump kernel subsequently boots with
a reversed or reordered FDT, logical CPU numbering and NUMA node
assignments end up inverted or shifted. For example, on a 12-core
(96-CPU) system across 3 NUMA nodes:

At initial boot (and with this fix):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this fix:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Move add_cpu_node_fdt() out of CONFIG_CRASH_HOTPLUG and reuse it in
update_cpus_node() so subnodes are consistently named using
kbasename(dn->full_name) and duplicate entries are skipped if already
present. Collect the live /cpus CPU device nodes in update_cpus_node()
while bounding the fill loop against concurrent DLPAR add/remove
changes. Sort the collected nodes in descending order of their base
hardware CPU ID ("ibm,ppc-interrupt-server#s" or "reg", falling back to
U32_MAX if neither property is present, with the node name as a
deterministic tie-breaker) and insert them into the FDT via
add_cpu_node_fdt() so that fdt_add_subnode() places them in ascending
order matching initial boot.

Fixes: 40c753993e3a ("powerpc/kexec_file: Use current CPU info while setting up FDT")
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/core_64.c | 173 +++++++++++++++++++++++------------
 1 file changed, 114 insertions(+), 59 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index f3e5beccb1ee..501a8a39c64d 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -18,6 +18,7 @@
 #include <linux/hardirq.h>
 #include <linux/of.h>
 #include <linux/libfdt.h>
+#include <linux/sort.h>
 
 #include <asm/page.h>
 #include <asm/current.h>
@@ -478,6 +479,79 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 	return ret;
 }
 
+/**
+ * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
+ * @dn:		      Device node associated with the CPU core.
+ * @fdt:	      Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already present), negative errno on error.
+ */
+static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	/* Do nothing if node already exists in FDT */
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset >= 0)
+		return 0;
+
+	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		pr_err("Unable to add %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = add_node_props(fdt, node_offset, dn);
+	if (ret < 0) {
+		pr_err("Unable to add properties to %s: %s\n", name,
+		       fdt_strerror(ret));
+		fdt_del_node(fdt, node_offset);
+	}
+
+	return ret;
+}
+
+static u32 cpu_node_id(const struct device_node *dn)
+{
+	u32 id;
+
+	/*
+	 * Each /cpus subnode represents a core whose interrupt servers
+	 * (or reg) start at the core's base hardware thread ID.
+	 */
+	if (!of_property_read_u32(dn, "ibm,ppc-interrupt-server#s", &id))
+		return id;
+
+	if (!of_property_read_u32(dn, "reg", &id))
+		return id;
+
+	return U32_MAX;
+}
+
+static int cpu_node_cmp(const void *a, const void *b)
+{
+	const struct device_node *dna = *(const struct device_node * const *)a;
+	const struct device_node *dnb = *(const struct device_node * const *)b;
+	u32 ida = cpu_node_id(dna);
+	u32 idb = cpu_node_id(dnb);
+
+	/* Sort descending so fdt_add_subnode() produces ascending FDT order */
+	if (ida < idb)
+		return 1;
+	if (ida > idb)
+		return -1;
+
+	return strcmp(kbasename(dnb->full_name), kbasename(dna->full_name));
+}
+
 /**
  * update_cpus_node - Update cpus node of flattened device tree using of_root
  *                    device node.
@@ -491,10 +565,9 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 int update_cpus_node(void *fdt)
 {
 	int prev_node_offset;
-	const char *device_type;
 	const struct fdt_property *prop;
-	struct device_node *cpus_node, *dn;
-	int cpus_offset, cpus_subnode_offset, ret = 0;
+	struct device_node *cpus_node, *dn, **cpu_nodes;
+	int cpus_offset, cpus_subnode_offset, nr_cpus, i, ret = 0;
 
 	cpus_offset = fdt_path_offset(fdt, "/cpus");
 	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
@@ -532,75 +605,57 @@ int update_cpus_node(void *fdt)
 		return -EINVAL;
 	}
 
-	/* Add all /cpus sub-nodes of device_type == "cpu" to FDT */
+retry:
+	nr_cpus = 0;
 	for_each_child_of_node(cpus_node, dn) {
-		/* Ignore device nodes that do not have a device_type property
-		 * or device_type != "cpu".
-		 */
-		device_type = of_get_property(dn, "device_type", NULL);
-		if (!device_type || strcmp(device_type, "cpu"))
-			continue;
-
-		cpus_subnode_offset = fdt_add_subnode(fdt, cpus_offset, dn->full_name);
-		if (cpus_subnode_offset < 0) {
-			pr_err("Unable to add %s subnode: %s\n", dn->full_name,
-			       fdt_strerror(cpus_subnode_offset));
-			ret = cpus_subnode_offset;
-			goto out;
-		}
-
-		ret = add_node_props(fdt, cpus_subnode_offset, dn);
-		if (ret < 0)
-			goto out;
+		if (of_node_is_type(dn, "cpu"))
+			nr_cpus++;
 	}
-out:
-	of_node_put(cpus_node);
-	of_node_put(dn);
-	return ret;
-}
-#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
 
-#ifdef CONFIG_CRASH_HOTPLUG
-/**
- * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
- * @dn:		      Device node associated with the CPU core.
- * @fdt:	      Flattened device tree to update.
- *
- * Returns 0 on success (or if already present), negative errno on error.
- */
-static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
-{
-	const char *name = kbasename(dn->full_name);
-	int cpus_offset, node_offset, ret;
-
-	cpus_offset = fdt_path_offset(fdt, "/cpus");
-	if (cpus_offset < 0) {
-		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
-		return cpus_offset;
+	cpu_nodes = kcalloc(nr_cpus, sizeof(*cpu_nodes), GFP_KERNEL);
+	if (!cpu_nodes) {
+		of_node_put(cpus_node);
+		return -ENOMEM;
 	}
 
-	/* Do nothing if node already exists in FDT */
-	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
-	if (node_offset >= 0)
-		return 0;
+	i = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (!of_node_is_type(dn, "cpu"))
+			continue;
 
-	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
-	if (node_offset < 0) {
-		pr_err("Unable to add %s subnode: %s\n", name,
-		       fdt_strerror(node_offset));
-		return node_offset;
+		if (i >= nr_cpus) {
+			of_node_put(dn);
+			while (i > 0)
+				of_node_put(cpu_nodes[--i]);
+			kfree(cpu_nodes);
+			goto retry;
+		}
+		cpu_nodes[i++] = of_node_get(dn);
 	}
+	/* Update nr_cpus in case nodes were detached between the two walks */
+	nr_cpus = i;
 
-	ret = add_node_props(fdt, node_offset, dn);
-	if (ret < 0) {
-		pr_err("Unable to add properties to %s: %s\n", name,
-		       fdt_strerror(ret));
-		fdt_del_node(fdt, node_offset);
+	/*
+	 * Sort in descending hardware CPU ID order so fdt_add_subnode()
+	 * inserts them into the FDT in ascending order, even after DLPAR
+	 * add/remove operations have reordered of_root's child list.
+	 */
+	sort(cpu_nodes, nr_cpus, sizeof(*cpu_nodes), cpu_node_cmp, NULL);
+	for (i = 0; i < nr_cpus; i++) {
+		ret = add_cpu_node_fdt(cpu_nodes[i], fdt);
+		if (ret < 0)
+			break;
 	}
 
+	for (i = 0; i < nr_cpus; i++)
+		of_node_put(cpu_nodes[i]);
+	kfree(cpu_nodes);
+	of_node_put(cpus_node);
 	return ret;
 }
+#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
 
+#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
  * @dn:			 Device node associated with the CPU core.
-- 
2.52.0

