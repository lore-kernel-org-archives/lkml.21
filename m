Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=N73r56uC++sCpKAV37NsbXKELWpnWjkH3D/N8/9wym4DzaUizzbDPjgzUxXm36QxbkKq
	 L9bi5LhLEd1Fp4zw7vB1VnyjTJ9DycdSC5yqkSvmrdPxOQOZyf3PjJLXtl8y3eC+VPvpz
	 r7SikVyoLvye9cI1fFWE7cFwckiHo6XaKtuAJDpHdfGpcdtNWiSxP6FEC/LQPIB1f/TK7
	 KoTLBQcLqfSO3Ug6NALGVbfnrxtQtmVbIzaNMycL1IjyCATe+In4EOnSFfTa0J5e5yVyi
	 cMJimH81RF+KCL0L/ZAwqK/NBEpOOwd1VRTySgsgnZa1MW8jUPPTDC70ETRbhj3zUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=SYMsWEM0trzxpQ8XynmxskEGFgRq+5tYfzRTptzPw7A=;
	b=fhBCnxE/0uZEZT+wJYiAhqquLDJ1XBxkYBSzFVtYUt90NZ6lZUrzB6xsPZ4aGARmjBfZ
	 Al/cIN8/kAlnT438slSL+fVIUzWedTdfF6Fnozqwch23ZzGrjZmsRkqmz5zEcuEoN/aic
	 63VcMnVH28XzLruzrnM1EiVmHh/HL9npTwCaJIJXq1yLYVvJCD5kVbItAvVQ8WXhVc9SU
	 giztLxw7K5I2+ICRLF7V2B8DK0/f7S5/dplvHAFoQWk9IFOZiCTmdeLWL5EgnCE8sJH5i
	 cV43xkICxf1Z0yKyntjvmZQL7WlO1UmOKzP0SrgGOIoRFe6wRSHav704sglLBQ0769A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C704F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C704F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso1960610b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYMsWEM0trzxpQ8XynmxskEGFgRq+5tYfzRTptzPw7A=;
        b=HSj91bvpY9Shse9rsGFPPy8p49012j8BAK8StBHxr/la9UJPwnkwRLMulAIyQh8/0X
         hRJk3VfGEKJsFulVatiG244ZiQ/CkpT5eixxolTxX6oiOc/ogSorHj6tf/gyBD5ZCihm
         Tk+W6BTs5g5sPWO+9abuOp6A+9Dq0PTq+wNixFfwvuQ5/L/MET9czUXd4orhd88tUkid
         6M/obsrIquoyFghrBTcg5Dj5L7HTjdZGEGFTBEUTSY9ljJdnyj1p2mqxsEMg0eumW0XZ
         ObP5wJMDEjcy5esHUQ/cv/zkB9FSVa0vX8ICFfl8MOxKFnuY7bAVhtBxF32XMsXm9mW+
         sE2w==
X-Forwarded-Encrypted: i=1; AL+hErE8pqx+k5hseuOXK575pOgduql64qcbxToMQ3TE38QxA0Q7yKvGxoWOIJeFWITchWxxF6vC0dV+58cE7iE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kvkwN9l0CYEuFJmQFA/L7F9BLcuf/psWd50yvZrAJiUksLnX7
	4YA3CJD3nzULMF4CJi1evOm3zGt9bEKETRQkOD57Ci2XLoVxfVN97W6u1THZWY8VslRgwnhZ8yU
	jd8/5qOa7IhHFly0DOfTJ1Gjh3oGdZIuVzv2zK/uHSK/vpr9vjbokJ2Rtk6I=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2396:b0:4d3:6be7:c64a with SMTP id
 5614622812f47-57f201c8fd0mr8547065b6e.0.1796646815899; Mon, 07 Dec 2026
 04:33:35 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a79f.fe9f304b.d2479.019c.GAE@google.com>
Subject: [syzbot] Monthly btrfs report (Dec 2026)
From: syzbot <syzbot+list42aefb256228ee08ba32@syzkaller.appspotmail.com>
To: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello btrfs maintainers/developers,

This is a 31-day syzbot report for the btrfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/btrfs

During the period, 4 new issues were detected and 0 were fixed.
In total, 29 issues are still open and 122 have already been fixed.
There are also 17 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  220     Yes   WARNING in btrfs_run_delayed_refs (2)
                   https://syzkaller.appspot.com/bug?extid=810ea5febd3b79bdd384
<2>  117     Yes   INFO: task hung in __alloc_workqueue (2)
                   https://syzkaller.appspot.com/bug?extid=ead9101689c4ca30dbe8
<3>  110     Yes   WARNING in btrfs_finish_one_ordered
                   https://syzkaller.appspot.com/bug?extid=6e54e639e7b934d64304
<4>  85      No    possible deadlock in kernfs_add_one
                   https://syzkaller.appspot.com/bug?extid=f50d605480fdec503770
<5>  42      Yes   WARNING in btrfs_add_to_free_space_tree (2)
                   https://syzkaller.appspot.com/bug?extid=554a2e08e4abc56984a9
<6>  38      No    WARNING in btrfs_put_transaction (6)
                   https://syzkaller.appspot.com/bug?extid=08b7cbf4e9ac1f9139bf
<7>  27      Yes   WARNING in __add_block_group_free_space
                   https://syzkaller.appspot.com/bug?extid=6931616d57696102d8aa
<8>  25      No    WARNING in __btrfs_update_delayed_inode (4)
                   https://syzkaller.appspot.com/bug?extid=768687d6d7c96a124e24
<9>  21      Yes   WARNING in can_finish_ordered_extent
                   https://syzkaller.appspot.com/bug?extid=085adc3f91549d11066a
<10> 1569    Yes   WARNING in btrfs_chunk_alloc
                   https://syzkaller.appspot.com/bug?extid=e8e56d5d31d38b5b47e7

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
