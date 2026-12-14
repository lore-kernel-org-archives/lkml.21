Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235966;
	b=TUjJeB+nSyDp6IpOZGzJ1aKIRZfC5ZVCvAHwkm420KMU6yJcBxWY3z5T4AL5oB3OPeUe
	 5XTb3ewHr6lgu99LcDtuUFMdHutPWQf0Zf9ws6dr4CwVsNUbkmYm5yCompI0YttrViUkS
	 QOgrIQB8QUKGAQ5pW9OOsrCw5yaHIkb5bejuSiqJIqQ94QeqDSEXmOmLubc35KkHmFNcH
	 Rs8u+JQTUQqx1q9h922mUFEqJKet7gnK5XMghjjapKagl6YbttW6jU4LiKT2DWWJvwtnV
	 GECKLkYgZ6o/GBskJcjp0ORNlIiiPoVTizcvkpI//D18OgS6Idmc1pUnjEWivz3q6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
	b=friFCNPJH9X/JAekDcxQXwd+XrKDQxt0Vn0HldzMRBYacVsWpBuOK99ltVRQbcgaKhEr
	 sM05+Nw1JQS/q1nDEDCUdcAJTZVi1FMbJZW/jQ00KcWxid4RGIaC+92EHXVn68WfTrteT
	 trLc6Pay1JAgnw+3TbB5vYktYhnHQD66F5qoA5c6Ghaxx53/bVs6GJDPMqVOet4LVfyMA
	 iw7p+hX1CpIHodgTmn8qUVGKDPSA5SENbU0ph4EDjk//jSAMsZGWL0tfwRDUYHls4MGok
	 o7LO6kMwodWOIENDlYkAKYBIszFFsP8/4SrzC5uE16yzHWnKcMAGaNwdh/9ESDUsOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmzv+5Qd;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB4A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmzv+5Qd
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1387454b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235965; x=1797840765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=bmzv+5QdCaFuEqySQvjaKoUwZXpw6X9gXD/D/5TxAkI3/Ac0XqaSZeSQXoVufqu5gQ
         cNXmtIKmENY/YzBq3rnTMfNuroHuE4cQIAFTyJ+emQmd9SWS8cDGwI+3oetNJ4OvuGfI
         6GFnt3NReTWpPWJSeLSM1L7DVQArQWF3VibKAMSR6ajefLIR91k6Gb5fA5BO7aT3SQxk
         ZtutSeyQ762EsYLoR+mCS3BMkPP495PKJYROKw96znXGj5n+FVdr8/9T+lgr2vIQx9zR
         2YX4MUqYmzLQUFuhmerHTD/B3gUYMMOt8wywBVKJazLH5Ck2vFK3A7sphXdBxENAmWLo
         FrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235965; x=1797840765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=wufI3YW45p1X+N0msuWgXjrvwsz1Pw2lvsjE75g+4ZIWG4Pp0QU5h/pBm83ZPjUbca
         2+S/gjGbKWYb0Vo+7sBHooNSWU9eNUtRPlIeYIRLMsmLBN/DVGSGtCGdbDlgjP0ZZA/z
         Ut1HqUCaL3mn4dAj8lD6OB47AWmJUF30JVMJOx+fMDAC0Cqf9kD3AJ6EpShOomIxechG
         8zqAW7QlwD0IuHJd0SYMR+5WXfXTEj6RkZz0EdhYH92iknuN0vC8NnULD2vQkS+SXPnt
         YAgFiowkHkTzdQoGU96P+O372xFE7Y1ciBflgL5QiDRayM9n4qKR/emqD9GiGnBHoCDg
         iHoA==
X-Forwarded-Encrypted: i=1; AL+hErEXWfyfbx2Ww4U5+kg05n88u8Ke3svZnnk2xrWJ3Xv0Az3nfNAh2vKgNw0zByBa4JUZvsRcUD5cUmHqLVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLry7eG7SDcNcLiji79tT5jZNz60xKCgNHRZWgVMGKzIPNflzR
	WVFCb7ELeTouIt6/4uA6FC4zJgCuVKu/YAKRj1nI8akMiSMs5rQjL6lT
