Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675636;
	b=pYLdV2Xwt8wXcPhL4aFjX5FwrA212/ffvlKV+hE/jGhk8cd2qX0YgzZj69NHx1Nv1yJB
	 xDB6Fp3wxylZI5daXeey8dW5bZ0ka08ZfhdU1nrenrP3HJdHeTArwZ3yd16ya0SVJbEFO
	 vKUcadBd7keuU+Vv6kkshjCHTHhXacAvAgTAgHmANrwr2RGaeIiGvzNc8iCcNH124GNTD
	 k8s7fAgcohQySK2YWjIgXxTyL1uK2vFlamhQr3IkUdFIk51CrcVPvSF4af5VL2UpnxmrF
	 e2/nwHZ75Eg60VNAUktAITAULUOst1PgRhMuxNAI9t+zsv2j72Y2nKYfdiX6TzUI4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=OwJ12Z+pWybF9HcdwAG7+0wH5jcoRH2Dbp1BAl2K5es=;
	b=GDjSSQpGBqKUWgLgAGaxRw0awJeTkDifxg7W88R5t3iRnpMcBJ6tB9vO4HAy4KJhqu2m
	 E2yH9BuagkA+4uUkVLIurO0aPDzu2jgPbsv6431pf2EC0ZY+OXafaOy/em4Wwiau1zHUd
	 5l51jLCZmv/nnXthBoudoD4mMErmvpuAM1RO9wo7oIcnGN6HPEhI4pV1FkRuPNyFnzJ1O
	 3YkbBEp7J4vg0s5zTbW9jmfE5DyMruSdsIK9xFOQZAWzwmA01zSVRXCRyAReLSXCHIiXi
	 rk+sVGeTMaCJNLONsTtnvr6e9lZ9cT+wNPXs3BsVYhADypmEv+v2MSngkwOSbS1HfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE39606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862a543c4bcso4563983a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:33:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675635; x=1797280435;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwJ12Z+pWybF9HcdwAG7+0wH5jcoRH2Dbp1BAl2K5es=;
        b=sH1Ph8jk9LF8YjhnIc9kVkbd//OvX+BhP2rC5o4Jhl7k/Nzqg2X7vdI8XoL0P7uQSF
         g+OTMIbGDMjBAQaySvZVw6w4Tg0hga2pBStgWis2Q0ucuo5PvrJHlffWYdI+ZI8+nf92
         VmAutn9pNlVKI0Ptduf66CYECNKRyUbXWZikv1fR5JUJvqNZEkm2rTIksr9e3jqjZrqf
         K1r6ybYnUn7A18F2MN08NwlVnL6+AydLdTYAUzranns7dWN3bIIJ+i0I8OvNVZj7VLdt
         VkXXzRFYIvziBA0AZOnrV3pOmIDIEXQymJODkxpF2Fg7MktWa1nWHywamSPbG9s2U66o
         l5gw==
X-Gm-Message-State: APuU4Z/IEbEXXC97N3mNCCSJNh3/PQ6wmMIiMtshyQjV5dbNhMV8Ivgf
	nZ0noFijTEjP8u6ad6Qnj+EY3OhY63ZEeBuiyXuRH8wh9RQcXj5JRhbtuCEpGymydYrcfqkEiG5
	MDQLHmxk4I2aLqxCxYuZoV4Q46Lsy2lrpMlO/Ilq4IMC9it6/7olwRCNdpLs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1982:b0:55c:7ce:cb77 with SMTP id
 5614622812f47-57f207f63dcmr10386050b6e.36.1796675635208; Mon, 07 Dec 2026
 12:33:55 -0800 (PST)
Date: Mon, 07 Dec 2026 12:33:55 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b171833.7375a9b9.1d867b.1504.GAE@google.com>
Subject: [syzbot] Monthly media report (Dec 2026)
From: syzbot <syzbot+list8ebf16ab06fee2752dd0@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello media maintainers/developers,

This is a 31-day syzbot report for the media subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/media

During the period, 4 new issues were detected and 0 were fixed.
In total, 45 issues are still open and 129 have already been fixed.
There are also 12 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  475     Yes   KASAN: slab-use-after-free Read in em28xx_release_resources
                   https://syzkaller.appspot.com/bug?extid=16062f26c6480975e5ed
<2>  364     Yes   KASAN: slab-use-after-free Read in dvb_frontend_release (3)
                   https://syzkaller.appspot.com/bug?extid=ae466a728017ec940b41
<3>  37      Yes   WARNING in ttusb_start_feed/usb_submit_urb
                   https://syzkaller.appspot.com/bug?extid=3caf6a60e5f9be12de08
<4>  34      Yes   memory leak in v4l2_ctrl_handler_init_class (3)
                   https://syzkaller.appspot.com/bug?extid=b1de0d5fd8a15fac11aa
<5>  12      Yes   BUG: corrupted list in az6007_i2c_xfer
                   https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
<6>  11      Yes   KASAN: slab-out-of-bounds Read in dw210x_op_rw
                   https://syzkaller.appspot.com/bug?extid=f408eac9faa61d5a1927
<7>  9       No    KASAN: slab-use-after-free Read in __video_do_ioctl (2)
                   https://syzkaller.appspot.com/bug?extid=4a6e6173b1fc7916e950
<8>  5       Yes   memory leak in dvb_register_device
                   https://syzkaller.appspot.com/bug?extid=d37184d9d8cc34602616
<9>  4       No    WARNING in dvb_frontend_release
                   https://syzkaller.appspot.com/bug?extid=2528bcebd696f88fdb4c
<10> 37      Yes   KASAN: slab-out-of-bounds Read in ec168_i2c_xfer
                   https://syzkaller.appspot.com/bug?extid=64485d3659c4c07111b4

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
