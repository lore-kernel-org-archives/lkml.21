Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432416;
	b=SZx0574lVoQnJl8vigUsIsvhPnsn6+oimFpKw47zbbUwopfe23Ypy3gZ+KoFBIZsZ3L9
	 /eEPG7xp+P384uB4NAuGNe/DJMQ10jiiIVUwNiR+HJXShZUbbhFcP2oCeceqC5q7ctAA8
	 wPpjxOWpRkFLP0GI9wwDdy+n3hguxrFNRwUyCVNGvtH8IKNHJFYdJasqXinV4QGrgCzaq
	 0xIEvQjc8wPBhpwqWtZ+t7dI1D5iOMXexhZztsQr6eQtoWeVJ5Hj+q6nBiAuzyPEJeJRM
	 23pIBBgePB+L8wihukwWfxTd+vhsuje6cB25ZnoM5X2Y9oNVbYbPN1tLeyNp8/1P0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432416;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=qPOe+Y/6aeNFWrdK22+ZGL+RDNpykRr9j5dJ++DiB0c=;
	b=N/1L25CLH4t4AWwLJTrTIFYECFeCFzNdm/kU82chYpac0qbQSuSFBlnWlyUIbtd6Bx9G
	 V4NQz21MFTvwBgV6q7x7bZfd7utAF1cJtoApBlTAcFICUxJfWjiE1JrU1UHfdEYJrdw8N
	 TEIZuT4SsjLynlc2t8GDJkhzucQsF7EQTp5Xlq0Ev6aWVJ4Do5o1e4AeV9q6+eG5xwoHz
	 pQJPap4ov+aGku7LJ+UJUrSM30m3+CxJFYtt5QSUTO13SR8uboos/2o6HFkFl/hOu56bV
	 YH88BsxEcRg6H89GtiGI5K1s6We7Z50wHvpbTWehzvzrcRPCN37U9BBo47AwtJ5bQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D917F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D917F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-492f39f29c4so3987751fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:33:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798432415; x=1799037215;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPOe+Y/6aeNFWrdK22+ZGL+RDNpykRr9j5dJ++DiB0c=;
        b=H4SWbV8XXi8zZ3NJ/KHbE8OGsf3qZo6cQ3F6lyZIamvMueJcHxF0soLvyjYpH547vS
         h4v5BMbiJrwTXBh/Sv96LZjc8KwNuPWVfWNtVk098qqjwTS7hmGqwXGVIGVEZugdqvIU
         aVVpRnrM9NJwfnw/KRDhzNE9T9jWyH0V6W8yfcwztLfKPBNKzDFxJXHAGY9m+vGR6NMx
         PDFGBXtptiO7FjEE1/gBuu/ivWhlIeShwnl/cbF/7ESq4RKCodd+v/p4oEgP9DUPkAhU
         jn9UtCR8QSggX90fTOGjCOsmBd+dbSh9R/Z5SSpsYg5Q76VhOXZYP7BQvv1NB3uEN3nQ
         t19A==
X-Forwarded-Encrypted: i=1; AL+hErGnnNNDGD7CylEXzn4ls9yL/4R09WmAzIVFCnQuVjZv/P9qBGN+Xzhgn1iUCXqgCn0OTm1AHOFMPEzAv9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2so2/DgIUjbXh1oB1wyIPsqkHHjn3SiRU0wX1O9QWms2Dt8vS
	Ht15DlIgLvnM4sHnkEUKsn5RsoBbr23plYO5LG9bI0XSki6P1K7UMhWILQ1kdiBvBLouceBWTNU
	PjVaPNXWh5JEXgOYn2OGMJ6lJkDNx0CwKrImOeg3+8eS8xcVKe5LZDDOYaco=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f23:b0:587:b040:9c20 with SMTP id
 5614622812f47-589a2a2ab0fmr14862122b6e.19.1798432414813; Sun, 27 Dec 2026
 20:33:34 -0800 (PST)
Date: Sun, 27 Dec 2026 20:33:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31e69e.cb0b2b3a.6cf20.0074.GAE@google.com>
Subject: [syzbot] Monthly driver-core report (Dec 2026)
From: syzbot <syzbot+listb5fc3d7ced7c975e2346@syzkaller.appspotmail.com>
To: dakr@kernel.org, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello driver-core maintainers/developers,

This is a 31-day syzbot report for the driver-core subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/driver-core

During the period, 0 new issues were detected and 1 were fixed.
In total, 10 issues are still open and 93 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 334     Yes   KASAN: slab-use-after-free Read in disable_device
                  https://syzkaller.appspot.com/bug?extid=4393dfdddf166f2de2b0
<2> 110     No    INFO: task hung in usb_disable_device (2)
                  https://syzkaller.appspot.com/bug?extid=5cf28d3643d94bfb0821
<3> 101     Yes   KASAN: slab-use-after-free Read in lockref_get (2)
                  https://syzkaller.appspot.com/bug?extid=227dbc9afd022922d624
<4> 23      Yes   general protection fault in bus_remove_device
                  https://syzkaller.appspot.com/bug?extid=87188222c77c0dbbdb4d
<5> 8       Yes   BUG: unable to handle kernel paging request in usb_driver_release_interface
                  https://syzkaller.appspot.com/bug?extid=863936f50214e843ae0c
<6> 11      No    KASAN: slab-use-after-free Read in remove_one_compat_dev
                  https://syzkaller.appspot.com/bug?extid=7db35adbc02c5b86d4e0
<7> 5       Yes   possible deadlock in device_register (2)
                  https://syzkaller.appspot.com/bug?extid=a246ab421a728c78b4ad

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
