Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099624;
	b=we6DOhmtje9s/Gvt7tQCd+603SvUUJss9wDH8d1C8sckCFOYdbXZ7zOq7PoNRYyPWjgB
	 ySQ8Tcw4K/FpIQoGRwOZs2ae4gex5VMv5Up5vLYkKwAeHYPwXVIvsRRHfZPDfbcN3YLrl
	 CrXQ2/jmGixVQdSZfbBJ1hX1HrR7ygMRXFFOgn74kewAQ29Ahr/9XepNY4Epq2J1ccaT8
	 NjMlQfRmPoWWPN7x2yDW5JvCDQSJwkQ8hGFnB4od27ytVw4PsJo0Mg4jvYi/MSDjqMk9M
	 916XFg3/Q81kar+MWopFEyZVfbFhLXcSv0xl52a71sy/TWQuEt0tN7sVIy39njrj3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099624;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=Bqqpn0Ax8SHC1OXfCob2QmsyPzzHOshvgb/mROH3e7s=;
	b=CfVfrEtEtvJ+05hCsyRtNMXgC7nV02aX1fDajgDm2idehT64XMR93t3Y9UpJ/wpRzkz8
	 5NxxL8OBtwsvhNThSoxLr3NGxG4BiZ/m9lDP4nL+/bbQ8BTvIlQPoeg7O2djXBTfDNhkW
	 rkj7W3w7GlI+ubn7yTCy4fpf9CzufvEUqH9117ag1dOi4fZVHtejuw79EUlLakCnG+Fq4
	 +nCwr0Prh4iklvMtT3sNS66txqs/Y55pFGMsqFi0APjMxC5RwNiH/zmfX4NCRAf0jscXF
	 L9VfnwJyu8Y4yvGv3leGUL/pjqudSlfu4ELXvVnjpDelfzqCgGxfZhv9VeIdXZssdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8F0606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c7f887ac6bso18975086b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:33:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099623; x=1796704423;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bqqpn0Ax8SHC1OXfCob2QmsyPzzHOshvgb/mROH3e7s=;
        b=MapcQccVikDjhn3mqcMkTmWBL5uAN+qmrIsrEZp5p7Ran6ITpNovB2tNlYuGBY6pXT
         PyD1vUanqYY2R6kg117GNOVpRJVdJyWzWFE8W0Us0NNXugdIPgKmqMT39J3HbKiLepf4
         kMw7R0l+CdwcJgC+1OVsV/aCBeuAxspqD6RZKiv2x/1ISylC1UicHgTklgRJ8zCLvMHI
         UZ6PdeKvtrnetscm2xWBA4lNw+vI324YOVof9aEGoIH45yOOn9l5V44f3JkMsR5Ime7i
         wAt9WFvj4/vIVVQENuz8Is9CHirFzQ2H+riWcKt3NORy09NH1uLlz2fnA6mL84JRLLSG
         L9BA==
X-Gm-Message-State: APuU4Z+xKge+wb1rMJAZCAVe7QZuX4fgjI6onOO7TV0/fDLA0vxk15uT
	KEIyVAwHkxqRNXXEreCjVN89Flzz+fvsNyet8P3/Chy+XF7qcPocFtetbmVeMvRS/GP6bs1EY1p
	u2kX9t4ZwJhOsaA7PIKkv/JDM8CpugDVO6oKNkljK6agDPttQF3OOmsbeA0g=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c123:b0:572:1c6:60fe with SMTP id
 5614622812f47-57a0a00908bmr37438533b6e.30.1796099623001; Mon, 30 Nov 2026
 20:33:43 -0800 (PST)
Date: Mon, 30 Nov 2026 20:33:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0e4e26.8e3793c5.1bab8b.1358.GAE@google.com>
Subject: [syzbot] Monthly squashfs report (Dec 2026)
From: syzbot <syzbot+listfaee1f6bc9b363322ef3@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, phillip@squashfs.org.uk, 
	squashfs-devel@lists.sourceforge.net, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello squashfs maintainers/developers,

This is a 31-day syzbot report for the squashfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/squashfs

During the period, 5 new issues were detected and 0 were fixed.
In total, 5 issues are still open and 14 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 44      Yes   kernel BUG in vfs_get_tree (3)
                  https://syzkaller.appspot.com/bug?extid=7b1d0ea11475e857d063
<2> 16      Yes   general protection fault in lookup_open
                  https://syzkaller.appspot.com/bug?extid=0b7a8fb8279a59e8a188
<3> 13      Yes   general protection fault in __d_obtain_alias
                  https://syzkaller.appspot.com/bug?extid=5d7ba5f6127ed887f459

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
