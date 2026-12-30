Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597476;
	b=j/dM4Chv0+GKGQ69YihGtG1bzNfOW8k1KNQQJ46amefhPYG6k1s05mMUIJO9yomOe73M
	 /cofVenFo2woA4sKw0yY9Ja4qp+03BddhwS+1SGDg07h79JrUXs4zQJHReXOMQm+6RVhz
	 Orfc2zh9QJTF4khyZGSNqDlSn8brUEs7RMtFAz/ivuhjLKjGPmMqWB5lh6i0SQhDFYcuj
	 vA0JiEqlthGOh5FcQ/H8YD52izgIrWv++Hldz0VWSAEsug33XBtlyme02316NUDnh5kZt
	 /EPH+r0HLVU9vf+EF/rZ2w7u1g2D/srze7xrcdO0+wYniYNy2EefBXHuYl+ztvhYy8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXb/mSDfuXmP/69c/fwn3J5FsBWZskjPlSzWZ3QuXXg=;
	b=atlXu3DjW/q1/pY4BEwQ7MqWMjWos0NDpGXqFN2+quAbWTsw+90wx/WMQVfS/P9uDrRx
	 aacm2gjy52wXNp413AOdqmYpi/70lwLaJ1wDiRqQdRUItqire5Byst3M0u5s9vWtBTDfQ
	 bELfpQV1/k9xrWb5eVKSa81eDgYpmTSUlL5cPYxqLHLnJS9j16wuGET/MxnzXLlY7NJaN
	 JmX5ujev4DAnP6R2a/QjwtzhvbI6u6f7e56CC8AgUId+FiyiPPWaDuZm+6C2miqTOMQT6
	 iOsTB3uA0E8U2CGdmXAlqvSnZh91BMQ91dflf83UJ/xxRcv+VOlPPgV1ZlzuI2OIETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAuDpiKu;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2FA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAuDpiKu
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9264e81898bso77669386d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798597474; x=1799202274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXb/mSDfuXmP/69c/fwn3J5FsBWZskjPlSzWZ3QuXXg=;
        b=WAuDpiKuNV1WM0ACBuVtF0HwlaXFQplY1SZVAC5JbeWBzB61T1JpSdGxt7QY/rlO38
         /u8W4stJjRUITvO4fmon4yamqLUGIp0BjGogNCDT0k+lm4WLztJNzGfB6tNLBhU8PRGf
         +flS7uH2vFHcoodZ9iBzOrF7YhdU46DiB2yI0aQziMZT5y2fWRHcUL3fB/HutMTP2of4
         Z8DVPobSstHpFJyUrQEwTXyCgeCy1dTlFnwVa5mSTt8DQ00/5HS4USiBwSDFLMIt+BvK
         1QuXr2FwFs9o1clQJGMBLERIKvhp8PfjEprAAXdFeQFa5cpTD0vt4hL4UBUT9RgbdERN
         5zSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798597474; x=1799202274;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXb/mSDfuXmP/69c/fwn3J5FsBWZskjPlSzWZ3QuXXg=;
        b=SnEwAKbANZudO1QL0YfghxRck9ZynqSJbDHcV7iIZrbbQBImziVN+5xk/Qgtb4nPiW
         R1K+4Tazcd6x3TLUdHDo+okoCKr5gZFHjlNOZNQUcYeE51Ov9jsBFyjUN9vz7Ug8MXqy
         iLP50V/ymxOuNzCfmCym05sWiSvVvQLOSpQXXW4XiOp1Z0EiDkYSN+bqlKNsH/R+8CN/
         7T25wwWMqMfeiJlTp2JiXqFUS0JIHzJZcclIkWIHooL1xhkvoHecC7ikRgXnvS8VtsPp
         yg+U2iuliXKmHNE8L3bh+H8dgw8kv7kJVKL3OakDdh2b8cyPjBzcgBc1179thC8/5/AP
         OWHA==
