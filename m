Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295627;
	b=SRfy2m+EggGszeqCbNvKYqpXSjO6sP9/p9pEm6Vl+shIKmcDELzS22JOuYiMrzRCyqdA
	 SCdMzyswQUQGwjlXZ/Dr2V6AYYXFyIMS/5/1WLv7CIqQjEfO9z0ZSnSSpHKXPu0TYRXtN
	 E/KYinQMx2Mg5meCW+GDMGLTCNaAeHsZR4v7WJEcfgvmVTs5Df871YJ4+zD2YTHHVu5J6
	 kPhe8EKXUKt5k8lGJYNNpIvs0OKVjkCui96JduJfkVUuyos7VXufG/HJ5YsQfDuJyI7OH
	 7IffkDIyiyUdCCxxwp/JRqYxSGukBW1z/Vv0UU9UshN0BJWxXi5wdBqoOrdm+4bss4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
	b=M7wTqtm3IWuZsES6bW19mnJMu9gNR39Kg+MZH6DHGLM8e9VcIR2ZHOlN+MUXRW62ycPx
	 yMos6dzXIHfHKHfxLP9tm03sb3L97qlq9ONeUmvLRDhzuGHJeTGdN9pV840daBw2PgWMO
	 //PKglJSodiYsMayzfXu2jmxPsyNfqZAy+Kllz4WYAihMC5C1EEgF/WJLyb0SmL8wFjy0
	 LXJt/yCD/e3fxeSTsQowCXu4HpArALiiZeLe69utNTsQsXpHmR85DleXoJLpJGyUhwXlx
	 YQAuFkZzjDDC3k9osE1Jvy+0XpbAjaW4AKdIIKfXI67qQ1F97lDDFbJSnHvw2vDIHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOHGiQpo;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78806606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78806606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOHGiQpo
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso475076b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295627; x=1796900427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
        b=KOHGiQpopGyR+NEIK9Mqty0vQEAdepBDvtYNQRv+6VYYkVAHCBT3ndvnwfD8ekFyfG
         789lksq6puTeoCYLCNqdLTEeyP6SdXJ2KGo50yR0+G8oTQhQlV5ery6a4WCMnySg+QwH
         IaNdKNk6p1GQUdGANzJ6d0z5/kMhObWNDX7IEBeV0EBF6ovt5nQao3ALbbnX7AiLRrxw
         CMIvTrL2yMF0neSETAGB/1ORPR7FOuipkplLYUB7ulmKs1LpnuiT8NQPy4rFio4n57qS
         cCxGQDLNwwteQacrCgkOUGeI0VaGf4YI8jDm5vG2ySuzr0dyu6pP3o5px3riVpeJXJqe
         FeLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295627; x=1796900427;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
        b=kK+YzqeAIS3iHK6fA6f39g8O/YxwTTzXStrdsNo0ULHRCR1EycU/A5xtywsVIQLdzm
         DW4p1dd7aZKuGt+L29BqJgjaN/G5KwpatlRSJ62nwIXA2614z9WW//BOUJSAsZ5n5/Ls
         YEbV7Acg21YeR8vsHr3rzjpRtQPeT2WW1jbgsdrQGFIW7IiNsNxwwqzn/EjZXahsDkWH
         tL82OzJ/Rd9U5ZKqXMb3DPBKtpnkSfkdPouCx5TDV0XJMql3k0grQ8egbcxDWMCsDP9X
         BudR7iGdOm1LF69G73fQjPfr0cjyC0ZKssid1eY8jDR+JjIG+gYjhmGa9J2duC8R5Swt
         dpTA==
X-Forwarded-Encrypted: i=1; AL+hErFBoHGG3MOIWZzuhFX3jUnsqMdgteDxmD1MmaXUhu9rrgNer39AT7M/cHwp2XZ4gNyjx8mKDazwR3hN8xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HMrahet9A/6Cflf42RSSn8YiflqaD5tw3NRq7s/eTWx9FcZUM
	RBBd6blDY7vRh70lv1UCrXoSBGyksKkiXrq7pVIk0zCLxeu5KQeNMPUi
X-Gm-Gg: AZFdTZdOf7RY2UZVb49kU0ebA0HqLHkXXwiRb2HBK0u4J94D4NZNqJy87HMqlRPDuwG
	jcVvJRc/fZwAhU5P+j5ilVsDxAC2661wK0uqbTNRWOWpLjMvf4I3FV6l+u6JdDWagmm/tn/WpfQ
	EJavfYUEEkP+/CObEgXMxxs2KP8vJHDEM4voNfboth+8WdfS7ddutsD+eBvqyca3PxsSUB+9suV
	i4dQUdcvsu7KOPS17C3cgiik+VNJmG4Ch/d6sBb0Um0bxUKuxo68Y127v9AWB3q/Y9CugqEfa8z
	zLtNooz4I9paf5mbFL4y9t8N3EHsXEB1rZ+2/FVsVbFxaWR/OkzSZLLzMkGgJI7j1HNxSgd1lEa
	rOZScsKMfsLvg4bq1HTpABX6yhP2ZIYlt35DVvSDwE6HiD1hn7tuhkJVNzgg6RbBPbjq5qLtnYm
	qv+fq3nECMvuG5F1PHgapaGZROGwf5SOcIYTnzOz3mmE9reCcOrS04oldFP2BKlvG7ahrlLlIqA
	6+15ME4eLgAXnUXNzmXdLjlwVpt115l02OgmLiNhj2NR6490Gi+GdVNhicSPuvubOz0v1IL3xCK
	Rr4uFj4i/L6kRDO8EpJtQJPUNBZJ44B+llR/UM02fv36F2Djf2ijrIIh/VXsetgI5hnzXMwtIzJ
	oQVGOIwofEpb0ORvXZIfJWpQY2a7hdJUbUrh3WAyzbSXgqCk2x92YB6rLFZ9Qi4Wt8x//d4iCiG
	yWlE8oZeK2z/tTa/m521mjMNgbR5b7/zjRVDxd4Wup2lGBhlWhMqE6L7EMZkmeAK6GxruJR8ycS
	MMF/sQ=
X-Received: by 2002:a05:6a21:3416:b0:3dd:a196:ffcf with SMTP id adf61e73a8af0-413f7f95489mr1382451637.31.1796295626377;
        Thu, 03 Dec 2026 03:00:26 -0800 (PST)
Received: from runnervm5g69j.i3usmqhibm1eljp2oaytz3rkbh.dx.internal.cloudapp.net ([172.184.211.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm23805732b3a.28.2026.12.03.03.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:00:25 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
To: kvm@vger.kernel.org
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
Date: Thu, 03 Dec 2026 11:00:24 +0000
Message-ID: <179629562424.2309.16534864585011503528@gmail.com>
In-Reply-To: <179628948570.2061.8987479680072097733@gmail.com>
References: <179628948570.2061.8987479680072097733@gmail.com>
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

Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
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


