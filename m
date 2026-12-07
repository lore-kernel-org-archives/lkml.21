Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654431;
	b=dqh8oUYl2Y3GOiupLavt/BzXteKty9aAyrjfjzzoDr5GmBzERx44SRftvrDMOKVshDtb
	 n+QVlreT3rCRMUmmfT8Yae0VreOxFsacP+HHf5KcGrhe4jylsHD83waoEv/Ru5UHC/ql8
	 7T9AMd7s50qgBZYEaWjRV2r8QP1P22L3v0sD8uPQ3dwbVELhL2qAUEv1ks0dP2PtB+NiG
	 a+Oeyl+8drniNifBuisZiYkI5376+pLP0HnXG07QczHykszK8khVbEXKRR8LDg5n/cSht
	 EKAZO+4w3vTc75MbZeLPMqmrF0MhI6qY0bIXRpPAIdFvbgX1w3tjo1v1euM7hs0pSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
	b=j58FHW14k1k0Bv5vwV6L7veRsLO0HB2lPXTnxEqmE7WhlmsVxJ93lFHSSA4EaLl+P/9a
	 NsE3rAvVAjW7TnrLTu8zzwi00I8bWmnj31xYxnxdzvWcTyCLYREkvDTC4NR7+J8WwSWDe
	 tZPge8pFkXXpINrzO7V1DB1Ef4vU5UvQ6zXc7JSV5vUpXEk8EWH3LnBpzXoOJ/0wH4hT1
	 RPVelRnRgD2UD6KcjtHXXETO0SMjpM23XIEc4Ic7nBEvA+RdzQEZtBEddF0RFI3aGOhhZ
	 78XgvRh0DSN9UCcxwlsOxk0lCWphTuJHU+pmHW2z9fFlnzjanhHaSqW21iZyPyHdYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cXuBsN6a;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81F1606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81F1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cXuBsN6a
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1992286a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654430; x=1797259230; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
        b=cXuBsN6avnmD/BfarxK1FrgrxZF9eMSjnqq7EbZD0Hbw6Qkejytyiwn+ruhP9VLghO
         vlM21v9IF0o3dqSzsaQ2wQqtHGCqJ78OpgGCND6h4RLUUe0GM+EtEs0Afu0qj7Nx6pMR
         IpqhvU6/rrHYomImjuIyrKr3WM28PpzwByN4h8N4aaIWk1S+ALaIceqTYXBClEds4cAB
         6QHMCNkbpx6hWBq9inyZN8tAgE53iWmoG6FM6HoYxhIEkXIGCK2XGeCkx0prwAfh0qXB
         60MpU3UaV4iVWKbgKOavBax60mr7akASA44547tI6rReurK6Z5dhk01hxOEUtwPX+o2G
         YHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654430; x=1797259230;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
        b=LWbG/R2idKYODjJ/oVxKDG9QcCDeWPmihXAGorWdZNy9pqVsDu3TSTZU44umusB382
         weO4I/qNc570ymzM3JyqKeD9ZUTWgvHSBPabcshshStEGU85bkGCxnKjUUua8wDkRtXE
         38J6Bocx3JvIa3JzR0QQ/OhZ+qrxKUzHy2rB66oZMN4vi6++fNWY2Gcmv0fcVmMmbAAR
         3cSeMOYNGeqn5i/Rp7KMZHmD1zB4J2z4V1VRa2QkLeJ5NyVATO3gG6/scY7hfhtksFLK
         rhopLHaOwPs1rn9NIJnQdiO2HY23B1a86rj0TBsbf4dor+aOMHnW0GRBE0q1QnAI5Zqx
         fO+Q==
X-Forwarded-Encrypted: i=1; AL+hErGqSKAJkdoC8txkJV/JdqekKFtFl37eUJcwYe0lyHuqqXeaYsHznG9FrxMxL8ppyhZNbcRUMXDmq0WoGOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd6KgaNuzIHHUsvn0DW+WbA2te81YzAjoPp0ZEFyWydKU3qn7n
	RRWvfMIduaFRB0Ku7+dKABuyt/USY3I//EfRbK+WMtf7Apjn+gc5UXJXfzOLYnfqOecVKp4xkKl
	xR72VqQ==
X-Received: from pjqq8.prod.google.com ([2002:a17:90b:5848:b0:3b8:3a6a:1279])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d0d:b0:3a8:337d:228a
 with SMTP id 98e67ed59e1d1-3b5e05491d0mr6177241a91.6.1796654429788; Mon, 07
 Dec 2026 06:40:29 -0800 (PST)
Date: Mon, 7 Dec 2026 06:40:28 -0800
In-Reply-To: <6b16a6f5.fe9f304b.d2479.0198.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <6b16a6f5.fe9f304b.d2479.0198.GAE@google.com>
Message-ID: <axbFXGqZ-88zqusH@seanjc-mac.roam.internal>
Subject: Re: [syzbot] [kvm?] [kvm-x86?] WARNING in do_syscall_64 (2)
From: Sean Christopherson <seanjc@google.com>
To: syzbot <syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, dwmw@amazon.co.uk, 
	hpa@zytor.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luto@kernel.org, mingo@redhat.com, pbonzini@redhat.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    9437ee8b6cf6 Merge tag 'net-7.4-rc5' of git://git.kernel.o..
> git tree:       upstream
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=16ffeb4d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=a8bb47198c4ead1
> dashboard link: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1285dbbe580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=137ae2bd580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/7b24e324ca74/disk-9437ee8b.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/3f8bb1e2fb2c/vmlinux-9437ee8b.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/88c2abc84445/bzImage-9437ee8b.xz
> 
> The issue was bisected by AI to:
> 
> commit bbe17c625d6843e9cdf14d81fbece1b0f0c3fb2f
> Author: David Woodhouse <dwmw@amazon.co.uk>
> Date:   Wed Jan 11 18:06:49 2023 +0000
> 
>     KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=3ddc3aaa-2303-45a1-9faf-ca70dfe8b870
> 
> AI-generated root cause summary:
> In arch/x86/kvm/xen.c, kvm_xen_update_runstate_guest() pairs
> local_irq_save(flags) and read_trylock(&gpc1->lock) when atomic is true, but
> releases the lock with read_unlock_irqrestore(&gpc1->lock, flags) on all exit
> paths. On CONFIG_PREEMPT_RT=y kernels, rwlock_t is a sleeping rwbase_rt lock
> whose read_unlock_irqrestore() only calls rt_read_unlock() and does not call
> local_irq_restore(flags), leaving hardware IRQs disabled.

The number of footguns provided by PREEMPT_RT is astonishing.

This will be fixed by switching to srcu_read_(un)lock_atomic().  I have zero
interest in taking/providing a minimal fix for XEN emulation on PREEMPT_RT.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org

> When triggered via ioctl(KVM_XEN_VCPU_SET_ATTR) with RUNSTATE_runnable, the
> syscall reaches syscall_exit_to_user_mode_work() with IRQs still disabled,
> triggering the warning.
