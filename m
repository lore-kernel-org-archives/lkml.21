Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589223;
	b=sViugIhWckVxE73SdJoCuOgwNS+weDbtznhTGcGIeJ/lQFXuT+10HuJo5GdNyaKjq/iX
	 kjbim8UUlOf0HwD4tm3ttrYeQzTjnBavLXj/un1WXsCLWgaGBi687lCNQRgtpQ1muclOK
	 h+1iytqL5Ya5P+MR5NKgsHJy+yWGMwx3UhbQu7XTRkjmHNtPeiqsdAbYQ6Nzl/JfqPoSp
	 s8pL83nrI7eUaxIPY1/M87MO3+QbTvx8Uj0pY2Z1mkCw+d3Mska0IP3uz5DKaRqQuzWUX
	 /mTAIrgH2qoMrtAblF0FmxAuollugwy3awEswy0zumN9BytfgK3a/hRoo6C01EqghhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589223;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=YFxt39MPz8oysEv7F9Vcm9Chnq/p+5jh6pdUE1TO4uQ=;
	b=3jqz9WsMrglSCER0y1bUgxutNW6JlZLMtPzBIflSSUKkEbsN8aYtxU6cPzaWXmkEsSS/
	 PRxkMd66AYrew8dRmp8cEk9/4uFoc7u1PQ4rM/BKedCOmTJTdPJPv9pT2WtxoX1+8645h
	 TS1sd0rdOsIjwoBsgJ4yP9wGQSlSLrEj4AeFtxPqV8kLFmrbceT/ZKb5wCD4316A6b7lT
	 mwqMHS0dA59FQ7qo+0yMnC9eg5lvchXdVHR0d7FfYuUN4lsHWKLqn0t4/z8GCzYaS4thZ
	 9JdDisfB9/yxNpHAK33vPoT2/xhTJrk106yLO6e8sK1b+MSVm/uvtaXfLP9lTfZmfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320F5606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5384e381fbbso1950905b6e.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:33:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589222; x=1797194022;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFxt39MPz8oysEv7F9Vcm9Chnq/p+5jh6pdUE1TO4uQ=;
        b=vUAb9U1RQHJO1Z47nhEaBvrOEEtmqdd+A/nX6dg7/1wB3BWntvXaUFiu8WE3onxIds
         dDbBaX/out9QXNT9gzCXW5AyElECaLiTa5g8Stn6Q655oY1f2mB/zi9bOVQYzErCfgAb
         RUacbXg/3/4RBfMv7gPUklYHIbvVQVJ4WQ/wLRM+XbCghltP6pfxnpgpJtRIJtn1EE0T
         E6uXgTFKgl8Nsp8k8kM/hM23QfeIp0Xz92wM7nv743KjfXDytzVJFifIMeMTXFv9dvpG
         0k1sG5OcZoM1VKVj7R9nrWlffU4zf4/DxzDRrqJoT6bw01gtfntviu1V9hNI43elxc7g
         L2fA==
X-Gm-Message-State: APuU4Z9mDKd4TyaRB7qIZMPDK11oBJ/qlkYhWKVy3Z0oIZzjTuD4ulv8
	d56+aX3225HsvceW3HI3pn7Gt6nnq3kxdG+m844GCgQigPyXbB7Uc8Yr1zvcStqbjkpDkSttxKU
	aA7AFL26yqPYsXkLXVuMZHy5rR4F1mrN1v+68B2QmHyGSFOUluXYY4VxZ2o4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3501:b0:573:6ee8:2399 with SMTP id
 5614622812f47-57f2073dd29mr8913130b6e.19.1796589222279; Sun, 06 Dec 2026
 12:33:42 -0800 (PST)
Date: Sun, 06 Dec 2026 12:33:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b15c6a6.8e7d6985.3a952.011b.GAE@google.com>
Subject: [syzbot] Monthly lsm report (Dec 2026)
From: syzbot <syzbot+list9ea6432da759e6243927@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello lsm maintainers/developers,

This is a 31-day syzbot report for the lsm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/lsm

During the period, 1 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 47 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 125     Yes   INFO: task hung in process_measurement (3)
                  https://syzkaller.appspot.com/bug?extid=cb9e66807bcb882cd0c5
<2> 59      Yes   INFO: task hung in ima_file_free (4)
                  https://syzkaller.appspot.com/bug?extid=8036326eebe7d0140944
<3> 9       No    general protection fault in smack_inode_getattr
                  https://syzkaller.appspot.com/bug?extid=ce678add490179a73d5a
<4> 71      Yes   general protection fault in security_d_instantiate
                  https://syzkaller.appspot.com/bug?extid=d8a69701a6e796ad5d3e

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
