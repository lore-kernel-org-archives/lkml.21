Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346021;
	b=UIYfdx8JP+IRaowd1O2A/IiZI8mbizaD6czKguKzA25XcSIw7GS3KYVj1q7m6JdSjmbo
	 dhM2/FSwLrhzlHL3hBCo1EBHoJQSKANJvDkEn3F8myqmkk5tgVy1EozHnGzkncxg4htek
	 f3T7ucK1RXidbSg4sKYdElVCJpZZSPsrEJJKacGDU4LUqafkLvtweFB9SIVcf4FLUYgtY
	 WdL8AEhonDNHqQiJ9zKfR4M21XU6dyEM7wmr9TwptYxaKcb2C6l/AJhjiu27S5I5qgQuE
	 b2X6kp91tHdR3HY/I1eka93cTQmhMCCWnyQtpFljp3hXTKF5xOhjG7fMb7WMuMYA4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346021;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=y59c57wXfCpQzkL3zYcB26RTky6fZnyejTsGsTBf+y0=;
	b=wGwMSSH3I+DtCUNAr+/dK7/CgpTRi5qu6btbFFgYUueEzLgJxIPmfwjC6pE7ujaFZWb+
	 bQKGz7DcRl4jK4DxXjH1flPdPaoRvlUoP6hMCd+AjNRAv50roJjYo8/xvzny82lSPJZb4
	 +tjhzGm0/d2omhoULZfrZ0QKS1qfWx76dDEjkPaTyCAue5/52M//NkoZW8N7Pc0BWjXwv
	 NOeu8Yue4+qap5DWRI91PR9O1rf/LR2zhWYXPaANHo+w2KeEJm2m88NvavAiYoPP0vcI3
	 lt3cfqWspJRXyxxPF/IxxslREoC4KfQUtcshgFxoYrVmSnrhHL/ZLKIy62O12Ti7mYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622D6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86668744267so5006366a34.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:33:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346020; x=1798950820;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y59c57wXfCpQzkL3zYcB26RTky6fZnyejTsGsTBf+y0=;
        b=PACOIJL5ev5WvCoz545xvVa10ry4EdJymT0b6uLw5uIvR3psu9qpRv0QSG6ED+Pq7g
         dTZUqtMSYd5G7v5V9nEgy91F8nAmf6jGw6pRDY5kWGw+oariAvPC2XOyiz0BHq6ygQ5V
         93iwrVFIk1VaeFigCOD8WBDmFgHmIH1N+PVx4inZbzUjwl3Y0WzzPt6Hz0nVR9+IqdNv
         +ZWzjfAQKS4Esvpw/yE/STlTBavsLqkLF4m98e7mfdPlb4VnnLCqO0vq1P4P+ZkeqBAo
         6rNp4SrVm8eotRFFWddV100V51PQDboA3i/4V6j9vwF7reTU5NbDkJHCjm30yWtftm6R
         PVyg==
X-Forwarded-Encrypted: i=1; AL+hErHBpt3el6R4WkSjox66+zm1mlPvmOSZ1DRxgUev0WiXRkCt0RDzmzA+pX67Q2rMPtTctGHO+XB8znGL27o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEqUAex8Ysu/MEsE2bHzLYjTQuMxf5g8XXSYM+iap/Np8J9qLx
	p+9oAL5yVsLWua2dBcEjXiPbZRsKNukYpjl57FOV6ixi8jMJBRJXnans+h7s/Kuxdl0vaih9/Nz
	s+XHvPWmXtpZwTneKw6Nz0t04oi5NTO5TukdesIm32FWNJDU9l2DTRdRN16U=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:14c2:b0:580:87c6:877 with SMTP id
 5614622812f47-589a2d4062cmr14336898b6e.26.1798346020546; Sat, 26 Dec 2026
 20:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 20:33:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b309524.cb0b2b3a.6cf20.0069.GAE@google.com>
Subject: [syzbot] Monthly input report (Dec 2026)
From: syzbot <syzbot+list8029cf6ba2d08ceb3774@syzkaller.appspotmail.com>
To: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello input maintainers/developers,

This is a 31-day syzbot report for the input subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/input

During the period, 1 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 87 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 657     Yes   possible deadlock in __kernfs_remove (3)
                  https://syzkaller.appspot.com/bug?extid=1075f6dc93f398c1857e
<2> 44      Yes   INFO: task hung in devres_release_group (2)
                  https://syzkaller.appspot.com/bug?extid=d789904ff97c2f3dac88
<3> 22      Yes   BUG: sleeping function called from invalid context in __hid_request
                  https://syzkaller.appspot.com/bug?extid=912222e4cb82423535fa
<4> 6       Yes   general protection fault in input_ff_flush
                  https://syzkaller.appspot.com/bug?extid=788733b16e87faa63deb
<5> 5       Yes   memory leak in __usbhid_submit_report (2)
                  https://syzkaller.appspot.com/bug?extid=e2c057ea576d2644e2be

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
