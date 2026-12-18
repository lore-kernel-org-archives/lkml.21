Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569093;
	b=3ibf/2pRF6D7pxP/jvEXkae8s+96XT5LNmyaGmeGjNgzmoQ5RjDhU0hE2m+NDVk6AvsK
	 d+NvXFUDBgCqvyU/VgXbbZBfjmBwqD6auw9Rc6u+bCjVH2kE4nflRPov8pKl4jdpMQQGO
	 qlOup/qKhQ+VkNBfQK6aA5pal9nKpQ/i9EIk7BRvxyu08yAPjTapCDJC1W6ZiYJQmnjHq
	 FLnu0Jkb3/73ZVg3TNeHZKuULS17ohGwIjbOQH9YtWsN/emaGHLgHx06om9TVJO+Cqc4t
	 qoNU1i/u9GLoPvjrr6//1Bgqb12XSUk4UpSfpyf3YtAKu3AsBXO8xSBbYZUt64DldmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E/FUMSYg0bg18dZr0VJGiHu0edhQ7RnP+ohvlNJUTxQ=;
	b=4NvF7aKWqozUXIq5jt/oP1mxjE1zIqy0S5yn0wwss20RgP0LtMRJ0pOfHhbgTS2mUz0P
	 p3Ln4V3AdW302l6iebPt28Ov+JLqWwhmdXTZ9KLLHXt5zNfXa3bQQ22Nn3or9bQgxqAaB
	 myQvPL9dtEKEtOsbryUDqfS6t8nS/dIMYqrO7rjl57arn0nf3agqfxC61YpFrQ7yoPd6c
	 waAgbnTjZ/m6gGxXkzt2gqb+fn5MW5T0gy3Rjw7rzmHd6+h5kg4rgaS5nycaAQj9178FA
	 tK+uOSvFaiEjtHjE3cKx8bcfIw8SDsii1v3ZhfJ1BUEPML0F8rlYO7r4zDMoIhIFU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=deySL8pw;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC82606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=deySL8pw
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Nwg247040;
	Fri, 18 Dec 2026 04:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=E/FUMSYg0bg18dZr0
	VJGiHu0edhQ7RnP+ohvlNJUTxQ=; b=deySL8pwuQ3s6/PvYaWMpFPRa+w8PJwEW
	9vMsXihBo4CSo6BPJqogJlRgHvEmOIqgDuSD2JZtvz6ED4sotsQ4vuX+xKYsEzuH
	Bhagu7MqkzDbW/AXo+JolsAKW1IQujAScFyTt1lorblcQQ6yT04fKKuDuQ/HKVEE
	jNZsf8peg66VDt8l0Sz5xAQQusAfsR3D/3Xg/1iQFRFQtX89yksGHotIS6/h8lxl
	nZcgbb5bq7Uamo/ttIHQbTTPtmRENlSNwL45irzy79/6UfNoo5IdanHZYUAEp9yI
	ld0xfpfzRYUoTiy9Rpr2m6RZk818/c645seKEKnC3997Pkw17TI0w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwpdyv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:27 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nQ3M2484879;
	Fri, 18 Dec 2026 04:44:27 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp92s2s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4iQsX28377600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:44:26 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2BFCE58061;
	Fri, 18 Dec 2026 04:44:26 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 12DB358058;
	Fri, 18 Dec 2026 04:44:12 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:44:10 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 2/5] powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers
Date: Fri, 18 Dec 2026 10:12:04 +0530
Message-ID: <20261218044203.685330-9-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218044203.685330-7-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b24ba2c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=gov48X60ihak4Hp-WoEA:9
X-Proofpoint-ORIG-GUID: epZF_2sZyI3XD2xAJNToX48g8Ir9JPfZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXyXjT/1KtrEhn
 YSBI313c+lMMRPV+pJRDHG8Y2tjIaHWaQ+OpZ5bMx49atvsyUY7s8cwLCCXQVwdMt/DHcRafxhC
 P0nOx605GDU1GbaNVX3teQGlhoQ4Qdk=
X-Proofpoint-GUID: bGvK0NeAx_EmO4l0XgXh9qSnGPM4nJct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXwlLqwAY6VgBm
 V+kPz0XwIP8BFPDjlJDJQSnsJiMPFVrjad5UWxF0RJCofVs1FZacSi+W7HHszuYlOGWyWR2eR8M
 Fx5PMyAn3hoJ6R4aVZ8eNRvI2L0oXTOkMIEb/ZPjRLbzvYzC8yNBepnvDu1jdhbekE+rYpwtQi3
 WimhUPqQxcjJwRN8bQ/36j5AKA2zH47EwoSabWpt62Mawi+jYVljuNa5JpkFaDUaGMZ18kjsTpR
 yD0mXRvrLsyQU77t7a180Dqid41Sr9rsIBJgaE++jOVFkVRH4ZlvoBRnZh46KkrgmmYJruSrtl7
 2WLuP6TiFZzoIg0ehAYq/CmaKe6xSAf/nTHKnkAL8lRB0Lj79nCYlpwrZaaqaywN6Tbf2HToyUU
 Oceg7heCRgMVu+d8KnhedsLLdJ6RZKxFjFYaLhJqVD+NvnzZrGpikUJ248JzqKYirqv8ehUyrUB
 BER+z3wvfIGRgY1B6nw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

