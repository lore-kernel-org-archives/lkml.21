Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695337;
	b=GsOPHP65T1yLsMgVPXhanHhYCpWvSqBd7YdDH3I2jkHmIxoXjLIJ6tbhVykGnKA4P+Nv
	 JcYlSGONN0hM+OT3jLQdD5m6cT8/XcF17z7Tf+dUbYzaXGTFwm1vGfi2ti8CpO+b1HlJX
	 ijPz6Y9vUFEmDJTS9GOMjOUExdozzk3rt9ZTTF3gcoRH4k1IOC0X4xbGWnYa23ypEZ7nD
	 wbTdRBsBZB18Pc9TrgQtkiqI8TqpfyciVEwob4Y84BCf1nKG6wpiLZQOmK51Z+KfUjGlp
	 MxrJbCTKt49V9Lt+ZGB169oswewoeCoBrRH9rkU9o8zoiuW+WlKExUbvHPyHGiydDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
	b=rgI+H1xrqQbvU8ulQGivDzVX1/vwhYiOiGN+WjseDYfvtOmQ/29lTbD0ZcLCibzvojTe
	 RC59f2WdtinNcBz0JxsEhKdRdsFZUZgS/s6ahzkYwvNoUYw6AxGd+KFqRqpVAYud4wFbd
	 B05bg996ibCFcOEKaAdozReeq1jlaObMkf48EzhZJWRnhR5ndbiixoTSYQyeVnaEE086E
	 ggWiJctKx+/235FBwaS9gSS9FGEbbf1h9FMn4xaRUokbyx1FIRLlxfMquxeF63UtsxuVM
	 RJmZ6o9kfpBHwYU53TTY/A6KFnHX8UHrTbHro8E2yOWUOIOAOAHVGScGNGiKvoJFzvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjbRhwQQ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA56B606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA56B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjbRhwQQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21974995e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695334; x=1798300134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
        b=sjbRhwQQufi8doBBXPgyrk4yMC3Y95VpDkFS6VWNBs91la+ChmI3aEk6DdWWrF+0p/
         LaBBUhEPSVwfkAiGnR+cgj177jbbzUf5uH1/mKCBppQTMRC+u5mKbUwc9GfNs0o0y1o7
         mhikYxSNnpQ1IWMg2S+L3g81A5CjBiP8ezvD6lxjKiksf8eK2s13SfJHMf7bLfc8Qx+w
         dOJ+d48TsMt8lOIXt/xAkI+6+h7bxVpyvI2m7WlejWmrokQ86cVho9RAbQWRXCi6HWim
         G3WFO6KoLfIzBf3h5DQnRIpngKbKNerNnHqApl2ws596kn2ZCLuK9oEaFB1NSTP1Uz+Z
         h+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695334; x=1798300134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
        b=ZE0OrOR8Aoyx0rCcw6TKTeIl+T5eaHRuteHPjJmTUXMPz8/kFF88ZcorZPUqluJZr8
         xO8ZKrRMWgEX3Zx0+J0PViqMiz+TnVuCdSckj7SfUP2Z7VFe34+IkaTKYektU602QcWW
         +wrEXDUn6IJUJaqRGa4PVe6jvpAfPOG9agTakp5D0NIMEjHJDq+bNA5SevmPMa+otbjX
         umuwzrCR+fIaHLbzzRYp1CB6Fjkd60jJdEV3tyh2qdFdfRBQQJFXCFtNswLJVlpK/MuL
         za6YBEEpJnVBbDpGqEy7v7DpZThYZ3tLct70bmDjYSygJh3BEBOGnX0d5i/0p+llF5vJ
         MSEQ==
X-Gm-Message-State: AB4q+uFanbz4f9FOJi7gz4h6Iwc383lRa0Z9kSl4pUDMp9DI8gy2DkNW
	SJe1ftEU0bf03jkg6RDBY6qhmKsCOVodIhi6He7oy/w82uP3tCoQ8XfD