X-Forwarded-Encrypted: i=1; AL+hErGvyXtH1RVAPiPhcIAZ4uVQD4sgYjIe5C0T73T9kHhK+MNBn1UBMtlw75UCYBf4oE+Seak1aqYRPP9Gwd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2a8UKsxkTcYjWEZqYrgNmGEz1t9u0kfVjKAcHWKB+4GTkfgZx
	hVx1QPLW0KcSJ7P75M4fFLF2fdQuIMZU7c4lOTccVyANo0QRyGqxQ2nL
X-Gm-Gg: AZFdTZflEXcCigGkCscbit96tay7Wnl0mdPvN/Sk3x+9rSe1ch6fGR51nm/IXRabZ6q
	Lgdbmx48ImOEfBCGi3xdhwU2jQeGA1uA9UC0L1gJPCMZt+YR8/G603bFTPYNZIUeF3C6+lXh5W+
	Z15smGut9k5w9hBMvvrfHunZ6qLORaYHFRUlW2F9uq49SgPbN5va5c3qXz6Eda/Lc42tRHX6pwL
	KTo14AuSj5NoIA10JrVrlnoPhXM49tzjQ9mOVAs44JaamepaQ7o/EMpQVV87Y82ydD0Zduo8TNH
	eLREZNzjDkRz3mY82zeM7suQ7ngvJhtAZdENW35W7NtWVNN7igHYvccqn6vQOuZ1vHTb54rDr4L
	PHeGJbfPmdEJbBKKqoy5hfe/q1EiT3B3RG1chVCVPvLFJBF4B/FMumYt6j2erP3NV/htDYqvOH+
	tGbJGDn5nVYQuKnA33bBSkiZhywhNnB56YQgfY9wi5dnAXPt06mXAyXv2edBMvHM1Of3NQmTvBi
	KF6o1mNO/AOTH0ZYP+ECVmGSIa9uAdYzVUdHhu9DDkR8F2713koY8+akUj6wsjCt+kU+fuIdkbB
	KwEUBRAY1fRdeu88R0Gery9OTEcszyB4rns1khWPd2P7WB7HoPNasDRgU01aXaXDl5hEdMAc7fH
	hYu0TbxHj5ZeIH/hoABkKd0mWZnxE6Cs2nYCBxtbHxFgEC7FSFLFYF8897k5UsBtAKYg+7OH/pt
	WvLNmy9NM=
X-Received: by 2002:a05:620a:4084:b0:955:9626:b3d3 with SMTP id af79cd13be357-9562ba38a24mr4373935285a.31.1798597474362;
        Tue, 29 Dec 2026 18:24:34 -0800 (PST)
Received: from TDC2249933033.e3ze3ego1uxejnquvhlqtxlraf.ux.internal.cloudapp.net ([4.204.69.37])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm2446496085a.1.2026.12.29.18.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:24:33 -0800 (PST)
From: Ashutosh Desai <ashutoshdesai993@gmail.com>
To: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Date: Wed, 30 Dec 2026 02:24:22 +0000
Message-Id: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On 32-bit systems with HZ=300, writing zero to sched_rr_timeslice_ms
to restore the default changes the reported value from 100 ms to
101 ms. The timeslice itself remains at 30 jiffies.

The 32-bit conversion rounds the reciprocal multiplier up and then
rounds the product up to whole milliseconds. At HZ=300, multiplying
30 by the rounded multiplier gives 100 * 2^30 + 20. The second
rounding step turns that small excess into a full millisecond.

Use a multiplier rounded down with 32 fractional bits when the
remainder of the scaled numerator divided by the denominator is
at most one. For a 32-bit input, the resulting error is strictly
less than one unit of the reduced fraction, so rounding up still
gives the correct number of milliseconds. Use DIV_ROUND_UP_ULL()
otherwise.

Add a KUnit test that checks every tick count from zero through one
second against the result of rounding up the exact conversion.

