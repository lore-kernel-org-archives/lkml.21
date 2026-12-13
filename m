Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138541;
	b=XWON9Nb93D7azxpLl8ZrM2z24Jt4smy+Ona8fnlJQMmawF8R8EwDpFebxeS55yuNjbuS
	 9dPL1ZQBv88RvvcBPf6PMsRlDGgcYxw7UpSj+p1CHxFyTsW16rIUYQizIUiqcvRxxjAjl
	 x++9/d6dTMMD/TO+jaqMX7h5IjSiXG++wYV5SGc4/mQWqNOs89kb/Y34gVrrH7qlwAo02
	 3FdtNyVlReoFFJVx3A7W006qPdrRLT2uB3DZDgZUtNwTGUFWZVhGZbuPNkKJ+K1jhwMKu
	 SbhJZKlnUAlISF1T+A1g2sNxBrzSssG0830qxpXY9hFJ8hfS0602Jba/9pGHWtUsQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
	b=P5FDjrs6zyDbgT2CM/wV6YY9OGg1HtVdef0Wv5SiNi7KxSjpWr2cVvK3lHUyViDvdefD
	 pFZTn8yyAJnqku7VJV/Tm9GZhrDe5FFga1RrGdrrrK3Gq/7AHn8ouqnLNNlIVoC7mDqK6
	 6XhvsuxjvWDQ++C1uQzoSMRWDbhzMQbti/hx/IWjzzyNQZJ5Lofb9EPR5FFVuRPO5jrh6
	 l33q5w0To0Mx+1ylknpBBzqwmjGVkKbG/TYzShnDdI0JfOrCDAci7CliAIbVkA8YGWarr
	 Dr//6E9omB2Jq3JxMxmX3PpndgmcR5lnUUgDgCuf23WZ1JRGjqn00ans1/TZEKSSjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfJqm54f;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D0F606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfJqm54f
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03920c477so19288385ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138540; x=1797743340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=pfJqm54fAYT6zWPQkL3+pIS4L74ulfbRh7FbZYBKTwSxu/VNSf27VuDylmNevv55/K
         GpzZ4KYrx6z6WorCRu0A6d2BPuAJeb1hInOz7WeKSo8paDtrBRFbQbRzo3TAZakj9LXi
         pKcqtfmP5agnVlgped3IhzAKpJ8aFIitljM/frhNXSAE0tPaC77O1T68yXA5JXHHFKij
         WBnfSzIModhomOkewHTtAstYThu0znVftaJiZSXPXJQ0MohYrM7JeuUmQ51CUXSBSRQd
         bkpwsL3DyXcXZkkGwdNU0CvGJTZI+U18G0iTPrgDpjZkBMtxguHAMHKASq5F/P5WPL//
         5irQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138540; x=1797743340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=y/on68vcocJGwjkElewMlP5BlbCZHIWCe3WoWIUryCR/XvjEYtIDhTmHx9g5VyGGMP
         UbKxSCcj7Wirr5lnuHQj+8Tx0ldkKrSOP4uPAsrM495IVgv8WWOEQzWCm2ttUOkeabsy
         WktJnhiY11SxKL8SiOXdQz8ducUzi+cmuY5nTTA1ylNKu1uGZK0fKa+yOxLeKBKWv19i
         AV0Py5R0KdoMBQWZj8bFcKiNyxlx1uto52HSiivAXbyPCbHYRIQd+VFp4KPvSvU/gwt8
         lczZkVZs0e59qRfeWQGYKVTxz9DrLLo1RJ7L4AkYp1UVnDXnGiwuzBsVcyaB5HDqvnib
         hMNg==
X-Forwarded-Encrypted: i=1; AL+hErGVtJMrI1vZWS2IvEHfSRNo68CdJnCaW7kluzlmbZhAy2mbPW1+TbMRrMniwP2b6j33giGD095/I3sHJjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW+ALn7hJUs/ymHo7iYqiUUNEjBAUP8KrtbwaQKz6RS0Wi0RLK
	1acF304JM9z5VJiUmSHcR7BRHJav77VwDYJiWeioYXh0+1mSnHtZ9X17
