Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561254;
	b=1GOFC+zme4gG8CZhm8GWNfqU6G/TV3J5Tphk6vMthu9Fg/duyhLITfInanFofHq9Pe5M
	 6ZgvKGMbOkHX49LcEgLQxa9o7QGjaHbC8W7OlcHMbho/7wEEY71PPuWJZKsDNNv7IX6Lm
	 Ti8wuLPVOA1PNaa0lKKDgZ3WA+j66ZcQlMdDXRiNWUklDPsmTsRSEGc+SPYiFzROaID4r
	 VN27McUUYcfTT1INnQkoCXt2MJOt+jIF49CM6oo1CWL4PHZn/3tXDFfu2DN8yL5krpL19
	 ehCsXy68Ieilb2kpJsq/ls1zy955GI+SwldjF+TJPLU1WLtwgYAyiR71k3xctJOauvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
	b=k2Kr+BN2tcthhOo1gEfynhtgov0Lk+/HreaMRDxcenXbQdhFKoMItTvXZIsIA1bWyti6
	 6Pz3VbsbdmNZgj7Vj8PwMctVsi5z2DlqNJpbNQmKaNS2MXaJQfwKMBiXNJU+MRj5DByO2
	 i0VJjAzpcTu7cWG28lLL3p+U+X+rST8+p75Q1+Yk18FFH0vNROB2ueMt1gA798DHVz097
	 XOy4zeaTihSfpgJ1wJX4HzteWUGuAWHwLsyOT9q3BbA6EIOIo1TT4NFalM3JyjSXlxQvw
	 JD8tmXyyWCyJea5bINby45e2kgWEMhvCOCkxfLugdm/LxJuFPDUkjdCl2IiOQQJEJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FX30Kq7X;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AF8606C958
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AF8606C958
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FX30Kq7X
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3658922f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561252; x=1799166052; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
        b=FX30Kq7XNxBd7pWLTDEPZdThA/Ukx+3pCouau33wv+mr+E+cPaMpyWJmu5P5hCbtfC
         ggZc/zjJ7s3hymX0J0oVQrLle7xf89XQ5aXQcqxXko7Mhm7A2OPwWImr6X86Ias7eCaS
         8MS5GZS3t6LJLwjUgmND1RvNK7rVeay5MLOv0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561252; x=1799166052;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
        b=ZkSnmml4pNqkS4CrayKd7wcTFghdBapkE2PjXV52f806Bg4R3ITugODvuv967k4lBf
         0gjYiCwIFY6Yd7ZG2qN+BZ7rf7o5iT1Iw0zU3PLEITrVSW4CEAsVZP+87gKQ6O/GQB+9
         dngxa1aC5ymIOem726a/L73Y8CI7g4XfUC7w+TSMmUqJxRoXLVK5bYLwOIl3PYbO/txt
         p6xLSaacPOFU/tbBsCIaSiyRRNjq5CSg7JrT8FZR7Ge8lyVsF4lkhZUncMdDE7oZ2CBq
         lWK9bbRSGoDhKFTNwO/RLbcfB2hcardEUSQ3ec11yy1lYNvp93GMzQzbhpz5rgJ4aCMr
         3HTA==
X-Forwarded-Encrypted: i=1; AL+hErH3BR90gIVYSjDqnO+DKh8RauUbmfw3N0MM9nhOKkjPJUokfSvQFNilnIP9ctASHVEx9SUEknEqvfB9exw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwfhbhh2jK1lLB+R4X/MuG5WJXOuCulj0L705LJjOTYm3mAOqk
	EO14PKbDAFPy4dsiouHVqx9MsYk6fPnqJYU1xfqXzNRU6eStG607K8d03wpjbY1S+P8=
