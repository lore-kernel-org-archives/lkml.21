Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634016;
	b=UX4MUZwt3cJ5PCruLx2NcyNMLy8zFsilYferxQr03R/Pu2SvKKIrfv4byBJE1tm7qmV1
	 UTHhF0xdBu6DMm31weIQ2jLsovlHP7n/tAr6IaCrcZWBZAbESGL9UA9VC+VNNbsVeAGA3
	 pkFHkbKdkPDFJGqfd+We547X9r8PcHWJa91Podw3df25AScV9XrRqFX19NOiX9TZJ6Aq1
	 pskwmbukk9flMeAjQAh/hUCa63c45M6vr5SuMJJnUJgqa6A2TuEmf8/x+2A++N+z/vTQD
	 fUlkAIM8ljznrvbBfVsoVXyZFdAYpoaEYs7VrzNTyjcImpGM39wO0rsyc2tyRV3mNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634016;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
	b=i5WorZzj0spD2KcQ5mLxmutr8WaPVlHTICLEikXxkXecWWUmIRxuhcKWy29d3LYG12+Z
	 Yc44iVxDGrRcHlJBXXb5CiiWZdnv55l3mX7Aahq9S7yHglOCyL95uYNklDzwnpiWWmRVx
	 1PTYW0qFJkedlSG93kj3OubRjPU7ah2gftFQtDobudX+OchcbORpgmr/SxVrQxI7MppDR
	 L4RXBf6Ocu9dppschpWKPzH7bZBvLRv1j6nF9e/y+I/uVsuDuiSprvSwzgoTuQYepS9eP
	 rEpcAwTYjH8EiV9EHfRBSbIRYTO3btn3R/Wl/o6eW4UJFYKe8FRCQx+2wIgxR0Q356w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6B2606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58c765b527bso5470476b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634015; x=1799238815;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
        b=JDh14mgFc0Pp4+S2tDxMpWc7c+87BI4uLHsW7n5dPboiyhByMcM1WrZ1QORz5uBnQO
         frKcvodtpksehSoiC7rrg26kAGiq+/8jtHZoRRoXZ5rn/ulggWkYrDMrJ19FskFiKpFo
         zywCzHf0e9VHHt6n1pR9x7otKyChgW+luCZsIihoI1Wgz79frNpHeglGBLT2X4BaF2Dt
         g2vmUNdQVFGe0m3WdQpsMbwbkzCcSyqjXCRwHH6YFVBbCXt7FC4pxrE6loAZtB1ro8jT
         xiQsN/ILtBX5n7awvF1sM9fI73FbsABDxlv4s9c3ijyQvTpFGx7Ggm6Ytel/Ta7KJyNh
         +zLw==
X-Forwarded-Encrypted: i=1; AL+hErGwI1i3cYMcvKKNxiJiPnoLemeYKyNDz6clLTDSQ3btxA2SBTGETcplUExqhq/N8CbdlGejCBAw7q6MGzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN0nULnvThwWYblJ3ACFG5Y12IDTWh8I+RIohcG2s01RJUWc0V
	2Zuesm1ybU8eTmUz6+mJiWKf+lKp+obvb6WgsfNVIxxr8ds+LPylAKE8jD70Uh/rQYfP5+yBJhS
	jjNvHcnSqY2Q8YVVL1+nvJp24dYCjrjksb2g9PQK8+51Ta6/GRnvden7NnZU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2387:b0:572:e0b1:18e3 with SMTP id
 5614622812f47-589a333f853mr22518405b6e.37.1798634015332; Wed, 30 Dec 2026
 04:33:35 -0800 (PST)
Date: Wed, 30 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fa1f.2bb10d91.2b21c9.0276.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Dec 2026)
From: syzbot <syzbot+listf3b4f7bf99a358deb041@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 65      Yes   BUG: workqueue lockup in batadv_tt_purge
                  https://syzkaller.appspot.com/bug?extid=61b202fdc410840f0198
<2> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<3> 472     Yes   INFO: rcu detected stall in sys_unlink (3)
                  https://syzkaller.appspot.com/bug?extid=c4f62ba28cc1290de764
<4> 457     Yes   INFO: rcu detected stall in sys_socket (10)
                  https://syzkaller.appspot.com/bug?extid=de8e83db70e8beedd556
<5> 212     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