Implement add_cpu_node_fdt(), remove_cpu_node_fdt(), and
ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c to update a
single CPU node in the crash kernel's FDT during DLPAR CPU add/remove
events without rebuilding or reversing the existing /cpus subtree.

Validate the FDT segment size against both struct fdt_header and
fdt_totalsize() before modifying the FDT in place, check specifically
for -FDT_ERR_NOTFOUND when probing existing subnodes, and temporarily
invalidate kexec_crash_image via xchg() around the update to protect
lockless panic-path readers.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  13 +++
 arch/powerpc/kexec/core_64.c     | 148 +++++++++++++++++++++++++++++++
 2 files changed, 161 insertions(+)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..afa3bd064ddf 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -50,6 +50,15 @@
 #define KEXEC_STATE_REAL_MODE 2
 
 #ifndef __ASSEMBLER__
+#include <linux/types.h>
+
+struct kimage;
+struct device_node;
+struct ppc_crash_fdt_arg {
+	struct device_node *dn;
+	bool add;
+};
+
 #include <asm/reg.h>
 
 typedef void (*crash_shutdown_t)(void);
@@ -151,6 +160,9 @@ unsigned int arch_crash_get_elfcorehdr_size(void);
 int machine_kexec_post_load(struct kimage *image);
 #define machine_kexec_post_load machine_kexec_post_load
 
+void ppc_crash_update_fdt(struct kimage *image, void *arg);
+#else /* CONFIG_CRASH_HOTPLUG */
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_HOTPLUG */
 
 extern int crashing_cpu;
@@ -203,6 +215,7 @@ static inline void crash_send_ipi(void (*crash_ipi_callback)(struct pt_regs *))
 {
 }
 
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_DUMP */
 
 #if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_DUMP)
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..7097e08e61a5 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -559,3 +559,151 @@ int update_cpus_node(void *fdt)
 	return ret;
 }
 #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
+
+#ifdef CONFIG_CRASH_HOTPLUG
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
+	if (node_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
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
+/**
+ * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
+ * @dn:			 Device node associated with the CPU core.
+ * @fdt:		 Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already absent), negative errno on error.
+ */
+static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)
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
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		if (node_offset == -FDT_ERR_NOTFOUND)
+			return 0;
+
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = fdt_del_node(fdt, node_offset);
+	if (ret < 0)
+		pr_err("Failed to delete %s subnode: %s\n", name,
+		       fdt_strerror(ret));
+
+	return ret;
+}
+
+/**
+ * get_fdt_index - Loop through the kexec segment array and find
+ *		   the index of the FDT segment.
+ * @image:	   kimage structure of the loaded crash kernel.
+ *
+ * Returns FDT segment index on success, -1 if not found.
+ */
+static int get_fdt_index(struct kimage *image)
+{
+	void *fdt;
+	int i;
+
+	for (i = 0; i < image->nr_segments; i++) {
+		if (image->segment[i].memsz < sizeof(struct fdt_header))
+			continue;
+
+		fdt = __va((void *)image->segment[i].mem);
+		if (fdt_check_header(fdt) == 0 &&
+		    fdt_totalsize(fdt) <= image->segment[i].memsz)
+			return i;
+	}
+
+	return -1;
+}
+
+/**
+ * ppc_crash_update_fdt - Update the FDT of the loaded crash kernel image on
+ *			   DLPAR CPU add or remove.
+ * @image:		   kimage structure of the loaded crash kernel.
+ * @arg:		   Pointer to struct ppc_crash_fdt_arg.
+ *
+ * Must be invoked as a callback via crash_update_hotplug(), which acquires
+ * crash_hotplug_lock() and kexec_trylock(), unprotects crashkernel memory,
+ * and verifies that @image matches kexec_crash_image with hotplug_support.
+ */
+void ppc_crash_update_fdt(struct kimage *image, void *arg)
+{
+	struct ppc_crash_fdt_arg *fdt_arg = arg;
+	int fdt_index;
+	void *fdt;
+
+	if (!fdt_arg || !fdt_arg->dn)
+		return;
+
+	fdt_index = get_fdt_index(image);
+	if (fdt_index < 0) {
+		pr_err("Unable to locate FDT segment in crash image\n");
+		return;
+	}
+
+	fdt = __va((void *)image->segment[fdt_index].mem);
+
+	/* Temporarily invalidate the crash image while FDT is updated */
+	xchg(&kexec_crash_image, NULL);
+
+	if (fdt_arg->add)
+		add_cpu_node_fdt(fdt_arg->dn, fdt);
+	else
+		remove_cpu_node_fdt(fdt_arg->dn, fdt);
+
+	/* The crash image is now valid once again */
+	xchg(&kexec_crash_image, image);
+}
+#endif /* CONFIG_CRASH_HOTPLUG */
-- 
2.52.0

