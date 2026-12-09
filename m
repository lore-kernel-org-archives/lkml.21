Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800216;
	b=G5ZpJYuBBPsl1eH5EwFafxQZcADnwRS0PvKMTru/5zkCgjSs0FVQi638VhuGnCVWRW18
	 g4gBppD9R5f/1gUWrInZ52VgAZLMfx3C3NjSebXc7cUSV+1qWzQo8EYF/AlB49FVweGkF
	 SBCP+o9TUt8GPhrTR3MG1u2YStaVaeKRd2Zw0h9TVgCkInHnotiJLietyXxVju6q2WS28
	 OtADNmNLmmlL9ecaA+xuQ+T3XWoUw21VolvgtgsSCEBWL/j+ts6NNxTNRwhzhM18nuH7v
	 UYSAfueh/XqET2atILHaBFOTvfyGzO318yEB6botf/HOnGgZGJ78g/mRjOJCUO0ZDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=8v8Ik9vpFxawwQNQnaOUNipK6P6tb7n9/rNhXdi8jHk=;
	b=0kGUkkLTiaVnA7hha/+1pJiXLVP0oHaGuF4HgjTaKTjO7ppMr6ucSwfJvY+Fx/Z7gWRQ
	 UCk/bDLGV7YJ5yjkzAIfmrSTeJlY37ikXESb/r4ZOLhQNBUDWTBiJSRQdNURkgM24w7Zc
	 Q7oZmkKCpTImfLtMuzejdW+RuKhwznPwPG/AziVhEAQxVIVdLG4w3UNP1npKFaW1YxuBk
	 fmBLHwmK75pGPP/OeKr97Gagsna4HAVL97DiDRkrG4SEHB12fw/tdqVwbxCJO5XLFPn4B
	 qcq+7yTmDXcwDrCxAW2V95sNNoCgZbcRJ2KWXt3tkDBWkZHGQI3BoK9F6Af+WyFqt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KhIdvFHF;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D29606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D29606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KhIdvFHF
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b3402105b9so5257037b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796800215; x=1797405015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8v8Ik9vpFxawwQNQnaOUNipK6P6tb7n9/rNhXdi8jHk=;
        b=KhIdvFHFoFHkc3Qxhddhba0chYSMNfRpvvKaADP5vDVSl6iFjXSjeie+tewrxKKYbN
         +tGzNIWme5IZcmXfNza+6S74sTR5RjBcnkzBZdSbKDS8EwSZSAdXF/lYeYu0k3rZ0T6W
         HZjzRy7dHb+pX5HkUkxVZAb+aXeB8by9IrgOY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800215; x=1797405015;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8v8Ik9vpFxawwQNQnaOUNipK6P6tb7n9/rNhXdi8jHk=;
        b=KbG/J9MyMQIKdGc///JLbC7HJYxrHXIcpPtAGgd3TNuDGfKA5vajJNO0769HWBZ8GB
         RPXVVAUN+Jy69KFqeOPpvlBjwO7KlMtBlnK74FGbFh7FMznTrWhXSUkhKjrNaknM1CkC
         xXa6AFEXv6oXQlj5UWIwiSA11jOMp/0WNbjGPtDPWFrY6Qku3ULMcO6niVnYhZaWwx+l
         2qiIfGcYr35uilsDKexd6eI5L/B4anyhMBjoU3BSUcvmyJqPksf+wzsclxWnup/DPeyz
         KMLqBmIpPY21hk4wT7DRNXxm0K4HPerACehoetQ6qLw8uE51yOj1WMxx8qWFrHCYd0xL
         DYkw==
X-Forwarded-Encrypted: i=1; AL+hErFbXodrA512LBF0KYuc1dgAE+SdWjuNw3Mo45trGZYJgJIQAxUXajEdbbrsING+jvBGcMuwvhKVz4E2rZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/78RBFmi50cT7eeyH47WN6gAIeGH22BbM0XEpPy9BzxyaMQmVJ
	bnkOaEaD1LbHdg73P+vaT5CCfAhxwRS/F3TxTjA1flTDiRayg4VGfmvEAEcHUhN+TdE=
