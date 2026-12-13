Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=dL42vaoCWRa/PMDOxGE5I+t7GDyOHJdZDiJlXh9LiRhkLtceHHCdU4/MDjhKFeed+sfI
	 2QZfN/hIEKJ5JcSdZMJnTrgPGoTUL7HFziDS29MaHYsUS+SrVQyxfxEvNerx4mMFFQs+z
	 dshJm9LzhS2am/vsazoOMBYNnsuUM1FWBFX5hRN40T7ecjUr7MDL+MYpqMjxvt9kCyNn3
	 A0MqCXJz5tq4OfsFzUm6r9DRnzOiCycRMXyHOlACML6zto/2VMM66eOemeMVlEbnB4bHx
	 nfakei//dFO38Y9wUqWEilTthEuOaEFAz42htNGJgkiMmzcKjqZY8oMKgbNoCaQKvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9x+zOWHsQM0JqlVTd/pw4odimlm+kJQEr7FxuZXN5Us=;
	b=DHJzyPYuAqZd+re42RlR8fwNNwEd83Grm7K2EPBOEiMa/YX0v/dyp6EddorMCt3usuxl
	 jw2uP1YAYeyg1ssK1L7gOvXJExrv8QsBpkmtZMJ0WopQL8lcjeVxGMupWE8ex8SWVAVDl
	 RqJuGQy8D/JgmLL+JKdXjuuR+4GRFZSbggEuqmqfaKwATFA5YFoCTWsxoVQ4zdhvRQ2aM
	 cD9HIjitvFDkwV9hicMmIqpBUoh10a4OwXp7V2xSARu8AEk5LiNBZ6hTMNqcmot0fklIt
	 zfVHecAS3nAqNDM7Jcm1b+W+kotvwtWIsBiQzt86yBEzS5GGuzJOT4sGHOetRY2Z9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1809F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1809F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862a5ad18d0so2898744a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+zOWHsQM0JqlVTd/pw4odimlm+kJQEr7FxuZXN5Us=;
        b=PDtpo2m63UyAzCOyDNnOmDD8+eWGB9dhS/UU7qkoRHN7w65cyU/kkfmQNFJ1BdnTIt
         jl0HaDO9eoN7ji7IgvECDYOJEdCUhJMFu+Ry/PTboWmE36Lefnvh1ao5w4S7xlls1A3D
         6blEg2fGF+nr5q4SqBSxt1A1aPDm2LuGB3Y+C44lM3wN0cV9g3NXIAbkdrd+2cgOFN7C
         i728a8NNAfGlBVA2oRRMzriMa6crd15oAwdpanjQWdUF0dWpw2NouejYinYf+I7yn73s
         KnbsCiaEpbAsztp+nN8ffM64hw7z1VeglvnqtlNwmVcUl45csTfSxyvrGlSi9FWsJ0va
         +GKw==
X-Forwarded-Encrypted: i=1; AL+hErHUFrezeSTPd53E279trq4u9P4t5Tg5zJu193iIY0DDMxRl6zR2YbBBC1VP4oTzXdYZyiERvMj0VneSDD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DfFmOK7FAgSZRZWb6yPGWvcxk5iuj5C/zRqwgq4Z6ZT5wYWr1
	GRioKh4HF/sM7p7maLMQqFOmGypLPFfsbL8eeVMzmAGfe3/159wgElByTjbpvIdFfDnYg+O0A+n
	S+Gn3kwfa212HJtytFb4f1iToB1S+aXREbZbw/8YUe+ab31wv613JfiQD4e4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2205:b0:53e:42e4:47c with SMTP id
 5614622812f47-57fe9a68d56mr6529505b6e.34.1797194025223; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01af.GAE@google.com>
Subject: [syzbot] Monthly ext4 report (Dec 2026)
From: syzbot <syzbot+list99ad3ec3bace16b1e0cf@syzkaller.appspotmail.com>
To: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ext4 maintainers/developers,

This is a 31-day syzbot report for the ext4 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ext4

During the period, 1 new issues were detected and 0 were fixed.
In total, 21 issues are still open and 194 have already been fixed.
There are also 19 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  8256    Yes   KASAN: out-of-bounds Read in ext4_xattr_set_entry
                   https://syzkaller.appspot.com/bug?extid=f792df426ff0f5ceb8d1
<2>  6127    Yes   kernel BUG in ext4_do_writepages
                   https://syzkaller.appspot.com/bug?extid=d1da16f03614058fdc48
<3>  2045    Yes   INFO: task hung in user_get_super (2)
                   https://syzkaller.appspot.com/bug?extid=ba09f4a317431df6cddf
<4>  752     Yes   WARNING in ext4_mb_load_buddy_gfp
                   https://syzkaller.appspot.com/bug?extid=fd3f70a4509fca8c265d
<5>  741     Yes   BUG: unable to handle kernel paging request in jbd2_journal_file_inode
                   https://syzkaller.appspot.com/bug?extid=9c29b92a3b6500bb347d
<6>  577     Yes   kernel BUG in ext4_mb_use_inode_pa (2)
                   https://syzkaller.appspot.com/bug?extid=d79019213609e7056a19
<7>  361     Yes   WARNING in ext4_iomap_begin (3)
                   https://syzkaller.appspot.com/bug?extid=626aa13bf52efc3aa86e
<8>  92      Yes   WARNING in jbd2_journal_dirty_metadata (4)
                   https://syzkaller.appspot.com/bug?extid=e8180f5590685cbc9037
<9>  72      Yes   INFO: task hung in __start_renaming
                   https://syzkaller.appspot.com/bug?extid=2fefb910d2c20c0698d8
<10> 80      Yes   INFO: rcu detected stall in wb_workfn (4)
                   https://syzkaller.appspot.com/bug?extid=5b4f4f81240931b16844

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
