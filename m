Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407229;
	b=YEDzZwqczEZBWdZa2AvMhnEctRinnMbAfqmSRUOyHhT4vjuyIoWOtuJGwqzHPMgMnDqW
	 cZFfNkt9OQ613jIwfQyM3tZiqWuBjMDMdy2oHqM+ywORTIz7Le1HuZfzVRnVadFUpCwc1
	 d4tcbrQWMUmMMcjUMTz2+pLhq3tHUgGJTXrgz8N9OJz5kf5m2SLgcPoFs6klI53YAp/Kf
	 7wztXPS2uxgwXAa4u505AG3awvk1Nnlre0qIOf63kfg9gUoif7mZzDs36u8eK8NbWnr5h
	 7iLKAzbdWt65aV9NZ/fxrEyGgRWeWASWm50NLmGIPoPwOaBc2tmQJAhs6wbCarxnnGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407229;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=Z3dpJalYLX84SoFUxVUuvVo6Be4IYaPdXPsK37UAu6g=;
	b=fPjSwK6DIr9Aq/KU837r+VqkxF5swN+thtjM/8KWVn/pd52C5wHHq80gd1GbRIKK0A9r
	 hYRpJN45ZaDrCTjxr9vfWuByLiUr6kaNa5U3p9Z+NwT46Jmjieww0psiuvuzUGZl71dJi
	 0xkxcm4xp1lDjx0xkv/78TyqshNSsULhewHOY/Ij31bv7D0zYg0WAyEipx1z+lLBi4qAa
	 KOmi+K/qnjBOmOekrkqqH3/T9aPn2kixAjCHUqc6LD5UW5A2rIPAtetJOSwsmVLweLwmi
	 3zN8js/TbXPGZ6tinW5KcBhNwNHF+NgXjALj9EsC7QxTNoVI6UgOg1TtXWzZjTnLonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572E1606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-5866c498471so377261b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:33:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407228; x=1799012028;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3dpJalYLX84SoFUxVUuvVo6Be4IYaPdXPsK37UAu6g=;
        b=uZKsOvsaXV44uFD1Ptl6YVUJJ6rihPcQBeUpg5WZDvk13DJ/WAG59iwv+JxJPGbAqC
         +wejp7/56XYRSIRMYoorV6e9KtCvXpLk11j3dXPCFE07SmzKRVqh+caa3VfbwMBcAtKS
         OzJqjsW6tE6W4pmyFCMQnjCLGBNvyo8LdS6mdIpASV8VYwvhbmiz3lSAM82MIOBHS7WU
         N83LVLXq/u2m/yXDWHWjWgU+8/p5zaJuQpJN/qKPtqjgBVtfWicWlbWAAa05RB9woUjx
         18EVVhQwPPCjKB7Cb5HfAFz9a4+QM3V1knqf5nUcmA7lSzg5MEl/iri04gcKE9nRCj2L
         IJSw==
X-Forwarded-Encrypted: i=1; AL+hErGJ5tuqlyXrI/haLPHOhMr5N3bSdKhr/9JuDlCtjmZ7iwMtQmBvHLIOuwYKCj62HDVdlHqHXHc4Agz+Qx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5VHB2iwQQ1iFAICWvo47Kb1/UeH9BPEH/PWdEy52ZVgYCnM0N
	MwRaCwapiIvVR9FlN03fcIAaFQmiv85AIjVMjCCZorhc3ZD2SXStJVhYDcBGs0rZoLOzTV42uGv
	LviR9DFXXDZWTA5pui6FkvpjKngpjF8BI7j2Q2fMetPZMoaTKtrSdiq5uX2c=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2f18:b0:564:1e9c:1a64 with SMTP id
 5614622812f47-5899d4b8533mr15864025b6e.16.1798407228357; Sun, 27 Dec 2026
 13:33:48 -0800 (PST)
Date: Sun, 27 Dec 2026 13:33:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31843c.c835f8c0.2fdb71.0024.GAE@google.com>
Subject: [syzbot] [bluetooth?] possible deadlock in rfcomm_security_cfm (2)
From: syzbot <syzbot+2e5ea27e2f2c17b24e51@syzkaller.appspotmail.com>
To: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, luiz.von.dentz@intel.com, marcel@holtmann.org, 
	mikhail.v.gavrilov@gmail.com, nicoyip.dev@gmail.com, suunj1331@gmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel..=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D13ed9773580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D39b9a3d735fff91=
e
dashboard link: https://syzkaller.appspot.com/bug?extid=3D2e5ea27e2f2c17b24=
e51
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Deb=
ian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98f=
ce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/89dbbe127aa3/vmlinux-=
a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6146c68b2d1a/bzI=
mage-a79543c1.xz

