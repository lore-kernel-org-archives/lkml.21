Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=bP2ALRywqw0TZy3iWNrCiEz2dWsZ7mN/ofnCvIonaD+GDYLhuPeFaX+aH0D7WsQFRiW0
	 1jpHmS/uBvQpcCi6YgRSenlFiXBpAXnG+qvX2UZ/oHLVGNZcUx/i9FYMirUqSsDMf38pY
	 VMJnLFCZPH+HLLTU8A2dyXPEG6BIQvVUMCCXWwffsmbYEcXRtvHwS/5wa3o2AimtuIe1e
	 7hFo4SSUPWoaRTwaDjlSXx/ToeSG0x5GShNhrbpLK9KivLFOOcXEuLaRv+rE/h+J0kaMQ
	 iECwn/XwaaK8Kvx3dvZ7zRBd5TvplWYickmHe2n0S12boWfEaS1QwSzgVKSwrnBbQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=uQ7WTQ9hx3F4eCyY9hNWrdC7baJSTMB8Ewz8oI2MPlc=;
	b=ZEeqyYtBIRJN0TBuGGaVZTVz8x56mXNN56jPxqgH7FBEl4tGiEcSGIMvoHTFrqTAUzf1
	 bsJ6QEQN8sUyUqAI3kZj5Pj2M2dUJ4RF0jtaVNFdo5Hj7GsKstBascGAKTMKKMnb6LUeV
	 D+FbVEmuIJkLYuEcXDrr5SZPw4OkqdVP3Ori/xJ4XEhRnW1Z3rlu1pQxqh/a4yjK9B0+U
	 uL+7rQq101kW4P/k2a9rDOQE+0VxaaU/a1eK161Wl83wbBDfmV2219PgNxmGN7a+sA+uO
	 9aPuvRBa+XMWzG8kCvmVTPu5r6Kk0K0YgbJIhMHtleCtU+kNfNWmTsf0cg28QP4Kshg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3A5606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5735cd94235so2624241b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQ7WTQ9hx3F4eCyY9hNWrdC7baJSTMB8Ewz8oI2MPlc=;
        b=RDBsIOEAkv37yjPLbdjGTqHLFgVfPm1+yE0KPTsIx6/qhoEfoPfIi7xFFl/Nd+1Y+j
         ihjz3vGDX7+BQtO3hYSx3CdQTA0QFSqZFVnECk8G9oyEySd/WMBTXU0+OWm1Tn+RzSWN
         b5QZPNCYl/3epQo/xeLQyzyaelwJeOOZ4L4vP6Hq/v0+6yZ5mfykkjADTUm5UGIxeDF3
         UZNhKiHZiHHAaou9RoiWQXlaWfu1tTruLnk1fQAk14q8CTHeiLcApwXaSTNyV3H3kQxG
         dABm2hKio4jH20+0R+MmKxMQruSR0Zx+WpQFRX+Yc6cD8M9AZP/UKxfPSr8oJjnVo3NI
         DDiw==
X-Forwarded-Encrypted: i=1; AL+hErFDh2KhVAY6GN5OkL/mSEsLrGlmWcMsf40V9xDs1Q448fpVguXC9rVHxU8LG0SobKkIu9ka5A/CXmRnRug=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y9iizqS5SfafKiLDNPqpR7ZLVW0Ne+Nkwx5+6Z7j+OjLat0qY
	FqLQmJQfiAB8QYL2+HmUiTplwGvjkmHFTKtObAZ8K2OW9PkRQ6hTybL2Yj7BjDdBA3P5s90vaTM
	xs75wgUAV41nU180nDVE3qgtTCtHpmIA/vKW3x1ueh2xG7yswhrVJBzfFK5w=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2204:b0:57e:b6f5:3ebb with SMTP id
 5614622812f47-57fe97cdbfdmr6755804b6e.6.1797194025446; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01b0.GAE@google.com>
Subject: [syzbot] Monthly fs report (Dec 2026)
From: syzbot <syzbot+liste7e8001801d9d65bdbe8@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello fs maintainers/developers,

This is a 31-day syzbot report for the fs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/fs

During the period, 0 new issues were detected and 0 were fixed.
In total, 30 issues are still open and 651 have already been fixed.
There are also 26 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  15735   Yes   VFS: Busy inodes after unmount (use-after-free) (4)
                   https://syzkaller.appspot.com/bug?extid=d569e274f46ca86f78fa
<2>  12574   Yes   KASAN: use-after-free Read in hpfs_get_ea
                   https://syzkaller.appspot.com/bug?extid=fa88eb476e42878f2844
<3>  8844    Yes   INFO: task hung in __iterate_supers
                   https://syzkaller.appspot.com/bug?extid=b10aefdd9ef275e9368d
<4>  2010    Yes   INFO: task hung in lookup_slow (3)
                   https://syzkaller.appspot.com/bug?extid=7cfc6a4f6b025f710423
<5>  181     Yes   INFO: task hung in vfs_coredump (2)
                   https://syzkaller.appspot.com/bug?extid=6ed94e81a1492fe1d512
<6>  80      Yes   UBSAN: shift-out-of-bounds in befs_check_sb
                   https://syzkaller.appspot.com/bug?extid=fc26c366038b54261e53
<7>  47      Yes   KASAN: slab-use-after-free Read in lockref_get (2)
                   https://syzkaller.appspot.com/bug?extid=227dbc9afd022922d624
<8>  31      Yes   INFO: task hung in writeback_iter (3)
                   https://syzkaller.appspot.com/bug?extid=1e3ff4b07c16ca0f6fe2
<9>  11      Yes   KASAN: use-after-free Read in hpfs_count_dnodes
                   https://syzkaller.appspot.com/bug?extid=7d1563afac6cb196a444
<10> 8       No    possible deadlock in uvcg_format_bma_controls_store
                   https://syzkaller.appspot.com/bug?extid=50560f9ba016e97e2023

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
