Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618028;
	b=wupV/32onhapMKwqBlzK7khF36vt9pU1VxklBZbo2thdiCQoIFranh0bbXH9xJEVJbhe
	 0apz0X4iED27iKOBtVd/lS52a49u7SyBT42Cmgc9Is9LXqXj3f179SEL5pEpdpBClFFuU
	 01H1aeFfhpIe5/gikDWrM1OcTSXuJ66LR9LyGODd26vKKuW6UOw6FeKKsrb7wz5QY65fN
	 yR9iefq6sszMNRHjjHc47H2wEWIoXRmMmavwj62CkLdTZhV/i/d7MbPZzIhGvaWYrPt4Q
	 DUmsKvt+V6+OkFbCF03uqeqJZJabO8nseRt3fjEjxlgyyevzJtu0CdBZX+bRNv8vKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
	b=S6LRnZOu4l908ICYtTkHQVqRhzaVc4rVL++olYqnjEQ7q2h9Gl7fCrJ/tzqvlr3heBGW
	 2kn2J2V3L0RABKksjCDmEPkVlDtR8K/YYrUUdm8Vje54xHunc4jCuDzby4HhwsFZW+9L9
	 Xsp679O3e7iPIb0YzVnGRPTVC0n6M/ir3eqakBMRUhqOI2vuYDamagb+b2WWelbkBuBL0
	 XwEIyCItAfB/CqDkHA9xP42d+CcIq+ry6eCvZcgPNDftQoZ/p8cSGM0hP6l/Z2sYefnV0
	 OkX3lekuiKH2et1aRV1isVmLLZYaabrxqc9zLEawa2g8nvuONu73yrthtgJZ/EarbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E0B606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E0B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dc57e2a3f2so3684974b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618027; x=1797222827;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
        b=CcUQ7tylDYLT+BowvPu9fAo3BED+F56liSdj30YctY6fkcVfTZG0H16EPX9xnXloEF
         CtXLL7ihefcDs1crAIV+/vWXlL5iWEpJcCrwUO0hAAtjRM5fNBKbG1LsW73gVLfhqiTc
         Ei8v4MHIi2fxhLjqmZ2t6fCeBY8CMYy3V9YvAHd3NmEtw6cqVOhZSXiYJF3UtHDTd1i6
         6IjK6H+4sUjtthit5Y1kw7p9SHf6i3/21HIUVZGp2kH7z34crMg3fUmYrnWRXAZSwLHV
         l19GXmJ8w1dQbXdhNbv4OuOHC1hzZFMGqstscR+jUwPEXOgNjVX2uin6rL01/AK+DWDA
         lO3w==
X-Forwarded-Encrypted: i=1; AL+hErE1WBBxOYI6+QzNsDljLX9zC3L6XOLvtEKTqCMUehAlSLBYwhnx9n/D7QPg3zHy/5jTUSurd4I/1bCx9iA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AAvUvHRlbYpyvgkPClunB+t2Bt5z5DI9ScxQkLcQB0kQOuk8M
	0sJfSeGG8aodrWJur1GPBmgACU1R98DqgmgHp/4fOB282IXhYuZqGrhFImNGp7wQhLOCv21wwIX
	f+hwsp/6szP0HgCT+I6VXonwPxRjGQJ9p7A2ijR8tnYzHAqkhuwE/oKaSJ6o=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508f:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-57f208d7d64mr8829471b6e.59.1796618027009; Sun, 06 Dec 2026
 20:33:47 -0800 (PST)
Date: Sun, 06 Dec 2026 20:33:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16372a.7375a9b9.1d867b.1107.GAE@google.com>
Subject: [syzbot] Monthly greybus report (Dec 2026)
From: syzbot <syzbot+list049162e410caaf3e0f97@syzkaller.appspotmail.com>
To: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello greybus maintainers/developers,

This is a 31-day syzbot report for the greybus subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/greybus

During the period, 1 new issues were detected and 0 were fixed.
In total, 5 issues are still open.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 403     Yes   KASAN: slab-out-of-bounds Write in gb_operation_message_alloc
                  https://syzkaller.appspot.com/bug?extid=2fd6aefc361af86911d5
<2> 7       Yes   KASAN: slab-out-of-bounds Read in gb_operation_work
                  https://syzkaller.appspot.com/bug?extid=0b456664585fa81a47f6
<3> 5       Yes   KASAN: slab-out-of-bounds Read in gb_svc_request_handler
                  https://syzkaller.appspot.com/bug?extid=693652ded53d3eb9cb91

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
