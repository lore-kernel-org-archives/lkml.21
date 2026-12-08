Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711235;
	b=u3AVFzAwhfzPNUYJT2gOieAy8qkilYg7MxZgAeTOdxzHTBPZpCafg45lkrFita8Of4yN
	 KnHVf86V3e18dbZDWykMTb0ETLAiO1/1ncMYkE5La0TEZi1xD/GLcQzEWa7XJm2EDTU7e
	 yBAa1EI5dcFbUzgjz3rntMNglBowBlo4sgS958knLtfIyXufxNBnAWEASbOAgWahCkmo9
	 SCz18U2E6ggkRZSeiUmZTVXzzmELyQ+MKoAr5lh5OpJwLg2lM1mrG8dJOa4u7IE+Lbm32
	 nsZWUkIsMYHlQRRlFj5pgCmrdBwvn21W0Gn+BK51U0vp+155eFiIuTt0lEy8tmQiEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t9VDTmFYGtYykphMZfbjQuqXKHrobxMFMzjuSJMHg4I=;
	b=B/SHSiLfR/1CuUYqyKQVxafCSBo6BNSjCras4Yd3unRqRm668B8ky+c6t9+tXdDutjQ9
	 eaaBdvkA73HHUM7egqgS0dtVRm93DqR+dy0oVFyWiYZHFkWbh7oZewxQtydzV+CLcuSrI
	 6erKDVbpYr7teZf9dJruO7WL7kSahXS+Ht2B6yoynsfQiPvteZc7rVI2eafL7s/fIpBSb
	 plLX+z3z7hr6yU6yX8af1hsgPgrhR9gBAHm5BYayquImYKTS9sur0TCSjiIItO6FqYets
	 1okTx2xZEgfvjD6DZvi1OQPTakS0mXWfNaWyzEW0Dx/h2FK/Svpydilf+GzakCe86Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W36xefjf;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3C1606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W36xefjf
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUpCH3040107;
	Tue, 8 Dec 2026 06:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=t9VDTmFYGtYykphMZ
	fbjQuqXKHrobxMFMzjuSJMHg4I=; b=W36xefjf1mzeoru4QJVymnVN/4xFGHV1c
	V/USprxYqZ0OKRsACO9itraaVGufHQaRFs2n2/CxfGqqbFB2aAfm2EGhJ0IS88gV
	c7s6xpcYBibsIrtLs9eLZmKqN2dW2TBkG6bjpyPE2Y+ICxBLQ6pPhFm/jjUesSuN
	Y7024C2Ov6CZ0O+Za13KvvmVvUh1zUvLPpS+iffE95gLmteMD3tRX3EjxPb3OfyA
	bSDkgpM4wtuyw6JeJ6+6SVTJvz7Hm2jPMWuLhjGNZZqnPSk1KCwQmORc17pINoBh
	kd+ptRoqmJiR6hS7YaK8T/7wzkOD5b7VcmJr6WOWW2RSny1DssAyw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3vrvt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:54 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B835BB02906839;
	Tue, 8 Dec 2026 06:26:53 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpsdgx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:53 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86QpM527787916
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:52 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B92B55805E;
	Tue,  8 Dec 2026 06:26:51 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C6A25805A;
	Tue,  8 Dec 2026 06:26:47 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:47 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 2/5] powerpc/kexec: Implement arch_crash_update_fdt() with per-CPU FDT helpers
