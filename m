Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518810;
	b=VyC9JYQ6abCn130CJ6EV/vQmATohX88pLEMLoaPWABn2R2TClRqA52EhXm+N9F96Cvvh
	 FCTfUJpBUdDUIO6X754PwZemcDo7XpWobJfnfzN74p+SJG5F4MlBTiaH+SEb64BbkI6UM
	 cWNmZ1sc1bgxuLJOtrLPHjPx7kzOWXrDqQVa0Lggitt7F0+RABD5Fp0JMcE6ctZeGB4o+
	 VA8QUu05qio075L6EUZBy+W2DvUo7nITRPZnN+nSojgYv2/BWEe+dbOzquMZRtlBMzbge
	 B6yhy0alvl5bO7hn6GEZ1JznooB2QsQqkoZ5HBkvTEGcjXRQY9xT/o0c5VX/KVXcIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518810;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=t64J/uOIVn+0qDRdZNF8Dj3IYRW2sZ8g+9hREkPv1pY=;
	b=bnSD5bvts+AwcUMgbRYPmdvFRLx7i5XEEOsuISzFfzVlDnhRBTkZms0c9RKlRBXfYLuW
	 X5eE8BBHDOiHA6GfE/wqcYV2h/tsB7BMbmBYp9qNd4oK9CQ/aeYN8ur6wPWj23TS0kmId
	 ubrvMpL832UBka5vlGvL57sKlQMzL2Gj6corHWwC8Mraoc3HCk2f3agHfj2WKOcR0HoI0
	 LTkDSrhO9LzPTIRPKcYBm1VSQ2Ro11U5LIouR0UD8bktcCw/8cg7QyVKORYeoo7Ly5sQe
	 9DaBNo2wGHKi2Puv3SzOwbbXs33BW+LfdjxIdinTm02CaHWZ/ElU+Y32jUY7vHKYcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8DE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a7de733fa9so4724687b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:33:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518808; x=1799123608;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t64J/uOIVn+0qDRdZNF8Dj3IYRW2sZ8g+9hREkPv1pY=;
        b=DvndzF15y/QUv0Q8DfG383qSHakUyQhLCqzpClq+NbxWv45ymTpeiw1c3h7SGrYSZI
         Lwg4Z2c0vdxQYnhoqmYOQN7Su+YOjTLoaIbpDuop0PmPpbNvlsqYY/Q8dO7mW1UnRlQk
         j24cL1XC5b4ZGZuvF6ID+YSL+yEsmWMwygfUU0MGnqNzjkAyym5MitytLlUYf34YhgXP
         ruwgpEbZQKT7kPSicCdOROG9II7UPt5S5Qp4OjMzrzr/C/I1IwxyPaa3+Yvd6tH5GAbk
         LD8YnEVl6RyFTyIRNf9l6twYlDo8iJWyHlTA7gJsVNYAPgjAL7KLPTr+JZzFrxNgbBGJ
         1Jwg==
X-Forwarded-Encrypted: i=1; AL+hErFji0trQKwX5lXgNsjYKQmhASxj3v/hEoO2C9HMwZYEJ2QDBVKZTrWD4Ajth5tfAdyupz+yxJaxIPDA59c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMiBEz2nOvsk/oItlrdgCuune3hOSYCYtUuXG29+ZZF1qCOH7P
	/eSLHhyQ0pqTNi1eEFtP9Nic2izljM9xXGABE92DJDfcvRz3iJtN1JjfBb4HARJIWrqyhLbv045
	I5N6eR9Xax8tYeooSxmwFDaaKJOI3T+6AmVOlPUOLnKgim9+pYmnlp7TbUjA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:159e:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-589a3a6d108mr18680419b6e.61.1798518808689; Mon, 28 Dec 2026
 20:33:28 -0800 (PST)
Date: Mon, 28 Dec 2026 20:33:28 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b333818.be6d0952.1f44bd.0019.GAE@google.com>
Subject: [syzbot] Monthly nfc report (Dec 2026)
From: syzbot <syzbot+listb970b95ee636c891367c@syzkaller.appspotmail.com>
To: david@ixit.cz, linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello nfc maintainers/developers,

This is a 31-day syzbot report for the nfc subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/nfc

During the period, 0 new issues were detected and 0 were fixed.
In total, 9 issues are still open and 38 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 347     Yes   WARNING in port100_send_cmd_async/usb_submit_urb (3)
                  https://syzkaller.appspot.com/bug?extid=89f5f8143d8e62af2b61
<2> 47      Yes   KASAN: slab-out-of-bounds Read in pn533_recv_frame
                  https://syzkaller.appspot.com/bug?extid=93f169a8e7d66864f800
<3> 14      Yes   INFO: task hung in port100_get_command_type_mask (4)
                  https://syzkaller.appspot.com/bug?extid=3decf7252f8521fa80ff
<4> 11      Yes   INFO: task hung in pn533_usb_probe
                  https://syzkaller.appspot.com/bug?extid=8996fbe184c5b84f89d4

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
