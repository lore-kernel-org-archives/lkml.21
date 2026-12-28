Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461240;
	b=yU2RhQ954TnSP+ob+p4fRXKjhRDaSXWsYLgvR4ff4hs2+++e37DQPnEMvppdRIMxzKfi
	 J6+fruYG5ScE5E7t4lkmh6EyfrIS/nPeI/cEonkW2n5EkHw7Z08ZdasAKLtZztQjuHwb2
	 izHY3piRNUHMtCHQECg0OIOkZ4rqwAbjwoHI4t1SItIVBbaa7MunBBBzi4Ez06/fXjByN
	 Hx8GKfQap6Iz5nj5ZG8wZiggLGAnI1CHMgQRDErBngpEfsOa44OSZPM8wUjVg86dWxYZJ
	 srIYwBtig8kRZ6U2mXOcIR/4jdba9ompOJNKl+MUCWN91bdflAMxw+HQ7fGUKfWdVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461240;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FP4sWpGkF5eP7K8QMKD9y33hSVFHu7M6mMWj731IIBg=;
	b=OkCtsUF9H55rVJ6QCyMilkKk/K7AaQwiD/wjoFQKGvHevPn8gYC+X0eudnzOFlr+ad2q
	 +Z8amAh/vhx5/wa/0GOF2U8W45oJaBLLv4kSt1KqLqQMksxH6thfikhwn4DWg4J1wKVuw
	 m7b6Qqhem5VnZaHUFKh7XezQ//HUNsUp973uc1mBfrEI+/VWoD/AE59bQZT/5MoczfKTy
	 dsWbKDIGfz8M4jHOzchjRGf0WymyfD83zbms9J75UwkSMapc0lSzuSAXkRG1tz773CQDk
	 GIsOytwAXfLZ+DSZ4f9wUNo+fm2K4evt19a/pHE6G3+XZAAwTT37ndKcEJ/ev2P0bhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C9E606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C9E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so3361468b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:33:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461239; x=1799066039;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FP4sWpGkF5eP7K8QMKD9y33hSVFHu7M6mMWj731IIBg=;
        b=2vT0fm9o/hlhLCqNU7ONXY+Gm6DowQYnB3Hw+gYtDhpg4hc3SGSVISZ73p3LSrQBU3
         lRPmo4CnOS/2eQ1Mc4TU8E5Klcb04AYneIn6FlulpnoVbmONPofhBZCdDfFCpbtjC4cZ
         lxqQfdgl/36b50btrD8Fs6wtQsnfDSL9RTWY/TkcrSNTG1Jl5mmkqGOZvDodet6rHi9E
         7NMSgNh76nVZV3gPs+48d/+KjPcvhEtzJEeoHh21u7Kfltbsg4WEJW/hoUVFpf8QawqP
         JWMoKOBIFjRrpixKLv82aIQXvO+liOkwKNcVhd+BHt/txTROuthARt5Ln2mMBRx/uiJA
         ++eA==
X-Forwarded-Encrypted: i=1; AL+hErHX/9A3Ef6ne4xtgoogJGBlLwHHgq5Q+/xKf/QASRSAXn/JFBatCkdkTCIuwd7+GQmFYgGWlZzAZEMZivg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHABfQs265GSKKxPupEybDWHN9rolMyOHt4w+ifrHI8PZSJvj7Z
	8zS7ONnUNVUepGldZZ2p4+iJP3oB6Kc6wjG57XWgcVR6Q57ZgcnIpXiJ01yHLTiH4y9RKUBx9Xm
	oxtLL2q+f2F4HDSyQDS8ks6d4s/JAZl6fIvpzs95DAi8oFXP7JQ2F2Sbgbug=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:588:9171:c765 with SMTP id
 5614622812f47-5899eacb070mr15850367b6e.58.1798461239193; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0013.GAE@google.com>
Subject: [syzbot] Monthly gfs2 report (Dec 2026)
From: syzbot <syzbot+list27634b314d0db74eda24@syzkaller.appspotmail.com>
To: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello gfs2 maintainers/developers,

This is a 31-day syzbot report for the gfs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/gfs2

During the period, 1 new issues were detected and 0 were fixed.
In total, 17 issues are still open and 56 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 165     Yes   INFO: task hung in do_uevent
                  https://syzkaller.appspot.com/bug?extid=b114bbe890d76037877c
<2> 80      Yes   KASAN: slab-use-after-free Read in folio_evictable (3)
                  https://syzkaller.appspot.com/bug?extid=4c7590f1cee06597e43a
<3> 293     No    WARNING in iomap_writepages
                  https://syzkaller.appspot.com/bug?extid=5e659793378ad9e06387
<4> 203     Yes   kernel BUG in gfs2_quota_cleanup (3)
                  https://syzkaller.appspot.com/bug?extid=af4d53576692f8956fd6
<5> 23      Yes   KASAN: slab-use-after-free Read in move_to_new_folio (4)
                  https://syzkaller.appspot.com/bug?extid=9f0d09a59e1e92ee7b43

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
