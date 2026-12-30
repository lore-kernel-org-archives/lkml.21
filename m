Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634017;
	b=4OPSc+Gz+i40/+6K0xvIpbe4sgYUSnvIdK8FDVsq//BMQLkVPxmvPBIyx3majJp/gbN6
	 QOTHYDx7Cdjvxrtg7tnlf/51C6U8w4fSHZmKzJ5z1tB0PiBjbwY0VifenStdV6Wn/dfR6
	 UjVPHkLGjTUGuh8njgSh9tczo3B8MxDpG/Z865Grs7KeS+Rc9HwL9xzex00smtRX/6Vw9
	 kfB7V9HMeWUiILI0DL97pqyFviS6JGbf1eObSVivVmkQIe9QL41qipurt9ALdF/wMO9xa
	 pc3oAy0pZF9akE0BkFOOFcGqGbbeyo1YN61h7G6a9BNq+N0vJFQOWWvg99pQztGD9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634017;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7atWYEMqrqe9foP07S6UbPXrj9h0PajjrR0z34aDsNw=;
	b=BCmWl8xXFlBpeKyQYR3GvJWFNeqBjCLXru+pUwIwQIMhOjajBp/sRTOTDL3xb7r/HQXR
	 GQ6fbjoIAXju5v/ogb9aFNSgVo2xDihaGLTCYmsS268Z5uZwQS982kl+NNt31sA1hOiqy
	 /Rit/rnE5ILVTc/q/qpnr+Ai59337wJHadaPHnuiiD4GPoLQTiBBhIUsU4+i5vg1Q2OhR
	 sDhy0YjpZRpGVoXPDM8U+eKHgAgjnpXTtYRDkkh7hLZ7/6XxExgRIyfBUAQXOaORwt445
	 zQdMpyDtC21y0M+WvmMyAVFUqy2M2Mz72V0A9IuFtk5v2egb2/6yFcHahMkKekeSrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D31606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D31606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso7653470b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634015; x=1799238815;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7atWYEMqrqe9foP07S6UbPXrj9h0PajjrR0z34aDsNw=;
        b=XGPzDdMGU5eB0/sZOSVSyvFeiqlLk5jeT6zVihsHliQzsG2biULhJ0mNv//GUb44TV
         rJOr46lU/t4knpIfWZR3w+tpcri8LrZ9g+rBBRIX78bz6J+npl5w5OjKAdM8H9qBrlwn
         U62siIiCM9Zq5hXyyWWYh5eKzmGilVjRREmuX3jZZedlDO7c/fxBZIUUuLUA/Anw+8cf
         /Ro/zHwH/tPHoijcZbyQv0NmTsfVnZTYA678x/DoZ5fe/1dQL9s8BPMuBK/n/iIsjHHc
         8Wy7IyARwl2zEVMnHoSG9Ed1Xj+TdIvlfiHO9e0l+FbpTxL3kMZNRZ0vhdvXQ3BbHyy+
         dMJg==
X-Forwarded-Encrypted: i=1; AL+hErHR0j8C5UQWg5dNd8wfxlzPdndksuUcH4TZ3t+Aa1zTQozcM3QsTJTHFUVc00OUQocTp0Obe43U81P4PWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzK9VZd/rnsG/vZ9KZyCDZvMPoySoBb+pB2V1djkRh0jWU9VKx
	XgR3Z/HReSRucNtdH0Eo4uwZmBlBWkr4R7WUKzHjN3ewQ47ZYBxVbgHnChdfX7cckWd5pss2+jf
	TJIIHlzC9NGZwUYiyYVL/OwrnUC6Dotm+nnerq7AIH9yNjDgTLtFBE2mBIsc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5395:b0:53c:7298:3591 with SMTP id
 5614622812f47-589a04966fcmr22286600b6e.1.1798634015609; Wed, 30 Dec 2026
 04:33:35 -0800 (PST)
Date: Wed, 30 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fa1f.2bb10d91.2b21c9.0277.GAE@google.com>
Subject: [syzbot] Monthly serial report (Dec 2026)
From: syzbot <syzbot+listec893f07133178a1b3a9@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello serial maintainers/developers,

This is a 31-day syzbot report for the serial subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/serial

During the period, 1 new issues were detected and 3 were fixed.
In total, 5 issues are still open and 56 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 3897    Yes   KMSAN: uninit-value in n_tty_receive_buf_standard
                  https://syzkaller.appspot.com/bug?extid=559c7fe4b8bac56d38c2
<2> 4       Yes   memory leak in gsm_activate_mux
                  https://syzkaller.appspot.com/bug?extid=b5d1f455d385b2c7da3c
<3> 3       No    KMSAN: uninit-value in n_tty_lookahead_flow_ctrl (3)
                  https://syzkaller.appspot.com/bug?extid=a580c604e6bcb6ca4001

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
