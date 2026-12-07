Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=qMmRM1ZUBEaIfrWQk4jUPE+yB4MTjvy0Y6M0nnXYGRXH2D3A7nTh1CiIs4t+Zz8fkOci
	 p7fS6L+pqJn2lRFuUTKFlAZ/NkJSQDuZdMME1HsXNVqEwgK+zbFpdmCzh+uq+/uLyGkmr
	 uZOrgx9RgL/viPLtPeAiGeqFM0A2uU/7cgaH1abb5OcdFrUVsHw6UTmx0I9PfqmopXKVd
	 k9PVupi1ksGEdA64uUzPy4YkMRcg8UNjWm47nKt+7QRqCK5XEw30dtw7Ep3wZZ99/Wk7v
	 GK0iZ0rgiv3mEbatAnSLdToD93Jgb2Y71v4Re8tIKp9p6Jc8Xbl+dsl/XfkTmWhmEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
	b=KdgVEPQ3mH9gquVzMfJNWQyeRp7PT9ixJdca6u7REMrkvfaAeeMCThm2db0AmzLoosfN
	 y6IOGCQq7MMi/bTIrQsGkMpd2va1xlmilaoaOtxDyI77CHjSM4u0EV3o9EFGLrBZ60nKi
	 oZix4vpn6SCPpZZFOWW2m4zglSm0PrldUO5ANE/MPSwIyIn6UMlg2ni/cKezJYqkR5FfD
	 Z3p8+trh5f69Lls5ls9xR4vQz2KubiR7BEYNME36bYD6sedeOg06WGHizTpMFBr2ZBr4u
	 4a2G7YkjFMCDP3UxPmfsxKkvSidVx7iqzcPAz76fW3NLsGWGyipaR2v2HlOzd5joeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5157D606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5157D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so3035632b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
        b=OXUXXgvdgq4hkDNjlhnIjKCrkSi0K4Smv5KK1MsViyy29Y3k9oIvArYBeJjRDj7u4Y
         ZEOYtav6ZoNjc/gskEFoVls4JW+3mpvGCgUG+KR1mBjI63ATYng2S0fbcr/GJLin8yth
         4iY7IcDNVUCQ2Cbqz8VvSU8+ukH5nXKzZ1OKzmFA+DtTT2BEOyr1512sIOhnug/GurVH
         V81AGlyOCkrBWlcj2HOpK5VbNSz7BJ2kKJMpVdJhONMUxFN12lnzetUaY/SaQKL7g7BN
         Uf9bggCatcldYyfokXq55cCOy2tRzWLb1OhuoGdit/bDDsJ6WT4AF9lH751YsBz3uLl9
         NEjw==
X-Gm-Message-State: APuU4Z/sIyWEmrBr0pd3NVuttZPFUJ/x07DJcuv8G6kzelODlKMHLx+J
	L4GUPMH46Q6mbKmJIoTilranFlSPrm9418LuY4IXYF/8o51syRLETkBKWauz3S6g2QZGTyI5m+I
	DK8cgS5EPp+OiIVSZq53swSZvZJMDXfvqq59cCq+V0X8Cvu1T+lR7vkQ5Bys=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id
 5614622812f47-57f20806496mr8340507b6e.47.1796646816667; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019f.GAE@google.com>
Subject: [syzbot] Monthly wireless report (Dec 2026)
From: syzbot <syzbot+list119b17d63ad77c24ff9b@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello wireless maintainers/developers,

This is a 31-day syzbot report for the wireless subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/wireless

During the period, 0 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 220 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 2528    Yes   INFO: task hung in reg_process_self_managed_hints
                  https://syzkaller.appspot.com/bug?extid=1f16507d9ec05f64210a
<2> 1392    Yes   INFO: task hung in crda_timeout_work (8)
                  https://syzkaller.appspot.com/bug?extid=d41f74db64598e0b5016
<3> 370     Yes   INFO: task hung in ath9k_hif_usb_firmware_cb (3)
                  https://syzkaller.appspot.com/bug?extid=e9b1ff41aa6a7ebf9640
<4> 49      Yes   BUG: workqueue lockup in reg_todo
                  https://syzkaller.appspot.com/bug?extid=b733a65a200ab7aa2cbe
<5> 25      Yes   INFO: task hung in cfg80211_event_work (4)
                  https://syzkaller.appspot.com/bug?extid=5506b2556159a1ab6923
<6> 120     Yes   INFO: task hung in reg_todo (4)
                  https://syzkaller.appspot.com/bug?extid=8f72a490f8e8879ee7e6

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