X-Gm-Gg: AZFdTZclt719jbGRLtQLVCUgQr4EUH0P5/vk5dsEWFHFMYHexv/eYAeej41y6AByrH+
	2XFqTMYFUt4dk4Pu7bjGN/bovr99dAC3jKIM2LXbYavVayFWVT4MrvCZVdriu44AUUvbPXiG+bD
	dKVWWynOXor45UgocTROy6IirDsvPPz4tK+vTVkEqWmlhlvoVDv8oAr0vM/0DisLVE3VThd+jGq
	Sjux6ROdIWc8lfVxL9o+31w3TXk6OCz0k1wZN8LB4EdNwjYOBCBBjns46gdGsO/vrM05ZVtusb0
	8HhmHqqiYBw+6oeqky8wr6tAHomkCvkbKq3LGeVaMsMUUyjr+TB5mmFeGS1ptTx2r28y+7bC1ws
	2GcFx1DrhHbrZcWVWQH3uYrfaptBZ6k0ZsLMByKtHFF+eIarHeX9AKoDbZwB4qlL9SZRpXLDGN8
	f5NHgIT64y1ZZ1A4XCVPpFGCUvEGW8YWvqo9+UMNR8d4Okqm5swc1haz+sVpnmPl4jTzflCKhQC
	7cigoMEGVVfcTfxgvSVzG6M5To2bEq//DoiDeLUctma7xQ2v8/casx3ZPYPxGy/U/QMemeJH+yU
	xGyxfcaWKvu7yeaqrBkYwV+ezRGohSJd5RuL/VcFRZlakYuCkt5hohRGFnP+I0c2lNJb/umpeqK
	tBt4YyhHMEKwSQ2OjHm2P/7puepoLdxv9oDCJdVF+lxmgfGFhzLPV8C+lzA3HVXa3MwrO1R0Wmz
	ukpxR8E6vnjVSFMga10MZ+iWyf4jwjVaQQhw2zvA6L3kB9vZAhUv9jik4rGjTMtEs2uEAtnEsEu
	yamvPjX7bGyoiGQKCaO
X-Received: by 2002:a05:690c:d83:b0:8b4:d5b4:a80 with SMTP id 00721157ae682-8b735aa13bemr6847037b3.21.1796800215229;
        Tue, 08 Dec 2026 23:10:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73665a1d1sm6421247b3.9.2026.12.08.23.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:10:14 -0800 (PST)
Date: Wed, 09 Dec 2026 02:10:11 -0500
Message-ID: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
To: Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Dave Young <ruirui.yang@linux.dev>,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    vschneid@redhat.com,
    sourabhjain@linux.ibm.com,
    srikar@linux.ibm.com,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kernel_kexec() holds kexec_lock for the whole of a kexec reboot, from
the reboot notifiers and device_shutdown() through to machine_kexec().
__crash_kexec() trylocks the same lock so that kexec_load() can't
replace the crash kernel under a panic, and if that fails, it simply...
does nothing. :-)

So the upshot of this is that any panic during a kexec reboot will skip
kdump, even though a crash kernel is loaded and kernel_kexec() doesn't
even touch it.

Shutdown is a relatively common place for things to go wrong, such as a
driver oopsing in ->shutdown() with panic_on_oops set, or
device_shutdown() hanging long enough to trip hung_task_panic. This
issue means that, compared to a plain reboot, those that are upgraded by
kexec lose the dump in all of these cases.

