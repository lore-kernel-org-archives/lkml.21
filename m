Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965133;
	b=cyFewCe+VZqS4Fn2FbuiaItkrAzYwsQfd2BA2y40XX/90baDiTe8rjqjgAyUdwHK14d3
	 nLwrTVpXUn9LXQ0UhNgPyAyrKk+1BjRCfZPVCiBlDyY3z2qfW4bCT8WGSXzWF169+1ypp
	 ZAqMvnOqbyb2h3m/g3DDlyPLJC+vTmZvcNzUhW3NM2Q9LXoJwBKZwAJpE5c4x5sbZaGMf
	 /fUTijO1RDX0kOvTZhqvEpq8MBgNyp5gVz+DXKhFiVFnTlf/AzUeaqX9rY/vgo4rJAjVB
	 MUIFwTneVSbbwPb8ZfDDPvt1yW1PEjQpTfHJ6wBZZ6Wl6/WSVLXnaCkQzxT5Awx0lQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965133;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=zYuNiMFi9nE7wQzNJtbpeRotHHQkj/ir3U5lcCa32XE=;
	b=VdHXqZkOagNee/oHn+Yv2BylLnhOtKp5wXeWjHFK8LdsgUxE3KdFYj9vDh5k965n2trN
	 DZhdWiuj5n8sREy3bJrArkdp73lpdJErxTUmUoE3kuyFyGW55kYwSs1iMqSI8DN+hqF5x
	 hZzZHuNFR59NMFepxJba9DU8iaIh76vSW8073enYg/kkg9RlT8awQ+nF+E3JU6l4PCYu1
	 bzNEx8akQi+M3Pyl2fHk4QAk4qeUV1LE0qJ1IKqIq7+S2uGuwX+7gQEDCbNOQXbbeNkh1
	 U7wr4iuZoB1Z8jrlOz5r0cYCQLKgwtCw7sdpBB6VMCtSU/zR17aqRpesNdGY5jtprCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7B8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso149956a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:58:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965131; x=1797569931;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYuNiMFi9nE7wQzNJtbpeRotHHQkj/ir3U5lcCa32XE=;
        b=AQjYsOHnEGU6HhgAVC41iO1UjwafcSfbUq4LO0hTgb0+Wotw7F3td5YBzX9vA/jEdh
         DUloXGp2f2SxcmQzZXnPi96Hgkz8W1oozeglbsuXQ2fTfHbkOvXAvFFgI4mOXUm7EVJ/
         6Gvwj1mNjV0jgpzKIOPLAUP2yFuKDDDxCKFK41A8bjc9RYl1PkxYHVEBQocKNMWBRqCg
         cwSLvNeuyXsDUYDIsOTWfDqFDd3lUGNv81zjWkWUvU/VKRnQ4CURHMgqirnjWGLguK1I
         QMwayxFCm01K+/Z0/o4ClTUZhELRjnESqnMkJ04CY+JjMwuWGcTQnsQW3CJwF4y2/0j9
         7isw==
X-Forwarded-Encrypted: i=1; AL+hErHFcxx6YvynENXiF+EP4SCqf6y/8+GrGIsXDHNcqMSPN9+n4K8jPHCE0SWG8ge60KFb2WSYILvUCnyA24U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LbGdochqFrIeyF8XLyeYtvGJRC1pK9rD9dH4pkUd083Bn2HXu
	FKni5FYi10edvXHuqKeX47Ap5bIi6a487azNaJiQ2hsZyZ4R7MhbsKcGMFrZbRKSNdXCPmoGi6g
	ZlkEPRYahRSY1vpZWy0+s0rZwww7uiYrYyMmYKZzTBeTm2KrzB9kmFqnSYvo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:200d:b0:71a:d76b:fb3a with SMTP id
 006d021491bc7-71c4cd57394mr1340701eaf.1.1796965131677; Thu, 10 Dec 2026
 20:58:51 -0800 (PST)
Date: Thu, 10 Dec 2026 20:58:51 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1b830b.a1cee5ca.f58e.0001.GAE@google.com>
Subject: [syzbot] [kvm?] [kvm-x86?] WARNING in nested_evmcs_check_controls
From: syzbot <syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com>
To: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	pbonzini@redhat.com, seanjc@google.com, syzkaller-bugs@googlegroups.com, 
	tglx@kernel.org, vkuznets@redhat.com, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a881f0a88e12 Merge tag 'erofs-for-7.4-rc7-fixes' of git://..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=13b2edd9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=88fa0dd41fb7ef4d9f47
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=101983d5580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16a8687d580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a881f0a8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/cae3433a54c1/vmlinux-a881f0a8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/0b32c5294f85/bzImage-a881f0a8.xz

