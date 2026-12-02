Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186025;
	b=Np/k+7BwKIWV2A9snJ69yCHs1mFLZcGTOgDhdf71jhMGiF8eNz3bL5WZF5DL9f9uP2wK
	 i0/EMH1mKbP6L5gfftSu4ZCMczio2cudOlI9Ui8V05MEZO2XW39MqnpqJ9cvDt5gd+dlz
	 tAykNoJjqecafcTalBVnondoeV6ssx0tp81DK8Gohie0wxgrj25BgBJrCh5DcPDavWZpe
	 +dDWmW3zVmHYTYX5xtaKZwJXJ84/vVPGSX3uQocBHRpkHkShPN82B0cOotlF/jqtCSoty
	 uwxlXC5D3LETgkzBMuBt0DcPlFNecin0TYGa+s6QgyeUe7ucaTjbZzcYj9ONTBerjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=e1tjhHuB3ISgwYRhVu/smjBOsQqRrDGIzkN6ZBUSryY=;
	b=ioYGYWSGwLbeSVlYYIPtOYplOUmrBd58uCy9Z13Jgjd4Nhs3cGjX9buEMiUQ3naR1ywz
	 NkKWkuWFOBFUHDslxn5efLl2rd6BHh8y61QJbYTA5yoX9G0mmzlBHY0GeVbGzynqz806Y
	 aEm1bp0rcTiGc43K72guj8sjoFzdSuVCuc+zyMJIqGqpQPV01sOew3ejxVlrADsBDIhFA
	 3cpx2Y3fsGxTeV5yBfKX1T4Mf3yCy6MQzndGqmnRiGjoh7OV5TBwkPjccL7kRHUZ1tTkm
	 pBTCEdjS839q3xhUDYYWyaRXGsqD84vUOxCcRNDCyiyGHgWXBv8QYSLxtWSpvDl9UXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40FA606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40FA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so14500925b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:33:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186024; x=1796790824;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1tjhHuB3ISgwYRhVu/smjBOsQqRrDGIzkN6ZBUSryY=;
        b=RNDEni3DJijqG0Pt8yl7lE0sMjs+P5HLHZSa6gu1iog9c8HvWTYCOoAyXcRgyUIjzv
         Q7B7IAfL82sVuuK6FZT8vHNzS/Xpq1QczPqWEXBLpfnxgBKGJuTSf1aYlkQe6rUNM62V
         qN+CBQbdvHvcwZM82iCQsRuY5qkm6VVMmo8HMR//x8AS9DS7KKsaGYebTuftNhJ0Dg9C
         qLjZ5OtYmIS5S88mc0FesGgmkwOlVZ/JS3ll5xgPfTpKHk19DwFJLV4+K8ftSRv1SYKv
         o8W90XvQFdglLkh3/YnM1Z25665QBBmzxHUtfHY5PBK/TQZINHwbfJZdgu0S0pj0WbLU
         Q/0Q==
X-Gm-Message-State: APuU4Z/QwoasT0k02Mtycrlvajh6XsJz8jVAsEL1S3RyBzwna6ZC4ZR9
	X7LSDE0Ygd2/CJyASxDNyHkDebaMqGUfPxRX9uOkG7YqW2RwqGQSGCe9fxETPFBai2u5dIo8pvG
	s+29/yBSmq5UXSJ+Uxynv/UAgCMtC2sqMDvJcLPCgkrDC3ZjYcdP4QfJRwpg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a7:b0:571:846e:6f06 with SMTP id
 5614622812f47-57a0a60f070mr41382534b6e.21.1796186023973; Tue, 01 Dec 2026
 20:33:43 -0800 (PST)
Date: Tue, 01 Dec 2026 20:33:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0f9fa7.8e3793c5.1bab8b.1367.GAE@google.com>
Subject: [syzbot] Monthly rdma report (Dec 2026)
From: syzbot <syzbot+list90bcab8547e95d5fc34f@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello rdma maintainers/developers,

This is a 31-day syzbot report for the rdma subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/rdma

During the period, 0 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 76 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1698    Yes   WARNING in rxe_pool_cleanup
                  https://syzkaller.appspot.com/bug?extid=221e213bf17f17e0d6cd
<2> 523     No    INFO: task hung in rdma_dev_exit_net (6)
                  https://syzkaller.appspot.com/bug?extid=3658758f38a2f0f062e7
<3> 242     Yes   INFO: task hung in add_one_compat_dev (3)
                  https://syzkaller.appspot.com/bug?extid=6dee15fdb0606ef7b6ba

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
