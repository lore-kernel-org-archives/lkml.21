Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829826;
	b=xreNBsRI8P5K2/UMgG2mg1THmNtx9kaBeFBjAOGYElw0e87bFI9ady1o4KXxa1jO/Rdd
	 GgNd7apDv0mrPxE6Kz/P2Dv9TjGcMF/9dlUyI4m5d9praRLH26cC/Ne0mMVD0cqZ+hnNA
	 wCegUb2dNvfsjDovM0goLA1x3HX5JpyyA4jjOHVOqoP5AO7YUWkFADfL3rAk+NVE29mCf
	 ZWAYNQrUUPRk8GHDnrrZFNb+tPWLILHuad6BsxOyf0AVldefW+2YrOLJ9YQJ/TXE+llRb
	 42P32TmwjmZm17Ro1jcwJXpbYOLqo66P2GIFOjjSnBceLSnuDj2TnzOzqXu93zB+9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fUszAdz8JLvCVcBrynGyrFwAOWf+vtqJYRvZIwlPNXk=;
	b=5KnQFczX2nDfrA6zmNbEw/RV9CcS1EzrYUkFfIbR4vtKwu1Fhd8blGC36oQ4E2yUIJmQ
	 aOYK7eOL06LcQvIWy3yuUfojrCeEwZheCZEU5mIcIxoRBLtWcdPvjAMvPAkhrwR+huPgF
	 1u/CfeXr+v93m1CCq/e4j/ArZE6Eij7pxihZhNcJvgp593RagETLMLSN+UH4SCicGC4VY
	 ud5p/aQgguWHweLOrgwAckfrYAG1VHPx3gptovl4Kv8rL/fKKXvMiIX4xK1KFMqAqbfiV
	 SIAn8Q4D6Siu2cDPxfBXjHEqfDkhL7yIZIiwjI7yzkNs8jeEvYCEVZb3wibL4lv3vOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hgaldsu3;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C2E9606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hgaldsu3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=fUszAdz8JLvCVcBrynGyrFwAOWf+vtqJYRvZIwlPNXk=;
	b=hgaldsu3XKGoTgoXVnlf+6Ke8gEgxhfUaJM/01jxZAFTE0Tue+qTeTzdgUlvE8
	abgh4HBcXhtiPuPgpyxaY+/A36d/kuzWstR23YLD2gmBosSXnmCLE2FGQ53bET5C
	l4fIwJmOku2xo/PbBaqQ8FZELlgyhz0JtkahwbjrUXN/A=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnHRi6tChr+raKAA--.34450S2;
	Mon, 21 Dec 2026 13:10:18 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S2;
	Mon, 21 Dec 2026 13:10:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: [PATCH] mm/kmemleak: serialize scan_thread lifetime without holding
 scan_mutex
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.4965535990944003511@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAnHRi6tChr+raKAA--.34450S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Jr43Ar4kKF1xur1DCr4rXwb_yoWxZF1Dpr
	Wjyry2yrW7Ar4kur4jva4kXr4UKr4xWFWUtFy2kas5u345Z3yfZFWFkFy7Ar1fCFyktr1a
	vF4FgrWkur4DtF7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jJxhJUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGsn9bQbqwAAs6

Writing "scan=off" or "scan=<secs>" to /sys/kernel/debug/kmemleak
acquires scan_mutex in kmemleak_write() and then calls
stop_scan_thread() -> kthread_stop(scan_thread).  Meanwhile,
kmemleak_scan_thread() acquires scan_mutex inside its loop before
re-checking kthread_should_stop().  If kmemleak_scan_thread() enters
mutex_lock(&scan_mutex) while kmemleak_write() holds scan_mutex and
waits in kthread_stop(), both tasks deadlock permanently (reproduced in
QEMU with CONFIG_DETECT_HUNG_TASK).

Introduce a dedicated scan_thread_mutex to serialize start_scan_thread()
and stop_scan_thread() across kmemleak_write(), kmemleak_do_cleanup(),
and kmemleak_late_init() without holding scan_mutex during
kthread_stop().  Check READ_ONCE(kmemleak_enabled) under
scan_thread_mutex in start_scan_thread() so a concurrent
kmemleak_disable() cannot race to leave an orphaned scan thread running.

Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 mm/kmemleak.c | 92 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 60 insertions(+), 32 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..caef37b48d9c 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -37,9 +37,10 @@
  *   scan_mutex is held. At the end of a scan, the gray_list is always empty.
  *   Note that the kmemleak_object.use_count is incremented when an object is
  *   added to the gray_list and therefore cannot be freed. This mutex also
- *   prevents multiple users of the "kmemleak" debugfs file together with
- *   modifications to the memory scanning parameters including the scan_thread
- *   pointer
+ *   prevents multiple users of the "kmemleak" debugfs file from running
+ *   concurrent scans or cleanups.
+ * - scan_thread_mutex (mutex): serializes starting and stopping scan_thread
+ *   without holding scan_mutex across kthread_stop().
  *
  * Locks and mutexes are acquired/nested in the following order:
  *
@@ -247,8 +248,10 @@ static unsigned long jiffies_scan_wait;
 static int nr_suspects;
 /* enables or disables the task stacks scanning */
 static int kmemleak_stack_scan = 1;
-/* protects the memory scanning, parameters and debug/kmemleak file access */
+/* protects the memory scanning and debug/kmemleak scan/clear operations */
 static DEFINE_MUTEX(scan_mutex);
