Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869523;
	b=1A86uDPrrCGb2THELwqhVcwUHg09jRzLY8kFTKoDFnA4wq4eECGdX+CFc900Li1CPmsf
	 BO0+u9PL2QituRGQ7Rtravx1ToD9mKb+yKmKfYFrvRtZqLgS2ARKcM5K309CMpS9cR5Ba
	 RPr3+99exLuUnIPm49APGHHrB0YBM4DeXlfkdK2yiDk57bGVczvf6RmRmoYZg/ZQMBcoh
	 EGAsvpm09c8LFoF5Yr0/pq5TZny/1NeeMfN2zcZeJDUsQP7grjFYJ8Vie0EcRIMZ4C+F6
	 MZq2NKnhQUIIPXx2K/Tv9/6HkqBpoy8SvQ8ySNjgdCUHbVPn+6zMqBCClBNmB9dJKAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
	b=pSoxbaYyrZUGBk9l0wqjDnkQuSGcPa+feLvNsy0lIh+SQGGHjJaDdXJJXo2hm8bzMT0f
	 Gt1x99iDTiWIK1v9c3HH9aZNUKuJlgq0WzGohOJrTOSIH4aiC2xN/vRsNV8pNqDT2MVx2
	 lqS27AEcRSEGF0mFVI1l+b1TZdfi8xcwrynJB6zlT8a5NXN0/KS90EQxxcN8gkru3F+D5
	 99Y1bvo6uSlrfPsk0hn2+hRPjPb7ghr99yxtlGUvs3Rz2q6FlP6JGBPySKk7qlG4ojadn
	 a8HmJn3VjFzGFLa3yTHhOUEIbEiLcB0b7e6XlFfd3Cbda0Q26Jem8GQSePqx3C3Txag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jc1dGMiv;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2620606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2620606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jc1dGMiv
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so2098796b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869522; x=1798474322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
        b=Jc1dGMivWoRhTwvGPH6t+nn7YtLnRePpJ+bclMGSrly9ddL0+9QheyVNqpQSCn3vtI
         bWHKS3dWuuKVDJJLb/8gG9N87aHQfkhPhhbGCiKN+kdRDLADyz4FXhLXN98mwGOlzJxk
         ETkEfqs3f1rZrXffbO1Ws6UxY5GyjjHZK5lh1JF1assOErbCk+bIK/7VSSYXoSkZF6Ru
         V9elS5waH8qx8U6cG8fjBPMs1urtdZVkZUeDWZvCsX75THqWxvAWbOBdHwUfM9lKd1fE
         k7TeN7TtqZ6/VOEPVqs1738KC4J5UrUz7a0X49oxM/7qSYS0YpZphpcpkcAgw6ZXoVO9
         iK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869522; x=1798474322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
        b=rzYtbN73mN4iRWAvAJITVPeIBfIJF3AhX7uPQSmuP3xM7kKj3ltLEBPfMM6lukHh/p
         QoXX6zrwaKxZqw7qF0NVvioTJsvD8XTI4TQi/wvtREhaVNzWMdE5yZ4zluxwHAheMzvA
         id0hceq9Brev479maFWwIwRD6knfA2an2ZTbxN+W4sZ9qz2tJc1HXMeAlV99T5xLxWaE
         tCN99hSw00LfKW76lXpoeJ5VUMoo0ssIPKhjYYc1DDAH2Jd+zsDTXGpHXPJwm+MPEOiq
         8xwfZdJnIJ1+negAgb3QAwtJ2o1cAmtC1trgr2hHlJHDb2C5jE23ljkmFIAYUBH8tgip
         A11A==
X-Forwarded-Encrypted: i=1; AL+hErEM/UdtW2qy6jiLFH0bgpU9KhexijVNZ3G8n7bgmQ9s1TVueGmyvPkTqu0RYRbhbV6t8wvi2xoU6MJHIow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQIGqzdbyq6MkWX1lZTuNGC5o35EaZHZP3mupwr3mORJ9PjYNq
	qiU241t88mALflY4rNrudjoxqukkPi7njU4p4yIH+fzdOCG66y2mH6v7
