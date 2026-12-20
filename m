Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774068;
	b=I2y8uMJzRsfnD271tiiP6yNk090YzHTWfwa9HwIrcFAHCspv8NFnZjthJg674U3NPedm
	 vcG22W8fkWU9AZctzOio2lWc9pjEemnHPZRCKc0dQN6nLvXsHqwCOltBDupL72iHf4rpx
	 F6zCZ7aGj+KWzpzko8ozk0Z1EQ6v1lFlz6xjlTsbMnZn6FVHS4vDVaaZW9nGFWk9dXGrE
	 apHBi/7CpCFe3Rr+d28AA5xQgfb/Zo4jjD63/MIKqM+Pi7plPiChH1CUz0hDBl4H+0QZb
	 WbFqiy4cScLTy/FK7sxJrLuKVxopToJxP0bCVDmfNzjq3CIUJ2sg9hoF2oRy0fAwkRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
	b=ze3I2cUUbzWaOvT1h470iGhQkEMsfpD/08xjf5pG23pICyzK0rD1cbqWUCQr82icyMlA
	 723VWovytAqCao/eBHxJPXXIpaJZoyISnhn0tv2rKhHuNHxJyGEUIAE6iuP++9J9s8s6s
	 cycQvY5O4nGfvwWn0ZEKJNwZG4Gm3hl4PnZtR4CuBDPt6RauaOo/yQ5bsE7ZjTA6Ix8q8
	 ZFK3k7IouZ1JzTlvzw9tc+rgFYZqn3bH0TsfbqT4M2Hm/wJLcTPIz6nOmD2oWW2SeZROD
	 Yvoh0+GIKJa6cPyZRzG2xasvSE0c6PtPgYZO9KENwHlIgEkVMZ4iCS09SwpKQUc7ZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz5XEXGO;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A60606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz5XEXGO
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1494561b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774067; x=1798378867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
        b=Kz5XEXGO6JKyivQShKqE70Sh5KOw47s2YsoSnDP3pEqvcssGsYQqqKZ/7dMFti9InX
         UCmi6E+hz6AxEQnZje+g7WDhhjnK+ZniEbRL03ymQhBL02vrAo52yzSDHeN3IE8CZ+zf
         cuwHAsaY7gIlrHzTvK5weQ30VF+05vepIHlhXgvbJa0jbaxCBhiloSLGxHkuKl/XjVu1
         YCyOGwAuOcP3U4K/azXaFe53LudgFwgRV4WCaL+tEee+gPE/LoGMn0u7Fc5XTkc5IA0t
         v6ER5GZvH/OtN2XEtObbguokk+w5Dtr0bOd/DYUcqxY9t2mWcTjNdwX4LkTS4Hg3D1z/
         WEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774067; x=1798378867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
        b=NjDPB6uVZh71+PM9mhbeOa8JCX+Wukx5sLgpDVp/D8TMpI5SfRZWmbmm0AHJibVVvq
         LraoPsIIg5uue3mArMqz6dy9g4uqWyo3EfKRBBNPhboCYIEL9FnQpfWqpTExjRN8uzN6
         hCHd4V/6xm7m9fCsbXnvDbOsu8IOogE2AOuP5V1L/sHFG1HMGciYDWXrJcePt7eX1bo+
         pmtA7tTHkLIuFpDfzqqb4GtFyMGnOvvOs3F9QzoGPvYEOc2+eIkMJYmxJi85zl1H2d8F
         2Zh7BLSXNSa9RkwDW48CIOTNdb7cdJ92UQyd7ST9spJDM0zGlkjdipdQM4sShfe53H3q
         0zlw==
X-Forwarded-Encrypted: i=1; AL+hErH65ZsQe/Hbed4Rdy0fc6iOuGZUdWVkIaDDZ5K2mQNuubqVhmg/pp8L6NhYtbcgSv3sTkBy4lpWTnpnrqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjgwFFuDZivFAIdf3E1FjzFD7aDIhq5C4qqw6UUoI13CDEl3e2
	W03UWcnkC7/AC4JSuybO6IVaVDCuwI5Ddg0NtK41nozFBznKfcTW3jBy