X-Gm-Gg: AZFdTZfhlLz3fyZ04hYkgKgEfCYuYRyE60Ncx9aVBB+W6U3JbIiPUtfRFdflhSwOSR6
	b/J7gdg/B1XV951vQad/v+91b5JDU+LlmMBPiHO7p4khW6b5wevm0tQsUurmNpqZoxlfK6VnmPW
	DHj1kbQj8Fu954+JIdfMO1KP0imRXh2WhVNSb1TLQRkB+2LNROUnecettGQgf9bTESwZ9MYXzDg
	AAXLdsH27W6MjMNSV85FwUoXfahGwvvIBOoVOg0uuC0xNcQL/EwGDF4bygZY29LY5y7GkG1nVHV
	IYMg+c3EXHFIN+Lx20BczHJ2HhdhOWCrGckO6/KJMI2HjA5qBj2JhbACamycPx/IS9hboOoBvnL
	25fC8TT8s3K4aGMeqvd7cgIc1075NCkcQRzT5dprpiwFZKYVAwPH3h6JAAYSI3iMqoyZt4SI1FR
	sCtwNCc4IVYqp8cJoZQFzzqYB3iHUb2xHKgKOuLeVMfxladwBSOk10Hv8SXuzY+V21UbXCstFJc
	5XdOnUBqyN1xAzOA/RPzTKKQLhxEcl2cFPspUd5ubItkVW4w4QefFJCMQdr5lM7nfycAIQjgf6c
	mZErKqe6JnAqf/dDrEUp132+ERp8nHJP29P+NMqxYcLRlxDmADb18IxqnbWpDRahjNDzl9B9jDk
	aYiIUMeTUMIksOfJ1i/SNmB4C+Q1bBWfIvT1LkRlzGa9TmEw=
X-Received: by 2002:a05:6a00:1d9c:b0:8e7:9bd8:5b2a with SMTP id d2e1a72fcca58-8e984bdcde9mr3870687b3a.12.1797235964759;
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
Received: from deepanshu.. ([2405:201:682f:383f:996c:5736:944c:2303])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d37dsm2927286b3a.54.2026.12.14.00.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
From: Deepanshu Kartikey <kartikey406@gmail.com>
To: dwmw2@infradead.org,
	paul@xen.org,
	seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Subject: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update on PREEMPT_RT
Date: Mon, 14 Dec 2026 13:42:21 +0530
Message-Id: <20261214081221.34097-1-kartikey406@gmail.com>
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

kvm_xen_update_runstate_guest() takes the GPC locks with a manual
local_irq_save() + read_trylock() when called from an atomic context,
but releases them with read_unlock_irqrestore().

On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
@flags. IRQs disabled by local_irq_save() are then never re-enabled and
the syscall returns to userspace with IRQs off:

  WARNING: syscall 16 left IRQs disabled

Add kvm_xen_gpc_read_unlock(), which releases the lock with
read_unlock() + local_irq_restore() on the atomic path, matching how it
was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
Use it on all exits that previously called read_unlock_irqrestore().

Reported-by: syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
Fixes: bbe17c625d68 ("KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()")
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
---
 arch/x86/kvm/xen.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 0e8ca3e4681c..22e2a6c1090e 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -49,7 +49,6 @@ static int kvm_xen_shared_info_init(struct kvm *kvm)
 	read_lock_irq(&gpc->lock);
 	while (!kvm_gpc_check(gpc, PAGE_SIZE)) {
 		read_unlock_irq(&gpc->lock);
-
 		ret = kvm_gpc_refresh(gpc, PAGE_SIZE);
 		if (ret)
 			goto out;
@@ -317,6 +316,22 @@ static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
 	atomic_set(&vcpu->arch.xen.timer_pending, 0);
 }
 
+static void kvm_xen_gpc_read_unlock(struct gfn_to_pfn_cache *gpc,
+				    unsigned long flags, bool atomic)
+{
+	/*
+	 * The atomic path took the lock with a manual local_irq_save() +
+	 * read_trylock(), so it must be released the same way. On PREEMPT_RT
+	 * read_unlock_irqrestore() ignores @flags and would leave IRQs off.
+	 */
+	if (atomic) {
+		read_unlock(&gpc->lock);
+		local_irq_restore(flags);
+	} else {
+		read_unlock_irqrestore(&gpc->lock, flags);
+	}
+}
+
 static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 {
 	struct kvm_vcpu_xen *vx = &v->arch.xen;
@@ -429,8 +444,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		read_lock_irqsave(&gpc1->lock, flags);
 	}
 	while (!kvm_gpc_check(gpc1, user_len1)) {
-		read_unlock_irqrestore(&gpc1->lock, flags);
-
+		kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 		/* When invoked from kvm_sched_out() we cannot sleep */
 		if (atomic)
 			return;
@@ -466,7 +480,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		lock_set_subclass(&gpc1->lock.dep_map, 1, _THIS_IP_);
 		if (atomic) {
 			if (!read_trylock(&gpc2->lock)) {
-				read_unlock_irqrestore(&gpc1->lock, flags);
+				kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 				return;
 			}
 		} else {
@@ -475,7 +489,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 
 		if (!kvm_gpc_check(gpc2, user_len2)) {
 			read_unlock(&gpc2->lock);
-			read_unlock_irqrestore(&gpc1->lock, flags);
+			kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 
 			/* When invoked from kvm_sched_out() we cannot sleep */
 			if (atomic)
@@ -580,7 +594,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 	}
 
 	kvm_gpc_mark_dirty_in_slot(gpc1);
-	read_unlock_irqrestore(&gpc1->lock, flags);
+	kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 }
 
 void kvm_xen_update_runstate(struct kvm_vcpu *v, int state)
-- 
2.34.1

