Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569077;
	b=LRS2iY58sb9mp8p/g7ddTbkALFyIsBvmlwB35iWks06BEq1XjKnxctzATL3DkleWHTVY
	 qAArBnHcN9uCN5Yn5i7aSAi4NSCfXOZV7/W9m1lUKnHyp3/GuRHlK7pmi+0ucynQ6CEvO
	 Scm7uRR2n4JyzCnuJhYy8b95sNBHERwwmQ7i1lChAwkfSoykKFoNy7oIy2S4fi0v5/uCl
	 l206owXL5ZRXFIMJtsD+9bvqWuD8gi7SvZerfC/MXrqcexgInqEmQnoxsH9pry2+Iaeij
	 Opi16WE+AC76aO3QPvdJo/Ih4W6QY9fLYriTPiuRsC+vUNsqa3flCADvAVQY7NDj2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LhNATzXT96Rq6OrMjvs5+qy815/cV1aJ0D6+kkEB4CQ=;
	b=eN5B9vnMccMSIxPsiJsHyFl9oMtV1qC8JnfFy7G/dxDEJKGM5ftBSSsX0hM6u9gPYWgA
	 lQfN4UYd+JimcJDQqHHJgf+aZvbSD+xSdLffW+V3agRd9aYtgX23SokaXkQBalUDwg4BB
	 qSTVqqwvdA3DD/IsZZKv+XMhKgmmAH0NOFjewMaEpSrVR0t/9T9DsCmD0j2gAg0XdBFpa
	 hjvjh/82etzSFuTxh1l3nUWec++Kpgi1/PwVnCbOzKdm01gisHlfZa7nRGpn9d5qnEizQ
	 TtDULxcyLskpkXTxLPQ2A0wKdRmtjHdyxV0EhykLk3he8WmHltmvjl3Gjpwi1/S2xtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IcYL+xCA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743F7606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IcYL+xCA
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40MAe392313;
	Fri, 18 Dec 2026 04:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LhNATzXT96Rq6OrMj
	vs5+qy815/cV1aJ0D6+kkEB4CQ=; b=IcYL+xCAf++DKImRtXlQ36Te4sB0Z9jBO
	ZgwyRo/L0gZNUQjW1NZvrjo5OOPhQrSkjYrhvFSAbiEK+NWf/cKZKjC42ZoERH89
	+EJRfhcLDrH9amPLD12ws/1HE5KpQ3b4s2gZDHMmIuZcgIIvO5rxg8KRW61I/3qr
	PEo0OnK5XmsKrKcRyhjGCWyMm6nw+KIGBUgZ1A/mvppH6rurWxIzJyNOZxtln+gU
	3aeWq1J0ovtvWNhulujuhLxBKCv/oqTY9IwpH5lvTWUA3tMHESAt97I6XjUHdA62
	k21QyOFm+iHrwy0OYrwD2veBjKAyPnr4WgeWRLru+DmBLmKqF/diA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjq308k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:11 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nIUp2356970;
	Fri, 18 Dec 2026 04:44:11 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqukd6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:11 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4i97l32768742
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:44:09 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 013E258059;
	Fri, 18 Dec 2026 04:44:09 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3985858058;
	Fri, 18 Dec 2026 04:43:52 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:43:50 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 1/5] crash: Add crash_update_hotplug() helper for arch specific image updates
Date: Fri, 18 Dec 2026 10:12:03 +0530
Message-ID: <20261218044203.685330-8-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: Aqf_qeL4RlxCIbq4QCDkvrLB_QoooPIB
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b24ba1c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=LMgr_awxq32foWfth9gA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX3gl2bqSsHBBo
 2+6/xkPLNqIvUpUpSRgLh+KeWPEQTCUVqQQI2w4QvCCK3PuvvNXp1T+zys+EVlnn3CFPydXTepQ
 C7NdjrGMqaGpisQ4rPbZA+NeQcolb+s=
