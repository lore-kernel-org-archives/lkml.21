Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358822;
	b=M/QNq86PO3M4kqrxnfKD8c64xjBKN5PZiEpAC8yPzW5B4uUS7CTWPeZj0s0+92MbAw/H
	 QzWa/ECe/4Yh5hQ4nFssUwSfJ9ViBxs5lLqvW3WFHCV8dr3ajhpPXkIAxpNcDStbhk23h
	 bztwXpl9BOfGMnBwy0XfEcl5A3Fq930tFZIT722OeAmbDkF5DNJBLZjTpLbPkBbTpwyjS
	 CBPf9Nk8BStT021qehBAD/ZTlnAIskvhAdxzRBJBb6WV0Q1C7lVxCpwonobJcIdYn0m28
	 PIi1Zx1xtRhhp4fkIJ//U5LIs0q9JODYY7cOyFcjt/Hp/eI5lKQMCj1uQeEbyVLJh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358822;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=z1mnCB3n0F21IsQX/rcPfsjxoCK5SFk0x/JWgnV3MW4=;
	b=KtqTZ1DlMugVmdDEDD363VTttwHjAQRayKXB3flcIhmkTbp1+av6O8cQLs1uvEji/iTg
	 N+i6hsPiFAzgxP/TulFTFwYFWekMSkTJAyWVHezGMgdfD+8Uvdv7sluIMGTfH/sIwdVcb
	 Rs7TMPhWzppfrYw31bazxtXZ4ss1d3y8izyYFddfjhJ9DBqjpF5Afgi9Hyk2FRmTYECBl
	 +WYMGspyb/Ewwxx3jHQ9OQmvhaOUjzCBygIhg/OOOTO+aSzpoKUGt9IEkH/Nr+wq1HqCP
	 hT7fTOrgbgb+BXQRm1dvnlr+cK/qdxZ/qCV79S0zPi/4l0gIP+bVySSiG+8Uc2OTT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D28D606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D28D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-847e2926d94so764123a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358821; x=1796963621;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1mnCB3n0F21IsQX/rcPfsjxoCK5SFk0x/JWgnV3MW4=;
        b=JWAX38t7SlUoeaznmUMxIPBMVwTXhPcpXARh6SgFSOf2brITBrp5UuaTTbRXlYta3y
         gn7vZE+XfQ0AwSiVoOC8ji32NufzqwpYJ3xHhT8wNToy6qsHWLKk60Q+/x21TX7tVzra
         aQ4UkeaHcn4RMU2BJDGu1N9NzSWYeLLV3Wk82zncKNate1jaBYOLAE0k9K/bpBPvOYfZ
         eUoi5AFCeldhdVoKkA2DcQ6PkRggyrmkDFPWIk2/7CaFgsIA/hjfaqYbPc9sntiB5CiT
         S6q+GS1SgdAreiJcN6gSbf8Yz6Rr5aJbtA2Cn5LuMkL0Ub+h76kZa+f+uNob97ls3yOB
         P/sQ==
X-Forwarded-Encrypted: i=1; AL+hErFDflZFRb6dly9tx/UMIKlQ5/KixAiNCg62pjOsYeYZ+hRfSPnKwPb5rWrHmNYleACjxQuy5IZtNmKvbZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cwvAxgyVynHfjOPhgAeECuVMpUChJ5AawyhPT+JIMNMnTL1zm
	10cyYC7BgCa7X4dCg0bsxzbQ6Y5SDIY3Br4aKz99lwBpW7N89784Jngp5RX3hEagBMtRc9Q/np8
	/7N07y2YaKCnnArJCPRzgsEr7k3k9aHr1Iv7zHDLxEU7cr/ab06cCrtS2WpI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:55d8:20b0:71a:cdb1:2fa with SMTP id
 006d021491bc7-71bf21b2b6fmr499678eaf.89.1796358821625; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0204.GAE@google.com>
Subject: [syzbot] Monthly kernfs report (Dec 2026)
From: syzbot <syzbot+lista59973b1487f7a65a7c1@syzkaller.appspotmail.com>
To: driver-core@lists.linux.dev, gregkh@linuxfoundation.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello kernfs maintainers/developers,

This is a 31-day syzbot report for the kernfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/kernfs

During the period, 1 new issues were detected and 0 were fixed.
In total, 18 issues are still open and 31 have already been fixed.
There are also 11 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 6670    No    possible deadlock in kernfs_remove_by_name_ns (2)
                  https://syzkaller.appspot.com/bug?extid=b50eba6bf6cd3f8ba7d0
<2> 2479    Yes   possible deadlock in kernfs_remove
                  https://syzkaller.appspot.com/bug?extid=2d7d0fbb5fb979113ff3
<3> 106     Yes   INFO: task hung in kernfs_add_one
                  https://syzkaller.appspot.com/bug?extid=e4804edf2708e8b7d2a5
<4> 780     Yes   WARNING in kernfs_remove_by_name_ns (3)
                  https://syzkaller.appspot.com/bug?extid=93cbdd0ab421adc5275d
<5> 196     Yes   INFO: task hung in fdget_pos
                  https://syzkaller.appspot.com/bug?extid=0ee1ef35cf7e70ce55d7

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
