Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105609;
	b=cDBwmQSZelI/kMYEpE6nt7H8GyNYnPH//ct/P8cBH56hffzB+qEiuCjXgdFGQK4ZKRpB
	 tUxNBhp/AxFe7A57V2sKIGHRPmYk7g4E3o2+wO4+8QuFTgzg+RBXomw8UZRiXJ9Lbz0Gs
	 NPneYsCDOXAlmcNsHLYi/R19ueheFbTsUPyMVpi+RiZ/NJB34YAYcpNrwACGfk41LPWN9
	 gux2eXt3bUK8ETOVhpSZ2JzsoV1pFWRBPn90F9HiqcLL4MQpprTFtJ/b3eLyv5ze661ZX
	 jwaHoMBSCNDgRnIaxyCrRJhcVbxLGVdV8cw8Gal0npstzQbOj3EGUvHnsIV/3k6hR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
	b=bS4aiQ0HU0R0pDm50opu68klG9IcCgG4UmpLxoJYzg+0Z3UCmzxT5v/lypzpBiuVLAdi
	 RkjS1LCu4/wKe27YszttGFF8tZqFyWNENOz/YSuYmuL3CXQNUwmVctRATA6WZ05keq488
	 LR50ffywnBkMzQnSKefC6KBRGStjjK1IdlQ9PKOj1j1XoYniSjqMU6dlj56kQGxcmicbE
	 jTUSb/OAHXOnG31HKnAlxWpF3etiIZl6o3od66UlupOm1cJsXV6vLIQVg5CffGCXaBges
	 xlWG02Yl/8ytO7jOwunNAdAicsc7xYGKvbwy/njAXG/zgg2wNvfelDAa/pFaaqIbn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6Z05klb;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14472606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14472606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6Z05klb
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so2868060eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105608; x=1796710408; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
        b=N6Z05klb06Q+wKrjOQeUIk3XvzrCqQPgLdnVnM0YMilZIbwyY7gt4OaY6cDl6g/IIs
         dvIj73vwwnhOvVd9MShlfeRgXVN6T5JeiGz/z/DgxeEVKdcoE4V8Wfer4PHg+5mPeTyP
         jSrFdAa5wsDfV5RuWtGrpmWspgKlRfe62z759S06ujEb2fvzs4RpbXTJcTwwEmKwAOn0
         g/LrOhDOQje/YVdaLdHrt4SCEBTUfSm1JXaGRp957I8pDmWgg7tr07ZFwszFkx/rboF9
         UXPTB2qm1SIHLojRuqwseW1wzwKZJ/m6/DhDXYaBZJL/1lwpb1AysnPOot5aVj3aSMsv
         XYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105608; x=1796710408;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
        b=K8qNRS0HvqxhvPemAeH6oHiUCDMh8CzcOPb6dwU2Da8bGox6Y5Db2kAxLErSWMN4mq
         tF2a5Q8IVs/WU9eRXv4jQnVXnrz5KdEU72aIIURHFDeUPqU5zUcjaOgjp4OZ5warGx2c
         xHLAlEVjktwMfusqkKeQy6wZpyEMxlB0bbk9DGetk9RIO3CJLKNKo1S8spgCQDhrTeIf
         9DTujaOQ/XVxOQBQ3EQ1BDYhf3/oykxMzMiS32kBGP96nQhw2Hy8ZdxeweoV6jWrCAIc
         /phNn2uMRKyGKQTcgevHP+SWJEA2l4kCj/x4Z5u8l27CuTvQKrL25dqF/oGOW6ZvwNbK
         X4/Q==
X-Forwarded-Encrypted: i=1; AL+hErGc5F7/4mBhsgtXpBsHg7FUEpcR4YP/EZxtq2K2bzB++Ny35lSyQLc8cgc/R3dY4bRHTv5LrIIQJcqcDI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vr2taqQpDNNcucxSXAE+iCStmyjWPZ1rqJjC8l4eAsTXo1Jws
	FyaGvqdLXcmjb/VkQxYgJ5Dv0b5Q1etH8E05hRAUVk6Fn6081Xe+B1IzHiLClCiTqxV6w1u/hXJ
	YRizKZqtsvCwKWQ==
X-Received: from dyhd8.prod.google.com ([2002:a05:7300:8288:b0:386:d33:70e9])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr37250826eec.6.1796105607684;
 Mon, 30 Nov 2026 22:13:27 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:08 -0800
In-Reply-To: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201061304.2825419-10-wusamuel@google.com>
Subject: [PATCH 4/4] alarmtimer: Hold wakeup source on resume for imminent alarms
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The RTC can wake a device from suspend up to 1s before the alarm is due to
fire, because of the RTC's 1s granularity. This means during the resume
path of suspend, an alarm can be due within the next second.

So to prevent even starting a doomed suspend attempt, check for imminent
alarms and hold a wakeup source to appropriately gate future suspend
attempts. This also saves an unnecessary filesystem sync.

Failed suspend attempts due to alarmtimer are significantly reduced on a
Pixel 9 (v7.3) running Android, and QEMU x86_64 (v7.4) with kernel
autosleep.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index e582c1c3127a..c9712d84f3f5 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -324,8 +324,10 @@ static int alarmtimer_resume(struct device *dev)
 	struct rtc_device *rtc;
 
 	rtc = alarmtimer_get_rtcdev();
-	if (rtc)
+	if (rtc) {
 		rtc_timer_cancel(rtc, &rtctimer);
+		alarmtimer_wakeup_if_soon(dev, alarmtimer_get_next_delta(NULL, NULL));
+	}
 	return 0;
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

