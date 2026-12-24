Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082200;
	b=EdSNuz/wUp15aYyxtxE5h1/3jvcQX/xEYE/6t45aSADMLk/6X1KKm5JvjcFm6nEvaSiv
	 mQmjTxNUMOaaNhD6nikOhqPdO68KZom8c3fXSprTruEv/klMgkT2Pt6pkC69avsqS6mX0
	 Alu3XVKd2+43NPJzETZBwZxS4p0CN80VgAqxE+RuedZWtzEOnERfzXWCSC1JUneutRoJf
	 JM5cb6V1vConmbkwMIr9kA/0CzmUdxsXKzh7xHoiO7TV31HyVTpboxQfcde1/4B1tM90l
	 GkW/pnf0XHMoF9+k/+Eibbg3FnuoDCOzdap6fuouUJRZa4dz22AqkI7W2APICOZfO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082200;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=v+nNSaAtOiXneDZboOR0rTJJ8tI9uDP+Ztk9ZOyeagc=;
	b=vybEccGARSEtYKDK2bx71UlPnjLZDtEaeO08mAb0uARzItwniVCP3fykqx/sVF/oP/fi
	 CpOwt5jUsEI0HP+QWEGjCoz0HD+x1OcXZNsRY2CYUMd6b/BENhNmPWEaLVnaj1WleqVWg
	 P5IznJByLCYas9VuRD8ngb+M4u6u8AKCi0e3XazALy2rE6X38QAmzbF1ObXkTuDFDf7uz
	 2uAQJZ5dSSx1LiID3OiXPOPuaTrvo8VyrRvDLXov30AtkwgmMJa5i9GTxstFXfZD/+ERi
	 TYLgw0Mn/jQue0CMBhMxOVj7OANSV/T/YjC5Q/Pyi7i/TWsZ5yTJ//epX9reWVDllpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FED8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f046962e9so1513458b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:16:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082199; x=1798686999;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v+nNSaAtOiXneDZboOR0rTJJ8tI9uDP+Ztk9ZOyeagc=;
        b=QXFpBUaKj7Gl2HutxervUgh/jUp5NvX3ZBkaMF6y0l/o12PAM3hFPhXRNxs90KXtCE
         MXFSgF2gNbOSADhy9/WNZrnfoqmDg0kc2LH0dQw5ljny9fA4A1ER9VOQY2op5MqrBKBe
         ob6HWqUCXauUcsWXRHZA3UO+fFV5eVXgsOHWGsrjGgxe/imcOWm8YugowWZBLFviFacD
         88+nn8uMQLywur4A7BLeZE9PDxTDoIOr63DWcyGYg/Yk+xy/W9pRSskxHOnbtLNki8Ao
         Godlijtg5Wombztc1uX41nFvtHtBIvodu9siXqjCfvvTzYOFFnaRjozeGwlHibA2zGpZ
         LdoA==
X-Forwarded-Encrypted: i=1; AL+hErFrQkGX/JtQiV79fhaVGZrNtwqT79a8X04OX9R0DffbbUUzfdw7ct1EUU1pSxum9a3k6bzKVg1sYXUd5FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMs2Vcft9GdQSb7Kl86wHgqBiU+fRXhOHzyW8/91vzjKAJ9Q09
	VPUYoAXalo36s4OJaI0qeAPQSTrmfKWCKP0FlNDuljsiepdU7QwgzsLWKPx1sg/oLDM1qqSpU1U
	0t4JC6ZJKV++CnzHhUvH+LBtM8tT94w5IIdYp8qCqw1GRmJYV3zaX7WJRLhg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2210:b0:574:93c0:5aea with SMTP id
 5614622812f47-5899ebcc51fmr6119918b6e.63.1798082199585; Wed, 23 Dec 2026
 19:16:39 -0800 (PST)
Date: Wed, 23 Dec 2026 19:16:39 -0800
In-Reply-To: <6b2c3ba4.eb87b31e.378437.0014.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c8e97.649a30c8.2d8e6e.052c.GAE@google.com>
Subject: Re: [syzbot] [udf?] WARNING in __udf_add_aext (4)
From: syzbot <syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com>
To: jack@suse.com, jack@suse.cz, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=10450d83580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b16324d7008ca785
dashboard link: https://syzkaller.appspot.com/bug?extid=ef4f93af2ebe8e099af3
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11076583580000

