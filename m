Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733234;
	b=w7YNUUxUDp+7LPsY9W/3NPowFMJsQNDGTCNJx3DzTKSpRZK40U0Je+hjKOlPlLQpKJxZ
	 BcpOLA+EX8Ic5aBp5m5D9VQTKl6P3YXv7mLkVfIqbU866i7QSLA0/i3H23NN+pjsjkC1M
	 s2K9Z4mnoUVcIRVIfbWBdJJOchtqpOjSACqwQQxFDWfn+ic2MQiRQck5o+gtAeYOBXyeC
	 jHic+q09IzNHChEXdC3evQUKkNRNsU6yKIPJuxBdwOnCgrVQ6br/5z+4z0blDpml7DwxZ
	 r3Ob773pbBByaxW8GXgGkHpV1nELwwhnygNNMHZ/5rZL47JQ5UT5/4m/qPaMja3NA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=vB0jjrieSmDoYoONKRpVh25EQFkJMevZMaFsElDnjII=;
	b=s0OzsPHlHfsdtmbVIVNhsQ+EzYhBcDo4+xfNQ7FKWUz0lB3toc4JOHCPTg1lCoKXfiaT
	 19/RvnM9m6AK9tsbHwsm5LtDFLGti/ud9pE4Amk3/Dnv0HoxIiv1/FHJ9SyuBLKXF4wfn
	 ZeraX7IthBLx9SlX3itm2NXKFlKYEqXDldFd4TvaJzIF/WoZ9J/buuqnGJxZPQ5+JLW/Z
	 uyNsYiZRwpnmnTbFs+vi732KLp/xQLyASNnFT6Xcvsv8qww/uucJ2D7aMAUBhkiiAtYVs
	 jRphmsVjJiNdud7MyIn3bVGBG+oCoeXAG5YgrONJndszifqJmw8gVYUPp4jgs1juaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68BD606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86285932977so5184026a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:33:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733232; x=1797338032;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vB0jjrieSmDoYoONKRpVh25EQFkJMevZMaFsElDnjII=;
        b=RrQr1dlNjONPLJZWYXC+rfIu8YEktz4C8BTdW2w1GPEZCQ7/pi0XVDEU3yUbx5a5oe
         Ft5Aq8wV0G35zwSQ2PhhJeTjsg4WgeasjHDzMcR/8OIXRn8vpHplklnsHtjHjXPNyj7q
         nQbWSPmKsmyYs+7R/F6LuBN2ysjNFn1AuXWEqqiA4jM51GF/3q1rlzZ7lNben4I2CY7w
         VyHFm9oxy27jxMPio+8M0xhxkD0UQuPXwBts/SMVXymZAvHCSRHAbAvGVkRTIREOqhLI
         rn9U89N2GenWTJcjsJccNfMlPpCbIt8/nPWIjWIhwLkeI9Kbu3zcVED99ab7pFY++KLo
         8MOg==
X-Gm-Message-State: APuU4Z8/DvIiya1yupaJ03M0cWKjBHqhn2sbGzM2r/Y8N1p4nCoXKn80
	N19cszsZ5pi3OeUpyfjg4Vh1KMCHPrRyW5n2urGNMcmu9YPz5VsooOCwg9hWHggNTbzVg9Zha8Y
	PsnJm+xAJbsGTWrgfe5HgBRkcTkL8u6Qv3Z7leqCz6rQVYCnlFkXWDL+6+o8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c118:b0:571:c073:748e with SMTP id
 5614622812f47-57f20406192mr13083897b6e.3.1796733232485; Tue, 08 Dec 2026
 04:33:52 -0800 (PST)
Date: Tue, 08 Dec 2026 04:33:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17f930.f374d554.853e3.0010.GAE@google.com>
Subject: [syzbot] Monthly virt report (Dec 2026)
From: syzbot <syzbot+list3c2a3ef425ae7a34db1f@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello virt maintainers/developers,

This is a 31-day syzbot report for the virt subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/virt

During the period, 0 new issues were detected and 0 were fixed.
In total, 4 issues are still open and 68 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 123     Yes   WARNING in virtio_gpu_free_object
                  https://syzkaller.appspot.com/bug?extid=3590d97d8a586fa955c2
<2> 4151    Yes   INFO: rcu detected stall in do_idle
                  https://syzkaller.appspot.com/bug?extid=385468161961cee80c31
<3> 8       No    BUG: soft lockup in mac80211_hwsim_beacon (3)
                  https://syzkaller.appspot.com/bug?extid=a009aa73657fb9a84de5

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
