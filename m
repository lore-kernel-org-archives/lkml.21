Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358822;
	b=Ux5r2JSGlO6ujjMxzaZgo93J0mgJ0NEyA+X8hELnqXR4eFe8dnY//6gXllJs/8qYMqnM
	 lsUqa1FBb5P7+sTEBMcVi+bXlvNqZ3zWGa/EdbTfLnZ4Hg9jgk+k53bffiXjvJrMS7HWZ
	 F1p11Rtkadx1VsX31WZtZa8hCtcbcjSC6gixk/elHsHu33cBZreInrBGL+KeE5+FIvzZp
	 8dOVDcXFI/Yt3IlOQ3q3Vd1ioLR2ECua5cnIfUaCF7jw32NPEpmhBWgYS7La5RzZxUaTY
	 WymG2d7nFxoPWaHk5L+RUql0wK1O/jtNKnw8YJn9ra1S5I7Vx0bxCd5/bo4zU1uu2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358822;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=x0Qj6RialgoAc1bduQXLO+qvmKqc+JS9sXs6RJcnZuA=;
	b=xB85pAf5TvGbKBgWriyx0jod2iF9ldBkmH+QNZS29Nm4v8/UcrkDuAOSJNrMvg01Btv9
	 p+ll8zirPp/nRCAMSLDMk//puLAeSjV3PX2w3hO4+UPB358uIKNc9XuONbqPWSfmXAEDX
	 Gcb3OF58a6omRpa10J/lNbayYozZPRP6jcxm75w7f8LaCFpGNGJRXb5xSlx2ME3nhv60q
	 96VpscyjGcjBIEvFtmRJgbpN6fAz1qdqawlJ2tOjoOkddk21Yk1eCNtzWRTvyGYe0PIaG
	 V7eE9MjR+GrhuljeY3w0wc5xqfAnzre0wtQC7fcir15yxox1hxBXSYHn1V7JXArVL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40774606A69C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40774606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86285932977so755947a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358821; x=1796963621;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0Qj6RialgoAc1bduQXLO+qvmKqc+JS9sXs6RJcnZuA=;
        b=J9Iw1CQdV+iMq9JV+I+CFKnQc4vcFBIdhyQ6zXebvyeG1xlOUmmsAkudGti8OrPQo1
         wTcDWfcEKRE97rcsjcSG4mVPsABPxZB0m9wP4NNSqRMoJ+I6HTR/A/a7BG2ZB9XiR4MK
         4bGWMqSBvt2r7YRpM/uNtyD4c8Bu+F5NH7hg4RhKeZyFaVrQp/CGU2ANdUf/CcMsj1Z5
         igAYc1htxWoC+LsDjSIuDHTnbWX8kGHvXrEMMkkw6NrikvEkr1u96zpJlx8Bt2RHBAGn
         +gjcfOOkpbd2oIszJkgN76c1WRPXBuKXM78l2pAKONfDfF1RXqt/GrkwBF4exa5BLs+9
         YlSA==
X-Forwarded-Encrypted: i=1; AL+hErEDfu8veM4RJ9iMR+dzFlBXpDxPN2k0esayk+B7/b5BttDzXcRu6SzqS5D3dzi8II49odqcQi+wnjFWW+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P+oHcdoyaZjjI+MqRKiVvPDxkjBpfFrkB+BFm15Co25FccXiy
	TWPiLhvDmCJzzwqdjuPmFa/+q+I1xGG1uNP4IzqsqU/yL7fzCgUW61UZJZfl7rD/v5kA+1nE/GF
	58K2X1nYLNPQbOkQr0ERMjMJnEFRyhu49QtwWyiKmxabLe7fqAflkaaPvgX8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f003:b0:71a:fb85:d05e with SMTP id
 006d021491bc7-71bf1ad0dc6mr803734eaf.10.1796358821312; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0203.GAE@google.com>
Subject: [syzbot] Monthly jfs report (Dec 2026)
From: syzbot <syzbot+lista73a0e46329be7b082d5@syzkaller.appspotmail.com>
To: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	shaggy@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello jfs maintainers/developers,

This is a 31-day syzbot report for the jfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/jfs

During the period, 2 new issues were detected and 0 were fixed.
In total, 64 issues are still open and 73 have already been fixed.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  111552  Yes   kernel BUG in jfs_evict_inode
                   https://syzkaller.appspot.com/bug?extid=9c0c58ea2e4887ab502e
<2>  51235   Yes   kernel BUG in txUnlock
                   https://syzkaller.appspot.com/bug?extid=a63afa301d1258d09267
<3>  9707    Yes   general protection fault in txEnd
                   https://syzkaller.appspot.com/bug?extid=1d096d31de6a0491b55e
<4>  8303    Yes   kernel BUG in dbFindLeaf
                   https://syzkaller.appspot.com/bug?extid=dcea2548c903300a400e
<5>  8235    Yes   KASAN: slab-use-after-free Write in dtSplitPage
                   https://syzkaller.appspot.com/bug?extid=a939a1121380d3212940
<6>  5563    Yes   INFO: task hung in lock_metapage
                   https://syzkaller.appspot.com/bug?extid=1d84a1682e4673d5c4fb
<7>  3328    Yes   UBSAN: array-index-out-of-bounds in dtInsertEntry
                   https://syzkaller.appspot.com/bug?extid=5f7f0caf9979e9d09ff8
<8>  1353    Yes   INFO: task hung in lmLogClose (3)
                   https://syzkaller.appspot.com/bug?extid=c824290332add8067111
<9>  1150    Yes   INFO: task hung in release_metapage (2)
                   https://syzkaller.appspot.com/bug?extid=5570e0eb2edddd308514
<10> 1072    Yes   general protection fault in diRead (2)
                   https://syzkaller.appspot.com/bug?extid=8f731999dc47797f064f

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
