Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487393;
	b=3dn+XwoK0Vheuzl9urrz9xLKvxnDp1pGrqZKuG5fUwKoA+JcV/seWqbRrioNHAymTk7X
	 NtHWNgwVjK8cohgirbXlJCYchmk9Ru/oB7bQqklMNwBFmpNyEqBz1o5uttabGJrOJIAUT
	 jS8/azUo3V3e1zy9xOwUbmuxwOx4UylZwimYzpi19P8YXNAhCQ5ecP4l3P+vn3VsKqknQ
	 78BKCJw3Q7btNQvKUwMNeOK1CBUn9PD54vqVoFBHR2+ULm2JquWCD1xc3YVEyLuO72pGT
	 7zoP8Wij6oOSrFSiiWvl78gNKF+RmuTRrEPeWlBn31zCtC9AsLNF6WczjKiuW+6oQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487393;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=75udRTO2bX2vPEumeG3nw3K6m2eN7WBn3HvgA60/rjE=;
	b=jGdScqw3VWMxDRFNi+LtFRhhnuqZLIBrFiB1ZjegrcPqd1TDPYG/+EW9Ws6/bz43AATw
	 Tov/ZfmoDieTMa+/vreIFFHv3hyEX4ZRf0aTFjtIk3B0PRwsUTgUjBHqcQq3jL6940tuX
	 A1+x7fTcyJfj4BjQVdaPVVg/PxN7YvathcRS1QlXaLm+89Pak2B1dbLPdbslYvq6BIx5n
	 4camKwZg717szP8BdXuqDNqCtfEyNKozkrk8r29yjj47hMBOr14fjIHG1XESZMUxnltP6
	 comxVoFOUx5YUysDWXGWI8U3mtkG20/6G0uZKl8adnMwnF9JtfbMTMNmHMe9gbm+xQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29756606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29756606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso99835b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:49:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487392; x=1799092192;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75udRTO2bX2vPEumeG3nw3K6m2eN7WBn3HvgA60/rjE=;
        b=Oc4aH34lHI24tHhT1Qzt043P5+AWhurK/D0cXvbUYgepSt70xCw0RgDE0OvldX8hT5
         x2sqhAvpeNEle1t8BSzuYfuZVGvIb37K6ALmHvoXsGX/YlFvCxw4sQI+naHZZBXONZne
         USD5D2sOcLSnfUzFodkSjzJB8PpsxIgNgHYtQUtSyTcVCvmhxoMNjTTbH5jaqf4g82Ax
         eWxjuLDr1Vi2hiH5eIzolO/832wo/5hieVuLUY/x4cpRgbMMV+O2kq09EaTaxUa4US3h
         Qk5WDdTIPTPIb6DwIkMLiWKBsQdo0AYwh5aD7Bflqt5L9uyH9nmIptfHcqK7flzbIEax
         /IIw==
X-Forwarded-Encrypted: i=1; AL+hErGXzyNkOQCMfBmjyXB4OQ4KdWFvsGU0mD5m28ch4EWQ8mOQEYyaIGbvZ/YB9Xbu3xeVl8+ybEC+O6lNHME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuXHzxAoJ7TuDg0YcdAau5KaT3sKb0sQNaj8Lc1PRiEWWkIbNv
	iDrn7QJxVgJQg4nZLo7iwEHRpWoNwbHVRsTZt/Xu9+DK+TDHCBOiaBbt1QGfXsAFjjXj+Chp5Le
	WSDf1ywin8nNn4tGaffYZ0DH4vetx292qHczpFYgQF0V4if2YSfhVMvfyZPs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f25:b0:586:90b3:2895 with SMTP id
 5614622812f47-5899d0af1c8mr20098053b6e.51.1798487392219; Mon, 28 Dec 2026
 11:49:52 -0800 (PST)
