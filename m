Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675636;
	b=EV88Kctp/mRf7gUrM0TBefS6jNkYhi+tGZv9fEVpZdjyL1dYqnDNa/7Vu+Z3W4DZxj5T
	 NHHEHhdda3hBERTnPCU+hq0ZaXap22uqFE3qS+e8BrZ427Ly9MJZT8Z8YFwmF+opmUMXw
	 5lWWTprQLSuXmIv5i2dmq0+uoyka1z8wN5QBGXToTbmyGngF+61exW6C7c/IgIw24nbzW
	 Ius27zjvVIOnp0NPbhBw2T4Sn2GbcOeT6ltvko7AN2dWYo0AOsdTnTg/OJxeen5cv86pI
	 Kvt1P2I0g+iso1+0SqQBLZFrMFx1jtrJTUTQmfMcVy8rfDmFCfjoWOTVxXFuLyuvjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=cotW4mTZWusgvOjnMmZnP7ZCLrs60cPo8zgILHt1Upo=;
	b=KS1h4PTFec8gCRNtk3/XlX7mhzMc9x8OThA/v1iMfmHrOLZvQrgaU1VDtQNSzFthf8p9
	 yfR5PORTTPRCBUBqyZrSuqewhsGT8fpCIlYSkaz23dionpjGn5jSxeQea4s3VrFnxHIPV
	 uLgcKeme7Na4+Jj5SBYFIfim5PQqUXkELqyMWsastYP2PdaVSrcSFWGHTbuqhyKSqyzH+
	 8gI/fej2DGrt/mpqXKPGJqqXzCXzx7ecVIsgCvAveLoG+m39XKpqO3cQY+D96aSIXkrtT
	 lTyebwcDvt3rIY+Ys9s8YAA6LFd/4QoqYGVw7UlWzRNbWNCMilSjYfyXsklqNh42ecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12E2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so2297715b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:33:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675635; x=1797280435;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cotW4mTZWusgvOjnMmZnP7ZCLrs60cPo8zgILHt1Upo=;
        b=19X0/pWcMdFBsL4DkKr3Veqt05ynoTPnVtgutLEjwLPNcrSrxPPz0L2uh5GC19qcmy
         X/Oy7MTOde5TmsxAQxXK0TQPVtyL07s7ZziKWZbUNccsAw3CcmEDGVJqAeiyhC9vbGCV
         dOpkEzyT0K2Zq81QzLUzrsC/b5EkUOxBkgqZbKKWC/mCp2oJEPWVeRQC2MsbLAYmhhxC
         7w/hDWohchOkjKEibEnVyXmp6A8XQ75jJ5KvThPMWMA2w7It7EuyBG8hTqhP+udNFZu5
         W9RWGsEgUp6/DYmlwmhQgfCQnKHt55swoBKLQX9k8cacE0j7Jq/Rkb7hIvAkmlvgUQ1p
         P3Pg==
X-Forwarded-Encrypted: i=1; AL+hErEoCEWsqRV+I991jYgCKhEb2DHecsLXNvPNoLVJDkXtr1paAPzJt20IoMrXEuP+pSKYuzkIoBnb4Bwog9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z97jymNBagSOS580J3A7gN3l2ahDNtdgx+Pvx6+FR3Fi0pbzZPY
	XZabj+kTwSuCypWvrwfHufc3v8mvDmpMcG1KyqMKtVhKdR5YXMZg6p5ECcJ36Qf0xAsJu6OamZy
	YKfyxcnCRl6aOvVSiYxOWHiogHZWDnFUOn0t/wDy6WnU+1cx56oKiInr8gho=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:152b:b0:572:5316:2301 with SMTP id
 5614622812f47-57f2082fff4mr9622168b6e.58.1796675634887; Mon, 07 Dec 2026
 12:33:54 -0800 (PST)
Date: Mon, 07 Dec 2026 12:33:54 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b171832.7375a9b9.1d867b.1503.GAE@google.com>
Subject: [syzbot] Monthly hfs report (Dec 2026)
From: syzbot <syzbot+list8328449357acc6d4b33b@syzkaller.appspotmail.com>
To: frank.li@vivo.com, glaubitz@physik.fu-berlin.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello hfs maintainers/developers,

This is a 31-day syzbot report for the hfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/hfs

During the period, 0 new issues were detected and 0 were fixed.
In total, 16 issues are still open and 42 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 15777   Yes   possible deadlock in hfsplus_get_block
                  https://syzkaller.appspot.com/bug?extid=b7ef7c0c8d8098686ae2
<2> 12609   Yes   WARNING in hfs_bnode_create
                  https://syzkaller.appspot.com/bug?extid=a19ca73b21fe8bc69101
<3> 8335    Yes   possible deadlock in hfs_find_init (2)
                  https://syzkaller.appspot.com/bug?extid=e390d66dda462b51fde1
<4> 1142    Yes   possible deadlock in hfsplus_find_init
                  https://syzkaller.appspot.com/bug?extid=f8ce6c197125ab9d72ce
<5> 6241    Yes   possible deadlock in hfs_extend_file (3)
                  https://syzkaller.appspot.com/bug?extid=2a62f58f1a4951a549bb
<6> 1899    Yes   KMSAN: uninit-value in hfsplus_rename_cat
                  https://syzkaller.appspot.com/bug?extid=93f4402297a457fc6895
<7> 1200    Yes   possible deadlock in hfsplus_file_extend (2)
                  https://syzkaller.appspot.com/bug?extid=4cba2fd444e9a16ae758
<8> 40      Yes   memory leak in __hfs_bnode_create
                  https://syzkaller.appspot.com/bug?extid=98547b0428b6a6a3467c

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
