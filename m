Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434808;
	b=YtlqrTBZMb0QdcmYNlfy1Pd8BFhEJWUEUHtIgxY2GiYCsx9xKhk/Lp8fxOV4mp3ViWlE
	 fvr/7KmNa8/N/AGtaRGdlPCAb724yOck8jvx9yJLiANX9WLQs0HeRAGzFADZRhzSkeD9S
	 dlzYi8JSLcNx9FF38aE2TWIPMgt1ABkQyXI7Jz2IItWMjjaJkFqeje+ijT5BIzd06G7gu
	 SGVo4hADO7a5rEFyKa+ij0kmDKk5iV1g7ZbgGldnWQkpWkigSKCLYER1dDvOiLKarPWE8
	 7nsbYh87DFE9I1a0NfRrrRJXs+oLlXzWazHgZsDiVYEtlH7tADrYCu77B5SruPNBBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
	b=1c4rHucaVAkOHBIlwWWVstP5pme4lEeJeboPVYkzGRIYKQdKJtMfw1WALyPutf9KshBl
	 pV/7MmjypwhvoUg04G5I9yoLcBzo/ncHwyhvLsKfv92xMWhH8FK8FDtTmGqo7MSF0g9zU
	 NYXraaawq00OAw5JEHgAIs506VNKTcAUBB+/RLGDLRPt43Zl72vh8/BX2gdnA2ZpEVRPU
	 EXxqCslU+SXVrqZEFcX39tduUpLOqR43eercwtFBgCHFCVRxakomYPmjXiRk6idP4mrBd
	 NXVgN2q7vHPPfh0mta0mtGMkfquIAfwXQ3GQnipU4DlOlfd1mwxubG/a3QbO09X2QyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAD6606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso160993eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434807; x=1798039607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=BNP6VlWek870oBy5tExpgonjAiITS2VzTL65P3Lg61g14n7y3H/OBOnmloCJKgT7ZJ
         5pa87REN1gYeIu7SATZMuEvMqEPihhzCK2UwZB5wmmTLq2ryzrxBCIDsMYgZhT/IzZ6m
         6mzh1SEGQsPE8mZciV9g4cFdhLRYwouKWdjgQZT9YhrM6No3a4BZQaEUv3By/Wmh8n9Y
         sBXVje56b2WwP4Hv7crfyKHZzcfTsXMTDn/BfnNnm/iRk5Mb3X3QDPBMzXOZS7I3MOBV
         mAGAm2UWerh8K4Kb2obhv7SW4m83Dv16UNHYjeDV0dTg4EZV/o+yilx0FKvttEn7C+K6
         EPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434807; x=1798039607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=PpJpUIvmDPLAc71PyUhTIGsYyKTLRbVthAmUgA5hDoSQVlkJJrWb0MIjaeYHhlihln
         reyb+xB85k2qWREOfnVpqX+8GDNOyyKEIya4Cnl+yUCpaaByhE3O7MxHpF0MW83Lquei
         8Rfc0MV1kF+sZYXgpKDcJBd53phc1nFNJ0YBdfExZ8RZllMun0+/PL18Y/mRG0K3skHL
         HPR9jloAy7Zta1JE2jvBfqnlAUCEMPiDJZ3NLJrcy5GBsEE20h52T8wd7cwJqxnzhc0J
         GXaMCi37W18J9yQA7LXjT46XacoCOBxXO4WAMnBvHkO4V+LQq95pbhXl+1njhx19YzFz
         UZUw==
X-Forwarded-Encrypted: i=1; AL+hErFR4uqAmvwA2fG3vEIITEcTFPkn0/8Xl7pJJrGPV5AyLKGEePqUY1NZcIrQSZ9yFEZqF7rWsKMTh9Vv6Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvOMO0evw07QHZF8GjbpRjPu2v91J3JTK0WPLXDRbv1OqQgvNw
	lwf4GCqNDicUtgTtYNSoRw9knxa5xwj8v+yZoJL1HXzUOtNRSHyUimkOp7/s6hBI