X-Gm-Gg: AZFdTZePnM4aYPpshE0uiFcyCIIHQabox3wq2e/WKUFCsZ7p/ZG0n/4XL9RMjbjZGwG
	orlMqvmWEK6z7ZRYC9bze/V2UBA1YE6iIlHOzxmk3Ho0uLb5FcSb0JGTov2LlFO+RDB6fuKlp3o
	e9/UAuPLHyByiJ1EIOPn01vy1JblTZLkG2gY2k8mGqbdwlZ8UE6IGPEF68GbeVcjlboFQf9LXsx
	3IV4YBV3L5thbeTUieaCChhYXOb3rpcZ/rY9vgCOVP5YlobVT6ee61hTgNLycUjvcroOzdeFswb
	PgI8f/xo5okZDffkTfDbHnxup6gjyCiIHO37k8tnZdHPVM3qQ9IxGfM8fxd7pZxDixt0MCHsek8
	e0+UuV7K8f8qfZfYOP8FcFxP9wtw/rvRXFqPFNMOS919BxsE7idRZna92yc6ZFAqZItv62cMCbp
	wl3OMnTA2QXtmeshOF3/TKg6RbFhRw6dboHsKWmfLy0IUdP0ecK7X6Tn9GrTWlFpKTuUqwIZD1P
	396dXbZW++fmouitztnjJm4f/khrzeXL6wX6vD+WljpAttmHGQGS5d0OKBSiA4I8v72mVHfOEJy
	BiU3hAqHwJQdB51bq3aoXidPkavVgSlAx/4ckjs=
X-Received: by 2002:a17:902:e88a:b0:2f0:7ba2:e9ed with SMTP id d9443c01a7336-2f4a92d843bmr22698745ad.44.1797138539749;
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
Received: from localhost ([143.92.127.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm12383715ad.51.2026.12.12.21.08.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
From: "YuKun.Song" <rkun422@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Paul Durrant <paul@xen.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	kvm@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com,
	"YuKun.Song" <rkun422@gmail.com>
Subject: [PATCH] KVM: x86/xen: Don't use the fast path for timer delivery on PREEMPT_RT
Date: Sun, 13 Dec 2026 13:08:34 +0800
Message-ID: <20261213050834.89030-1-rkun422@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The Xen timer is a hard hrtimer (HRTIMER_MODE_ABS_HARD), so
xen_timer_callback() runs in hardirq context even on PREEMPT_RT. Since
commit 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer
delivery") the callback calls kvm_xen_set_evtchn_fast(), which takes
gpc->lock with read_lock_irqsave(). gpc->lock is an rwlock_t, which is a
sleeping lock on PREEMPT_RT, so arming a Xen vCPU timer is enough to
trigger:

  BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
  ...
  [ BUG: Invalid wait context ]
  swapper/0/0 is trying to lock:
   (&gpc->lock){....}-{3:3}, at: kvm_xen_set_evtchn_fast
  context-{2:2}
  Call Trace:
   <IRQ>
   rt_read_lock
   kvm_xen_set_evtchn_fast
   xen_timer_callback
   __hrtimer_run_queues
   hrtimer_interrupt

On PREEMPT_RT, treat the fast path as having returned -EWOULDBLOCK, so
the callback takes the existing deferred path: it bumps timer_pending
and kicks the vCPU, which delivers the event from
kvm_xen_inject_timer_irqs() in process context. This is what the
callback did before the commit above. The timer still expires at the
same time; only the delivery moves to the vCPU. Non-RT kernels are not
affected.

Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
Cc: stable@vger.kernel.org
Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
Signed-off-by: YuKun.Song <rkun422@gmail.com>
---
Tested on mainline 007722b8211f with the syzbot PREEMPT_RT config and
the syzbot C reproducer, in QEMU/KVM with nested VMX and
"-cpu host,+invtsc" (KVM refuses to load on PREEMPT_RT without a
constant TSC). Without the patch, 3 of 4 VMs hit the splat about one
second after the reproducer starts. With the patch, 4 VMs ran the
reproducer for 15 minutes each (about 22,700 runs per VM) with no splat.

 arch/x86/kvm/xen.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f746c..a623f961af 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -136,7 +136,9 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
 	e.port = vcpu->arch.xen.timer_virq;
 	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
 
-	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+	/* gpc->lock is a sleeping lock on PREEMPT_RT; defer to the vCPU. */
+	rc = IS_ENABLED(CONFIG_PREEMPT_RT) ? -EWOULDBLOCK :
+	     kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
 	if (rc != -EWOULDBLOCK) {
 		vcpu->arch.xen.timer_expires = 0;
 		return HRTIMER_NORESTART;
-- 
2.31.1

