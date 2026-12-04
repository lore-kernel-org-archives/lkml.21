Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371105;
	b=rZYYm9Nf4iV8hgGJzIPlk58SsqHBIu5nOM6WhtEhbviadG63599mvrZJBN+WEULAciiN
	 fa5PO/2086AW9VIB8bjDOqIHq4pinltvT/u+YvmFBH8VLk9yF7O3LyqzkAUse1/VsT/8v
	 QyggfxQSW2g76TB6rkgJS/J/k7iah5CLgmU2ExcSVtDdTJMRt7jpaCQgGMDXgPnrtkmpA
	 M/Yx9uzgpiDJRmMuJrU/OilI3W3hzs3SyxHKa34gMy3AgB8Dm+e4rtFUCbrn8rX8Ue+o/
	 sQ2+UtJGbYj+xLoDcd4KJFoeHkZ27iaV8G+fFpo9g7FTN5yvvp04wWeY7i0nLvvVlXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
	b=oyQRuLkoVRn6igUFZ0cgtN2GGQrscqWWlGQs7jUn0Gb4aL+69+qanpS1KEOf5Sjy5/EK
	 gnqnYDkI77ggFKqJ2eV3X8vATm3LWoSFK88VYoCtOTcMiaaZY4Ut+vu2Q2J5Ea/sh8ZaN
	 ox3Ak+s4HTiPtL9FBzkHjcsUldkmL5+GLqrXMvmbBDQ+aDTwI/M2Qpiweg+MqPuWle5/t
	 lPGP7V8hpdCYQ/Ez1UB8T4o1a7a+NbXyBRqfywT0+ZdP1qDXMTWnrvTZwa1wgmubj14HE
	 m8Tu7wK/LQ3JTTyfX5TCGNE3q1tU00VxPLTgObMzFzMDMfxmDVQ2fWnq+zbcZ648CLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D740D606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D740D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-83edc5c5ae9so836731a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371104; x=1796975904;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
        b=IoLzla1zPNNbX6oQLl1sU5nOMGVEQuatcbSdce3jS9RFNnn62/H8qXgb8qbH7oPu74
         2YqDjPs0dXNyYfAwdvwT56vFLvndSFX1qVVmbqdlwh+vhwu8sxhoXJhFdgasZXEJl0gb
         h9xcrOScDIs7hA8ZsftqFL8trLfpDxNJJfz88xQx10VhCSZvlAek6MArrXcmFLiMKdre
         GmCrvDTEciq0Wi/8HINoUg4wMob1johYGn5gIO7DZFVQSMM4kZmCa5XxPAa18CdIT3IZ
         7Que6wFABMy+cCvIuoFj7l/PKQ2JMoUix93nItsX64C8s6Mzs+fzP+ZqX7Nv3MHeOwlf
         2oeg==
X-Forwarded-Encrypted: i=1; AL+hErETKoBehU1XYRLh8qEnRu2mFqmYTjiJgvBnyI4ncYm8rPCsStOa6h5C4QaeWFvsQlc3RvTBIl/r2SclFTs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b1D/ZWthMvNplSZWRi9Wr4rZnWKmhEhIGWoKPfw3waFZa6fMt
	iytZLZCiGyewHb3H6WoflkzpN7Km6p+neOX24ESmLHb/Yv+mp6pehRVhLx2kjEOGH8e8k279nnL
	G9+Zdugy59xfFfZ07Nt/h76q7IQiHjIiWYT3IhYE8MyK4q8XjM0/Sn7ryBsI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1355:b0:71a:e9eb:6b9b with SMTP id
 006d021491bc7-71bf20389cdmr889288eaf.21.1796371103795; Thu, 03 Dec 2026
 23:58:23 -0800 (PST)