The issue was bisected by AI to:

commit 3ff8a13d41b283932ec6ac692c6def22a157269b
Author: Sean Christopherson <seanjc@google.com>
Date:   Tue Aug 30 13:37:18 2022 +0000

    KVM: nVMX: WARN once and fail VM-Enter if eVMCS sees VMFUNC[63:32] != 0

reasoning:      https://syzkaller.appspot.com/ai_job?id=4a916278-56d5-4076-9063-8e004ee8a29e

AI-generated root cause summary:
When Hyper-V CPUID and KVM_CAP_HYPERV_ENLIGHTENED_VMCS are enabled on a vCPU,
nested_vmx_check_controls() unconditionally calls
nested_evmcs_check_controls(vmcs12) even if the L1 guest uses a standard VMCS12
via VMPTRLD rather than an enlightened VMCS. Because
nested_check_vm_execution_controls() only validates vmcs12->vm_function_control
when SECONDARY_EXEC_ENABLE_VMFUNC is set, an L1 guest can load a VMCS12 with
arbitrary upper bits in vmcs12->vm_function_control while keeping
SECONDARY_EXEC_ENABLE_VMFUNC clear. When nested_evmcs_check_controls()
subsequently checks vmcs12->vm_function_control >> 32 using WARN_ON_ONCE()
instead of a normal consistency check (CC()), the guest-controlled value
triggers the kernel WARNING at arch/x86/kvm/vmx/hyperv.c:189.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=88fa0dd41fb7ef4d9f47

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 3ff8a13d41b2 ("KVM: nVMX: WARN once and fail VM-Enter if eVMCS sees VMFUNC[63:32] != 0")

------------[ cut here ]------------
vmcs12->vm_function_control >> 32
WARNING: arch/x86/kvm/vmx/hyperv.c:189 at nested_evmcs_check_controls+0x333/0x420 arch/x86/kvm/vmx/hyperv.c:189, CPU#2: syz.0.17/5991
Modules linked in:
CPU: 2 UID: 0 PID: 5991 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:nested_evmcs_check_controls+0x333/0x420 arch/x86/kvm/vmx/hyperv.c:189
Code: 18 66 00 31 ff 89 de e8 fb 12 66 00 85 db 0f 85 8b 00 00 00 e8 7e 18 66 00 31 db 89 d8 5b 5d e9 d3 4e 4f 0a e8 6e 18 66 00 90 <0f> 0b 90 e8 65 18 66 00 bb ea ff ff ff 89 d8 5b 5d c3 cc cc cc cc
RSP: 0018:ffffc900038df810 EFLAGS: 00010293
RAX: 0000000000000000 RBX: e44abd4f258028e9 RCX: 0000000000000000
RDX: ffff88802bb74b00 RSI: ffffffff81a8b392 RDI: 0000000000000007
RBP: 00000000e44abd4f R08: 0000000000000000 R09: 00000000e44abd4f
R10: ffff888053690297 R11: 0000000000000001 R12: 0000000000000001
R13: 00000000000011fb R14: ffff888053690000 R15: 0000000084007172
FS:  0000555578733500(0000) GS:ffff8880d4655000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 000000003583d000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 nested_vmx_check_controls+0x12b1/0x3600 arch/x86/kvm/vmx/nested.c:3151
 nested_vmx_run+0x360/0x1240 arch/x86/kvm/vmx/nested.c:3864
 vmx_handle_exit+0x470/0x14f0 arch/x86/kvm/vmx/vmx.c:6820
 vt_handle_exit+0x1c/0x170 arch/x86/kvm/vmx/main.c:974
 vcpu_enter_guest arch/x86/kvm/x86.c:8577 [inline]
 vcpu_run+0x3623/0x60d0 arch/x86/kvm/x86.c:8732
 kvm_arch_vcpu_ioctl_run+0x1355/0x1de0 arch/x86/kvm/x86.c:9072
 kvm_vcpu_ioctl+0x735/0x17b0 virt/kvm/kvm_main.c:4596
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __x64_sys_ioctl+0x18e/0x210 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fbcfbba9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffd1f8b4538 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007fbcfbe35fa0 RCX: 00007fbcfbba9c99
RDX: 0000000000000000 RSI: 000000000000ae80 RDI: 0000000000000005
RBP: 00007fbcfbc3b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007fbcfbe35fa0 R15: 00007fbcfbe35fa0
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