X-Gm-Gg: AZFdTZc0TOkClxbh34l1cIsrnVj4Of2q5egpvlRTbvelJbhefwEU4Cukq7/wePs1VD8
	expk2xLqpEforwj4+fFTdRmYpRbo6eJc56TKGlZalFwW30Mn+N3YtcQDBsKgF34E0xiqdI98bfC
	031+9VXeggjazDuHYqcIJPe8hwa7fx2qv7xRsxmHQ2AOhqLJ3Xbxv34SdfCIEj91xjsBYTV4UKJ
	vP7x7n3PJvlMhjiOk+WLMGVhUHY++Jr7aUKxxtwvY1gr+ScsEMaYcnHBNQ1arbaDjji9Ip6HXNJ
	1NMiempd6+aMoHOmruyAS1Phn6bKx+FPsALJ+0Y6C3c1pIe2n3uP75zxQ2z3dkmpfCpZ0b4AOHp
	tbTN40K7TsMjRM+SEyct5YEjcZAt0RR6oz75krTlbz9msky2mMcRCTC8mIN4ffHY57zLd+3Ki3E
	vuN7M0UwpFQDuqsovwSSCmxT9L3aS81NlLBjQpXi2T0VXFGyaArvZkLe6lCuz7jMnVUEheuNm4p
	UC4NtHecNLW12ij9b+Pq/0cAusRKY9ZNVp740Ia9C6a9UHj4BdfgLuNYJxiIdU9ABW+owPtzWHj
	QRZZ377Hoy8PHWA/eAVeLlxg+oq5FyiWo/GtGOp9b8dufT5aZl4D0OTCm4W2PMmbiVn3
X-Received: by 2002:a05:7300:ec11:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a6583457emr420225eec.9.1797434807116;
        Wed, 16 Dec 2026 07:26:47 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm13711255eec.10.2026.12.16.07.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:26:46 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC
Date: Wed, 16 Dec 2026 11:26:28 -0400
Message-ID: <20261216152628.3413013-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With /sys/power/pm_trace enabled, device_suspend() writes a hash of the
device into the CMOS RTC before each suspend callback and sets
pm_trace_rtc_abused. Until PM_POST_SUSPEND, cmos_read_time() then
returns -EIO.

alarmtimer_suspend() ignores the failed rtc_read_time(), but
rtc_timer_start() reads the time again in rtc_timer_enqueue() and
alarmtimer_suspend() returns that -EIO:

  alarmtimer alarmtimer.0.auto: PM: failed to suspend: error -5

So while an alarm is pending, which is always the case on Android, no
suspend can complete with pm_trace enabled, and a resume hang cannot be
traced on such a system.

When the RTC read fails with -EIO and pm_trace_rtc_valid() is false,
suspend without the RTC wakeup alarm and say so once. Other RTC errors
still abort the suspend. Nothing changes with pm_trace disabled or
without CONFIG_PM_TRACE.

Seen on a MacBookAir7,2 and a MacBookPro11,1, where every suspend
failed while pm_trace was enabled. Tested with S3 on QEMU q35 with
rtc-cmos and on the MacBookPro11,1.

Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/326
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 kernel/time/alarmtimer.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index aa80f10b1..e7e8801be 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -21,6 +21,7 @@
 #include <linux/alarmtimer.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm-trace.h>
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
@@ -299,7 +300,17 @@ static int alarmtimer_suspend(struct device *dev)
 
 	/* Setup an rtc timer to fire that far in the future */
 	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
-	rtc_read_time(rtc, &tm);
+	ret = rtc_read_time(rtc, &tm);
+	/*
+	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
+	 * the time and rtc-cmos refuses to read it. No alarm can be set
+	 * against it, so suspend without the wakeup alarm rather than
+	 * failing every suspend.
+	 */
+	if (ret == -EIO && !pm_trace_rtc_valid()) {
+		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wake the system\n");
+		return 0;
+	}
 	now = rtc_tm_to_ktime(tm);
 
 	/*
-- 
2.56.1