X-Gm-Gg: AZFdTZfogaakqpAGde+oC49YV+rXvmfv98uX2Zw49q/LWAJKD7cTuNM/AGFQloniPCG
	pBPB9sxDHwlY73wAMmGKjj0oY38ReYnPoAB1QBpZew5jLVfEPaxarc+vVZAm4W8VxKLedpXTCOk
	quqYTHRquAnGbAluj6v1mClOrk2YZqO1fNqmbB9jl2oPn1vk5nwpNPmFvNL+Pqx/8BebMJEfV11
	A84QYsUGopqev8XTLfZ3bSJXZXz4O7TnUdsmDShhtI2EWG8bu+q22xUxCaV57+GzyIPdXQWGQQX
	flqfu6leavHFogU/mN05ogOkAJzSmL4wzSUzTELcbjDJQYVr48ZRv5VNTk8ZUZ5ub5io0Ix8zos
	fkT+B8skz4wJRTe8O9mT5jWIno7yLpU4NFDUJiBRzF681dlSnx/4h0TdpDOdnneLWMoLvRcN2rU
	UosTsevj2KwuMXL/qXBo9KB4c+/Ik7UsSBzFsc2Ak1TyvPbbNIiFXeobwMpXIgBwBm+eIeBQovl
	iUvxnyDQYee+OZmbk7ImXMIxKCCz+/AueMi8Q54mdc9H/KeqPaEclAeiyHL2xb6o+ly5tnftIP2
	TV+mnqmud1NZpoKEvVu6gIJOwanWTstqDux0zjqmOsYMyOmhLTZrPmfa+aYENpJT2R7IPoTm+Mt
	vdWZyL2E5QmrYqoVAxAjCdJFYLCgCkhnYsFVIdFrfEaCuCnzGuoPj++qP6i3vGufJ/J0o0bg0qY
	JjUo7ix8r7Xc0fiEHM2IcaR+ef+0Q52dZk9dt7jBEE
X-Received: by 2002:a05:6a00:893:b0:8f2:283c:92db with SMTP id d2e1a72fcca58-8f2462638a0mr5253825b3a.59.1797869521940;
        Mon, 21 Dec 2026 08:12:01 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:01 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 4/9] hazptrtorture: Stop the statistics thread before the writer
Date: Tue, 22 Dec 2026 00:11:18 +0800
Message-ID: <20261221161123.1111643-5-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

The statistics thread uses writer_task for stall diagnostics
without taking a task reference.  Stopping the writer first can
free its task_struct while the statistics thread is using it.

Stop the statistics thread first.  Skip the periodic sample if
shutdown wakes the thread early, as a short interval can look
like a writer stall.  Keep the final sample in cleanup after the
writer and readers have stopped.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 0e24a6dd2d51..09d2910512f9 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -732,6 +732,9 @@ hazptr_torture_stats(void *arg)
 	VERBOSE_TOROUT_STRING("hazptr_torture_stats task started");
 	do {
 		schedule_timeout_interruptible(stat_interval * HZ);
+		/* A shutdown wake can cut the sampling interval short. */
+		if (torture_must_stop())
+			break;
 		hazptr_torture_stats_print();
 		torture_shutdown_absorb("hazptr_torture_stats");
 	} while (!torture_must_stop());
@@ -804,6 +807,8 @@ hazptr_torture_cleanup(void)
 
 	torture_stop_kthread(hazptr_torture_do_pending, do_pending_task);
 	torture_stop_kthread(hazptr_torture_preempt, preempt_task);
+	/* The stats task uses writer_task for stall diagnostics. */
+	torture_stop_kthread(hazptr_torture_stats, stats_task);
 	torture_stop_kthread(hazptr_torture_writer, writer_task);
 
 	if (reader_tasks) {
@@ -814,8 +819,6 @@ hazptr_torture_cleanup(void)
 		reader_tasks = NULL;
 	}
 
-	torture_stop_kthread(hazptr_torture_stats, stats_task);
-
 	/* Do torture-type-specific cleanup operations.  */
 	if (cur_ops->cleanup != NULL)
 		cur_ops->cleanup();
-- 
2.43.0

