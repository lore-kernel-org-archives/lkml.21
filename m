Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013231;
	b=HTAhRedVUyi7X5PyM4uZjrjQEadMkqvrZFlSLLvYeecU7D0BUiaedROVd1oOoVS72YM+
	 pmIQ7a+WbU1Z7aDHW1HZ8U/QMRd5O9StzrODlM9QhfAm7srdrbDS/RVoPTzUpnvsZ5ZHq
	 5avsOO5TJS5vDBpJgcxXZfme0lphouvLhDBfTUmJE87ikCrYHeNfrQGy5LAg1sgaxKNU5
	 PLy7R1JR1nN0PCSULIZ5ZFJLCv/jg1Ac5gltNyBQZ5W+FCSFs1yttcDwg0a/5sErdcOhv
	 ZkOHVtyal3Iiu+5owsWjXXLBD6OiJl8bmzXt/vJmPGt7KCD+cvEJwH4X+Xo60y3890g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013231;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=KvpC+IQ5sEQgZ7IdE1D6ETtpWCji5IriyhwGp+3AYRQ=;
	b=JJmkzxziah+lkRkoocTcIglDz2MLYe38oP11KGQNEVloONLCIGrjvqpgB+ns9YJ6/SUg
	 xPf45+SEHGIIpLguMCpooOeQHLWyOmZl90JEVCcvNduHQ2DyRMT1afn4iWDfW1BiqD+Dm
	 wLFWaTzu9Q0sRCKLhgy4sj5lJM/rxDAxSYUDvLVd8rVS4QGLmZb2GpvtwH7jbudaCh7ek
	 60AHSjttirEH6tnXLH4vzYe3qpL4RcrCa3zofVOUuajvSiHayECoL7gp96NQElQOcxuVy
	 4y+PXkfwF/qEFJN4v8bHkfuFrH2Aj6q0yvPkl/ZeMQsY307SH7w+K0dRKPmDaTSoN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F775606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F775606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b2e1885cso10522111a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013226; x=1796618026;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvpC+IQ5sEQgZ7IdE1D6ETtpWCji5IriyhwGp+3AYRQ=;
        b=QD8cGIZlqGilTAdc00DdMFg01Bbb//MtYwohBN0gU8J4DS7UE6tbk80ooaq+dK87Nn
         ARCPvqWCqZ0kx5SPDEtKfABubC6E6ruI9AYQozTAvI1RFFih9yjfoWPBpzcsUWr3msq6
         n28GXgY6eb6mwQB+EqfN2ZTmafKFuc4pdlDp76vriVPLTheCVmxs6SSorzDqQNQBuPEp
         b9OKtfAzn6kI12EYZhvM1aj8rBo0mptsu6lQyvzC8xEtI3lwmKMfADZrwp7k1ym7o1Qf
         Y+4RWS/ciftFOKOoaFeVXSlIOE0gv14nhsEzLK8rUmlIbe6Qx6cSThOD3e4xc+y4Ovxl
         BlUA==
X-Gm-Message-State: APuU4Z+bEApa9qTuZxTCftmSOAp98g1FwNaMgptq9cnY/3rcUdtLwNWB
	9Hb8OAbgKO0CTcj7wNp4PFvq+8brsJ42gpQrBtIIA73pTHZlD+kAJbatcWs2MgS/GOagm9VmISn
	s1wi+JIxfJFi4UxG1tVzQx0wDfQSKePLYxBx6566Fuql/4dzL6QETirT8zhc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6711:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-57a0cdde540mr32889174b6e.61.1796013226168; Sun, 29 Nov 2026
 20:33:46 -0800 (PST)
Date: Sun, 29 Nov 2026 20:33:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cfcaa.3ba11d86.1c9c77.0009.GAE@google.com>
Subject: [syzbot] Monthly nfs report (Nov 2026)
From: syzbot <syzbot+list1b67bcfb5b820fc8b60c@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello nfs maintainers/developers,

This is a 31-day syzbot report for the nfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/nfs

During the period, 1 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 24 have already been fixed.
There are also 12 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 8       Yes   KASAN: slab-out-of-bounds Read in nfsd
                  https://syzkaller.appspot.com/bug?extid=561b859d032c8bf2fb53
<2> 128     No    INFO: task hung in nfsd_nl_unlock_filesystem_doit
                  https://syzkaller.appspot.com/bug?extid=0093d3ab8d8eb2fdde82
<3> 4       Yes   WARNING in svc_destroy
                  https://syzkaller.appspot.com/bug?extid=8cbdf9aa6c281a4e6bbe

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
