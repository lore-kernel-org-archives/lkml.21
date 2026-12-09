Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795089;
	b=H7CZNeeRfqdXAvRAy+BiN6ou+8U+hxskJQ4W6VHP4UH91F/lrxywiPo5KeCFGyPb9TOC
	 vV9QO8p6IunULxPHqwaEp+G/NH5equ4DgrH1DofQN+P5uQ1xLUYydEGE7iQg0ifIM8mvZ
	 js6IlajSaC8YsVyarkgaJyyWh1sfXoUvs+wfokrhf+PFVtiSYbM57V+52h8/KH76Nwzik
	 lR1CWbXTBBeUTREPX4Jaa9R5BKeyZHDxojbiQOIKR5nbv/Jmr+9IXrNKlL7dNfIy31anh
	 RzCq0QtMK5xuk+X+zw2snXQujlNQUbW5HBumMHnOd9WqYENpzwfmJescaWKcswAHNTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
	b=YEIPj5sn0NoD9DxOZpHD24GDdh43iQg6oxOvAs6TfNGzsvzBteO6K8R6wVqjq29oZ2ej
	 EM9dg016q8q8ICLbilw0wxSnG5Pip7ba4KS0fU8DT88yqQWxQmpY9oUDiH1rfg6G7D6Me
	 SzGr3c8l9TwiGN2FMdQ35MF6cjo0YFjTRX2bq46TKPlb1/ilA2pzYRQ4Ps1iO1hin516V
	 TncgOHclYh7mCutLMJlxbvaPZepho3BSsk+r6XxfRh1QRkKH+dxYEYxdwDsw1h7kFzgSn
	 JWf4B3chrfcuFzgY4kM5UKO+PlazcvPqunIxrxC+wX4UCnIyW3Z3MiSMeXtZ/k5TnxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqpzUIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A91606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqpzUIB
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48ed188ee81so289468fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795088; cv=none;
        d=google.com; s=arc-20260327;
        b=Oo4h1xAywk0gaNoow9P1SoRVAuLYwhgncncGoRNcSbwe6SqCyBojoAXeJITGCtFuF5
         R8OcNZH4PaAvPY/9MgchWagOZ+UXDbhgK3HZ0nYHHL6PjIngAZok5XHhZHR+bM3FWeZW
         L/cl+Hyy448i4Ys7clIfvaYiK7bSS0ag8x8ShYlEllMBsPVZmhljSONPio2YAeLHQIEB
         TObeq+Y3QpSAoY4NXBmPhCmy1lbPQkZST1x2/bzDWDCFOb/AillOssY7y0t61kfN1A5j
         0lvfSL+Q9YPy/Q/4Hub9ZkSybVE7cWFZv0RIhSNUwoMq8CF8/jHByOwiatpcrH0MhqyZ
         kP3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        fh=63GyHFAA3/gwae/sxw2kLhiDZvFgytrFA+cCM/S2j54=;
        b=lZkL5ZVpEMDeQlr+y/nzLWAdeKqzqqTm/ZCkeWTb5YGA6qnVixyQJqzMASQYeKjN6/
         57yWCWl56iVBCeH1UEgKCUiNCTope88Ajgm6+AldZ1A65m2OxgDx+IrzwC5/LAT6N5Wd
         ZQdgL0TDiYEHhSkXscLPzC5q5RazI3esJwzxsS72GbWsoM7sUubHlBfzbVXr5bSel/UV
         pTMy9UoeTIJqFKNs019tAW2YlinUAinuLPxMSdY+339OuqNsFz5WrOboXyqkjtJVIobn
         m3ufuRrXKn9qZBMljqae05S1wMA2lK3BI2tANfGYnt6lSk7SAl8vOx43hU4nBreAAimF
         W0AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795088; x=1797399888; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        b=psqpzUIBGTESEXSizmphJO3QKek7PahtLTUVbCpsGxQgHDo3OpRkqrCPG52BKdvjlH
         pO9G3o1ShvUsmnGNJxyZYxlD5qZh5DFdduAMu4wckbUTh4QFxHDVxSJfpQq6WzVQZ4EN
         JbhLSwv0p5XAPRGBHJaEA++bn3BsaL17XMJ/y+GIYVcwYUtyO1MKJYgV2LJQKDyv80XX
         J4KlCew7ynpkQDHLvo0Xhf13TUnNo/q64L08+YRiYUbBZgZp6Y+iwreIZVdgD0ERnjmC
         /X6bV0PeeUwvltqovdR5iYTZQyB+NlrizeQ/DW4puz86VCahSPrwUjnNNgc2irHrgdQC
         fWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795088; x=1797399888;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        b=eYtg8SNTsEwBVLFIebMPxV2IkNyVFHtRVLD+mNFGWgyO8OlVNryEC2ZO/AdrFMcv8j
         CLmw3oB3zN4BFfFEy+dFhByhR7gz4DODpkL70Sxf67KfD1S6pzWYj6rbm4HOiWBLfgri
         ESuegTNyFHxp1EdQcw7rCyfXrhOQNWNCRq7Cp4IhMH9BB2bTFRXIPMA40HXaWoD1xBd1
         RqY6nsj3wB0yMdzVcspVgMVq4ZJMKu3zYc6FnmNBxzYvQWTgsbQr4oTOcCkQNNQvwGxp
         2hEbRddE6ssavYToBqfH+FEhi/ScyCRCw6aFSG0RADV1UbScfTuElLw9rdMlgff8n7Ks
         hUtw==
