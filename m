Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711235;
	b=NHaiLVSfr3W4ScCndd6TRG7C9fYPbRrtc5IbCkiZMdvGTVPIDKwk0o2qanuO5pSR0qPZ
	 3JwKrTSsxgUKvJ6+dq2ScembO7cWKB28Q3u26jBzgVTXDwU4KTgA91BKBBX7d0ovc31xe
	 AZQjI7gNrS9A3OckTkDbkg6LilIm6etW3BxFjcjFmA8vsox+qB8fvFCh9638kdT13QXKj
	 Bf3IGfBuVbssMuPLLsNV+ROQi0aE87BQeytgI4bYw580eeK7piJ/4u4cZdCLk20imguSb
	 56ePSDx8uASvYhvi//kA8BzfGVlIx+axOHNH1sSZSETR18324vblhmV09EVTN0gGPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EFVcJ7+fICmJ1I0reDPEJIDszoO+NTteuXPnMRB/d3U=;
	b=Oiwqm19ZH3L7nOscvzaQ9GG/7dQA9h11h/ll0MyuPhnAg4a6ybsbY4KVnb7bxR+vAmNb
	 JcqNr2b6261O+X/dQ+5K2hOv5DC3cYssFtdzTTKo3swwDV3ST0cSbfCgjKrwXM2QHQYKA
	 7JzdDc4WTFRRKi732GPHbOuded+yWse8D84qToojpC5LLxx84SFer62YVlnKkCw0kniZy
	 rtFpfyShk7u1FFOQj6VnVY+NpxHhHlrSgYEG2WmK8MUt3I4NO0pW8OO+0nG06/SblIwtm
	 glbSuiXCULSTAnPRb5OkLJiMWZHssa7l3yXZsKDcnAqURWAFWcWCqWtfyYqPvxQC+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YjKU8vTk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EB4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YjKU8vTk
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805gOs3556360;
	Tue, 8 Dec 2026 06:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EFVcJ7+fICmJ1I0re
	DPEJIDszoO+NTteuXPnMRB/d3U=; b=YjKU8vTkP24W82fYBJDjtclQmYozVxnoN
	acPFWx7ENPSZVekJ54lI+lllKNJ++m60Hr/zdZ9soS3tUoyrKeIQDkuqNP7mi0wu
	XcksXlUdM+8w5DaacgoZKCpiUk0SmAzvM1/SWhMLICHUieEhOJW1BfAporkCmxpX
	HxCZA8q+WqpIS9Fxfpwar1Jp5l0ANsupr9vKnJt7/uXqsJYwaWLgT3FYGBexb0zH
	0arsQB65hz8A7ljACCZpjCSneHBFFEeKWunj2gzGwEiQVH/1icYaw3+5DXGgcFI5
	ePizFl/4RoUTV/Hgb4Knpq09X5i3yrQ8NIr6ZTs9IqIfK6p0V3xoQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9gp3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83Brw5234654;
	Tue, 8 Dec 2026 06:26:58 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk992x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:58 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86QvVm64094682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:57 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AB195805A;
	Tue,  8 Dec 2026 06:26:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF16658051;
	Tue,  8 Dec 2026 06:26:52 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:52 +0000 (GMT)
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
Subject: [PATCH 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Tue,  8 Dec 2026 11:55:25 +0530
Message-ID: <20261208062522.536576-10-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 6fRpK_DXTCeUb_rqtIG85EHQZyrmlvJI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXycJQmzQWe/Pc
 9EEZmvdSF/C3l+EdlJy7QFcDYl/nT0BERIR2MRonO566zejWI/Nyu2vk3ci1ANpb3rGGkq5eg2A
 E7jDtZFZ86Ke3oir1FEqSneABvVAbtIaG4UP+C4vlksLpeDVcG3CpISzxO3zZnS18+1Voe16te9
 773qLtZqoRZmzlbc9f9/nt7rlSk5DUp5pwpPpfKQv+k36POLzrdZx3Ts3xzyasoUUG/zl0T0YEf
 MLAw/ABfXGcPucq7blJzknztrOIWlv/j4GTgCBsqZQK4IGLOWDhx9dwzFDcrD7ZXO7Pe3WFP7F0
 3ttNEkOLwulCxSqoobl1qa7aJX331aWGNjIzwbXdhAWxtCzKO0APOdeuzDOhQ1+TQHDg3YvF1MT
 nIr8KFVJismqfa3i2pZUeXXwYNVAII8Nz1rXoOHhNA8HBWLyT6V9EZniqybpANVlISXHi83H3ln
 M3wIUHs6EAsK/iYQHkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX1dlSPYq/WKx0
 ZjnlJA6FXnemWN11jIsPuxOGbU77wSEQM7eSXPWQawHZfHHsrAN7MLls0UiT89cAgeSExXMUMNr
 yBi4YxV3r2oZez2tBAPKK29k6OrVjTc=
X-Proofpoint-GUID: FGU1pW8rc3zTmTuMA5PsmrJzW5asc8Ef
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17a333 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080022

Logical CPU online/offline events do not alter /cpus entries in the
device tree; FDT /cpus nodes only change when CPU cores are added to or
removed from the partition via DLPAR.

Invoke crash_update_fdt() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated only when CPU
cores are actually added to or removed from the partition.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index bc6926dbf148..c2ea9b221d26 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -24,10 +24,12 @@
 #include <linux/cpu.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/crash_core.h>
 #include <asm/prom.h>
 #include <asm/rtas.h>
 #include <asm/firmware.h>
 #include <asm/machdep.h>
+#include <asm/kexec.h>
 #include <asm/vdso_datapage.h>
 #include <asm/xics.h>
 #include <asm/xive.h>
@@ -217,6 +219,7 @@ static int pseries_add_processor(struct device_node *np)
 	int rc = 0;
 	cpumask_var_t cpu_mask;
 	const __be32 *intserv;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = true };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -283,6 +286,9 @@ static int pseries_add_processor(struct device_node *np)
 	}
 
 out:
+	if (!rc)
+		crash_update_fdt(&arg);
+
 	cpu_maps_update_done();
 	free_cpumask_var(cpu_mask);
 	return rc;
@@ -299,6 +305,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = false };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -322,7 +329,9 @@ static void pseries_remove_processor(struct device_node *np)
 			printk(KERN_WARNING "Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
+
 	cpu_maps_update_done();
+	crash_update_fdt(&arg);
 }
 
 static int dlpar_offline_cpu(struct device_node *dn)
-- 
2.52.0

