Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877211;
	b=fCnQ6T9Wc12TFfRkPTWbIuVvE9sTJtQht3bPBcsVRZMnhvoYhShxkXf4qY8WdCaQru9y
	 2EuXxwZR8OKcZgVhTogfaDl9++H3nS29bqj2V/fSbQNBfJKt0RPtNxfY1OX4SZ/9MYtY2
	 un5L0trRNptnsa87IsJg+IUHzAFTBzwB6W9PKH3cCt7WZtYSV+h0gp5EFUGacaq1SSR0v
	 sgHWZqucxqvO8nQI08RhD+ItAiWpZbDYL9Ji2oQTYrndLV0MeyvaOpRgen4djc6OI4ZD7
	 Zf5dC5e35RPIaMZabS0ezXpAHha9PgCxWjIkb2lmc1+ZZCZHkyuK0yVOgDuD2xe8VLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877211;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=meFn+rWoJIcPvtfhbISHMsXg4VFmPy0tq1WsrQ3UqtE=;
	b=AxC8DHm8tG1Js+AWqvRYRUZf2bbFBCHfFOxkUyO9HRndeEDhCrsjKvp5806X+0EifYb4
	 QeUPjQs2g1955+Dfr3Vz3oo5Rsl9RI1CJMIew1jCVkH2fbd0cuwScr6vq89ryVAiWawz+
	 EgFu1ifGJcBCqEh90U8s1jCJ1n8kZIl+ozhfPtNAFwaZ+5eZzsGTQIqb/gXqMoljFWKnc
	 seSqTKKHgKti4Uu+Q1DTLvw0b8SfggiQWtghkTuqQeaad+lgVxvqbgZP8Oe2FdoBNbx0J
	 Z3BMwsZGL5D90U98AcVBuRlMtDKJM8zHwABmQ8/1xHcmvpfNn0H2WuUbdIXStTX/CSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CBA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5384e381fbbso1611477b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:33:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877210; x=1797482010;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meFn+rWoJIcPvtfhbISHMsXg4VFmPy0tq1WsrQ3UqtE=;
        b=2FPlcqGzvHPj3TGU4wFwF1YGRqNsO+dpn30rc52Coqzuiu+HXOHYLpsASGNB9k5tfu
         WYL4G/vJh5zVymQF0P7qYUZClPF1FrUOBKBWv1hoFPT2hT6MaW3tSzX/Ezw6/N1d+4CN
         vxJg/MTqkmYjZkFak0awLXlsVwkH2oqizo7yd+EtMrUCAozJsGKoIAXxJE+4xg3/vjlA
         mYuhogYbwNpuuVRG841TGGQGv7tIwokoMc3Uzimc3QlFyn6PZ6tr7Su8CXR1I/D9YyiV
         rOGbbZa07vW8jJLYihZFYCcfhEoLzWRhh1a7PxpavF9IAucleuB7VaGrkY0AJ1qd4OXQ
         zdnQ==
X-Gm-Message-State: AB4q+uFhVw9LgLGsgbcny+dLaOVL1zngUdStxY6vPsgFlg92chOlFkuK
	QK9LH/7IJ1bASAm12+hiOP9pPmBED6y+4JW4LNIMIb31n3ElkFkr6Xov5pbmq+544lBGEIXZKiq
	iCEffCTVGBEinevoiFhdCgtlJ+gMM7z1PICUQY1He49XUadwNEc5W361jvbI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10d3:b0:573:6ee8:23b0 with SMTP id
 5614622812f47-57f93d9dcf2mr4845982b6e.34.1796877210367; Wed, 09 Dec 2026
 20:33:30 -0800 (PST)
Date: Wed, 09 Dec 2026 20:33:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1a2b9a.632e6a64.1258a2.0007.GAE@google.com>
Subject: [syzbot] Monthly raid report (Dec 2026)
From: syzbot <syzbot+list1121660ed79c774ad294@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-raid@vger.kernel.org, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hello raid maintainers/developers,

This is a 31-day syzbot report for the raid subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/raid

During the period, 2 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 11 have already been fixed.
There are also 8 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 515     Yes   possible deadlock in __kernfs_remove (3)
                  https://syzkaller.appspot.com/bug?extid=1075f6dc93f398c1857e
<2> 49      Yes   BUG: unable to handle kernel paging request in free_conf
                  https://syzkaller.appspot.com/bug?extid=270624bb31d478afe62e
<3> 63      Yes   UBSAN: array-index-out-of-bounds in super_90_sync
                  https://syzkaller.appspot.com/bug?extid=9e3014263a35700ab49b

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
