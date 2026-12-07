Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=eplW/QitDaDZjxUqOKL3IrLcWzyw8zJC0lsP1sJA3O+VCtCEk9WPaJ+gODt+F9dvpjIo
	 OR3Ku/GBYfaxEbwt5slpwOLP8Pw4pro8lN5RZHdHN9C9dbu5x2A2Btd4SvbvSh3qqXryw
	 heIBKeiJSajRRGf15KovELVzraWLBuZ3ldPRvIW6jC/k4tJSndufIc5DWDdWO4XviqlJB
	 CP0pZljjY++HYbffbLHS20IW8d4edTPNk4IzivNlqJsbZRWp9ghy6eo3wV7T7Qjw+Km9K
	 6LzIRtNmg7TDhbOl0qGCrE/skSQp4UnOWE0For83KuQdK+uk3FxrwdYqz2yRd4NKRiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=okrX5MXmbE7NS6YKvSikkHlf13lHnxQ77oz/k+JiBUw=;
	b=ntzhYz8W835vAXccJiVOjBiYHoAO3xhyt6tPZo0MfmVZ31h3u66VsEKLLA1yspOSwkp0
	 nwihxbeGnu7jW4o6qRmW3Vf50LuDiPUZ9s2kuXjXb7ffVxGGcCUxfMHSxHuIQ3d+nqdUa
	 Okg9qHFvADnjwFlcC1ocBiUFX6pjo46ReWhJQ4eWRqjsKKHb3yjxwFjnEPy0P1ZIwUE9d
	 tMjht+EvWGs1szLNxHIJmnZX9V6UfrE5YvXhokiBWDu78luVUlULoQVS0AGAWpoXjRSWM
	 qBjgdUawp6TVT1Movq1sSjIfNdJHgMsh8F7l0143KW4CsICp6irL0oSsJm6KvU7mLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB45606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB45606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c7f887ac6bso5891542b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okrX5MXmbE7NS6YKvSikkHlf13lHnxQ77oz/k+JiBUw=;
        b=EK3K8LN6idBTrFScl9iwddOjNGkJrLzk5/jaLW/QuDyAiV7JrnemipFXrsLBdVObqb
         H3p/AatUj0OJGxc5hpQdJ9/d3dvu2kp5j29LdJlcfU9OE/1vedsDlV5Bw8cdY0AEcIED
         yns9/M6AYi17+SAAdI9pR1XqJb6oY5SLGIgFo4sH/NXOhfqxYrzpjBF7O2ng7h0viSyj
         eNW64+LRy/s/3VKP0IAEmUXHzxh9P/CS9eLOAY4iRBus/QuoISzkpyp5Y3mXyB+L1Nhm
         UyeTMUgDCkZN9oadaG8wj1/PBpAZLUgf+sffy7wiRJOCH/sOFF7E5z9Kuf0eu57LABvM
         VgbQ==
X-Forwarded-Encrypted: i=1; AL+hErEMpN4Ov9MHR2sEifmFElfssFSLQ89i3BMGXjb4Tmra3A3CmXHOMk8WYyAwB3bzCDd6RIE9K+lXBjyKF2A=@vger.kernel.org
X-Gm-Message-State: APuU4Z80I2F4lsedXYshyrMY/kpPkKiLCkyrFJrK7C8tCxadAhar0qqp
	VMaIRjZuVbNXeTFWN0H+vI1j7+NUWnqPTtBFqm32+6ldN7m5DqzCKJtpht0TY4n52aAIZa1gVgW
	uHPUdCmbtuuslWDJ9+uc6laG9kL++8wZ3Oi5sKVG6JfUKpB1xfGq2zQiWWJI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a2a:b0:573:2f45:6441 with SMTP id
 5614622812f47-57f203ed1d2mr8617933b6e.5.1796646816174; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019d.GAE@google.com>
Subject: [syzbot] Monthly ntfs3 report (Dec 2026)
From: syzbot <syzbot+listb6693818bc082ab7e69d@syzkaller.appspotmail.com>
To: almaz.alexandrovich@paragon-software.com, linux-kernel@vger.kernel.org, 
	ntfs3@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ntfs3 maintainers/developers,

This is a 31-day syzbot report for the ntfs3 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ntfs3

During the period, 3 new issues were detected and 0 were fixed.
In total, 12 issues are still open and 85 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 704     Yes   possible deadlock in mi_read (2)
                  https://syzkaller.appspot.com/bug?extid=17f812893d5906837f33
<2> 21      Yes   WARNING in wnd_add_free_ext (4)
                  https://syzkaller.appspot.com/bug?extid=323f07d372f692a127b3
<3> 6       No    KASAN: slab-use-after-free Read in ntfs_iget5_flags
                  https://syzkaller.appspot.com/bug?extid=62769d828b0914efeb09

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
