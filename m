Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926829;
	b=KIVALgj4veeyo+bX9YRgDTn6tIX1EPZbODksF1CE31tWyhHZ8FcloQYILgFwdOjCLxUU
	 Ia2mE6mnBDmQhFHVhQuw2MkB1ZIydcz9Z6TGVyp+vYwtE9wJN2W5K8cQtoTsIZ4GSOZk4
	 fPFXABLfLrtz8HDqgeEgaM9dtWp/W5A/LvgMDaR5mPow4vJkjIjADr4/ANkhPtwr9CUSP
	 ibGBgJlZg5u5i6uS8KMDXE0gYwQ+uKZZSAxvKIvq5p39YcyYMlFCk32U7E9oP6aGHd5hV
	 7e7av5WyV56LEPeC/f8VgHpl99topHcc812g8cmKqa22RjG/J8jC7exlMr6FMF4mfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
	b=vt62Jju95JeY0Y7V/hF5lyxlARJYnF1wclrVoqpuklhXZtUHYwrkhjP+phpqZqUfsdho
	 IH+GwpJKqMcnYjDMkesimJIfA+cw/EeSZuPvz70/3yi73veXDP5tIZvev2g+jtXVpqgtN
	 PZ/psWnW9dg9eSA4t+0KCvHoVS6YbZkem0Db4i6DibfntAwdKC83ox4zb7IHB0ExCnxnt
	 I6hBdS/3SictA+arIMBOKPASg9506IrU2A9nKUDTbvlKYcOhHpMyiN1XDfT/yEl072o55
	 kJm1Sx89FbeC+t5aE0DoR1DENITzAu5lCH4hHvmr7XxuMLNS5Pb8BhxAqkcQwQWsNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3AE606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86320da67fdso10213016a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:33:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926828; x=1796531628;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG4gtxa5P5y0zt8fPZZ9kKWqvrtPgqo/0fiTjnGosxk=;
        b=rj20OMx7PkRDQJcjVrCn8lh2/gb8PO/SPDGQRYsAG3y+hKxrxXnaitgTaHsoAgMAz0
         wQi3SumP3L669KX+/xWVjvRS750GOLNjDpixZ1hn+jIt7elN1yAR0dCGy58nn4WB+VC3
         NMYM7vWHXHS/2/OD1/vzWsnthAiq6NZBM5HVB3UBXLjGvqNq/Ie7roOvy02Sorxzs1Ze
         BAG2UHKoQJXj6DlslAvmSzmhWLmzdKWPPTaS7I19GMyHkiA7ESWZEbRePLFaWkfDzfAi
         pBTcdYunvjl7AlK0nKZUSFyQbtNS9S6NP1jWrBur8U0yoW9yOkwnuUHKMyurztYByuaK
         baUg==
X-Forwarded-Encrypted: i=1; AL+hErEP2Woe4oBq0WfBXbX+ui3RX8PteNjKer/nn1cjKchRhvTYNqnRcnZ+DC8pY1XJ+la5qo5WYHFD9+UibaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kvUuJRyynsjnUYWHS2PgyQEJsyIY8jOFoRqo5HT7l4NlmM/Um
	vjB0pGPY2uz5s9alWl9RSzvNJ/3aS4RMtV1/xzLH47Fr1wQH5ybHIX2kURJud91ZpskElkxCSQ0
	O2a85h6l2Me/U9KDVOddXrQ5kWrrWZWRwiITXRfSt6juqcu5NuF3WME4eQnw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2391:b0:4f4:3790:660b with SMTP id
 5614622812f47-57a0a60d67amr29849253b6e.29.1795926828456; Sat, 28 Nov 2026
 20:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 20:33:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0bab2c.218a765f.b2f5d.01e3.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Nov 2026)
From: syzbot <syzbot+list086aad87cc7c2e9225e3@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 5 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<2> 206     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<3> 7       Yes   INFO: task hung in br_ioctl_stub (2)
                  https://syzkaller.appspot.com/bug?extid=6bdeba54c73aa6a6219d

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
