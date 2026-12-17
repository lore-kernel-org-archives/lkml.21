Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510828;
	b=RP9Hen0LPrXLaTb9t9n46jMXkM0sTSDcvE9NDffmNinW7IOiUF08umm8f+gW6KJTCJ9n
	 WNnU/PJAGGK3JxPDsI+CTsxv9KbliGjs/1QfTuJz6MinJwJGkjcFRx/9WCZLDqZ4XekVa
	 VRXrn/DcTChmvZxYTHkT+P3UM8inSuxKaryDVX3U6lrthejXCcKC1JDKYw8JFKNqJ+SRe
	 MGoFGHnv/hMtcqAMlzPJJ9+rHa/nGBlNSdCbC+8lgJJWrD2rlzKP6r3y1cYhZ4KYOHmOL
	 MIBnfuNqpF2qywWWvaCB99kQxoG5Cw4Xcq6NgSTAiU4ik534mlbaJGKLNP1TSjJ2EQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510828;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3fSLBRMTgKPlTGVXYB3+sx78hRYHRN9bdMBhtDaYLCs=;
	b=lVIpLij54iA07YZRJ/Cme2V5TbQppLJwOu+uUsgT7XuMmlDWdB2f/LSJWwEL1cCw9ySh
	 vK2JkGzgjy4vyRGZEHHGrWfnp/hMO6TX5O0ksljEq0BXcGC0NIeEC8nmv8fAAtFdt2TBl
	 JxKcCLOagUgw45oJeVtN3vAXIKPa7LjGac6KAbYifmAeDa/M2hNHZb0frw2lC8juQXxSW
	 fvW8r4iVJ/a+1iJ5ZpuBGdB2upPsC/1pN91xJ3sep2UASx7chLT3t33VsOkavN9IdlKf8
	 SJYe23UpzLvKB/Vlb+PWNaaIcteNq0emAqwF/4wHr+RiBvuzodgjzjfh4ICgaAjxnHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D48E606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D48E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57f046962e9so397508b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:33:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510827; x=1798115627;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3fSLBRMTgKPlTGVXYB3+sx78hRYHRN9bdMBhtDaYLCs=;
        b=A65izHG46SbJM4RvTrmGhYPYcGjyNtTMYD9q5Dae0k4ziXaCKZ8oRD0V55S+MK96Ci
         ugN+iGgJXd8N/UiqA7RrJHpWGv8B7glYG0z+PsJ4ZTkXNbWbeVMRybVPnrS+gnb5XK5m
         WtbEKwrWaR4BeaE2M7kmTebd9qWDt0LkXog5DkywSkz4IuZ3FKzMue9hfBmoWXgFoqJR
         Doq9KW3knDlnBcYC/yb5ryAJoyIxe8/YLpmPFPPeyVZyO0PDQVpIhDTGY7I/BqbcSqf9
         rH9o2hu5MDSRIt28n/oHRGklyKKQOCZlIo4lfHRNZ6EYCH6A5lk1Rl+bdyYdwOSv/en0
         7eOQ==
X-Forwarded-Encrypted: i=1; AL+hErFblUMbz4NsFXUmK3RNV5F2PUOZMN1L4F2U1CABCM4PAYJfF8JsbIJ3Hruky3gCFodkwr1zUxBbj37L6II=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdlMRO5frz9c8Kcyr6xHpP53fFYY3HFu1aNVEjGoXp5Las42WS
	Z/YWCPk2dI7bHRffgybuiy4iA4VjkwsIT/vJ+5BMsAxK5ttVs+QY/m67zKrWy18RuPzi5Ysjyej
	8LeVqv4z7p/p3isdne1S9a1cHbPPjsFAEx8K7+fOzEP3G5JGlWx+fSGw71cc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:13d3:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-582729786fbmr1093795b6e.21.1797510827292; Thu, 17 Dec 2026
 04:33:47 -0800 (PST)
Date: Thu, 17 Dec 2026 04:33:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23d6ab.85da8077.280ac3.0007.GAE@google.com>
Subject: [syzbot] Monthly dri report (Dec 2026)
From: syzbot <syzbot+list11b04fbb4fc2bc264697@syzkaller.appspotmail.com>
To: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello dri maintainers/developers,

This is a 31-day syzbot report for the dri subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/dri

During the period, 0 new issues were detected and 0 were fixed.
In total, 9 issues are still open and 46 have already been fixed.
There are also 8 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 8428    Yes   WARNING in drm_mm_takedown
                  https://syzkaller.appspot.com/bug?extid=d93b9064fe5f74af3aa3
<2> 169     Yes   KASAN: slab-use-after-free Read in drm_atomic_helper_wait_for_vblanks (2)
                  https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
<3> 98      Yes   general protection fault in drm_object_attach_property
                  https://syzkaller.appspot.com/bug?extid=1944765c3659f63d3777
<4> 3       No    KASAN: slab-use-after-free Read in drm_sysfs_hotplug_event (2)
                  https://syzkaller.appspot.com/bug?extid=f5ecf25277b844fd38f2
<5> 3       Yes   kernel BUG in sync_timeline_signal
                  https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
