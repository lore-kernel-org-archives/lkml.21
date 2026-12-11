Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996245;
	b=uVtZozAnPLHoV1yte/+JCqhhSwr4jdvVzW7fkzE/2JVW4tjgjJHTC4XKE8keKvMaVp42
	 W+MtmOXMyH3sjo8tHQrdxcphdPV7e7p6vuSpC5rBUFE4ofaDBPwr7HZf6XL2T3kg2XfwM
	 QkVT1wS2PjetL5frtt+rYdDy5GBb+HLVJCLeBAwlThQbyFU+nRd2ytrVWxBSgUBjwsOIe
	 +OYSrDcSFgMprGSfr3lry9tyZQ54Rbd/DYFFHGTAzaYvsuPdJnRa5F4nQOa5xr/glj168
	 hOUCvFIOzE9kE9yWkVAGH4jSRkOxjKZ6iYRyq3ojwSlTgI0QtP3bzWs9uuTOhdJKsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6Lzz3YLB8CWQNFWFPCtD1KgYQCNGxc8ujQpRQAPNEGM=;
	b=XoA9+x/9jf7Y2B2DHm7VlbuayocnBLMX6wBbcyQXUd+zk0lL5DSYcaV0WuzPCNZwrlKm
	 1IwfMOcfb7PfKWwn6bvSeNwi6KW7UG13lBipUnMuYz+GIg1E6bWHkPZBkyD3gekVqQtpr
	 2uw2qjM+OeTxEB7KoAgTZVpGbc6a4GeJVAEv9iyOpm9Q+xMNc7cLhk3sRPqvlYUzYNxCC
	 77PLHxww8FH0eOd0z91g+YXOaIV2u7LIDCX5G+BC1eIzbeLea6Cp2nhHvOceQ7aI9oTz/
	 FES0dQJqZcMlqkmObCIYfDK0ktkIvXrwW65ZtVCKF/oLziNui17lZkJOnhE9regSzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NXwtjFa7;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693FC606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693FC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NXwtjFa7
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1e7e3d078so9570495ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796996245; x=1797601045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Lzz3YLB8CWQNFWFPCtD1KgYQCNGxc8ujQpRQAPNEGM=;
        b=NXwtjFa7zFmQpBmCK1qu4iLhDmbjkC/mTGW011xLpOp5puPjGo0VCaZQogxbCOxE4g
         Kt+hHGCj4fajrNWEaoIe5Sl/iXiazXIwZyTcQoNbCAIexlRs51chMn6sgKAZrAUNMhv1
         lKzR7rpNgygRb6v9dKTjcoT6iPAcN7lXl2FlWTQLoRhVCaaEGqvqDXhDM+pUoQj0lx9R
         fox86+QRvmvCp6Rnls02t4C1O9r5cVxwXcm2Kjh4zW28Szj/Db9uJ04TBDoH3HJ6kvxb
         phkVCEYlphsAZoCFNquwm9zUBU8qihFCajof6scv7RvVgpr0QIQyJkL+hDBzG353BYsj
         c+zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996245; x=1797601045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Lzz3YLB8CWQNFWFPCtD1KgYQCNGxc8ujQpRQAPNEGM=;
        b=X/bfl3ITSIKEfpYnWRuHe5JJ/7kF/ad1n6P6ls8FBe7LsJYbGsxfjYS7rqf2gyPb0G
         WkiV9b0YPWQJnLPeS3RtCz9AWfJOTESKSQuclV0tvh9cvb4qixtU5DWvrWgWMyOTxjvy
         RPZt5z3X8AtKylqJqqT2G67lVjjhtdLDPT76Dd0ff3bQOUy1y5z19ZcgtlyL7MLWNnl5
         k/LCMtW0aaFHmoZ+IBUD8rJPy+TmQbD28KoMziGq9Xh11AuIryeFRKWVHvcDdSkrWbpG
         5GplG3LEJkVG01GZRukb/8kbosslXwTcpBKAfvzJf5mMhHXwXMWE2dZ4xcvw6Bd8Bw5z
         o45Q==