Date: Thu, 03 Dec 2026 23:58:23 -0800
In-Reply-To: <20261127201221.434876-1-vschneid@redhat.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b12729f.22b41460.29d412.0206.GAE@google.com>
Subject: [syzbot ci] Re: x86: Quiesce text_poke() IPIs
From: syzbot ci <syzbot+cia4131912edb0a737@syzkaller.appspotmail.com>
To: acme@kernel.org, akpm@linux-foundation.org, ardb@kernel.org, arnd@arndb.de, 
	boqun.feng@gmail.com, bp@alien8.de, dan.beimborn@qube-rt.com, 
	dan.carpenter@linaro.org, dave.hansen@linux.intel.com, davem@davemloft.net, 
	dwagner@suse.de, frederic@kernel.org, hpa@zytor.com, jannh@google.com, 
	jbaron@akamai.com, joelagnelf@nvidia.com, josh@joshtriplett.org, 
	jpoimboe@kernel.org, juri.lelli@redhat.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, luto@kernel.org, masahiroy@kernel.org, 
	mathieu.desnoyers@efficios.com, mgorman@suse.de, mingo@redhat.com, 
	mtosatti@redhat.com, neeraj.upadhyay@kernel.org, nsaenzju@redhat.com, 
	oleg@redhat.com, pak-hung.chiu@qube-rt.com, paulmck@kernel.org, 
	pbonzini@redhat.com, peterz@infradead.org, ptesarik@suse.com, 
	riel@surriel.com, rostedt@goodmis.org, samitolvanen@google.com, 
	shenhan@google.com, sshegde@linux.ibm.com, tglozar@redhat.com, 
	tglx@linutronix.de, urezki@gmail.com, vschneid@redhat.com, 
	williams@redhat.com, x86@kernel.org, ypodemsk@redhat.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v10] x86: Quiesce text_poke() IPIs
https://lore.kernel.org/all/20261127201221.434876-1-vschneid@redhat.com
* [PATCH v10 01/10] objtool: Make validate_call() recognize indirect calls to pv_ops[]
* [PATCH v10 02/10] objtool: Flesh out warning related to pv_ops[] calls
* [PATCH v10 03/10] objtool: Always pass a section to validate_unwind_hints()
* [PATCH v10 04/10] x86/retpoline: Make warn_thunk_thunk .noinstr
* [PATCH v10 05/10] jump_label: Add annotations for validating .entry.text key usage
* [PATCH v10 06/10] objtool: Add .entry.text validation for static branches
* [PATCH v10 07/10] x86/jump_label: Add ASM support for static_branch_likely()
* [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
* [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
* [PATCH v10 10/10] context_tracking,x86: Quiesce kernel text patching IPIs when tracking CR3 switches

and found the following issue:
kernel BUG in __jump_label_patch

Full report is available here:
https://ci.syzbot.org/series/651c9101-68db-46a5-b059-311fa83b60a7

***

kernel BUG in __jump_label_patch

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      8f6626bd6594a78f454d02b27b74a580c890cab9
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/01c55802-5740-48e7-808d-688d28aa40a0/config
syz repro: https://ci.syzbot.org/findings/a1c67c82-9f1a-4b7e-9892-508e04625c0b/syz_repro

jump_label: Fatal kernel bug, unexpected op at ceph_parse_fsid+0x90/0x490 [ffffffff8ba66480] (e9 41 03 00 00 != 0f 1f 44 00 00)) size:5 type:1
------------[ cut here ]------------
kernel BUG at arch/x86/kernel/jump_label.c:73!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 5891 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 arch_jump_label_transform_queue+0x69/0x110 arch/x86/kernel/jump_label.c:137
 __jump_label_update+0x189/0x370 kernel/jump_label.c:513
 static_key_enable_cpuslocked+0x128/0x240 kernel/jump_label.c:210
 static_key_enable+0x1a/0x20 kernel/jump_label.c:223
 ddebug_change lib/dynamic_debug.c:255 [inline]
 ddebug_exec_query lib/dynamic_debug.c:561 [inline]
 ddebug_exec_queries+0xfdf/0x1eb0 lib/dynamic_debug.c:587
 ddebug_proc_write+0x50/0xd0 lib/dynamic_debug.c:1022
 full_proxy_write+0x127/0x1f0 fs/debugfs/file.c:389
 vfs_write+0x296/0xba0 fs/read_write.c:685
 ksys_write+0x150/0x270 fs/read_write.c:739
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3721fa9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f3722e14028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f3722235fa0 RCX: 00007f3721fa9b59
RDX: 0000000000000012 RSI: 00002000000001c0 RDI: 0000000000000003
RBP: 00007f372203a18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f3722236038 R14: 00007f3722235fa0 R15: 00007fff9559e388
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