The issue was bisected by AI to:

commit 759c185d0bbdb131357408f50b8735e04ed3caff
Author: Chengfeng Ye <nicoyip.dev@gmail.com>
Date:   Sat Aug 22 16:43:41 2026 +0000

    Bluetooth: RFCOMM: serialize security confirmation handling

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D52dc347a-ca62-4e3=
7-b959-a4f6997789a5

AI-generated root cause summary:
Lockdep detects a circular locking dependency `rfcomm_mutex -> &hdev->lock =
->
hci_cb_list_lock -> rfcomm_mutex`. The established order `hdev->lock ->
hci_cb_list_lock -> rfcomm_mutex` is created by `hci_rx_work()` handling
`hci_remote_features_evt()`/`hci_encrypt_change_evt()` under `hdev->lock`,
calling `hci_connect_cfm()`/`hci_encrypt_cfm()` under `hci_cb_list_lock`, a=
nd
invoking `rfcomm_security_cfm()` which acquires `rfcomm_mutex`. The reverse=
 edge
`rfcomm_mutex -> &hdev->lock` is recorded when `rfcomm_process_sessions()` =
holds
`rfcomm_mutex` across `rfcomm_session_del()` -> `sock_release()`, dropping =
the
last L2CAP/HCI connection and host device references so that `bt_host_relea=
se()`
calls `hci_release_dev()`, which acquires `hci_dev_lock(hdev)` during final
teardown right before `kfree(hdev)`. Because `hci_release_dev()` runs only =
after
`hci_unregister_dev()` has removed and closed the device, disabled all its
works, dropped its refcount to zero, and destroyed its workqueues, no legit=
imate
concurrent holder of that `hdev->lock` can exist=E2=80=94making the reporte=
d cycle a
lockdep false positive caused by locking `hdev->lock` unnecessarily during =
final
destruction and holding `rfcomm_mutex` across `sock_release()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D2e5ea27e2=
f2c17b24e51

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+2e5ea27e2f2c17b24e51@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 759c185d0bbd ("Bluetooth: RFCOMM: serialize security confirmation ha=
ndling")

hci0: status 0x00
conn ffff888056dd5800 status 0x00 encrypt 0
conn ffff888054a6c000 status 0x00 encrypt 0x00
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     =20
------------------------------------------------------
kworker/u34:3/5795 is trying to acquire lock:
ffffffff923f9c40 (rfcomm_mutex){+.+.}-{4:4}, at: rfcomm_security_cfm+0x3f/0=
x4b0 net/bluetooth/rfcomm/core.c:2304

but task is already holding lock:
ffffffff923cb880 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_encrypt_cfm includ=
e/net/bluetooth/hci_core.h:2402 [inline]
ffffffff923cb880 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_conn_enc_key_size_=
set+0x2f2/0x12a0 net/bluetooth/hci_event.c:792

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (hci_cb_list_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       hci_connect_cfm include/net/bluetooth/hci_core.h:2316 [inline]
       hci_remote_features_evt+0x623/0xc20 net/bluetooth/hci_event.c:4147
       hci_event_func net/bluetooth/hci_event.c:8866 [inline]
       hci_event_packet+0x8e9/0xcd0 net/bluetooth/hci_event.c:8917
       hci_rx_work+0x6ea/0x10c0 net/bluetooth/hci_core.c:4327
       process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
       process_scheduled_works kernel/workqueue.c:3606 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #1 (&hdev->lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       hci_release_dev+0x160/0x630 net/bluetooth/hci_core.c:2915
       bt_host_release+0x6b/0xb0 net/bluetooth/hci_sysfs.c:100
       device_release+0xd2/0x270 drivers/base/core.c:2658
       kobject_cleanup lib/kobject.c:689 [inline]
       kobject_release lib/kobject.c:720 [inline]
       kref_put include/linux/kref.h:65 [inline]
       kobject_put+0x1f7/0x640 lib/kobject.c:737
       put_device+0x1f/0x30 drivers/base/core.c:3908
       device_release+0xd2/0x270 drivers/base/core.c:2658
       kobject_cleanup lib/kobject.c:689 [inline]
       kobject_release lib/kobject.c:720 [inline]
       kref_put include/linux/kref.h:65 [inline]
       kobject_put+0x1f7/0x640 lib/kobject.c:737
       put_device+0x1f/0x30 drivers/base/core.c:3908
       hci_conn_put include/net/bluetooth/hci_core.h:1763 [inline]
       l2cap_conn_free net/bluetooth/l2cap_core.c:2058 [inline]
       kref_put include/linux/kref.h:65 [inline]
       l2cap_conn_put net/bluetooth/l2cap_core.c:2071 [inline]
       l2cap_chan_destroy net/bluetooth/l2cap_core.c:510 [inline]
       kref_put include/linux/kref.h:65 [inline]
       l2cap_chan_put+0x352/0x3f0 net/bluetooth/l2cap_core.c:537
       l2cap_sock_release+0x1dd/0x280 net/bluetooth/l2cap_sock.c:1630
       __sock_release net/socket.c:733 [inline]
       sock_release+0x91/0x1c0 net/socket.c:761
       rfcomm_session_del.isra.0+0x16b/0x250 net/bluetooth/rfcomm/core.c:78=
2
       rfcomm_process_rx net/bluetooth/rfcomm/core.c:2111 [inline]
       rfcomm_process_sessions net/bluetooth/rfcomm/core.c:2196 [inline]
       rfcomm_run+0x6f6/0x5560 net/bluetooth/rfcomm/core.c:2286
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (rfcomm_mutex){+.+.}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1518/0x1f30 kernel/locking/lockdep.c:5284
       lock_acquire kernel/locking/lockdep.c:5941 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       rfcomm_security_cfm+0x3f/0x4b0 net/bluetooth/rfcomm/core.c:2304
       hci_encrypt_cfm include/net/bluetooth/hci_core.h:2405 [inline]
       hci_conn_enc_key_size_set+0x365/0x12a0 net/bluetooth/hci_event.c:792
       hci_cc_read_enc_key_size+0x112/0x1f0 net/bluetooth/hci_event.c:825
       hci_cc_func net/bluetooth/hci_event.c:4859 [inline]
       hci_cmd_complete_evt+0x342/0xc00 net/bluetooth/hci_event.c:4890
       hci_event_func net/bluetooth/hci_event.c:8863 [inline]
       hci_event_packet+0x51c/0xcd0 net/bluetooth/hci_event.c:8917
       hci_rx_work+0x6ea/0x10c0 net/bluetooth/hci_core.c:4327
       process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
       process_scheduled_works kernel/workqueue.c:3606 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

other info that might help us debug this:

Chain exists of:
  rfcomm_mutex --> &hdev->lock --> hci_cb_list_lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(hci_cb_list_lock);
                               lock(&hdev->lock);
                               lock(hci_cb_list_lock);
  lock(rfcomm_mutex);

 *** DEADLOCK ***

locks held by kworker/u34:3/5795: 4, on CPU#1:
 #0: ffff8880359e3148 ((wq_completion)hci0#2){+.+.}-{0:0}, at: process_one_=
work+0x1345/0x1b20 kernel/workqueue.c:3497
 #1: ffffc9000396fd08 ((work_completion)(&hdev->rx_work)){+.+.}-{0:0}, at: =
process_one_work+0xa50/0x1b20 kernel/workqueue.c:3498
 #2: ffff888034fd80b8 (&hdev->lock){+.+.}-{4:4}, at: hci_cc_read_enc_key_si=
ze+0xb7/0x1f0 net/bluetooth/hci_event.c:817
 #3: ffffffff923cb880 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_encrypt_cfm i=
nclude/net/bluetooth/hci_core.h:2402 [inline]
 #3: ffffffff923cb880 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_conn_enc_key_=
size_set+0x2f2/0x12a0 net/bluetooth/hci_event.c:792

stack backtrace:
CPU: 1 UID: 0 PID: 5795 Comm: kworker/u34:3 Tainted: G             L       =
syzkaller #0 PREEMPT(full)=20
Tainted: [L]=3DSOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16=
.3-2 04/01/2014
Workqueue: hci0 hci_rx_work
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1518/0x1f30 kernel/locking/lockdep.c:5284
 lock_acquire kernel/locking/lockdep.c:5941 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
 rfcomm_security_cfm+0x3f/0x4b0 net/bluetooth/rfcomm/core.c:2304
 hci_encrypt_cfm include/net/bluetooth/hci_core.h:2405 [inline]
 hci_conn_enc_key_size_set+0x365/0x12a0 net/bluetooth/hci_event.c:792
 hci_cc_read_enc_key_size+0x112/0x1f0 net/bluetooth/hci_event.c:825
 hci_cc_func net/bluetooth/hci_event.c:4859 [inline]
 hci_cmd_complete_evt+0x342/0xc00 net/bluetooth/hci_event.c:4890
 hci_event_func net/bluetooth/hci_event.c:8863 [inline]
 hci_event_packet+0x51c/0xcd0 net/bluetooth/hci_event.c:8917
 hci_rx_work+0x6ea/0x10c0 net/bluetooth/hci_core.c:4327
 process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
 process_scheduled_works kernel/workqueue.c:3606 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
opcode 0x1408 status 0x00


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