X-Gm-Gg: AZFdTZd/wYaYBLKQd90BDEWEdQHy1u6cpizSxfamexhXHD0NLidxRgQCltv1leXyGi5
	ykUKvWsZElV9v3570Mf7HL27oPqdFkkAiyoaJADrmoBc24Da0GjOPoGYiSk7WBWLom3PlNcaqEn
	8FpNddN7+wmdP9ONZ5glhfL3CekdW5ccZiyJG9/TZjunqYhNijyV/jN3IhXeI6rPbrTQywIN9wu
	knvgzWgXfzCZ+tBSKelYsbkaBH83NJUbUINmMrxAlUx1fnx6VuKlmHcbDr1rjQscWoI/RFKCVRK
	VIhvUGKTMRoD7PEFyszHC7M6gyEfa6nXLpWSizOqooO2K/5uwKen/Qw2hRK7AWOLj3V6c7knCHf
	0j/Asa04ufRfYUOCijNgSxV7sZoiK3pFZjqwvWtayFXYeAkzNqOo/prBdANJuXXQ+XgJaLjIgsh
	jUYyJWmW485hGpLSvH4nQpvxw74kdCG8dok3USRMS5/gvue6oLt0ljXZClGQLCyJZeCgoQtxkJ/
	orZAacwlKvJAnBW8ie3lWa4VCB9jr4yOIN06V19vQO/VS3A40GKt6nd8tGi2wiqEYmWVzdf7fyH
	nwszEwAyu5PYy3hqD5xfa8x3K22fTEvaXw8Dudp4wR4Z06/ARvJePFQE/7OOJvLJ8nZs7iA6dqL
	K3aPbvhfwOnoOQikZpx0uWpX3zHmVOtPskDAhmMvFjP6WAqi/d+u38NBzwWowHFPS3ybdtHOA9U
	eROL9yrIctNCMjrxTVwGPKhT8tK4L5oeLIwWlsWjw3eCUVJzt4UtlSCQHe1RDcnzBw2KWS2hYZY
	wMAWXHpCrH0+w==
X-Received: by 2002:a05:6000:186c:b0:4f1:61ad:ab43 with SMTP id ffacd0b85a97d-4f161adad03mr20309227f8f.15.1798561252219;
        Tue, 29 Dec 2026 08:20:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm14684630f8f.0.2026.12.29.08.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:51 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, our rollout needs to stop if the new kernel rejects the KHO
handover. For example, if it doesn't recognise the handover FDT's
compatible string, it can boot normally with all the preserved state
lost. LUO's incoming/state reads "none", as on a cold boot. We log
"disabling KHO revival", but our fleet collector reads procfs and sysfs
and can't rely on kernel logs from every host.

Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
handover from an ordinary boot. "revived" means the kernel accepted the
handover and reserved the preserved memory. LUO reports the outcome of
restoring sessions separately.

The state starts as "none". kho_populate() sets it to "failed" as soon
as it is called, and kho_memory_init() only sets it to "revived" once
the preserved memory has been reserved, so the error paths in between
don't need to touch it.

early_init_dt_check_kho() and add_kho() can also give up on a handover
before they call kho_populate(), so they set it to "failed" themselves.
For example, after a kexec from v7.3 an arm64 kernel finds
linux,kho-scratch in the device tree instead of linux,kho-bootmem.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
enabled, because a rejected handover still needs to be reported even if
it is disabled.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
 .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  1 +
 arch/x86/kernel/setup.c                       |  1 +
 drivers/of/fdt.c                              |  4 +-
 include/linux/kexec_handover.h                |  3 ++
 kernel/liveupdate/Makefile                    |  1 +
 kernel/liveupdate/kho_core.c                  | 25 ++++++++++
 kernel/liveupdate/kho_internal.h              | 14 ++++++
 kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
 11 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..a535a394ef44
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of the incoming KHO handover:
+
+		- "none": No handover was passed to this kernel.
+		- "revived": The kernel accepted the handover and reserved
+		  the preserved memory.
+		- "failed": The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 63ad884ab34f..26f27c94990b 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		- "deserialized": The sessions can be retrieved.
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
+
+		See /sys/kernel/kho/incoming/state for the status of
+		the underlying KHO handover.
 Users:		system monitoring
 
 What:		/sys/kernel/liveupdate/incoming/sessions/count
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 2535606a0d27..51ecf29599b8 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
 faster root cause analysis when issues only occur in specific kernel
 transition scenarios.
 
+sysfs Interfaces
+================
+
+``/sys/kernel/kho/incoming/state``
+    Status of the incoming KHO handover.
+
+See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
+
 debugfs Interfaces
 ==================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 875e1f32d5e7..7219e457b330 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
index 19fc8e1714e6..248f8f616954 100644
--- a/arch/x86/kernel/setup.c
+++ b/arch/x86/kernel/setup.c
@@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
 	if (!kho) {
 		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
 			addr, size);
+		kho_set_incoming_failed();
 		return;
 	}
 
diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102622..7dadaf44833f 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		kho_set_incoming_failed();
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
diff --git a/include/linux/kexec_handover.h b/include/linux/kexec_handover.h
index a20456b8da20..329a4b750384 100644
--- a/include/linux/kexec_handover.h
+++ b/include/linux/kexec_handover.h
@@ -38,6 +38,7 @@ void kho_memory_init_early(void);
 
 void kho_populate(phys_addr_t fdt_phys, u64 fdt_len, phys_addr_t bootmem_phys,
 		  u64 bootmem_len);
+void kho_set_incoming_failed(void);
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size);
 
@@ -127,6 +128,8 @@ static inline void kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 {
 }
 
+static inline void kho_set_incoming_failed(void) { }
+
 static inline bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
 	return false;
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index 9e339f70cdcc..4bf545ae6e9b 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -5,6 +5,7 @@ kho-y :=								\
 		kho_block.o
 
 kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
+kho-$(CONFIG_SYSFS)			+= kho_sysfs.o
 
 obj-$(CONFIG_KEXEC_HANDOVER)		+= kho.o
 
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 22e4d11052cc..4031d6fd523a 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -102,11 +102,13 @@ struct kho_in {
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
+	enum kho_incoming_state state;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
 
 static struct kho_in kho_in = {
+	.state = KHO_INCOMING_NONE,
 };
 
 static const void *kho_get_fdt(void)
@@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
 	return err;
 }
 
+enum kho_incoming_state kho_in_state(void)
+{
+	return kho_in.state;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
@@ -1918,6 +1925,10 @@ static __init int kho_init(void)
 	if (kho_in.bootmem_phys)
 		kho_account_incoming_bootmem();
 
+	/* A handover still needs to be reported when KHO is disabled */
+	if (kho_sysfs_init())
+		pr_warn("failed to create /sys/kernel/kho\n");
+
 	if (!kho_enable)
 		return 0;
 
@@ -2037,6 +2048,9 @@ void __init kho_memory_init(void)
 
 	if (is_kho_boot()) {
 		kho_mem_retrieve();
+		/* kho_mem_retrieve() drops the handover if it fails */
+		if (is_kho_boot())
+			kho_in.state = KHO_INCOMING_REVIVED;
 		return;
 	}
 
@@ -2048,6 +2062,11 @@ void __init kho_memory_init(void)
 		kho_reserve_bootmem();
 }
 
+void __init kho_set_incoming_failed(void)
+{
+	kho_in.state = KHO_INCOMING_FAILED;
+}
+
 void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 			 phys_addr_t bootmem_phys, u64 bootmem_len)
 {
@@ -2058,6 +2077,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	bool populated = false;
 	int err;
 
+	/*
+	 * A handover was passed, so report it as failed until
+	 * kho_memory_init() has reserved the preserved memory.
+	 */
+	kho_set_incoming_failed();
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 5c3cc7ad784b..7ca0338cce4a 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -22,6 +22,14 @@ struct kho_debugfs {};
 extern struct kho_bootmem *kho_bootmem;
 extern unsigned int kho_bootmem_cnt;
 
+enum kho_incoming_state {
+	KHO_INCOMING_NONE,
+	KHO_INCOMING_REVIVED,
+	KHO_INCOMING_FAILED,
+};
+
+enum kho_incoming_state kho_in_state(void);
+
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
 void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
@@ -41,4 +49,10 @@ static inline void kho_debugfs_blob_remove(struct kho_debugfs *dbg,
 					   void *blob) { }
 #endif /* CONFIG_KEXEC_HANDOVER_DEBUGFS */
 
+#ifdef CONFIG_SYSFS
+int kho_sysfs_init(void);
+#else
+static inline int kho_sysfs_init(void) { return 0; }
+#endif
+
 #endif /* LINUX_KHO_INTERNAL_H */
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..ca6d17233117
--- /dev/null
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -0,0 +1,49 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * kho_sysfs.c - kexec handover sysfs interfaces
+ */
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "kho_internal.h"
+
+static const char * const kho_incoming_state_names[] = {
+	[KHO_INCOMING_NONE]	= "none",
+	[KHO_INCOMING_REVIVED]	= "revived",
+	[KHO_INCOMING_FAILED]	= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.name	= "incoming",
+	.attrs	= incoming_attrs,
+};
+
+int __init kho_sysfs_init(void)
+{
+	struct kobject *kho_kobj;
+	int err;
+
+	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kho_kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kho_kobj, &incoming_group);
+	if (err)
+		kobject_put(kho_kobj);
+
+	return err;
+}
-- 
2.98.0

