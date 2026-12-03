Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289490;
	b=5P8olkGZPSEOCZHxXbzUW+djg2XBdnhMKKhETUZ5Xs7oTx9a3RD+icfO4ycuAnGufkPr
	 bK/fLNjW4mnFefi5REwwwBXaz2erqCnp8dMAH42PPWL5vM1btl53GKh9ziLqPirFaDjHj
	 BAOuS772+UrVu3eUo7oOSxxFADSPQWxd2RX4+Pq1oiHoWa+rxCiQOeStP7VmNBAgcf4U3
	 XNkd8JxtCboKmjf82BoPlGSyfARsE4y6rt4tqlGH+6Ocou3cHPtFbzlNSvOB8mvK/UCvN
	 MxGKwqzL7RViGhiRXAaSp0FJcIj3CLaeQ2ws854bt7oLO+opI11IozJVgXZJ5UV4lKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
	b=ynhT7XFTSMbFCwy/9x8t9FzoyT2Yi6wl7KZ1L/sB6Rx9lVF301HHsrSWlY1g/CBjMJDW
	 45Yfx8z73eHfH9Bikz9iJelu69uhceOpGgnuBePwmiv7VtJRGUfkPyHDuRnrLdkGCY4PX
	 BYAOM4jeFZx4V94s0kY3Qh15qAbV+0V8otl/J4EGxCEDBzjPUgXSgXnSfzPbZjpBLybr8
	 RFQNCcKKp5sMq/pdn3QDz3xMKR+Mn+uWAlVvCvNqnve8ek8+FN03SLbvzWl3mQFJm25N+
	 6jKUuUe/ojdh2PdRCdf0KM/3qLH2mM95u6khnFlyQMaP8O46L4g1bBSadMYMCsWO5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnp2baSq;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15F8606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnp2baSq
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e94879f02so4572328fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289489; x=1796894289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
        b=cnp2baSqg+B7Ppl6HfD2cy4UTC5ipx5d78g8eZiuwji1tH52B1sq8DkdVAlqJkQAtj
         /3fIlCMTECYUUeaBjsWLwtQ5OMT5QIZIkAfzK3GzkZ/cHiEMtYl6VGeLbngU5N0emBMS
         SEDQf8yZyhUgSZS3ZYZzYr0gikKaFnxvmj/ujoyPk8z92IcLv96mebZgWSmAqsToDm0J
         BKztVyneB9XYBUApjiBidA7wjLNcm6t6AhMoitvXQClNvGQ4S77HUeHAC7XrqTDajMAl
         nKqzYvgBO/uC8K6zISinFbJg8G/rn53BADfrHZ3qtIaBAopaeym0IStoRoVoNPuixNW5
         shdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289489; x=1796894289;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
        b=WYpD0o9Mddo5K30O8X19O6LQjdRR5T/vH+0p2elDXDVYzl7m6D0EZsg+h/kLDU2dcM
         VPa9Wf8S+1OBcQwVC1dUKjDDTWS5CNvWT3Q46yJOkcQES06+wz1CKxVQikBsSTlJfz6Y
         lPae2FButo34f3aStjKIUMIbeaolMSuzjf4/G0lY+itmSQeN/CyxvIlqwyNYSN7xAdZx
         1iWAoJd5wKUSIWwdOR3hrOKMQ9jUlrtTJs43vp2KqIQIbgNPFMdPtQsAJ+OWk7sFCe/X
         0ecwaUsRXyGHULYhtif0nNy0ypgr4TXWqFHRdrb92XwSlRPd62J6wvVr3jvSe75ScyDI
         QP0w==
X-Forwarded-Encrypted: i=1; AL+hErGJkLxdjybn/VzoGd5UZ0clt0tuDc10H0vDMpHyQnSN58WzAVdDlkDS2BklHtTDfsNJK0u3maoqnTOlZKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KpQc3QpXx+xYGGMZcQshmBLveCipYLdX1OU+eTiiv+vv3tG12
	8srbU5EL2HI19KkiUfFaZfki6aQfQd6dagBvBiRD+YxJg9J9AgQxcQW+