+/* serializes start_scan_thread() and stop_scan_thread() */
+static DEFINE_MUTEX(scan_thread_mutex);
 /* setting kmemleak=on, will set this var, skipping the disable */
 static int kmemleak_skip_disable;
 /* If there are leaks that can be reported */
@@ -2192,11 +2195,13 @@ static int kmemleak_scan_thread(void *arg)
 
 /*
  * Start the automatic memory scanning thread. This function must be called
- * with the scan_mutex held.
+ * with scan_thread_mutex held.
  */
 static void start_scan_thread(void)
 {
-	if (scan_thread)
+	lockdep_assert_held(&scan_thread_mutex);
+
+	if (!READ_ONCE(kmemleak_enabled) || scan_thread)
 		return;
 	scan_thread = kthread_run(kmemleak_scan_thread, NULL, "kmemleak");
 	if (IS_ERR(scan_thread)) {
@@ -2206,10 +2211,13 @@ static void start_scan_thread(void)
 }
 
 /*
- * Stop the automatic memory scanning thread.
+ * Stop the automatic memory scanning thread. This function must be called
+ * with scan_thread_mutex held.
  */
 static void stop_scan_thread(void)
 {
+	lockdep_assert_held(&scan_thread_mutex);
+
 	if (scan_thread) {
 		kthread_stop(scan_thread);
 		scan_thread = NULL;
@@ -2401,6 +2409,45 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		return -EFAULT;
 	buf[buf_size] = 0;
 
+	if (strncmp(buf, "scan=", 5) == 0) {
+		ret = mutex_lock_interruptible(&scan_thread_mutex);
+		if (ret < 0)
+			return ret;
+
+		if (!READ_ONCE(kmemleak_enabled)) {
+			ret = -EPERM;
+		} else if (strncmp(buf, "scan=on", 7) == 0) {
+			start_scan_thread();
+		} else if (strncmp(buf, "scan=off", 8) == 0) {
+			stop_scan_thread();
+		} else {
+			unsigned int secs;
+			unsigned long msecs;
+
+			ret = kstrtouint(buf + 5, 0, &secs);
+			if (!ret) {
+				msecs = secs * MSEC_PER_SEC;
+				if (msecs > UINT_MAX)
+					msecs = UINT_MAX;
+
+				stop_scan_thread();
+				if (msecs) {
+					WRITE_ONCE(jiffies_scan_wait,
+						   msecs_to_jiffies(msecs));
+					start_scan_thread();
+				}
+			}
+		}
+
+		mutex_unlock(&scan_thread_mutex);
+		if (ret < 0)
+			return ret;
+
+		/* ignore the rest of the buffer, only one command at a time */
+		*ppos += size;
+		return size;
+	}
+
 	ret = mutex_lock_interruptible(&scan_mutex);
 	if (ret < 0)
 		return ret;
@@ -2424,28 +2471,7 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		kmemleak_stack_scan = 1;
 	else if (strncmp(buf, "stack=off", 9) == 0)
 		kmemleak_stack_scan = 0;
-	else if (strncmp(buf, "scan=on", 7) == 0)
-		start_scan_thread();
-	else if (strncmp(buf, "scan=off", 8) == 0)
-		stop_scan_thread();
-	else if (strncmp(buf, "scan=", 5) == 0) {
-		unsigned secs;
-		unsigned long msecs;
-
-		ret = kstrtouint(buf + 5, 0, &secs);
-		if (ret < 0)
-			goto out;
-
-		msecs = secs * MSEC_PER_SEC;
-		if (msecs > UINT_MAX)
-			msecs = UINT_MAX;
-
-		stop_scan_thread();
-		if (msecs) {
-			WRITE_ONCE(jiffies_scan_wait, msecs_to_jiffies(msecs));
-			start_scan_thread();
-		}
-	} else if (strncmp(buf, "scan", 4) == 0)
+	else if (strncmp(buf, "scan", 4) == 0)
 		kmemleak_scan();
 	else if (strncmp(buf, "dump=", 5) == 0)
 		ret = dump_str_object_info(buf + 5);
@@ -2497,7 +2523,9 @@ static void __kmemleak_do_cleanup(void)
  */
 static void kmemleak_do_cleanup(struct work_struct *work)
 {
+	mutex_lock(&scan_thread_mutex);
 	stop_scan_thread();
+	mutex_unlock(&scan_thread_mutex);
 
 	mutex_lock(&scan_mutex);
 	/*
@@ -2528,7 +2556,7 @@ static void kmemleak_disable(void)
 		return;
 
 	/* stop any memory operation tracing */
-	kmemleak_enabled = 0;
+	WRITE_ONCE(kmemleak_enabled, 0);
 
 	/* check whether it is too early for a kernel thread */
 	if (kmemleak_late_initialized)
@@ -2612,9 +2640,9 @@ static int __init kmemleak_late_init(void)
 	}
 
 	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK_AUTO_SCAN)) {
-		mutex_lock(&scan_mutex);
+		mutex_lock(&scan_thread_mutex);
 		start_scan_thread();
-		mutex_unlock(&scan_mutex);
+		mutex_unlock(&scan_thread_mutex);
 	}
 
 	pr_info("Kernel memory leak detector initialized (mem pool available: %d)\n",

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