X-Proofpoint-ORIG-GUID: W447KVnWbTeTGjcUQQFiCak5RbLcW6Bv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXywTpTA9tXKh1
 3/+WSh+3uclLOQT0m9f9qC6eDdY5RfgSdjrgLdzHOHrmuLdf4o3OG5+UUJqrJ1kh8SOkR+/qfwX
 ugutBqvQlbrd8NezRc6yBxLlLPJlUFbw/ID9NV+pHiyFwhPgX9RuHeZYv/EG7QyL9rm4/LZUUiY
 Yx3mKBf0gMGXumfkGLZZHLZALGYsuTFGzCupPBndGWmImF45SpvzIf1/fuCG4THRZeVYzZ1aauY
 P/6yr706DKIvTihqXbFZs5g+CY7Rc2Dwj2ioyCT+Bim+3AakWzwx+gKnQnb+zsjKi3gosyzvg6Z
 LR0s88DQdt755R5bX6cvw9ZEzwV2i1VoncPmDURDSiiVo+ibCi8Qy7NPl3iRKYBxdNIfqIftYXi
 5YZbKFN332Xr1Kkav6irfL3AG6FKx2qFIZCsobyWEhc7/mZByk1toNNPwmb44XXrMTDsrw/18IC
 V+X8cvJygqbOx8LdK4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

Some architectures (such as powerpc pseries) modify device-tree CPU nodes
during dynamic partition reconfiguration (DLPAR) rather than on generic
logical CPU online/offline transitions.

Introduce crash_update_hotplug() crash image update hook which will call
an architecture specific callback that can do the arch specific
functionality safely under crash_hotplug_lock() and kexec_trylock()
without racing with kexec_load, kexec_file_load, unload, or panic.

For example, crash_update_hotplug() can be used by PowerPC to modify FDT
entries in the crash kernel image.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 include/linux/crash_core.h |  6 +++++
 include/linux/kexec.h      |  1 +
 kernel/crash_core.c        | 48 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 55 insertions(+)

diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..506736ad8673 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -98,6 +98,12 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
 static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
 #endif /* CONFIG_CRASH_DUMP*/
 
+#ifdef CONFIG_CRASH_HOTPLUG
+void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg);
+#else
+static inline void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg) {};
+#endif
+
 #ifdef CONFIG_CRASH_DM_CRYPT
 int crash_load_dm_crypt_keys(struct kimage *image);
 ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
diff --git a/include/linux/kexec.h b/include/linux/kexec.h
index bac11e940e74..43a139d8e7ce 100644
--- a/include/linux/kexec.h
+++ b/include/linux/kexec.h
@@ -526,6 +526,7 @@ static inline void __crash_kexec(struct pt_regs *regs) { }
 static inline void crash_kexec(struct pt_regs *regs) { }
 static inline int kexec_should_crash(struct task_struct *p) { return 0; }
 static inline int kexec_crash_loaded(void) { return 0; }
+static inline void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg) {};
 static inline void *kimage_map_segment(struct kimage *image, int idx)
 { return NULL; }
 static inline void kimage_unmap_segment(void *buffer) { }
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..a1117676dfe2 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,54 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	crash_hotplug_unlock();
 }
 
+/**
+ * crash_update_hotplug - Synchronize and invoke a crash image update callback.
+ * @fn:  Callback invoked with kexec_crash_image and @arg if a hotplug-capable
+ *       crash image is loaded.
+ * @arg: Opaque context forwarded to @fn.
+ *
+ * Acquires crash_hotplug_lock() and kexec_trylock() (dropping
+ * crash_hotplug_lock() between bounded retries to avoid lock-order inversions
+ * with CPU hotplug), unprotects crashkernel memory, invokes @fn, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg)
+{
+	struct kimage *image;
+	int retries = 100;
+
+	for (;;) {
+		crash_hotplug_lock();
+		if (kexec_trylock())
+			break;
+		crash_hotplug_unlock();
+
+		if (READ_ONCE(kexec_in_progress) || !--retries) {
+			if (!READ_ONCE(kexec_in_progress))
+				pr_info("kexec_trylock() failed, unable to update crash image\n");
+			return;
+		}
+		fsleep(1000);
+	}
+
+	image = kexec_crash_image;
+	if (!image || !image->hotplug_support)
+		goto unlock;
+
+	/* Needed in order for the segments to be updated */
+	arch_kexec_unprotect_crashkres();
+
+	/* Invoke caller-provided update handler */
+	fn(image, arg);
+
+	/* Change back to read-only */
+	arch_kexec_protect_crashkres();
+
+unlock:
+	kexec_unlock();
+	crash_hotplug_unlock();
+}
+
 static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
 {
 	switch (val) {
-- 
2.52.0

