Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980724;
	b=v2OEly5CHS/4geScrxJaU7xLIqJQyUhb7Fg80rUbvVI7klDdfDonhhzlJzOk0NNwIyjI
	 l78lbTkPp/AZD1gKPYgpLHVdjCItcCEaV+Qw0XhqLsHozGTNNg0VUrZva2H0zLDPoRf8X
	 L8LIGUUDeP2He4fHcrccIjtaeFSznkiBhdOWHQXDnKukBJOPwUWq1QS4HfR1E+OyOnHhU
	 DFsNs1OM9fF2DC3cW0+3bIYZ1VeaU9Jdmb4AvxH6vbJSyWPVqVCyXkIpVQibxyAIlMZyK
	 FxDMFSn/YLYr7tjC2ikrfTP5GcXVERAgnEFLqce6CtCfTy8kov7oOhZ3l+T6y0veZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
	b=QHE6L58p4gA6nFqWAHACyez1Fd0Mog24VJL/k954lTGqa3cnbPaQkfjxZ4SNloxeyoD4
	 KTUIZzqyb47C2v4fV33VbKHPt1+i1JNsSXHpyAC8Y927RdbN/lWkeklSH5FdAlOV18cyh
	 lFRcCzmDwl3OWA+ua8s6+7HMhaUfPn9s5FjwcDxlN5uA8x/RBGXF3Kw6FJKdsShFi+TEc
	 lUDH+ElcN970P2F/T7stVtpG8RF3nH/olxDfi8On1ngEMQ+9k5lOLZevcly+B83Xtw5WG
	 D0Qyd+HIYoijb0pRrQRedHVvXpzB1VrMwB1VCGd0WHN/WOCyWW90Y+kgOa89dWVSt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZKXQ0BJV;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF69606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZKXQ0BJV
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71743cfafso8092415ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980723; x=1798585523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=ZKXQ0BJV30Dx4A/tIaTJNbAgdz/k4sZkKNEodmoGOmCI/Rsfm94W3gB/O6aNRHJZxF
         I4fEpRB1um97kvbq1wOjFk0kPnwTrKpWynWu8SkI/1e9hxpFmLPmb9V9QWcVKv6ITmNU
         CqguBaE7dfk9T6kxYnByOMwu0VFXEXKkNJxrbRsKpqK6phJjUjtmXu+zrSVd+AUFtJY+
         mwDbj2spji2NEKQKyuqLCF92lJ5lDPGJ+p2eau6W5floy0kc3OcD2gGbAJBnaQLNMgnA
         5Eavt2nH4+beAAvEVUfVEQWhsQBmAx//FYinqq7jMSQ0jmli2AvVLxJBJchiHh1IMO/m
         GuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980723; x=1798585523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=JE5lb+lWxsxUuDjeypw5eR+Mdor0lJYS92iKQ6NrKvFr5mZXUSAmUiLvCz/Tq2ttAK
         O1K26+bZhjW/qH4tVrdGvfDuRdZWvE8dOxdYFItSeGoUa9BwGHKKhyFLRx08LEuAyCiY
         IG6coWSVnr9rYr+KosfcX+sxmQARBfgF8+kEHsFUM78Wga5VornnI615x14UTkPlOIEc
         wk0tYI3eCfVdXoLzV6fxSuKxuvvK8ZwZWM6VGx4KFEcvFY88pEVHOc6JWeBz/dxGflMH
         EzRm21zwBqZN8uHi2iTbreJuQzXQ95LdlwMysF0sfgY0bVX6Qj8m8pXDEMmdxP9NRLet
         dK9Q==
X-Forwarded-Encrypted: i=1; AL+hErEU5nYUp9/FZ1X/bVdrPy/9UbYDQ52LW3cWRkvWQRsKcP6Paox1QftD1wKSbJsBIRqGQxriCjUSfe+1KLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAE36iyAeydNvj1fHmfH9ILM7WI7l+IGjaQ8QQYBbQzfznI2yS
	NHJYl4nHX7hVRbJkk77hvM9K0g2JqJRCWVm0a5b+l6LYf8eYrD35YzAL4khEPQzCYX8=
X-Gm-Gg: AZFdTZdjnpsn7XjAAGVlMdoKGFXtNMUkJ7/ByOeKa2lVMhosdqOCnDCoU1wPPlLTZ5P
	RvCG9DZQQ/OcVw/P8ej5LqooI63AdN8oGdaA/7DxoY2KbflktOiFB4+4YLRBa+mvi/xteSJyAWo
	iVk07aA7r4KS7769Hf+fSwXYxxqeJ5EeKe1hYnroNRfPP8lir2hBwMcwE/mbig9NZ9UsX6t7CIN
	oOctLVaQkC3U3WZQc+Tw6FfIpAqBlAn66Ifp4hatcMtCb0FDal47nTBSMtWX+lS2F0A4RAqzALK
	Q3rC5TI6KE8RpG/kLnjme0e+OosJ0r20n2LabOIYJkJhyv3Eg04GpM5FzkWug8NB/ys3ApGRpHX
	/3/HhVkVmQgNaP1SZoPsoGMp2ccqLi0KAn13XLW6WgxcaKetuE8vG8lyYM+U7J67oCscVhNsQRf
	7lqlhrPHUpHr1rOZ39dWxa8Jh6Cj5NNELEC9ZTbXdLw9OVEfC1oQbC+Wc50QLeMS+QDXeqTXvd+
	nfLJ4twWNrUIrklFj2hwlMBPv8ZzqK7QHFO3R92y/BSHzAJ4jK2fMiP0RnUnOlQqJPpg/PsnVoF
	Xz+jUNkJj69NyERETvAqhVVNZm+D1PlZFh+QszwBUs38Ub6kXIKDiC29lqQ//Qv9uWYOL0sAXhy
	PM4DRluJryFg624YeTnGOad4TKy5u61w9sxbUuGSMmhPm3OlyqOGwjfCozzWlgYA2ooag9C8r2T
	IzunuJlbLpW5PtfSM=