X-Forwarded-Encrypted: i=1; AL+hErE679StPznkouNFheX531P+ZknZ4DSlopybs0Hney3uTyaI3BzSB1aVaK4u7GRDzpzR+FkmIV93je28wZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxY6JucmBpmidFVxweu1GgsMFFGbITK38Fp89mHtHAVIfAxKLy
	DqFiEwk7kEYUvcsLU5rB4rSMyy3eda/kfFgdZY/hpVsXkYNNgt9WEW0pJYr479Q/NGkQbWlejdf
	v8uVQ677QFuiNkIcUqpzrQFeu+gGbYWk=
X-Gm-Gg: AZFdTZd6Hh6J5QB451kGOSkiNA5BOBPEnZYHYgY5f9q1zW/EuJIhYsJZvxMtATdbxTn
	xdO+j86OQvXIZlg4fPH/HUllMOwCq+nYOqVkVkeK6RhZwekGfyA0/ZbShpBHoKrAIHW09pD9dbQ
	7YkpziLuQ8ZwxYKYmM3bD/eowQMVYuxaN+245xGLuVksVcW7BtncKN5o77s5aMJq1jNMKmFte/e
	ElkTW946fhRn+YETKFd3QgZp6zfHE2lf8t9oZLcL39JVbvVe7sJmlU/qkU4cfJYmyjV2wuo1ph/
	IzZfZCj9S3F5LPU2qbQl8RZJldzC6JKNjoN7sjswx1c4ZRRh0zBoSZiNXJ8iRpm5D17wfx6DfkF
	z7kozgnbe9FIMqscNgmE3ovTIyRH5KdtnCKIK/ISAeEo4Buu3qf5r0WFHtUjLhR9wD/x62g==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:67c7:b0:4d6:9293:9b54 with SMTP id
 5614622812f47-57f93ea54d3mr1307543b6e.60.1796795088054; Tue, 08 Dec 2026
 21:44:48 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 21:44:47 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
Date: Tue, 8 Dec 2026 21:44:47 -0800
X-Gm-Features: Aa3M54ox_lkvRGRQIn4YuMsh3xbs2ahB7EQZwG6oMdvSMpaUQeBeem3fJlkyxVs
Message-ID: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
Subject: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	David Woodhouse <dwmw2@infradead.org>, x86@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A KVM guest can resume from hibernation in a new VM whose clock starts
near zero. The guest registers its clock page on resume but keeps the
scheduler clock offset it set at boot. With PVCLOCK_TSC_STABLE_BIT set,
kvm_sched_clock_read() fell from 23.725 s before poweroff to 0.761 s
after restore. update_rq_clock() ignores negative deltas, so task CPU
time can stall until the new clock catches up.

Save the guest scheduler clock before hibernation. After registering the
primary CPU's clock page on resume, subtract the saved time from the new
KVM clock reading to get the offset. If the new reading is smaller, the
unsigned subtraction wraps and the scheduler clock continues from the
saved time.

On QEMU/KVM, a three-second busy loop accrued zero process CPU time
after resume in a new QEMU process. With this change it accrued 2.996 s.

Fixes: 72c930dcfc2b ("x86: kvmclock: abolish PVCLOCK_COUNTS_FROM_ZERO")
Closes: https://lore.kernel.org/r/CAGKCzNDsB-2nKWvxW_HrvVQZed_BFom58irZPAc6RjpVNeJkug@mail.gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Brian Cosgrove <cosgroveb@gmail.com>
---
I used Codex to trace the stall.

Both guest builds used the same .config and GCC 14.2.0. The test used
one vCPU on QEMU 10.0.13. With kvmclock-stable-bit masked, the
unmodified guest took longer to resume and then charged CPU time.

 arch/x86/kernel/kvmclock.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1f..77fc35f76 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -27,7 +27,12 @@ static int kvmclock __initdata = 1;
 static int kvmclock_vsyscall __initdata = 1;
 static int msr_kvm_system_time __ro_after_init;
 static int msr_kvm_wall_clock __ro_after_init;
-static u64 kvm_sched_clock_offset __ro_after_init;
+/*
+ * The offset can hold negative values after hibernation.
+ * See also commit bcc80dec91ee.
+ */
+static u64 kvm_sched_clock_offset __read_mostly;
+static u64 kvm_sched_clock_saved;

 static int __init parse_no_kvmclock(char *arg)
 {
@@ -202,11 +207,13 @@ static void kvm_register_clock(char *txt)

 static void kvm_save_sched_clock_state(void)
 {
+	kvm_sched_clock_saved = kvm_clock_read() - kvm_sched_clock_offset;
 }

 static void kvm_restore_sched_clock_state(void)
 {
 	kvm_register_clock("primary cpu clock, resume");
+	kvm_sched_clock_offset = kvm_clock_read() - kvm_sched_clock_saved;
 }

 #ifdef CONFIG_X86_LOCAL_APIC

base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