X-Forwarded-Encrypted: i=1; AL+hErGgBghxKSqby/A6DOa1CulCcZWUBjs0jlivkU3IfU2fRtcpyzZfpDj8+qMihoNrDFNT2GEZPQEmzf98AU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFuitRBdd8O96XEyzto8wJ5u8fD6Pe5ScRAgE4is+8ckwFBK5w
	sNT2PCZECc/in1g3Q5r9OpvqQD0XGayFKmSdvyRKY6xAnBYSvXAfJoiJNMkHA6A5EOuJ9JgLJqo
	MgeMuww==
X-Received: from plrf8.prod.google.com ([2002:a17:902:ab88:b0:2f4:7a28:18eb])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e745:b0:2f1:2d37:6e93
 with SMTP id d9443c01a7336-2f47ba14532mr30073215ad.45.1796996244362; Fri, 11
 Dec 2026 05:37:24 -0800 (PST)
Date: Fri, 11 Dec 2026 05:37:23 -0800
In-Reply-To: <6b1b830b.a1cee5ca.f58e.0001.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <6b1b830b.a1cee5ca.f58e.0001.GAE@google.com>
Message-ID: <axv8k3haUkzdXGo4@seanjc-mac.roam.internal>
Subject: Re: [syzbot] [kvm?] [kvm-x86?] WARNING in nested_evmcs_check_controls
From: Sean Christopherson <seanjc@google.com>
To: syzbot <syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	pbonzini@redhat.com, syzkaller-bugs@googlegroups.com, tglx@kernel.org, 
	vkuznets@redhat.com, x86@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 10, 2026, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    a881f0a88e12 Merge tag 'erofs-for-7.4-rc7-fixes' of git://..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=13b2edd9580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
> dashboard link: https://syzkaller.appspot.com/bug?extid=88fa0dd41fb7ef4d9f47
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=101983d5580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16a8687d580000
> 
> Downloadable assets:
> disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a881f0a8.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/cae3433a54c1/vmlinux-a881f0a8.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/0b32c5294f85/bzImage-a881f0a8.xz
> 
> The issue was bisected by AI to:
> 
> commit 3ff8a13d41b283932ec6ac692c6def22a157269b
> Author: Sean Christopherson <seanjc@google.com>
> Date:   Tue Aug 30 13:37:18 2022 +0000
> 
>     KVM: nVMX: WARN once and fail VM-Enter if eVMCS sees VMFUNC[63:32] != 0
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=4a916278-56d5-4076-9063-8e004ee8a29e
> 
> AI-generated root cause summary:
> When Hyper-V CPUID and KVM_CAP_HYPERV_ENLIGHTENED_VMCS are enabled on a vCPU,
> nested_vmx_check_controls() unconditionally calls
> nested_evmcs_check_controls(vmcs12) even if the L1 guest uses a standard VMCS12
> via VMPTRLD rather than an enlightened VMCS. Because
> nested_check_vm_execution_controls() only validates vmcs12->vm_function_control
> when SECONDARY_EXEC_ENABLE_VMFUNC is set, an L1 guest can load a VMCS12 with
> arbitrary upper bits in vmcs12->vm_function_control while keeping
> SECONDARY_EXEC_ENABLE_VMFUNC clear. When nested_evmcs_check_controls()
> subsequently checks vmcs12->vm_function_control >> 32 using WARN_ON_ONCE()
> instead of a normal consistency check (CC()), the guest-controlled value
> triggers the kernel WARNING at arch/x86/kvm/vmx/hyperv.c:189.
> 
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=88fa0dd41fb7ef4d9f47
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com
> 
> The bisection result may be wrong.
> If you agree with it, please also add:
> Fixes: 3ff8a13d41b2 ("KVM: nVMX: WARN once and fail VM-Enter if eVMCS sees VMFUNC[63:32] != 0")

#syz fix KVM: nVMX: Do eVMCS consistency check on VMFUNC controls iff they're enable