X-Received: by 2002:a17:902:f78b:b0:2f7:5a9a:f26c with SMTP id d9443c01a7336-2f7722e98c0mr30303195ad.37.1797980722883;
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 5/6] powerpc/pseries: Unregister the boot CPU's DTL across hibernation
Date: Wed, 23 Dec 2026 10:04:44 +1100
Message-ID: <20261222230445.35663-6-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hypervisor writes the dispatch trace log by itself, at the address
it was last given. For a kernel resumed from a hibernation image, that
is the address the kernel that loaded the image gave it: the image has
other things there.

For the CPUs that are offline during the resume, "powerpc/pseries:
Unregister the DTL before the VPA on CPU offline" takes care of it.
This patch deals with the CPU that does the resume.

Add syscore operations that unregister its DTL before the low-level
hibernation code runs and register it again afterwards. They run on
both sides: in the kernel that loads the image, so that nothing is
written while the image is copied into place, and in the resumed
kernel, which registers its own buffer. Registering restarts the log,
so restart the vcpudispatch_stats reader's index for it as well.

Syscore operations also run for the partition suspend in
pseries/suspend.c, so the DTL is unregistered and registered again
around that too.

Only the log that the kernel registers at boot is handled. Without
VIRT_CPU_ACCOUNTING_NATIVE the debugfs and perf interfaces can register
a log of their own, with a buffer that this code does not know. After a
resume such a log is still marked enabled, but the hypervisor no longer
has it and nothing is written to it. That is not changed here.

The VPA itself stays registered across the resume, and the hypervisor
goes on writing to it. That is all right only because the boot CPU's
lppaca is allocated from memblock early in boot and so sits at the
same address in both kernels as long as they boot the same way. It is
the same assumption as in the real-mode copy patch, and as for the
paca, whose address in SPRG is not restored either. Nothing checks
where these are.

The DTL is registered at boot only with VIRT_CPU_ACCOUNTING_NATIVE=y.
A QEMU guest built that way, 4 CPUs, under KVM HV on a POWER9, with
the rest of this series applied:

  without the offline patch and this one:  0 of 3 resumes clean
  with the offline patch alone:            7 of 10
  with this one alone:                     8 of 10
  with both:                               26 of 26

The failures are oopses from corrupted memory, in various places.
Under TCG the same guest resumed without either patch, 2 times of 2;
QEMU does not write the log there.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/platforms/pseries/lpar.c | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/lpar.c b/arch/powerpc/platforms/pseries/lpar.c
index 9965ead1e93c..1669ce5d61d7 100644
--- a/arch/powerpc/platforms/pseries/lpar.c
+++ b/arch/powerpc/platforms/pseries/lpar.c
@@ -18,6 +18,7 @@
 #include <linux/delay.h>
 #include <linux/seq_file.h>
 #include <linux/stop_machine.h>
+#include <linux/syscore_ops.h>
 #include <linux/spinlock.h>
 #include <linux/cpuhotplug.h>
 #include <linux/workqueue.h>
@@ -677,6 +678,57 @@ u64 pseries_paravirt_steal_clock(int cpu)
 
 #endif /* CONFIG_PPC_SPLPAR */
 
+#ifdef CONFIG_HIBERNATION
+/*
+ * The hypervisor writes the dispatch trace log by itself, at the address it
+ * was last given. For a kernel resumed from a hibernation image, that is the
+ * address the kernel that loaded the image gave it, which is some other page
+ * of the image. So unregister the log of the one CPU still up before the
+ * low-level hibernation code runs, and register it again afterwards. The
+ * other CPUs do the same as they go down and come up.
+ */
+static int pseries_dtl_suspend(void *data)
+{
+	int cpu = smp_processor_id();
+
+	if (paca_ptrs[cpu]->dispatch_log && dtl_mask) {
+		lppaca_of(cpu).dtl_enable_mask = 0;
+		unregister_dtl(get_hard_smp_processor_id(cpu));
+	}
+
+	return 0;
+}
+
+static void pseries_dtl_resume(void *data)
+{
+	int cpu = smp_processor_id();
+
+	register_dtl_buffer(cpu);
+#ifdef CONFIG_PPC_SPLPAR
+	/* The log starts again from its first entry */
+	per_cpu(dtl_entry_ridx, cpu) = 0;
+#endif
+}
+
+static const struct syscore_ops pseries_dtl_syscore_ops = {
+	.suspend = pseries_dtl_suspend,
+	.resume = pseries_dtl_resume,
+};
+
+static struct syscore pseries_dtl_syscore = {
+	.ops = &pseries_dtl_syscore_ops,
+};
+
+static int __init pseries_dtl_syscore_init(void)
+{
+	if (firmware_has_feature(FW_FEATURE_SPLPAR))
+		register_syscore(&pseries_dtl_syscore);
+
+	return 0;
+}
+machine_device_initcall(pseries, pseries_dtl_syscore_init);
+#endif /* CONFIG_HIBERNATION */
+
 void vpa_init(int cpu)
 {
 	int hwcpu = get_hard_smp_processor_id(cpu);
-- 
2.56.1

