Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461240;
	b=PnF9/lqEVYRriglrITx+vnXc+0vDtBgy1fVQ7FHN1SJIUv9IskKrOZ2Z193wEgGLPVNO
	 D5MlGstxuzv78K9kxJ9Vi7K8veDORQUPSyI92S+tF6np90QzqHa9a9e7ay7k+NCTEoL9+
	 /3NROcBn86RFU0JJrEX1DS0/FtBDh9BkPocjtm2WCkSINuJq9ZHOf9zqhY6vd/A+nwT5q
	 ob/iTyh97CMaBP1/hxd0l7ih4ktUten/6f1APZO9kbeT64hvxrwvrYutOOmQFkYIuQEhf
	 81Eim3ROP71ql8DpP90xh7Mi81m23gDhmTduXthuQwCCZuFhE0a5theeDiGev7JqJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461240;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=A3yuprBbSB+NNwJ1gYuXRxRhACxOGNCbKaMNx/6qyak=;
	b=LAZTx1iw9UNR3AK2aVfa+sNIXr3vOutqyeozstWE/BiSEqRMij16VFETXzLNvKxqARPA
	 V3meda6ewTSgpUOP6cW7ecbitxpFOd5kzbgAk+/ibOOWW4VIQfvNHx15GYYULZqg0x7Wi
	 FMhlvYuvcOin0UqhxbKTQ46RMsJ19vzciDQZQ/fIQ9Z85rCM2Z127IKJNTVCgP02Y5Mjb
	 AawtUd2CIftHV4KiXT4msgMkDYIf53Pi9aWh0ICDl51JZVsYED9IbBHb9e27igq/bDiPf
	 RXit1yfX6CpmjltqJ2qFxC/94E0dh/ueIdhwYIxr0ymlexmWMNiJY9risYjqkiULqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF6A606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF6A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ea2c058e67so5930894b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461239; x=1799066039;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3yuprBbSB+NNwJ1gYuXRxRhACxOGNCbKaMNx/6qyak=;
        b=r2mUSSR7ITZBHFgBbFmfoDKQb4SQLD3OKgeceg2YKcFPZVTWxMPt2cXM7V4/Cgr1eh
         BbwW0mmhpkJ4z45HpCnhWMbMcZhsPx1vrdIFnPlJvedszpN2VsvwP7ArTA7NjX4OTRMQ
         bgTi5xRqwl+zn3xkEz6//B5M1Sg/f8Z3EmYgsI4ClCFULTWHi18+9AGxZwfLvFyLM3kg
         kIyPKWFOrEZalF2tfZQsvIIVjDd645JvtjE/h4BiQbyjNNkvfSwHwCB5NE8xbGptueuZ
         oF6Y7Cpqrp3M9zWVcnzXNRGINqLBNXiffQ3oMGKpmrIsQIMY70pb7TL+oI4XXJYSepvW
         GvSw==
X-Gm-Message-State: AB4q+uGSWuAZlEmNwscnwgJduO0/ew3MnneBRqVHkzhHAL1bDt8vtRo2
	0wZvzTreQXakAEPEGQpwP6eZIF/OzQisRhSt9EbUCwFHcgvU82QmtcWCMa5PPLMj2SVAZdo+iwf
	RBn9FDabCJHCZuZCno5UUxuHtmNeVcYEmdC1IPYgFccBzg8PyDSr6F/DtKNk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id
 5614622812f47-5899c7baec9mr17806066b6e.15.1798461239449; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0014.GAE@google.com>
Subject: [syzbot] Monthly mm report (Dec 2026)
From: syzbot <syzbot+lista88a52f96eb8f9e5ccd6@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello mm maintainers/developers,

This is a 31-day syzbot report for the mm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/mm

During the period, 0 new issues were detected and 2 were fixed.
In total, 54 issues are still open and 402 have already been fixed.
There are also 36 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  53080   Yes   KASAN: use-after-free Read in copy_folio_from_iter_atomic (2)
                   https://syzkaller.appspot.com/bug?extid=6cc93ec9a4035badb85f
<2>  9423    Yes   WARNING in trace_suspend_resume
                   https://syzkaller.appspot.com/bug?extid=99d4fec338b62b703891
<3>  654     Yes   INFO: rcu detected stall in sys_newfstatat (4)
                   https://syzkaller.appspot.com/bug?extid=1c02a56102605204445c
<4>  421     Yes   kernel panic: System is deadlocked on memory (2)
                   https://syzkaller.appspot.com/bug?extid=c61d6962d0b7e698439e
<5>  326     No    INFO: task hung in migrate_pages_batch (4)
                   https://syzkaller.appspot.com/bug?extid=f523acb98cd782b4872e
<6>  202     Yes   INFO: rcu detected stall in sys_unshare (9)
                   https://syzkaller.appspot.com/bug?extid=872bccd9a68c6ba47718
<7>  167     Yes   INFO: rcu detected stall in dentry_kill
                   https://syzkaller.appspot.com/bug?extid=0635dc2e2c3c21a6aa04
<8>  156     Yes   INFO: rcu detected stall in sys_sendmmsg (7)
                   https://syzkaller.appspot.com/bug?extid=53e660acb94e444b9d63
<9>  143     Yes   INFO: rcu detected stall in sys_setsockopt (4)
                   https://syzkaller.appspot.com/bug?extid=6e61d59e9d2150c8492b
<10> 115     Yes   BUG: Bad rss-counter state (6)
                   https://syzkaller.appspot.com/bug?extid=5981772e2b70777a3b01

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