To reproduce this one can have usermodehelper_disable() sit out its 5
second timeout and let the hung task detector panic in the meantime:

  # cmdline=$(sed 's/crashkernel=[^ ]*//' /proc/cmdline)
  # kexec -p -s bzImage --append="$cmdline nr_cpus=1 irqpoll reset_devices"
  # kexec -l -s bzImage --append="$cmdline"
  # printf '#!/bin/sh\nsleep 60\n' > /tmp/slow-modprobe
  # chmod +x /tmp/slow-modprobe
  # echo /tmp/slow-modprobe > /proc/sys/kernel/modprobe
  # ip link add name kh0 type nosuchkind &
  # sysctl -w kernel.hung_task_timeout_secs=1 kernel.hung_task_panic=1
  # kexec -e

  INFO: task kexec:101 blocked for more than 1 seconds.
  [...]
   __usermodehelper_disable+0xd5/0x1b0
   kernel_restart_prepare+0x31/0x40
   kernel_kexec+0x78/0xc0
  [...]
  Kernel panic - not syncing: hung_task: blocked tasks
  CPU: 1 UID: 0 PID: 33 Comm: khungtaskd Kdump: loaded Not tainted [...]
  [...]
  Rebooting in 5 seconds..

Note that, with "reboot -ff" instead, the same panic will boot the
capture kernel, which is much better.

This goes back to commit 3ab835213782 ("kexec jump"), when
kernel_kexec() started taking kexec_lock rather than xchg()ing the image
out.

To fix this, let's give the crash image a lock of its own,
kexec_crash_lock, another NMI-safe atomic.

With this applied the reproducer boots the capture kernel and
/proc/vmcore is readable. Before v6.9 __crash_kexec() was in
kernel/kexec_core.c, so backports to 6.6 and older need doing by hand.

Fixes: 3ab835213782 ("kexec jump")
Cc: stable@vger.kernel.org # see patch description, needs adjustments for <= 6.6
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/crash_core.c     | 12 +++++++++---
 kernel/kexec.c          |  8 ++++++++
 kernel/kexec_core.c     |  1 +
 kernel/kexec_file.c     |  8 ++++++++
 kernel/kexec_internal.h | 22 +++++++++++++++++-----
 5 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..dcc5e7acac88 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -126,7 +126,7 @@ static void crash_cma_clear_pending_dma(void)
  */
 void __noclone __crash_kexec(struct pt_regs *regs)
 {
-	/* Take the kexec_lock here to prevent sys_kexec_load
+	/* Take the kexec_crash_lock here to prevent sys_kexec_load
 	 * running on one cpu from replacing the crash kernel
 	 * we are using after a panic on a different cpu.
 	 *
@@ -134,7 +134,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
 	 * of memory the xchg(&kexec_crash_image) would be
 	 * sufficient.  But since I reuse the memory...
 	 */
-	if (kexec_trylock()) {
+	if (kexec_crash_trylock()) {
 		if (kexec_crash_image) {
 			struct pt_regs fixed_regs;
 
@@ -144,7 +144,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
 			crash_cma_clear_pending_dma();
 			machine_kexec(kexec_crash_image);
 		}
-		kexec_unlock();
+		kexec_crash_unlock();
 	}
 }
 STACK_FRAME_NON_STANDARD(__crash_kexec);
@@ -665,6 +665,10 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 		return;
 	}
 
+	/* Keep a panic from using the image while it is being updated */
+	if (!kexec_crash_trylock())
+		goto out_kexec;
+
 	/* Check kdump is not loaded */
 	if (!kexec_crash_image)
 		goto out;
@@ -727,6 +731,8 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	/* Errors in the callback is not a reason to rollback state */
 out:
 	/* Release lock now that update complete */
+	kexec_crash_unlock();
+out_kexec:
 	kexec_unlock();
 	crash_hotplug_unlock();
 }