X-Gm-Gg: AZFdTZdIvtYju1FqjvBWZAj5xyP8Im8jYPYSnvrqSPhoE/4GEewPmmDD2kssTEt41X6
	g+zGhXTY1G0PYUa7ZIH+8+BPddfrl2L1Jg8nTFVEkiuuKJdY7FDm6g2ft1Xq/pCw/F9UU3oglas
	mhFQD9MJtbpGL39fZQLAsx+0F+/cnJmt1BJlOuZj5jKczTU4TAJKbvc8XT3lyIMpGraArTfpbyB
	IfDvMiMm6WDKiYDwzMvpJpGTFlQVNgJ+kvaOBPAZTksxrD2S1+CvLYz2tfGNL1deQB/yNLjOKYx
	dkkor2bnb/ByLrSJgEQll46xJaj2gmCMFg3J8ejZnsoWP2cbxQgNwzvHSrqp5F8qLC3a2CPgEXt
	CPwqZy+CpD0NdZ9Yf+FASgTKtC/erfvVq25iPx1pVkM4DXnMvQHQMAlLW9XOD6fID5s2CP5b2+w
	/yvgsfcZT6pO5nbZeNeGPCVP2xjpmuPyo1wHPhdRMvyyCOcv9YCk4BS6p4J9IrNiuZXuiWHJ6Ll
	+a/CXY6rrINY1E3ObjwX0Doms3AhozBl3km2w+2HWesEKXXQpjIzklgY+S74AaAAYIn9wFDEu93
	g+kApnzDZQVW9pbEVtGbTJ+IYhNLWH4thSbC6Nu9shz/XldgqMjSu7Hk0J2g/qTtHEiwfT7LSfL
	voUGoS3W7lUGLTbaRGV59yAWPyw77lJsEX3dvLOhULUavKBVdHxpaleizzbUsTO9knYSg+RAiZ2
	dK5cFIroPlQ75qE0/rnVpOBT66qclOWLw4ETM65J67j869Pmk8BtqjGShPRNIqdbwdsQwc3Hmrd
	5Cf
X-Received: by 2002:a05:6871:4726:b0:4ba:70b5:3a90 with SMTP id 586e51a60fabf-4bc84d1d516mr40823155fac.47.1796289488920;
        Thu, 03 Dec 2026 01:18:08 -0800 (PST)
Received: from runnervm3lb7s.pgpdmehjyjsexppwlrypfdy0cg.gx.internal.cloudapp.net ([20.221.61.21])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5fc97bb2sm37196579fac.9.2026.12.03.01.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:18:07 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
To: kvm@vger.kernel.org
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
Date: Thu, 03 Dec 2026 09:18:05 +0000
Message-ID: <179628948570.2061.8987479680072097733@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xen_timer_callback() runs from an hrtimer, so it executes with interrupts
disabled. It calls kvm_xen_set_evtchn_fast(), which acquires gpc->lock with
read_lock_irqsave(). On PREEMPT_RT rwlock_t is a sleeping lock, and taking
it in that context reports:

  BUG: sleeping function called from invalid context at
       kernel/locking/spinlock_rt.c:248
  in_atomic(): 1, irqs_disabled(): 1
  kvm_xen_set_evtchn_fast
  xen_timer_callback

The callback already handles -EWOULDBLOCK by recording the pending timer
and raising KVM_REQ_UNBLOCK, and the delivery is then completed from
vCPU context by kvm_xen_inject_timer_irqs(). On PREEMPT_RT, skip the
fast path and let that deferred path run instead of taking a sleeping
lock from hardirq context.

Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 arch/x86/kvm/xen.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f7..5440b96 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -136,7 +136,11 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
 	e.port = vcpu->arch.xen.timer_virq;
 	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
 
-	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
+		rc = -EWOULDBLOCK;
+	else
+		rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+
 	if (rc != -EWOULDBLOCK) {
 		vcpu->arch.xen.timer_expires = 0;
 		return HRTIMER_NORESTART;
-- 
2.43.0