X-Gm-Gg: AZFdTZc7XbOTTKHl4LUiGxLDq0T/YePwc5ql1Lng04e/IlOd8Mb6EYNP4abc1br3Kgm
	h8cums8ENM8tcNi/SjA8eQB5rUQFj+duXdZlb//xY0IgmmtaJZHOTGMkHfEdASeSQS8ZZemWR8D
	sQlu3k8NedTZWZ2O9ZkCjvnHI/u6ZmXdN05efJKzDj6usWKJJvrgzvQjyYx5AJkamg3GgstqsWP
	/DG1XN1JmIA+hj7wqJHOAzAPUPSnGR0Dn27L4CYVeyE+nvG2iKmcXVTz4dZxmw1bsuFKLjaRa74
	IluSWQuc5YJY1TE96ztpN9t8buN8TEe8e8zQQd6Q9+HS6QXfOYxGs8UFijF+NSegTaxUPWto+mY
	afcfQjHiFI40CjmwyWXy95R9k0p3icR1LQWl7lsSjQnlpMmayGXybtld1DIfjmLSY2j5Ff0/iHF
	mVxamQF3DVvWxSkFxLAJ1MgFYJo+G7p9isxd4WjNfTgGqoxHaSxuhfmhQQhVD78imfQxXgyOQfn
	GkFveZnRFrekkMTKohelYFUm1JEDmK2D+Rt9QgBHJ0NI654ESBA24/gH2iyu2ZC806GDQjJGcu5
	zehN1dahhlMpS7e3OdbJCRzLWNYGwNSyHbUz14SVhUl436pcWJF2RRbbw0w9TYYrEiUP6pwENJ1
	Jj6aUBWsRW80CsmHVkevQcULm7EB+kha8OQxDkP7YZeJAMHkQ4gNLMNI/bh7OpvrJWcjUUbXyk5
	rM+48/CzYtzCpwckbzLkaGUWq6XS89ZAaVmVjY4pdYUR0=
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr33515575e9.11.1797695334039;
        Sat, 19 Dec 2026 07:48:54 -0800 (PST)
Received: from sanxchep-msi ([194.126.177.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm37392315e9.2.2026.12.19.07.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:48:53 -0800 (PST)
From: Sanxchep Sharma <sanxchep@gmail.com>
To: rcu@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>
Subject: [PATCH 0/2] rcu: Survive and report unpaired rcu_read_unlock()
Date: Sat, 19 Dec 2026 16:48:40 +0100
Message-ID: <20261219154842.2154282-1-sanxchep@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On Ubuntu's 7.0.0-48 kernel, RCU observed a nesting depth of -1 in
systemd-logind.  An expedited grace period then stalled for over five
hours, with runc and an overlay unmount waiting in
synchronize_rcu_expedited().  The source of the negative depth is
unknown.  Commit ee40d543e97d ("mm/pagewalk: fix bootstopping regression
from extra pte_unmap()") fixed an earlier unpaired unlock that caused a
similar expedited stall at boot.

When rcu_exp_handler() sees a negative depth, it warns and returns
without reporting a quiescent state or asking for one later.  The IPI
is not resent, so the grace period never ends, and every later
synchronize_rcu_expedited() caller waits until reboot.

Patch 1 keeps the warning and then handles a negative depth like a zero
depth, through the existing reporting path.  For this, the shared
deferred-QS check also has to accept negative values.  Paul McKenney
sketched similar handling in a different context [1].

Once a task's count is wrong, RCU cannot track that task's readers
exactly either way.  Today, a reader that starts at -1 already runs at
depth 0 and is treated as quiescent.  Patch 1 applies the same rule to
negative values, so the risk is the one that already exists at depth
zero, and the permanent hang goes away.  I would appreciate a check of
this reasoning.

Patch 2 is optional, and patch 1 does not depend on it.  It reports the
underflow at the unpaired rcu_read_unlock() itself, with a stack trace,
and resets the count to zero, so that the task's later readers are
tracked correctly again.  This costs one conditional branch in the
unlock fast path.  If you would rather keep the fast path as it is, I
can rework it as a debug option.

In QEMU/KVM tests that inject one unpaired rcu_read_unlock() into
unpatched rcu/dev (0c7ec26b4d8e), the unmount was still blocked 70
seconds after the affected task exited.  With patch 1 alone, and with
both patches, it completed in every tested case: the task in user
mode, in preemptible kernel code, and with preemption disabled.
TREE01, TREE03 and TREE09 each passed a 10-minute rcutorture run with
both patches applied.

I used OpenCode with claude-opus-5-5 to help analyse the incident
logs and kernel source, write the test module and QEMU test harness,
draft the patches and changelogs, and run the tests described above.

[1] https://lore.kernel.org/all/b1b5d560-7c9b-4098-bb0f-469dcea4d8d6@paulmck-laptop/

Sanxchep Sharma (2):
  rcu: Don't stall expedited grace periods on negative nesting depth
  rcu: Report unpaired rcu_read_unlock() at its call site

 kernel/rcu/tree_exp.h    | 20 ++++++++++++++++++--
 kernel/rcu/tree_plugin.h | 34 +++++++++++++++++++++++++++-------
 2 files changed, 45 insertions(+), 9 deletions(-)


base-commit: 0c7ec26b4d8e01466da76f676c414845e3792035
-- 
2.53.0

