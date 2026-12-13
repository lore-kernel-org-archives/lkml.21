Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141221;
	b=vJkX8bacZ+YgdJDQ/E8RXeVpnoNLesCm+k4wkw2WXmE65acTKF1lBZORDOwT2ulpsFCq
	 QU2tv8v1zKmxVyRDlR7TR659JEBnXEpBz4s7AcUZkR/7xRKmNFoTIoWoa4jfI8CgaXcvs
	 mJRTN00Z42svbIe5y6hVeLk1FGK2Oosz3PZ/vLO8PVt1I0X8KwwiPw7MjphxmujDTwU/J
	 ELtpz7wz1g5n9RyRZcAnSIIhNIf8iX9iL6JlsvOkQDTD2jBLzXAavz+CjcNDPj94oX307
	 CHYJXkhYnf9Ll5za9+60YISNh1Xxldj01KakXwfWlfbDdNF4RqGqMIJpd6p9LeumNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SariK05JUnSdwMQFe+exC3nhaQJukgz2FrKaa7Xghrs=;
	b=wK6dr87TDPavannFfBK/kaKxy9JKWa/DDoVsmrF69hfCnYW/8X6qxpEkpcLwMnieEunJ
	 cJW9oDqW5RIhpJ4l2NnZUFJi8gsywMrn/b/kkS7UrpZhCWqoNGkIyzjiFdRpKGzpIAsvf
	 fYDyRgYSgDPkSiAzuK3eXs/E/J6eB7y8fSslK7C541pcJJSbKdi8rrLIaH7nAPtZgJvRq
	 v1AA4zRyd0fTagfO8Ql03cv0eHC6r9RyNCq52LMilbyavnW8LnM7WMnyIus60RET7MtAr
	 2qMZyM6g1GPU9LsC1mHjP7Jb6QRiokDv09aPlLF4Z1wnv9Y0zKoRDo3wvg7FXBZdPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIqO3KY+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1213F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1213F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIqO3KY+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389b2887035so2420212eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141220; x=1797746020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SariK05JUnSdwMQFe+exC3nhaQJukgz2FrKaa7Xghrs=;
        b=TIqO3KY+yL8pUTSZN7rbZWspFcIYOsvwN7XE7RnwNI0wjo4aNc22vCxzEBHsPqGYfb
         Ff2icd09HycBt3Oulil5CHHJVSW961854CrgopxY7bxY+3/oDEFxx67j88ecy4VVZpV4
         SS33gg1b/mR17duP4+xF7LIaVMivtl1lsRex7bqbrLXQ5zaneFa2ih+458d8yoNZluKE
         UOW4w+5F/iMKR9xSQGXEm8XGZE/AdFDAQ4c97YWbJaPJLLcZ5gCMr4O3J8Yru4azSThc
         gGCfvpk8ma/AP7cBNaWycVZqAsfp5BzX0j/qRt1QAp7nMW7HnVl+IhGUqR931V52yxi6
         Uk7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141220; x=1797746020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SariK05JUnSdwMQFe+exC3nhaQJukgz2FrKaa7Xghrs=;
        b=oJU6HV4XjMV6ReEgdNdNZBF6jpY3UFOm0wtkir9+dtmhpU/0xC0lhUpNwNLuX+DyQ+
         iftshtsemKVIhPL0WyVCjZPSlstSSBXUW7kvQxkApY+xjfRaFGGvOFXnVCVgy15b6n8W
         CFlsx57JEgE1AC/KOIBDHYYLKU8yhNPJCK21c3eJLUcLY+r6/X2p2NRmL0HMkxIwEL2k
         kZ6SjWZkA9rXgVBAggiwQgWG8Z1AIIP34t6Jh37q8FOOB5OYcvP6rngcAQQ6Qq++5DuP
         MQzqkdETFAQoILYOgZ3KJ7/981x8P02z2carTOC6O5ZPaInpn+8noYp4xMqpGmqfZfhe
         WpMQ==
X-Forwarded-Encrypted: i=1; AL+hErEM8cqDu8aQa7Vz1yf5i+oOxRj2uesDI6bjOL19RxlxBMlXXXUQG+URADTt5si1yC2XIoS28x7ViJNAUBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4l0J9pQY+grRwqMPchMmuaZU5/mCp7+r2YMyuPqD421HtRn9X
	6gFv8H9JPPpkN5cybADycQ/AHYFVFfa0su9kNwQhkuvuKmhTJ5yzhglJ