AI-generated root cause summary:
When following an EXT_NEXT_EXTENT_ALLOCDESCS pointer to an indirect allocation
extent descriptor (struct allocExtDesc), udf_next_aext() reads the block with
raw sb_bread() without validating the descriptor tag, confirming
lengthAllocDescs is a multiple of the descriptor size (adsize), or rejecting
early zero-length terminator entries. udf_current_aext() only checks that
sizeof(struct allocExtDesc) + lengthAllocDescs does not overflow or exceed
epos->bh->b_size, then returns 0 (EOF) without advancing epos->offset if either
trailing bytes smaller than adsize exist or an entry has extLength == 0. On a
crafted UDF image, udf_insert_aext() exits its loop on EOF and calls
udf_add_aext() -> __udf_add_aext(), violating the invariant
le32_to_cpu(aed->lengthAllocDescs) == epos->offset - sizeof(struct allocExtDesc)
and triggering the WARN_ON at fs/udf/inode.c:2143-2144. Furthermore,
__udf_add_aext() does not return an error after the warning and unconditionally
increments aed->lengthAllocDescs by adsize, allowing it to grow past the buffer
size and corrupt metadata.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ef4f93af2ebe8e099af3

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com

------------[ cut here ]------------
le32_to_cpu(aed->lengthAllocDescs) != epos->offset - sizeof(struct allocExtDesc)
WARNING: fs/udf/inode.c:2151 at __udf_add_aext+0x52b/0x6e0 fs/udf/inode.c:2150, CPU#0: syz-executor654/5675
Modules linked in:
CPU: 0 UID: 0 PID: 5675 Comm: syz-executor654 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__udf_add_aext+0x52b/0x6e0 fs/udf/inode.c:2150
Code: 81 c4 48 ff ff ff 4c 89 e6 e8 71 81 ee fe 31 c0 48 83 c4 28 5b 41 5c 41 5d 41 5e 41 5f 5d e9 4c 12 a4 08 cc e8 d6 f0 37 fe 90 <0f> 0b 90 e9 0d fc ff ff e8 c8 f0 37 fe 90 0f 0b 90 e9 5f fd ff ff
RSP: 0018:ffffc9000cbcf4a0 EFLAGS: 00010293
RAX: ffff88803eec4b80 RBX: dffffc0000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000009 RDI: 0000000000000008
RBP: 1ffff92001979ecb R08: ffff88803eec4b80 R09: 0000000000000002
R10: 0000000000000001 R11: 0000000000000000 R12: 0000000000000008
R13: 0000000000000009 R14: ffffc9000cbcf650 R15: ffffc9000cbcf658
FS:  0000555566add400(0000) GS:ffff88808a733000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055b62d4161f0 CR3: 000000003f5ed000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 udf_add_aext fs/udf/inode.c:2208 [inline]
 udf_insert_aext fs/udf/inode.c:2397 [inline]
 udf_update_extents fs/udf/inode.c:1219 [inline]
 inode_getblk fs/udf/inode.c:936 [inline]
 udf_map_block+0x33f1/0x4240 fs/udf/inode.c:390
 __udf_get_block+0x52/0x250 fs/udf/inode.c:474
 __block_write_begin_int+0x6c1/0x1930 fs/buffer.c:2043
 block_write_begin+0x8d/0x120 fs/buffer.c:2157
 udf_write_begin+0x118/0x270 fs/udf/inode.c:257
 generic_perform_write+0x359/0x9e0 mm/filemap.c:4426
 udf_file_write_iter+0x2e8/0x6c0 fs/udf/file.c:112
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_pwrite64 fs/read_write.c:779 [inline]
 __do_sys_pwrite64 fs/read_write.c:787 [inline]
 __se_sys_pwrite64 fs/read_write.c:784 [inline]
 __x64_sys_pwrite64+0x210/0x2c0 fs/read_write.c:784
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb77027c2b7
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffc815f1c30 EFLAGS: 00000202 ORIG_RAX: 0000000000000012
RAX: ffffffffffffffda RBX: 0000555566add400 RCX: 00007fb77027c2b7
RDX: 0000000000000001 RSI: 00007ffc815f1c8f RDI: 0000000000000003
RBP: 00007ffc815f1c90 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: 00007ffc815f1cd0 R14: 00007fb7702b8e06 R15: 00007fb7702b8e33
 </TASK>