Date: Mon, 28 Dec 2026 11:49:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32bd60.7f7ffe79.20474.0018.GAE@google.com>
Subject: [syzbot] [media?] general protection fault in mxl111sf_get_stream_config_mercury
From: syzbot <syzbot+3790c7c4b737e5e277a5@syzkaller.appspotmail.com>
To: crope@iki.fi, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab@kernel.org, mchehab@redhat.com, mkrufky@linuxtv.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:.=
.
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=3D16e4c0ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3Df305e7acae43a67=
f
dashboard link: https://syzkaller.appspot.com/bug?extid=3D3790c7c4b737e5e27=
7a5
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D1524d8ed58000=
0
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D12249f23580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/08e2b84aeac9/disk-=
902b6b93.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/ad77a2d1a340/vmlinux-=
902b6b93.xz
kernel image: https://storage.googleapis.com/syzbot-assets/83f84d5537ea/bzI=
mage-902b6b93.xz

The issue was bisected by AI to:

commit e48b2a68617cfb7881e1c5e420e1a992b1e60e89
Author: Antti Palosaari <crope@iki.fi>
Date:   Tue Jun 5 02:15:26 2012 +0000

    [media] dvb_usb_v2: frontend switching changes

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D233c01b4-5242-4e5=
1-87fe-df166dcbab59

AI-generated root cause summary:
In `drivers/media/usb/dvb-usb-v2/dvb_usb_core.c`, `dvb_usb_start_feed()` pa=
sses
an invalid `struct dvb_frontend *` (`NULL` under this `# CONFIG_DVB_NET is =
not
set` config) to `d->props->get_stream_config()`, causing
`mxl111sf_get_stream_config_mercury()` to dereference `fe->id` at offset
`0x508`. Two missing invariants in `dvb_usb_core.c` produce this exact cras=
h
signature: (1) `dvb_usbv2_adapter_init()` calls
`dvb_usbv2_adapter_dvb_init()`=E2=80=94exposing `/dev/dvb/adapterN/demux0` =
via
`dvb_dmxdev_init()`=E2=80=94before `dvb_usbv2_adapter_frontend_init()` sets
`adap->active_fe =3D -1`, leaving `adap->active_fe =3D=3D 0` (from `kzalloc=
_obj`) with
`adap->fe[0] =3D=3D NULL`; and (2) `dvb_usb_start_feed()` checks `adap->act=
ive_fe =3D=3D
-1` without holding a lock shared with `dvb_usb_fe_sleep()`, never checks
`ADAP_SLEEP`, and reloads `adap->active_fe` after the compiler barrier in
`set_bit(ADAP_STREAMING, ...)`, allowing an out-of-bounds read of `adap->fe=
[-1]`
(which reads `adap->dvb_net.dvbdev =3D=3D NULL` when `CONFIG_DVB_NET` is di=
sabled,
or `remove_mutex.wait_list.prev` when `CONFIG_DVB_NET=3Dy`).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D3790c7c4b=
737e5e277a5

AI patch candidate, your feedback is welcome:
media: dvb-usb-v2: fix active_fe init order and state races
https://lore.kernel.org/all/e23894f1-7015-48fa-8d93-5fef907aa7b4@mail.kerne=
l.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+3790c7c4b737e5e277a5@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: e48b2a68617c ("[media] dvb_usb_v2: frontend switching changes")

Oops: general protection fault, probably for non-canonical address 0xdffffc=
00000000a1: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000508-0x000000000000050f]
CPU: 1 UID: 0 PID: 5683 Comm: syz-executor411 Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
RIP: 0010:mxl111sf_get_stream_config_mercury+0x3e/0xcd0 drivers/media/usb/d=
vb-usb-v2/mxl111sf.c:1264
Code: 49 89 ff 49 bd 00 00 00 00 00 fc ff df e8 9a 10 5d f9 0f 1f 44 00 00 =
e8 90 10 5d f9 49 81 c7 08 05 00 00 4c 89 f8 48 c1 e8 03 <42> 0f b6 04 28 8=
4 c0 0f 85 6d 05 00 00 45 8b 3f 4c 89 ff 48 c7 c6
RSP: 0018:ffffc9000206fb28 EFLAGS: 00010202
RAX: 00000000000000a1 RBX: ffffc9000206fbc0 RCX: 0000000000000000
RDX: ffffc9000206fbc0 RSI: ffff8880310e8a19 RDI: 0000000000000000
RBP: ffffc9000206fc38 R08: 0000001800060502 R09: 0000000100000c00
R10: 0000001800060502 R11: ffffffff886d83d0 R12: dffffc0000000000
R13: dffffc0000000000 R14: ffff8880310e8a19 R15: 0000000000000508
FS:  0000555572f27400(0000) GS:ffff888123236000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fa29a531ec8 CR3: 0000000079b6e000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 dvb_usb_start_feed+0x35c/0xc70 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c=
:271
 dmx_ts_feed_start_filtering+0x129/0x220 drivers/media/dvb-core/dvb_demux.c=
