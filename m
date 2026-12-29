Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561259;
	b=uB+cynmyntjUHyK7dkni6TjlS68TbMq92lUo/YI6S0qPkRtASpE1ttDSapVRxOdOlhw2
	 WLTpOxlAYuh3S0zhYCQsY8D9ka8+cKnasBT/+iFQg+UJdlPEXlym1M0Rk6K8YyJ+dN/xM
	 0fJ3EtcJavQNn4qfTuMy/YoqL2emxDp7U6crQNWE5pykLB0xFXcU1ax/LBIKxWbW+SCGb
	 XBjlhlP7mPDLYNlB/bsXDe62HUebcF1YZd+hJrNamAiB3KwaoJc4JqLLipoRfywGCchOt
	 AY/b1Bs611qlcarRIZazzebsca5V8JOctqk9HMyBDshjU9o7zcyhgV4d/Aw475hGZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
	b=hogqX0pdlv7LlOHVots7cQYRKwtfr4SRWNJKFysgECX91CmYwyNeSRPbBxk6ce2MPY0b
	 0CdyHvyKVh6xGK4+oobxS2daHEnPkUjDz/ApMrKGVORKhUL5RnRelx6D4EnI59omDCx+n
	 lLU/sWS3KTy2Ovqf/JpRLrXlcPXl1+L9W4cR4HblsIRWxD/uxX2FNNtSlnbby4yqIiTkw
	 IQuXpPrG5l5Jra8tRRtcUc/vA4KnInsmkpagAhEmb5ocYC7ZjO2VVZWxZ3N75BF7SBuyx
	 Zdhx1grJaqdqWQCL0h109D65w+cJ5XoK3zHpuBzQt+5/WJxfnnZK9yw6KNVPFGW8gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DEwvVyoY;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EEB606C958
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EEB606C958
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DEwvVyoY
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso39816455e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561258; x=1799166058; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
        b=DEwvVyoYW3ozCWUu7muf2VmSqxTml32jwy8TXmC2pAxLZ8+UKEKNIrvrP8binJ9lD7
         VDg7gbxVUimXhBZ9kWBuQa44QYfGItCiYn60eWVdPzXRv0fQEwb7cqebc305wg3fxFCW
         U3j1ROi7DnLzif42ymuXFWrpa/Wml/XWVv5xo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561258; x=1799166058;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
        b=0kWBLIB/LCkzAMi8uUfZ+dziE78n7APkFiv0qiYmn/9R19XUrG67QA8JZcahjNoEOd
         D3FEZOPnCTxHfQrikMUvZQcJy7PUOzsypHIez0tyqHISRtkRJY4Dj1kBORSqmfthxfB1
         rVaWtSQy9PxxbBwB+4Gh9ZKVL263iNlaMwFz7AHvOpnpBHyyP/ZDVjP+Go4UHUPsxGOn
         BQxct7EiL6EAREVbeQCJ8TfKJ24kdEUCi1F9r9LFd/qoVzXk/JevDlra/6Olck2Uv2Z3
         R1NzP8THVZW9hIRzpyg3xBpINfQwLjI8iTAgVKORMxlu1LHhOQzIeu6FRXuBoYX/Je3c
         mY0g==
X-Forwarded-Encrypted: i=1; AL+hErH3/ku/35epjJ7Kd0t/Y0JUSfcXHTJjnqRzbCEBytyR+KT2iIN+GpPTmon0gHGdwDmQan7Xkaz7NE6WsPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIoLGoz2kM65RZ5GszrygF/zn6vx6pl1sULKw2pE6kb4FlbQeN
	/z631dB46ybgzPqbeCnSuoNzusi0lVzAR6QFgVltQBsuGaP3a+FdB1F6B4NqlENUGYY=