X-Gm-Gg: AZFdTZcqJdG+A2jfoujtObX1d63kuCiLPe9y1o1miosQasBJCmITAQtPFc74tZ+iuxU
	svZXm2x9bj62onGl/g1VjvwICg5fSK7PiyGUgOXRdnKPirLdfJC9KjH9l4DOihouyNN3YwdcTWE
	ntTynyGF3zmbVxxyQ/hp0LZnGX6BaC2bpqVF8f0iVgw8vmd8BAEYsRoGHxAuCRX3Blz1a3wsZms
	KDyb4MvAALqdq5td3q9Z52emhizf1TS2vbHW3jETxh6We9fAVJFjmQpvvmL7TSABAJglXKGF0gb
	q21ZBmUJVmdV3tWVmHOoe3xLBXcKFHza3u5tr2cKbfrmAUVkRvzBg7vcWK6pA1y2CVUwaDRUYw6
	nqi0/5MG1EgZ95ucXW52v4uUZhZm989f7ptPmLzVFSbzaDSLKXNo0DJXTLJsdV17MBi+E0Vi0RD
	Ei8Ah+Axjdd9itTNQlQwXrfwXWOXIKkvLy8E8djLv+tx+05bSiAOU40fCOu0c5IzvrOEatrZjhS
	CGGBI1R2MVY6iSRJ98ltYEVdAri2sCZY1/OvrI/a8ejPGjTNuAz1aHu3epRn6VLgphsWI4eTDsv
	lokrsBievzrmm1C+IyF9VIEu/WSGD/mnVWAW9VGsVZDAOsWGyBS5/hDMDb6z
X-Received: by 2002:a05:7300:e402:b0:389:aaa4:e87d with SMTP id 5a478bee46e88-389fc99ae51mr2961449eec.37.1797141220143;
        Sat, 12 Dec 2026 21:53:40 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm13906404eec.11.2026.12.12.21.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:53:39 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Anna-Maria Behnsen <anna-maria@linutronix.de>
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Cyrill Gorcunov <gorcunov@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] posix-timers: avoid hashing signal_struct addresses
Date: Sat, 12 Dec 2026 21:53:23 -0800
Message-Id: <20261213055323.1118952-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

The POSIX timer table uses a signal_struct address and timer ID to choose
a hash bucket. PR_TIMER_CREATE_RESTORE_IDS allows an unprivileged process
to choose exact timer IDs. By creating timers and timing lookups, a process
can determine which IDs use the same bucket. Because the hash function is
known, this leaks the signal_struct address and exposes part of the kernel
heap layout. That information can remain useful after the process exits if
the same memory is reused for other kernel objects.

Lukas Maar, Jonas Juffinger, Thomas Steinbauer, Daniel Gruss, and Stefan
Mangard described the POSIX timer hash timing behavior in KernelSnitch at
NDSS 2025. Exact-ID support added later makes address recovery practical.

Use the thread group's pidfs inode identity in place of the address. It is
public, stable, and globally unique while the struct pid is live. Reduce it
to a 32-bit seed with hash_64(), then use that seed to hash the timer ID.
This retains different bucket layouts between processes without putting a
kernel address in the hash or adding state to signal_struct.

Link: https://www.ndss-symposium.org/ndss-paper/kernelsnitch-side-channel-attacks-on-kernel-data-structures/
Fixes: ec2d0c04624b ("posix-timers: Provide a mechanism to allocate a given timer ID")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 kernel/time/posix-timers.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/time/posix-timers.c b/kernel/time/posix-timers.c
index 5eabec168c66..2d01d6c0e8dd 100644
--- a/kernel/time/posix-timers.c
+++ b/kernel/time/posix-timers.c
@@ -11,6 +11,7 @@
  */
 #include <linux/compat.h>
 #include <linux/compiler.h>
+#include <linux/hash.h>
 #include <linux/init.h>
 #include <linux/jhash.h>
 #include <linux/interrupt.h>
@@ -32,9 +33,9 @@
 
 /*
  * Timers are managed in a hash table for lockless lookup. The hash key is
- * constructed from current::signal and the timer ID and the timer is
- * matched against current::signal and the timer ID when walking the hash
- * bucket list.
+ * constructed from the thread group's pidfs inode number and the timer ID,
+ * and the timer is matched against current::signal and the timer ID when
+ * walking the hash bucket list.
  *
  * This allows checkpoint/restore to reconstruct the exact timer IDs for
  * a process.
@@ -83,7 +84,9 @@ DEFINE_CLASS_IS_COND_GUARD(lock_timer);
 
 static struct timer_hash_bucket *hash_bucket(struct signal_struct *sig, unsigned int nr)
 {
-	return &timer_buckets[jhash2((u32 *)&sig, sizeof(sig) / sizeof(u32), nr) & timer_hashmask];
+	const u32 seed = hash_64(sig->pids[PIDTYPE_TGID]->ino, 32);
+
+	return &timer_buckets[jhash_1word(nr, seed) & timer_hashmask];
 }
 
 static struct k_itimer *posix_timer_by_id(timer_t id)

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.34.1