:747
 dvb_dmxdev_start_feed drivers/media/dvb-core/dmxdev.c:658 [inline]
 dvb_dmxdev_filter_start+0x434/0x10d0 drivers/media/dvb-core/dmxdev.c:769
 dvb_demux_do_ioctl+0x48b/0x540 drivers/media/dvb-core/dmxdev.c:1099
 dvb_usercopy+0x199/0x2e0 drivers/media/dvb-core/dvbdev.c:996
 dvb_demux_ioctl+0x29/0x40 drivers/media/dvb-core/dmxdev.c:1208
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb9803abcf9
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 =
48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffc92769938 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007fb9803abcf9
RDX: 0000200000000680 RSI: 0000000040146f2c RDI: 0000000000000004
RBP: 00000000000f4240 R08: 0000000000000000 R09: 0000000000000009
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc92769ab8
R13: 0000000000000002 R14: 00007ffc92769960 R15: 00007ffc92769950
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:mxl111sf_get_stream_config_mercury+0x3e/0xcd0 drivers/media/usb/d=
vb-usb-v2/mxl111sf.c:1264
Code: 49 89 ff 49 bd 00 00 00 00 00 fc ff df e8 9a 10 5d f9 0f 1f 44 00 00 =
e8 90 10 5d f9 49 81 c7 08 05 00 00 4c 89 f8 48 c1 e8 03 <42> 0f b6 04 28 8=
4 c0 0f 85 6d 05 00 00 45 8b 3f 4c 89 ff 48 c7 c6
RSP: 0018:ffffc9000206fb28 EFLAGS: 00010202
RAX: 00000000000000a1 RBX: ffffc9000206fbc0 RCX: 0000000000000000
RDX: ffffc9000206fbc0 RSI: ffff8880310e8a19 RDI: 0000000000000000
RBP: ffffc9000206fc38 R08: 0000001800060502 R09: 0000000100000c00
R10: 0000001800060502 R11: ffffffff886d83d0 R12: dffffc0000000000
R13: dffffc0000000000 R14: ffff8880310e8a19 R15: 0000000000000508
FS:  0000555572f27400(0000) GS:ffff888123236000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffc4dc22120 CR3: 0000000079b6e000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	49 89 ff             	mov    %rdi,%r15
   3:	49 bd 00 00 00 00 00 	movabs $0xdffffc0000000000,%r13
   a:	fc ff df
   d:	e8 9a 10 5d f9       	call   0xf95d10ac
  12:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  17:	e8 90 10 5d f9       	call   0xf95d10ac
  1c:	49 81 c7 08 05 00 00 	add    $0x508,%r15
  23:	4c 89 f8             	mov    %r15,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	42 0f b6 04 28       	movzbl (%rax,%r13,1),%eax <-- trapping instruct=
ion
  2f:	84 c0                	test   %al,%al
  31:	0f 85 6d 05 00 00    	jne    0x5a4
  37:	45 8b 3f             	mov    (%r15),%r15d
  3a:	4c 89 ff             	mov    %r15,%rdi
  3d:	48                   	rex.W
  3e:	c7                   	.byte 0xc7
  3f:	c6                   	.byte 0xc6


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