Date: Tue,  8 Dec 2026 11:55:24 +0530
Message-ID: <20261208062522.536576-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXyzKtgNk2J8d0
 2A/gOrCzpIUeIpCdHMfRXZfdyqIWNn+RhlPfy2wMwP28oBDRD3rTcdJxfX6f6dbHxv36rB9GZG3
 +ELGy2k6fSHRSncnIYIiolrL1tmeseC4Gdo3Gl6bzWUTNURsR7qi8iRQyVxGSwhFRe04TUlHQAf
 v6ZEqb5r7CZPV/lssZqMkBR67vqZ0BCRsSUMbm0PHGJpWPf/srDZpAuqgxU5MmHyE9YuJ0vAh60
 SEb8aaV+qpOzhsKZ47G6u1wRCCMM7rV89taNYKtE9GEYzw4wxpJ7Cjc6fu6MExyqMIyKQ+KoBXk
 ixsP2A1fuuSNAYxhDUSIHxBABL7OpFw1bt6EPrtJKCR7gIsT0ZplLJ9TulAQ7jHKgXmyv9MXmsp
 ARcTYDkDq9pURCsw3CX/u/Vxr8NM0K52IFNbuSfJbJ7gIXeOlT0VrvlBPfRg4QcrWs1dFApOETe
 +NSQaOzsuiQ8tRNA/EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX171UNg3P6jwR
 Mfe3XDi8MKqwfzbm2wta2oW2623K9c3VGZVXsIbGueInoioeFoJPy/crR2pmUjtTd10Ip9Nc3sw
 b/gTQH5xbnvTMfxbWmbYzRfj7zH6L0s=
X-Proofpoint-GUID: -Sbm9Zfp6VJz58i-rPNA1W_8J-HHIV8A
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17a32e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=Z4-op-3W9OsOh2eK6VQA:9
X-Proofpoint-ORIG-GUID: qe50E5mHbYCPSWLs_NDQtYlVwVLjCevs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022

Implement add_cpu_node_fdt(), remove_cpu_node_fdt(), and
arch_crash_update_fdt() in arch/powerpc/kexec/core_64.c to update a
single CPU node in the crash kernel's FDT during DLPAR CPU add/remove
events without rebuilding or reversing the existing /cpus subtree.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  13 ++++
 arch/powerpc/kexec/core_64.c     | 122 +++++++++++++++++++++++++++++++
 2 files changed, 135 insertions(+)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..0c97d8469e74 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -50,6 +50,14 @@
 #define KEXEC_STATE_REAL_MODE 2
 
 #ifndef __ASSEMBLER__
+#include <linux/types.h>
+
+struct device_node;
+struct ppc_crash_fdt_arg {
+	struct device_node *dn;
+	bool add;
+};
+
 #include <asm/reg.h>
 
 typedef void (*crash_shutdown_t)(void);
@@ -151,6 +159,11 @@ unsigned int arch_crash_get_elfcorehdr_size(void);
 int machine_kexec_post_load(struct kimage *image);
 #define machine_kexec_post_load machine_kexec_post_load
 
+#ifdef CONFIG_PPC64
+void arch_crash_update_fdt(struct kimage *image, void *arg);
+#define arch_crash_update_fdt arch_crash_update_fdt
+#endif
+
 #endif /* CONFIG_CRASH_HOTPLUG */
 
 extern int crashing_cpu;
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..f3e5beccb1ee 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -559,3 +559,125 @@ int update_cpus_node(void *fdt)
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
+	if (node_offset < 0)
+		return 0;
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
+		fdt = __va((void *)image->segment[i].mem);
+		if (fdt_check_header(fdt) == 0)
+			return i;
+	}
+
+	return -1;
+}
+
+/**
+ * arch_crash_update_fdt - Update the FDT of the loaded crash kernel image on
+ *			   DLPAR CPU add or remove.
+ * @image:		   kimage structure of the loaded crash kernel.
+ * @arg:		   Pointer to struct ppc_crash_fdt_arg.
+ */
+void arch_crash_update_fdt(struct kimage *image, void *arg)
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
+	if (fdt_arg->add)
+		add_cpu_node_fdt(fdt_arg->dn, fdt);
+	else
+		remove_cpu_node_fdt(fdt_arg->dn, fdt);
+}
+#endif /* CONFIG_CRASH_HOTPLUG */
-- 
2.52.0

