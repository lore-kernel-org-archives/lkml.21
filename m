Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704414;
	b=ImptJ1iuVZ2FwRi0KlieEH+M1tYAExqIJFqu7wXWQBJu0cIWbueVdLEl+P+VQxClKRqZ
	 UCC6xYflJdylDGb+DTfRB7dm7vRa5bVL8Eu/A2KuEC7pPJg+gG4l//5aOKhp3s6BSaoQJ
	 NXBSUYTZanwifmpNRLixVl0LGqOsRoAnXFYvNsMdy0k0DQQq77hH4VlHcDLeIGFywpRqb
	 fG5OeYGzdUEiIKNBaMi0YnBrZp/zIZrhgjcGMnjuog5j7V1pgM4otGeU2xIdGWUtK+vf6
	 0sH28X70ZlaC0yNccRib9ILpsvnFGrQRClqlta670Wsl9Xf3upPCNKXDV729sI3TJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=IevxKyF83x0F//sh20bM5gKDS5mipUJ5TDuufFkM9rw=;
	b=aFGB36lbDuv0HOA+QgLhHgoYMdMrrx+Dk6ZNZ/w+pCMntx0z56Tz+sApsUO9p9N+XX2Q
	 6dbXOqaaZbLjbYY9RC1PtVmYits13mjoxxFCNAmBCSDKuQsVbYpmZ3UW4e45DPjtwUxah
	 jGEoRuz87USWvD6nENcnG8nSg79ZBjyTiMz8dNnT5nd5h0tt1+H6cRHsN+eQTleMOh5Gp
	 6+y2uTrHOG8rRt3nmiiulsJhHiJKjpA/0D39ZyeVpQrSc/+enzZDHiCAMXAoFWNS+F/OL
	 X7gv1DC3yr/e26ACpxspKRv0RsPeg7KC7VtUMM9jp3Z8zcjhiRL2SSSkYvO7b6VB6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AF4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so4082222b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:33:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704413; x=1797309213;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IevxKyF83x0F//sh20bM5gKDS5mipUJ5TDuufFkM9rw=;
        b=io/oK8b30O5lYnac9sApe9MzP9PI8Urm/cSGDp4uM2IeFiDLElpLzxbZuA764x/lCJ
         f6qIfzK/A6uvgpltttAUgeVwEVxtnbu18DLWo3sCUg0ADYw/mNQnI+P4wlBVrYptblZ3
         eTnIsiUuEtaLIMgIKRr2+wuQWxUsIBKZPKT2oov3zOHHnem3T8oH9aBjg7l7l8ayI142
         6B2f7wazURxQBwTQaS8VnbSsICsQ3Gb6dZmBIAe5u9hkh8iPMHGOTI+x612pFmgYnLlX
         zEXBDERD9T3o6DXIiPoRMJe0EULCgVjgjrSxxJkzOrUd84y2vq59RMwGZzqFOfRN1ffR
         86mQ==
X-Forwarded-Encrypted: i=1; AL+hErFhpDS7E4JIGNj3NPN1E19ZnEIOnaNKAg1H01/Q5jxf0KLWB3hDuXnt/uQwmaXyojwoRQkCpXUlmG+44d0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8igLzu0NIA4TwQIw+jNtVBTYBQ70CqjmPAF+rcOoChnMMO/wyk
	WOigBOBYr+OSG2b9OFQHga9uW3Up1b68ByHw0BPRocP2O1gPc9MxmFe5gNKyKzkUfRx7NrfMmKZ
	AbAMTYfQJ0RvzGQamNCgV14Kc0chy3rsNuk6W2cPVlhbd9MAKeuuNP9kIJvU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a8:b0:57e:c959:7910 with SMTP id
 5614622812f47-57f205c5417mr12699238b6e.13.1796704412973; Mon, 07 Dec 2026
 20:33:32 -0800 (PST)
Date: Mon, 07 Dec 2026 20:33:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17889c.fe9f304b.d2479.0204.GAE@google.com>
Subject: [syzbot] Monthly block report (Dec 2026)
From: syzbot <syzbot+listadd7133d013c2a681e01@syzkaller.appspotmail.com>
To: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello block maintainers/developers,

This is a 31-day syzbot report for the block subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/block

During the period, 0 new issues were detected and 0 were fixed.
In total, 21 issues are still open and 128 have already been fixed.
There are also 31 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1749    Yes   INFO: task hung in blkdev_fallocate
                  https://syzkaller.appspot.com/bug?extid=39b75c02b8be0a061bfc
<2> 16      Yes   INFO: task hung in blkdev_read_iter
                  https://syzkaller.appspot.com/bug?extid=afa7aef0c237038586e7
<3> 6       Yes   WARNING: lock held when returning to user space in blk_throtl_init
                  https://syzkaller.appspot.com/bug?extid=1eb53c83ab8b0a0302a6
<4> 98      Yes   INFO: task hung in blkdev_flush_mapping
                  https://syzkaller.appspot.com/bug?extid=20e9a5e0dd424a875f55

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