X-Gm-Gg: AZFdTZd2KaETBRwtj1UwlZdH1/uqz2XGAB4qQx621W154zy2rmUg2C741j59zjicHZT
	LeVr6mRYLMCzh6Yhs4B2C/didOSJ995+0fls73Th5CvSt7lMRCvW/pOoSKnbBUy875AGe6ZIkjg
	bVK6g7Vgak5plfuUwr1XcoCRO5DFhpDdWxhfKj47xmp5HsGWHounEWmerf7DJKX2HcXF29UQXDB
	BcE50kLr1UPljE8PHBIZ2lrLdeGoRzCw0OPBoqELBwV+Vcb6Uznaizd9YorQ9TuMtGltp1jltzq
	4VcB7l3Ob8r4FqN481XzvEOVVRAhSSl36ZBK0V9rJ1JqdVQ738LRpByS/fAm0LAtpVA7iMV6A55
	Bqge2wLcDbmtr5J+cZUiFE+FEU4pRtQbRz490I8LUZABP6Dy0u3OsmmeFBA6bQgHQFMDMRQIlHQ
	DZRyD5f0cMKJZXeHpZFEDJRmBULXz/p+l/e1juZlez62MWlg9Ld5/GOCy3fAkhsL3sJUSxHYTVt
	MekbkOICXLEjVd+PTN/WhMB8raQ54Zkw3kUkkQnf3SOPx/BepoThJ6xceYltDbdQPLuD9yQ9Fr9
	y203r/vIzLpYGm4E5eSaPLDoK3Z5UMN0tcPJQ/SLQGt+6/qh2AM=
X-Received: by 2002:a17:90b:280e:b0:3b9:59e3:55c4 with SMTP id 98e67ed59e1d1-3b9b3d5dc1bmr3167246a91.54.1797774067270;
        Sun, 20 Dec 2026 05:41:07 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d435:e6::17:33e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm7843528a91.12.2026.12.20.05.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:06 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: syzbot+44c7cef8c6690ed380d8@syzkaller.appspotmail.com
Cc: jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [syzbot] [net?] BUG: workqueue lockup in devlink_release
Date: Sun, 20 Dec 2026 20:41:02 +0700
Message-ID: <20261220134102.20034-1-ngocthang2710.1999@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b246a4a.9b13f5d0.1928f2.0001.GAE@google.com>
References: <6b246a4a.9b13f5d0.1928f2.0001.GAE@google.com>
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

#syz invalid

This is CPU starvation of the per-CPU kworker on CPU 1. It is not a
devlink bug. devlink_release() is simply the work item that happened
to be in flight when the watchdog fired.

The C reproducer is not a plain user of devlink. As root it:
  - disables RT throttling (sched_rt_runtime_us = -1),
  - sets the CPU 1 fair_server runtime to 0,
  - pins a SCHED_FIFO prio 99 busy loop to CPU 1. The loop starts
    when it sees a kworker in devlink_release in state R, and runs
    for 100s.
After that, no CFS task can run on CPU 1, so the kworker cannot finish.
The NMI backtrace in the report shows the same thing: CPU 1 is running
syz-executor118 in user space, and the kworker is preempted
(preempt_schedule_irq) right after the IRQ restore in
lockdep_unregister_key(). The worker is not stuck in devlink or lockdep.

The 12/15 crash without a reproducer looks the same. The programs set
SCHED_FIFO/SCHED_RR on their threads, a bridge loop floods softirq on
CPU 1 (~52000 "received packet ... own address" messages per 5s), and
the pool dump has many other work items stuck for 40-60s
(cfg80211_wiphy_work, cleanup_net, wb_workfn, reg_todo).

I ran the reproducer in QEMU (x86_64, 2 vCPUs, KASAN + lockdep) on
4f069ab1ec24:

  mode                                   lockups  devlink_release max
  as-is, workqueue.watchdog_thresh=140   0        61.3 s (31313 runs)
  as-is, workqueue.watchdog_thresh=30    1 (*)    41 s in flight
  same netdevsim churn on CPU 1,         0        164 ms (83148 runs)
  no RT spinner, no sched knobs

(*) "BUG: workqueue lockup - pool cpus=1 ... stuck for 41s!" with
devlink_release in flight at lockdep_unregister_key+0x187, the same
signature as this report. The repro then panics because it sets
panic_on_stall=1.

Without the RT spinner, devlink_release takes at most ~160ms under
KASAN and lockdep, and no lockup is reported. A cond_resched() or a
change in devlink or lockdep would not help: the worker is already
preempted. It never runs again because of the scheduling policy that
root chose.

Thanks,
Nguyen Ngoc Thang
