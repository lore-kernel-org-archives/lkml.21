Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597214;
	b=ekSUat70ces8vp20QAOBoGk9/oImFz6l/+dtGWUBxzouZY/Yv85Gw20Af4cIrr6rVZiP
	 WKGMkbbndEFdmPsvC+Kp8aUyHVrMC3BJxzf+322cVGVvFfnbYaWfvXL1+Ik82v0XRL8na
	 WtC5KEVZxwHUfgRGAao07uMf+OBG1fNrvRbMGcqrjgB0V8KQqHZbVkmqaW+JTzqHivEXP
	 ExAOq/VaTbcXQPtSqE2CojUhL4iYV1K9MjQyk1fFNv57bnpLuI3zPm+LlgxClVeCa0e/O
	 7EVY8KsO2d25whwyu35/TghdAs1CpvLD5nJOnxbrIh39SOLQhozon8QdnpxLwR4Au3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597214;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=sn1j35Yl9ypmjAcEpuA6HJlxcRzjMega0q2DD0tMTnw=;
	b=2OQnUnAQtQHO87tXqPKQGx5DrJXGeHvBFxFwryGh5G12QAhrXG2cIcVv2Hh+nQQcc4oi
	 TRaDnl6NH5Qw2MlXGNhEsVTCJPlihVepKCYDMR6CRbOi3EiSy8OHxizC9NXWFpzsAD/w6
	 K+eEYPwSMlza9tp9cj/hz1OL3So3PLXZMW859bzXckP3UhFIKtZpm9eig8OrOvztvQxro
	 P/F+aTzAtEG3yYhqAn9PWtnSd6VEio+ffd3Ynj379DbxzdJ+3nltFA1guBtJPSPOQqlHS
	 IWodzLxd/JrbUiOFCVFxkDmnNCo6sVe1Cf/vPoUYkSqSYzEkb1Pq5aakqrifMoqLU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E55606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E55606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ea02bd004so2320704b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:33:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597212; x=1798202012;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sn1j35Yl9ypmjAcEpuA6HJlxcRzjMega0q2DD0tMTnw=;
        b=fnRfm2fJXZm1fpTpQxgp8/yV4jHMuAY+aL+CB1qxDc3u2Cr7zZ+5EABX6JwA1QBpTs
         QahZOWbSNF7EZEQGQ6KlheuUyQsCrXXDuXlmEH9o5qtzJB6WcH2YMLFHHirSk/uac8LC
         zvDUocxMM8Rg8BbA9Gj/JaFmN+1LnKOTeaywHGamb0CmCqhSHcSpqpjtnOJVUhhRvR8K
         SRuYQ/DhLFfDigHhoTkFMSMmgsTf0AfBjLFRmdZjhP30C3pLKv0ajHKOYRwItezALILn
         RhPFc1eFKMcHA7XL7C0n+GKgVzg6mHuJ/S8shWrDLxtRcDz5tUxRmbgobi8R6UrVR6Ux
         SK0A==
X-Forwarded-Encrypted: i=1; AL+hErH+iYTpnNfrxN4VearZUXxV1Hso5Ba2uUepuj16PCToR1SA4ELlmb5hZVqkNfCDY6Cv8u2qHJWuaSSEwyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyt7wYwjRLxHZgScFSFs5lrPJkehto+KEa0HsAByhC7p4xOJSM
	EbO/RACWWQWM7SJ2hOmN1S6hOBZb+06FehGti0/RuCjdDz2iF8tQmgL7wh7/FSv3tzZKyJPJMZ6
	t6oFklRaWDd6erlBYAqFw71gAxLKNUvPL8FgP2WICvFJdi53aJLMLNgwNNJw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:319a:b0:55c:844:98ff with SMTP id
 5614622812f47-582716ce735mr3883901b6e.34.1797597212765; Fri, 18 Dec 2026
 04:33:32 -0800 (PST)
Date: Fri, 18 Dec 2026 04:33:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b25281c.aecb4db3.1d7cd8.0001.GAE@google.com>
Subject: [syzbot] Monthly jffs2 report (Dec 2026)
From: syzbot <syzbot+list36de621cdfd297d4c229@syzkaller.appspotmail.com>
To: dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello jffs2 maintainers/developers,

This is a 31-day syzbot report for the jffs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/jffs2

During the period, 3 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 1 has already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 59      Yes   KASAN: slab-use-after-free Read in jffs2_xattr_delete_inode
                  https://syzkaller.appspot.com/bug?extid=3a8099322b09d8d073d1
<2> 12      Yes   kernel BUG in jffs2_sum_write_sumnode (2)
                  https://syzkaller.appspot.com/bug?extid=0727f46a0571de01bf93
<3> 10      Yes   KASAN: invalid-free in jffs2_free_inode
                  https://syzkaller.appspot.com/bug?extid=675e84fdf3dde67b4946
<4> 4       Yes   WARNING: bad unlock balance in jffs2_do_create
                  https://syzkaller.appspot.com/bug?extid=250fde257a3eebba4426
<5> 19156   Yes   kernel BUG in jffs2_del_ino_cache
                  https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
<6> 32      Yes   KASAN: slab-use-after-free Read in jffs2_garbage_collect_pass
                  https://syzkaller.appspot.com/bug?extid=e84662c5f30b8c401437
<7> 12      Yes   kernel BUG in jffs2_start_garbage_collect_thread
                  https://syzkaller.appspot.com/bug?extid=61a9d95630970eece39d

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