diff --git a/kernel/kexec.c b/kernel/kexec.c
index 90756dc6339b..152c0c88e43c 100644
--- a/kernel/kexec.c
+++ b/kernel/kexec.c
@@ -103,6 +103,12 @@ static int do_kexec_load(unsigned long entry, unsigned long nr_segments,
 	if (!kexec_trylock())
 		return -EBUSY;
 
+	/* Keep a panic from using the crash image while it is replaced */
+	if ((flags & KEXEC_ON_CRASH) && !kexec_crash_trylock()) {
+		kexec_unlock();
+		return -EBUSY;
+	}
+
 #ifdef CONFIG_CRASH_DUMP
 	if (flags & KEXEC_ON_CRASH) {
 		dest_image = &kexec_crash_image;
@@ -174,6 +180,8 @@ out:
 
 	kimage_free(image);
 out_unlock:
+	if (flags & KEXEC_ON_CRASH)
+		kexec_crash_unlock();
 	kexec_unlock();
 	return ret;
 }
diff --git a/kernel/kexec_core.c b/kernel/kexec_core.c
index 9b1193099463..96c128580ff4 100644
--- a/kernel/kexec_core.c
+++ b/kernel/kexec_core.c
@@ -51,6 +51,7 @@
 #include "kexec_internal.h"
 
 atomic_t __kexec_lock = ATOMIC_INIT(0);
+atomic_t __kexec_crash_lock = ATOMIC_INIT(0);
 
 /* Flag to indicate we are going to kexec a new kernel */
 bool kexec_in_progress = false;
diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
index 23300bc4d475..5077621bdb51 100644
--- a/kernel/kexec_file.c
+++ b/kernel/kexec_file.c
@@ -386,6 +386,12 @@ SYSCALL_DEFINE5(kexec_file_load, int, kernel_fd, int, initrd_fd,
 	if (!kexec_trylock())
 		return -EBUSY;
 
+	/* Keep a panic from using the crash image while it is replaced */
+	if (image_type == KEXEC_TYPE_CRASH && !kexec_crash_trylock()) {
+		kexec_unlock();
+		return -EBUSY;
+	}
+
 #ifdef CONFIG_CRASH_DUMP
 	if (image_type == KEXEC_TYPE_CRASH) {
 		dest_image = &kexec_crash_image;
@@ -467,6 +473,8 @@ out:
 		arch_kexec_protect_crashkres();
 #endif
 
+	if (image_type == KEXEC_TYPE_CRASH)
+		kexec_crash_unlock();
 	kexec_unlock();
 	kimage_free(image);
 	return ret;
diff --git a/kernel/kexec_internal.h b/kernel/kexec_internal.h
index 228bb88c018b..6dcbebe8a47f 100644
--- a/kernel/kexec_internal.h
+++ b/kernel/kexec_internal.h
@@ -15,11 +15,6 @@ void kimage_terminate(struct kimage *image);
 int kimage_is_destination_range(struct kimage *image,
 				unsigned long start, unsigned long end);
 
-/*
- * Whatever is used to serialize accesses to the kexec_crash_image needs to be
- * NMI safe, as __crash_kexec() can happen during nmi_panic(), so here we use a
- * "simple" atomic variable that is acquired with a cmpxchg().
- */
 extern atomic_t __kexec_lock;
 static inline bool kexec_trylock(void)
 {
@@ -31,6 +26,23 @@ static inline void kexec_unlock(void)
 	atomic_set_release(&__kexec_lock, 0);
 }
 
+/*
+ * Whatever is used to serialize accesses to the kexec_crash_image needs to be
+ * NMI safe, as __crash_kexec() can happen during nmi_panic().
+ */
+extern atomic_t __kexec_crash_lock;
+static inline bool kexec_crash_trylock(void)
+{
+	int old = 0;
+
+	return atomic_try_cmpxchg_acquire(&__kexec_crash_lock, &old, 1);
+}
+
+static inline void kexec_crash_unlock(void)
+{
+	atomic_set_release(&__kexec_crash_lock, 0);
+}
+
 #ifdef CONFIG_KEXEC_FILE
 #include <linux/purgatory.h>
 void kimage_file_post_load_cleanup(struct kimage *image);

base-commit: f37797b0fc77d9813bf935495bd5d9c025f54b9f
-- 
2.56.1

