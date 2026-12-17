Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510828;
	b=sELKka5PNBh2Lv5ZcVOIQHoOPGe9BWdD3ix8OLWTvkFt0TujLNHGgE8pHnUBQ+Z0Ggif
	 qdPbAwpNfV1pK46AuyQQRErEzUnqWJEMLBLXhZd9WSH8mKOWATBu1lXzgdbRNkNZkZ/dF
	 YrGvKvSN1eJoxCcSjlcyP+eEiBuPTIvjDFwA/zBEjGSOKSJSqjrkYHEqHe+ER6ErTu86O
	 6jebXtxX1dwHSoFnLc5ruIGx95kuC1+hPfvx0zw31v/1oMIk7orJ5Fz30Ehgzp3o0AqFk
	 UrtuQi0qLDlnSJTr+7FY2b2AgSCPMavjCAlJGFbq74woe6LwpX1YazihBDLEQ9+emUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510828;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8aRrxr3GVXeUNVHNj568c0UOk/u7v9GOba57VOLiXsk=;
	b=BSDOtvFjAr383RoZLo14NlHFGRbnaKrX9xNMS7lR49LzamEsaLp8a3rHT8GESbRLeuyg
	 EPqxRyU8J/xNtJ2Wu3o0SBiK8SEX7lUaEpu/ha4nm/CjDKkzI9QGu05C2g+trezsc0bp/
	 a0AleLwtgVq0WWBdov9k94ifrsCg35RD2SInKlusBdeiLArDYgr1W5Pt1Lug1YWJbiLlS
	 +6D8d1vmd0lJOmiQNPVe7OZGL+UTbCFCxiuWQ5Min2gdW+Oj+QmKGms4ZUQAnT9KqW5IO
	 zpA1KS0ibpfmOy0RpKzzQ1YnM8YrFtQSKRI0ek1iFLpjaGfu4+Pz0M21kbg4T78PXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B084606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B084606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49e5451d6a5so609482fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:33:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510827; x=1798115627;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aRrxr3GVXeUNVHNj568c0UOk/u7v9GOba57VOLiXsk=;
        b=w4xfKwaa/RiRL10q9pVEYYrT2LhBpSMhCc/1RXDKmAc7hOVVEgTB3V8c8kw2A4cmbB
         1K3543UkINQPi/QXJU9tJH46+g4H8yaayeysIMav3D8QLio4PofORCbq1YN947eub6dB
         4WixqsY1DC7Iso3CoC5Bq8KXq1fgz4ceQ9Th7l/SXWKOj3wNonB8LP0OK+TlVE1gixYG
         SooecjDdV18YpzE2uUylh7PFXV1wP3UICRZaiIUeTf0ar9NdjaBNanKaWuS1ReYYzyKy
         Lh72edI4MsfIwsu7MlcPzw2Ld9YXyL9Kx9/Kq43EMiCt5howOnhgmuBBhdmad41Q0gH0
         gyLQ==
X-Forwarded-Encrypted: i=1; AL+hErHbM1IriEdhU8QslQDJk3Pa7U+2G975p4TWG3bpveoSszC1rVcR/ZkRoYTt17fYlHOnEEYXqb52Rrf1T9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7igj0/QzA3lxyYgW8L7mdHYWF66zkC0jFLRXbsxmz2QvPbmf
	P3NUv78R/9hwwtvdTT3jCcbIeU+cPqHGVuq1X682FYtPkKsYRBs4E1O0UqpDPc4C1/NoAnaqYhk
	NNE4NJXXlGdS5cl57Cq1jCFOfGXv0ALzIwt0mX842NTKidHL5T4ZP4bsQ4Oo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5183:b0:4dc:1374:99ae with SMTP id
 5614622812f47-582739e64e7mr1004296b6e.56.1797510827557; Thu, 17 Dec 2026
 04:33:47 -0800 (PST)
Date: Thu, 17 Dec 2026 04:33:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23d6ab.85da8077.280ac3.0008.GAE@google.com>
Subject: [syzbot] Monthly f2fs report (Dec 2026)
From: syzbot <syzbot+listf72dc34412c9f590509d@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello f2fs maintainers/developers,

This is a 31-day syzbot report for the f2fs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/f2fs

During the period, 0 new issues were detected and 0 were fixed.
In total, 8 issues are still open and 85 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1372    Yes   INFO: task hung in f2fs_balance_fs
                  https://syzkaller.appspot.com/bug?extid=8b85865808c8908a0d8c
<2> 6       Yes   kernel BUG in clear_inode (5)
                  https://syzkaller.appspot.com/bug?extid=fc026e87558558f75c00
<3> 2       Yes   INFO: task hung in f2fs_llseek
                  https://syzkaller.appspot.com/bug?extid=942fb6ce3ac2843a1420

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
