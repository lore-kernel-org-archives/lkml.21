Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893218;
	b=IrbqL8xXHkFT5pYoBxJf71jjAA6UC4x5qnAZjWkPBpJiQbFaXmYJjzBflj9U57M6L/Wh
	 SHkLCma65ryB+CiAz4dBcxWp2lFjCT0yzg3nFfcSaYrvXgFyclFIKfts/nnGdjwy8JhAc
	 ppScOdbW2W7f82GYvxLybOCvwnQ/KuatEMPUAM9o2nFbxNuUHTn7giCIHFfs7NbTsxZru
	 /20n1C/MbyGWcOyfZ8GSQjV4Gu8qCwoShjWBe/AeBG7QTk0Zpb+6xBeOf7aoqp1FoiIOo
	 12Mo5iZuZBjim5OiegenypUHXl1Hi1a4EWG6/Mzivctv6XCjTFuMgSA0jbTBKCsigbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893218;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=+OF3PRVxI5ucsZ3sCaIrDk/chsEDhdf5OJ1HfSvrPps=;
	b=ufFELli6GPpeRDqdEdS2OSdDIXXB7Wlo1QgCUO7mjZkKXPuHX4x8CMli5482xUYTX/EX
	 j7QUWeFNMoqHrNqviY1cqwofIPTQDg7mghYBrtc5r84vsBZuGCEJJvydYk4KO1KYwvGkF
	 HSTUGwkBjU1ir8v0tO81LXsO1f4TdfwS1F/l/u5CHyHvefzZT3rrUOEI1nouAqW5/xeK/
	 hcJXk+san0zRu9Hlo5oHVVJ5WPRkrEKM5cB/bYwrqTxzHHeKkoBWx7/CGgy5qRHsjXqLF
	 ndcA1+bV1Lg82F4pQgjTVvyqS3WtyzUW5Acyp1HPSbn0U744L6U2iAXayxR5l7SAW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD954606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD954606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58b2e1bb8a3so7767847b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893216; x=1799498016;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OF3PRVxI5ucsZ3sCaIrDk/chsEDhdf5OJ1HfSvrPps=;
        b=0vUQzgiAmao9W8pq9pGGE66gkyPkW6Mt7M+mLgGWNhhMn61vapI7FHmj3KNhDMqWFW
         uBn2NMPCOV/c4Qi6xpAzEflfiSnLcJv/Q8ubUcts3vMGwoSZjzm4ZOkqCstWiF0r8164
         I5MpLJ0Ir4dS4W+S1I7zMtHvLCvckHePzuHpAjrPf/s+KENS74Y4uwKBDlfPmKsBiR0+
         IsozGFPMajFY/12CqKhclghjYwOn3pWH6rQwfxaeEaUj6ufHJTOmx3jymMh8YPs/JCrL
         G23epyZQ12Q2bcNEP2SRQmbCg23RXPOATTRbAhikorPdZbPynx/y00tdiisRS8wUmvyu
         zmCA==
X-Gm-Message-State: AB4q+uHsUQKx82OpZu5CT5UImwYcJ24l2hnu7FWS2Dbvp1TBTEFnZXvk
	r7sld1G2ERCgeEPetyODIs/4MyZeY7CrUV6HuOFmAyjg6C+TOd4554EjzJls8qPnv5XWwTt5YiH
	RJ6MoeOjLDQfGpyWB7xVj2QmKZ839C/2QcccXsLEUZqtKLxCqJzp6NBjN878=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1703:b0:583:50dc:ebc7 with SMTP id
 5614622812f47-5892d698bffmr22527565b6e.30.1798893216406; Sat, 02 Jan 2027
 04:33:36 -0800 (PST)
Date: Sat, 02 Jan 2027 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b38eea0.2bb10d91.2b21c9.02ac.GAE@google.com>
Subject: [syzbot] Monthly rdma report (Jan 2027)
From: syzbot <syzbot+list85691056ec4b0da6f5a0@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello rdma maintainers/developers,

This is a 31-day syzbot report for the rdma subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/rdma

During the period, 2 new issues were detected and 3 were fixed.
In total, 7 issues are still open and 80 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 2729    Yes   possible deadlock in rds_trans_get_preferred
                  https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
<2> 1724    Yes   WARNING in rxe_pool_cleanup
                  https://syzkaller.appspot.com/bug?extid=221e213bf17f17e0d6cd
<3> 661     No    INFO: task hung in rdma_dev_exit_net (6)
                  https://syzkaller.appspot.com/bug?extid=3658758f38a2f0f062e7
<4> 265     Yes   INFO: task hung in add_one_compat_dev (3)
                  https://syzkaller.appspot.com/bug?extid=6dee15fdb0606ef7b6ba

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