Fixes: abcbcb80cd09 ("time: Make sure jiffies_to_msecs() preserves non-zero time periods")
Signed-off-by: Ashutosh Desai <ashutoshdesai993@gmail.com>
---
Reproduced on ARM32 under QEMU with HZ=300:

    # cat /proc/sys/kernel/sched_rr_timeslice_ms
    100
    # echo 0 > /proc/sys/kernel/sched_rr_timeslice_ms
    # cat /proc/sys/kernel/sched_rr_timeslice_ms
    101

Before the change, the new test fails at 3 jiffies (11 ms instead
of 10 ms). With the change, all three time_test_cases tests pass
and the readback stays at 100 ms after reset on each configuration:

    ARM32: HZ=250, 300
    ARM64: HZ=250, 300, 1000

With GCC 11.4.0 and -Os on ARM32 at HZ=300, the size of
jiffies_to_msecs() decreases from 24 to 22 bytes.

 kernel/time/time.c      | 17 +++++++++++------
 kernel/time/time_test.c | 12 ++++++++++++
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/kernel/time/time.c b/kernel/time/time.c
index 9d179ba93111..7047d575dbaf 100644
--- a/kernel/time/time.c
+++ b/kernel/time/time.c
@@ -394,12 +394,17 @@ unsigned int jiffies_to_msecs(const unsigned long j)
 #if HZ > MSEC_PER_SEC && !(HZ % MSEC_PER_SEC)
 	return (j + (HZ / MSEC_PER_SEC) - 1)/(HZ / MSEC_PER_SEC);
 #else
-# if BITS_PER_LONG == 32
-	return (HZ_TO_MSEC_MUL32 * j + (1ULL << HZ_TO_MSEC_SHR32) - 1) >>
-	       HZ_TO_MSEC_SHR32;
-# else
-	return DIV_ROUND_UP(j * HZ_TO_MSEC_NUM, HZ_TO_MSEC_DEN);
-# endif
+	const u64 scaled = (u64)HZ_TO_MSEC_NUM << 32;
+
+	/*
+	 * With a remainder of at most one, truncating the multiplier
+	 * loses less than 1 / HZ_TO_MSEC_DEN for any 32-bit j. This
+	 * cannot change the result when rounding up to milliseconds.
+	 */
+	if (BITS_PER_LONG == 32 && scaled % HZ_TO_MSEC_DEN <= 1)
+		return (j * (scaled / HZ_TO_MSEC_DEN) + U32_MAX) >> 32;
+
+	return DIV_ROUND_UP_ULL((u64)j * HZ_TO_MSEC_NUM, HZ_TO_MSEC_DEN);
 #endif
 }
 EXPORT_SYMBOL(jiffies_to_msecs);
diff --git a/kernel/time/time_test.c b/kernel/time/time_test.c
index 41e504aa2883..f9a2287c339a 100644
--- a/kernel/time/time_test.c
+++ b/kernel/time/time_test.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: LGPL-2.1+
 
 #include <kunit/test.h>
+#include <linux/jiffies.h>
 #include <linux/time.h>
 
 /*
@@ -102,7 +103,18 @@ static void time64_to_tm_test_wide_day_count(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, result.tm_wday, 6);
 }
 
+static void jiffies_to_msecs_test(struct kunit *test)
+{
+	unsigned int j;
+
+	for (j = 0; j <= HZ; j++)
+		KUNIT_ASSERT_EQ_MSG(test, jiffies_to_msecs(j),
+				    DIV_ROUND_UP(j * MSEC_PER_SEC, HZ),
+				    "jiffies=%u HZ=%d", j, HZ);
+}
+
 static struct kunit_case time_test_cases[] = {
+	KUNIT_CASE(jiffies_to_msecs_test),
 	KUNIT_CASE_SLOW(time64_to_tm_test_date_range),
 	KUNIT_CASE(time64_to_tm_test_wide_day_count),
 	{}

