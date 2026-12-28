Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461240;
	b=GqX53QsKtGrjHUL+INfsAQVLXGFzuaP7ONOOb53KNCFflYSocBaAWw2Um2TgWlJXTt81
	 kv/TPAAFVmixMvMF3fJKv+aTWMH5GeDtVvK0lIWxNNpCQdUzaBkyetzGp57E4y0FktwhC
	 lYxkjeJ+6aUqiCczqLs7D+0uxDvhhQGN7KKv48wcsILcVfZ5+tLfcGQyCsyzU7skolRzF
	 vca9IkkAXVTIqqzQwhQG7/Ll8sDgPz50+vqc36fHFgqwufDWIYRds4jKkOPtNY/Fjf3pE
	 i5a1YLpvyMq2W70IV14zUa5+BPehf5ufspy1NIbp0QEsJKB1WP98XUlOwpLFYUAch7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461240;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=LMPaRNnEcrNQP4z3eC4PCeBFKQxKNX8/KA4NAZgNzSI=;
	b=mNz7nGxdd5uI7rJqd9Tz8Jvdl/YQDA7CSnRPLiuXLzQ087olX6jS5OGAOGF/VfD77L6d
	 uPs3o+2+TYyOH7MLa1X/KBfqZEk3ZiVX6L5BXQYuDR2mMd3ORXzcNxOBXXA65znjAX6yJ
	 hEV91LPenTLRhX9KnhwrRVeLALLBxNn58eDDYm5WKzRH56Jg3PvHfeSZZktFLBuvA2koM
	 FN6irbYUuf4AVIDIscVtWFmW63eEdh4BdfJrz1WHe1ZxZ/3Ax4ItlS6Qahji59bLTdpps
	 VJTC2EXA5gvb7oFfoC8HoHrVROgx6hpR0UTM5umy6/dZ7OCtWIQgotvZHCShroipvZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0ED606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0ED606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-585ff0857bcso5148127b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461240; x=1799066040;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMPaRNnEcrNQP4z3eC4PCeBFKQxKNX8/KA4NAZgNzSI=;
        b=cQTo4WRWHuACZOG76U6achJq6IvpU83uPZUtBtS/MmHm8zcpE3vRT7KJHoO+5qOsDY
         ta5rLs9wi34DVu1VOnlEfM2Za3c7k6Wog78gXJhmDBKXjHKNdennlFK0HnZdW0JF6ugn
         X8NbnHz8ruYL4SHKkgZMbGhcC//JRoD49octK9MhOSo0gfV1tXmAFT1MnaXy7d3qtozO
         gO2EdRnqW2q8lMFnxQ3w7bJzBu//YR1PK/D5KzmzUPE4J9ICcS9IYhn9XgqSZRrN/0iM
         0pdCmov0LiHicxkRfA05dKXo//HtHk9jnJCmtO9OxHccMvuKPyU+Hvb/15Jz2QcGQbBs
         1Wrw==
X-Gm-Message-State: AB4q+uGW2PN9LTMYmY4FwctrZibra3oBvfZN8mwuXrOVjsN/hvhlFZbz
	IcW1A4jNONEewiSDgKsMdQqVK7IGN4zdkE+mn9dxPW8nvrsqclQ8BzSblHjYfBVHm8FfOe7ejnS
	l+qTol/HU0d8YtmutjjtGDjDjSlVH95TJa5iWO0nNXDWiVGQWny54dpws9Wo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1713:b0:4e9:df3c:c45c with SMTP id
 5614622812f47-5899c7ba78amr16163132b6e.19.1798461239763; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0015.GAE@google.com>
Subject: [syzbot] Monthly net report (Dec 2026)
From: syzbot <syzbot+list4523af4ee7eb3c97b3ee@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello net maintainers/developers,

This is a 31-day syzbot report for the net subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/net

During the period, 4 new issues were detected and 6 were fixed.
In total, 44 issues are still open and 1870 have already been fixed.
There are also 34 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  8784    Yes   KMSAN: uninit-value in eth_type_trans (2)
                   https://syzkaller.appspot.com/bug?extid=0901d0cc75c3d716a3a3
<2>  1114    Yes   INFO: task hung in tun_chr_close (5)
                   https://syzkaller.appspot.com/bug?extid=b0ae8f1abf7d891e0426
<3>  1109    No    INFO: task hung in netdev_run_todo (4)
                   https://syzkaller.appspot.com/bug?extid=894cca71fa925aabfdb2
<4>  598     Yes   INFO: task hung in nsim_destroy (4)
                   https://syzkaller.appspot.com/bug?extid=8141dcbd23a8f857798a
<5>  565     No    possible deadlock in __ipv6_dev_mc_inc
                   https://syzkaller.appspot.com/bug?extid=afbcf622635e98bf40d2
<6>  169     Yes   INFO: rcu detected stall in rescuer_thread (2)
                   https://syzkaller.appspot.com/bug?extid=d5f7a5097c24c7c2dbbb
<7>  35      Yes   INFO: task hung in inet6_rtm_deladdr (3)
                   https://syzkaller.appspot.com/bug?extid=55141a0ffa0d17f01c71
<8>  5       Yes   kernel BUG in rxrpc_purge_client_connections
                   https://syzkaller.appspot.com/bug?extid=e2f5927fc701355ef101
<9>  4434    Yes   INFO: task hung in addrconf_dad_work (5)
                   https://syzkaller.appspot.com/bug?extid=82ccd564344eeaa5427d
<10> 2595    Yes   INFO: task hung in switchdev_deferred_process_work (3)
                   https://syzkaller.appspot.com/bug?extid=d6bbe0f5705cb8a5aa2b

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
