Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=2XU8dSCjRhG1EVe1GJK8pDg6CiQmPhhWH7jsDBY7tU/IipfbYF4WXc6BoNOg6A+qntRf
	 J+FZZ2Su2Fvj/qtH7YB4XE5msW1CZH0WBQR0nj+SKgPf8acj/iZDQSO1Lstb/XeKd1uJG
	 vls2L/44FRxk6o3vDV9V6vLkeGyvgsNzjOiUa60hQDU0EQHE4qIACEGYwWSY8ZvFRXUEj
	 pT+6yh/LHqjcJjo9qBZiC8pXaHEYbzODdH1okH+nVQ+SM0OdGOyWB/DZBwvuEYHhIZep7
	 tVz5MYA8H9oHosJsoCT8hcelVjWBGeF/8gJDKDBDG+waU81a1qjPe4pBnBM6PsEqBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=2ZnTftB8XLuXywdWewE7ZM3pFe9bbKA3/aYE/EB9+aA=;
	b=k4BLkJVqaEJcQspiz2cAd2/7Tz6h5Fk0D3FngF1CFiv4OGiy/wXD3T6cnP6tiZwIFSJN
	 RdGBfaZj3jwIvSMQaMzaUlvJNpYhMMX79vGryHXhJKbwnFfHVieu/cBZ+vK2VcptVsawa
	 rI7/w3yL7OZh4t19Ehn08g6Ps3ug+ap6JpD416bH2ZtTd6qi7GjmSxZqR3D8ruV2zMKE0
	 CmXIfpytqbSJht1DqZGwvBURglVzbqknBj6xgoHJZRdO4Tp1a7gZrXn0yH4okKfDKeYzd
	 HhuLhLe/SQHz35SHjF8MJG+SVVbmE3ZUZsS3Cq6flWuRBibg2qtPwEI+Zm6W1hOgW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4135B606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4135B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b2d1eb484aso3580089b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ZnTftB8XLuXywdWewE7ZM3pFe9bbKA3/aYE/EB9+aA=;
        b=GB1fv94Flh22rhN0j9NAov332qdMLKZY4O7LEXMbFWwO/exbYDBbBQNBWu69ZspSwb
         ZB6P7xs2UcSilfiyZ/w6r3kHD746AKfUYBFqHOSakJfXAR8kzeQ+sdL2Bppt+DzD/oTr
         jFVD2Z7QRhdeTWaLMXAQRwYtH7McYCh6+gj+ygd7HVg8ZfCnDzt0n5ZRsxOT7SQOUtab
         XHVUdVWxzQSlNdsc3jAhYBmSHyq4gCLHBUXOnZuqUDXxKd6Kja4D7IiJo7hgwI+2R0Jd
         AnaIi4SRQbs8jciD61i4ToWMNnGhfUunlg22BEgW3OZUGcJZ6L77qEhelhOOs9ZYdUXU
         6SPA==
X-Gm-Message-State: APuU4Z9dmb5ROhI6xpcivFtZWYQf+6/YWETxuaZ78XTw5jHljx5Klzk2
	NgJoopt5AOOqWLRam2agh4hyq8EZfEmnIhO1S3esz2yg3xhTHfLA4kk5v5kLzssqFS440rJ/d2c
	Qo2zRO1dIgPvRNxrnOJaL3xMQY6vU+qlvTJkWQQRY5DQU6Hnr14juP23A/6M=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1907:b0:4d6:92f4:d684 with SMTP id
 5614622812f47-57f20905d7emr9824404b6e.63.1796646816378; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019e.GAE@google.com>
Subject: [syzbot] Monthly usb report (Dec 2026)
From: syzbot <syzbot+listd609c51e75fd0af02849@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello usb maintainers/developers,

This is a 31-day syzbot report for the usb subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/usb

During the period, 5 new issues were detected and 2 were fixed.
In total, 92 issues are still open and 491 have already been fixed.
There are also 31 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  7758    Yes   WARNING in usb_free_urb
                   https://syzkaller.appspot.com/bug?extid=b466336413a1fba398a5
<2>  5058    Yes   WARNING in usb_ep_enable
                   https://syzkaller.appspot.com/bug?extid=7b70c4a6021fd49c4151
<3>  3092    Yes   WARNING in as102_dvb_dmx_start_feed
                   https://syzkaller.appspot.com/bug?extid=3825a6102073c418fe41
<4>  2715    Yes   KASAN: slab-use-after-free Read in v4l2_open
                   https://syzkaller.appspot.com/bug?extid=1a7507a194fff09e5c44
<5>  754     Yes   KASAN: global-out-of-bounds Read in usb_copy_descriptors
                   https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c
<6>  682     Yes   WARNING in ttusb_dec_send_command
                   https://syzkaller.appspot.com/bug?extid=ac9880be0b0b1a5f54d6
<7>  452     Yes   INFO: task hung in get_bMaxPacketSize0
                   https://syzkaller.appspot.com/bug?extid=f7ac46d91cf13b4591a4
<8>  214     Yes   INFO: trying to register non-static key in as102_stream_ctrl
                   https://syzkaller.appspot.com/bug?extid=2a3de29133b40e8f69f3
<9>  182     Yes   INFO: trying to register non-static key in as102_dvb_dmx_start_feed
                   https://syzkaller.appspot.com/bug?extid=3f395d8da879a58fb019
<10> 106     Yes   INFO: task hung in kernfs_add_one
                   https://syzkaller.appspot.com/bug?extid=e4804edf2708e8b7d2a5

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
