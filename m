Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=T6uBzqMwM74weF5oA6nd0Qj0BQKNciXDOUm9ESLA7ZT8wouojkOp3II3wDUp0bt4T0Y9
	 /FeWOhul4AT6/6IGI7TiPNCI5zjkY3ZpvIQYdH5qeZ8kTIWvrx4crUhk6xDq3EctoqP+M
	 mS6rlrB/tL9tDDy7glCVyYn9xU0MBSlpDA2qLJFy3bxcDYGJy0zhBiz6KIZhrZY9yQtNM
	 mSCpIRlZN+4+s9JcbrMEt0rlmP77frkcSqPy7WiDc2+YShw7stLh3uH0hd3futVrWId6A
	 TxcGoK0J/xThynla4LdRLmZsw4dD77odDi99C9vTA9JCU4Injayp6PoSfovXYjxplhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ME+0k3RNRDTKIbu8muZvqQ32BHnlSpyQvXdwfkGgczw=;
	b=PYlCBFjTy7MyCZKpGql77AzxDVCdUZU/gYq3RpYU16qfMRZ2dLiVl6j/ep6eMrNKe233
	 qYsxkY3xfeA+JavSxLxkQxQZgUoTmigENZi1cwy9BpzeCoxzHgGQxYrM4mkIEVWQF7ltw
	 x1WTtku5e4Ul1K9hUeZ86XUYPCyEj3qAoFLoHH5EZR82pJMAw+OvJBmn4mWf+ToW4UGCh
	 64CkC1hkgoai6eg7gwtCwDDodne7dr+LtN3syvH0VEonAac12uYKQAJ3P/YxMA2tdwb1u
	 +JPeSZZVECBHjgpMfzF0WMa5rYTgpdZ1YFyTdMyjfKHFX3fmbyMgeEceLhKAbQQ98Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4D2606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-84c4dce8182so2918918a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ME+0k3RNRDTKIbu8muZvqQ32BHnlSpyQvXdwfkGgczw=;
        b=SERvnDfuCnz+spRXpHIJE2FsA7c3CAqP3fYLhCzQKnnCslKTODoZx3NuBh1360sQuC
         79CGms7OR7fZmb5KYZppnpC+sZPtqXn6fEnnpcTjRB81znb8BGF5CHOWmEG/oF04CQar
         Z9rkqMijLRDbJp/Wa5pb/5SZ3sYPt/K9ocPLS0vmIPkrEUTf1H3oQqYGhNhOxzMqVVOz
         QaqBWnwbqrZ5CUn+/vz5rMHACMwTLcckv0jj//grPAr854ks329DFNKBFS1nOG4sKunN
         0mPZOINFLpJtOhmcXRhgSg/q5rR5CLr0C82iWyWIguSTlRRO1jtwN/rzDPkDPCXXT9WR
         dpng==
X-Forwarded-Encrypted: i=1; AL+hErHFE1Pcla+5Am489iYx+uGHmMhClSxIjwhoQJ5zUbgT+sZsP1aoqN6EFA+/TWJ+n2yVmT0dGWFyCko96M8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+h2bEx5GaEFQICal33sUxR7fmhVTtapwAyuqu538m6Vme4VNhO
	0IiskdZcAjMimNNCGo//B0UxnjstAcFXTvmSqHLscJle0HC21S4yh3IVUOisXzRMK1Ggdb+NiWK
	QQGqt51C8yI7l5oCrWvzTfLj3HmpiJDwe+e2KoCSxr9RAUGUhV1PmGuoqyyE=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1ba:b0:572:e8fb:2125 with SMTP id
 5614622812f47-57fe99bc2bamr6066497b6e.20.1797194025723; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01b1.GAE@google.com>
Subject: [syzbot] Monthly ocfs2 report (Dec 2026)
From: syzbot <syzbot+list3a1ae89af8a0fe5ffbd2@syzkaller.appspotmail.com>
To: jlbec@evilplan.org, joseph.qi@linux.alibaba.com, 
	linux-kernel@vger.kernel.org, mark@fasheh.com, ocfs2-devel@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ocfs2 maintainers/developers,

This is a 31-day syzbot report for the ocfs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ocfs2

During the period, 0 new issues were detected and 1 were fixed.
In total, 16 issues are still open and 63 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  435478  Yes   possible deadlock in ocfs2_try_remove_refcount_tree
                   https://syzkaller.appspot.com/bug?extid=1fed2de07d8e11a3ec1b
<2>  50091   Yes   possible deadlock in ocfs2_reserve_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=5d516fba7bc3c966c9a9
<3>  20088   Yes   possible deadlock in ocfs2_setattr
                   https://syzkaller.appspot.com/bug?extid=d78497256d53041ee229
<4>  9618    No    possible deadlock in ocfs2_xattr_set
                   https://syzkaller.appspot.com/bug?extid=ba9a789bd1f4d21fcefe
<5>  6342    Yes   kernel BUG in ocfs2_write_cluster_by_desc
                   https://syzkaller.appspot.com/bug?extid=18a87160c7d64ba2e2f6
<6>  604     Yes   kernel BUG in ocfs2_reserve_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=fd05de09d1267725aa95
<7>  481     Yes   kernel BUG in ocfs2_dio_wr_get_block
                   https://syzkaller.appspot.com/bug?extid=f8b081be889b639423bb
<8>  306     Yes   kernel BUG in _ocfs2_free_suballoc_bits
                   https://syzkaller.appspot.com/bug?extid=2d6d9df993967dde8297
<9>  38      No    possible deadlock in ocfs2_xattr_set_handle (2)
                   https://syzkaller.appspot.com/bug?extid=b4732eab3dcd27c32ae6
<10> 74      Yes   kernel BUG in ocfs2_populate_inode
                   https://syzkaller.appspot.com/bug?extid=779d072a1067a8b1a917

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