X-Gm-Gg: AZFdTZeotnVDwIn+hzccd2yrHYppV7z7mRGeuYl2uTj0pfrkly4MZupBNwGhR+tV3cF
	3NXufUcp1bqyCqDaW88udqxbeW3Z9wm6L2wcrtNWzkZwNiXFZ/5hKcvj6G9YH0GTLY7IDw9M0Lv
	s60O4R1hSKJl3QovrItgwh6qOhhPRHRkpf5XOWfxInKrPS6HCFrtX0Efxn8fzaA8gvMf/NDIekg
	5X2v7LLl8I3Se9b609BSF6kXjZWsR01G7PCQ+uupIkCmCZiSGZVNjCG+8vznRmOUeWX/iXi6Shj
	RBEaHRBCLZvnqZxSILs1UPpcecwk4GlsBx9FaGNE5v3cTyMVh9J5slYsy5CGTh0O+lMZf454kvj
	y2lj6PknQ6RUNSZqERWII+oZ4imbpCmEEQHCLDjSyP/cnv+au9H2MMQpYPUcjQmB58DDsVKpgnR
	K/k8YVh+f0l+0lSfsbF1dB2oVeljOWnexz513HS6Mozv/CKbUyyCnx9uLq84LcZXiI81xaMQX+/
	SbBqYH3/YT8m0pHi3aznTBC26EFJyteR1D4VNwGkOUHvIdBV9MZzY/lELV5O9ljeJXoChZUMqCr
	oMViQ9t7C9rn4mRJ3y2qANsLA7APOkyyJx3hWlP2mVMBj16nl3IDeKZOSfzDAPJbOmAQ/ebNx4e
	Sfhdwk16fmYucBn0BhtAH9ENth80mAg3b/MSzhkMfurhqtNM58X+oT0VPECEF6flv1hWphniHDB
	ltyepPnar+m2lxRF5VtAMz9buotraB7Q7s+L2STSWRx+azmIPaaLSv4VUAOab53O/gFFJBSzKhl
	Rl4GWjJkF5d2QlAYtrsUqg0rIASgivY9EU=
X-Received: by 2002:a05:600c:1993:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdcf8beba1mr385550185e9.6.1798561257665;
        Tue, 29 Dec 2026 08:20:57 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm742395925e9.15.2026.12.29.08.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:57 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:48 +0000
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
Subject: [PATCH v4 6/8] kho: report how much handover memory is preserved and
 restored
Message-ID: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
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

Most memory the previous kernel preserved stays reserved until its user
restores it through KHO, either to use it again or to free it. If
nothing does, it stays reserved for as long as the kernel runs. On a
hypervisor host that can be gigabytes, but amusingly nothing really
shows it reliably. The host simply has less memory than it should, which
is not exactly obvious.

All preserved memory is reserved in kho_preserved_memory_reserve(), and
everything restored through KHO goes through kho_restore_page(), so KHO
can count both easily. Add preserved_size and restored_size, in bytes,
to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
reserve_mem regions are also used in place, so only count them in
preserved_size.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho | 20 ++++++++++++++++++++
 Documentation/admin-guide/mm/kho.rst       |  3 +++
 kernel/liveupdate/kho_core.c               | 17 +++++++++++++++++
 kernel/liveupdate/kho_internal.h           |  2 ++
 kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
 5 files changed, 58 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index a535a394ef44..c2123859d3f8 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,23 @@ Description:	read only
 		  the preserved memory.
 		- "failed": The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. restored_size includes memory
+		that was freed after it was restored.
+
+		Both are 0 if no handover was passed or it failed before
+		any memory was reserved. If the handover failed while the
+		preserved memory map was being walked, preserved_size
+		counts the memory reserved before the failure, which stays
+		reserved.
+
+		Memory that is used in place rather than restored, such
+		as a reserve_mem region, is counted in preserved_size but
+		never in restored_size.
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 51ecf29599b8..d278d1372ed4 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -100,6 +100,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 4031d6fd523a..75d03302908c 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -103,6 +104,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -546,6 +549,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -636,6 +640,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	err = memblock_reserve(phys, sz);
 	if (err)
 		return err;
+	kho_in.preserved_pages += 1UL << order;
 
 	err = memblock_reserved_mark_noinit(phys, sz);
 	if (err)
@@ -1789,6 +1794,18 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+unsigned long kho_in_preserved_size(void)
+{
+	return kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+unsigned long kho_in_restored_size(void)
+{
+	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
+
+	return pages << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 7ca0338cce4a..3502b76ff8ff 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+unsigned long kho_in_preserved_size(void);
+unsigned long kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index ca6d17233117..3d41f87e9ff4 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -22,8 +22,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
+}
+static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&preserved_size_attr.attr,
+	&restored_size_attr.attr,
 	NULL
 };
 
-- 
2.98.0

