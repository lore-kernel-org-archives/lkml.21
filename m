Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358823;
	b=FXduhI1EnaSm/uwodSxgJGk0bVmIQMNbbi03wJ7obFoJTp1T75Zqatw/iScVSiSS85gz
	 fsh/E/yw2j+BaEb8ZJelQF3B9ZRC/UqebR3sUmxNug+O5tf+a0NRmUhEhSs0dfP9DQFC8
	 w0q2DA0rf+6sDGWRKPS9hCG6xjijNLaBicBPAbZF9B520SKX9zEIF3YcJM8ufqwI0jLJl
	 mCYW+9cP7U65Dfpk2CgdV1hOBLKt8hcAhs9LfNAtf/ShVMRYP4f2B0E52KTHBB+27JgR0
	 7J5HLrHie2/TC97BDbRcpngrbFsf4B6GwGwvBQcel1Ol3THl29f5+PjUqyg4M2bFing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358823;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
	b=Y44cU91eedowiz2zlKUQzhouuwaF0zaJG9XziMto7lvB51mP5jgFCYysXhHadcDyqkx0
	 teQF8x4lwDB54Eck21WmA14br6wecpwaTYD6HdTjGEejLJEYohaol6q/MRLYsUBbD18Lx
	 kqoL0L08J13Z09mUKl3co5F4Ul85q5xPcbLE65OwEl6Q0ANUY+PPOSxWOY7sqw2X6nuZC
	 QLfyxAMwAsNg2LjalhtlS5LwHnLVhXIm6O8DfdBOqfMvKgxyyLmS/c6UCPkQEW9+D/EYB
	 xEocNET8Il6EP9Q1Ba4bnkgyRe95rWVP4OyfiKyH0xyT4j+nZ810tF2CfY5XYrR9ULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CAD606A6A6
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CAD606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8628955a085so464525a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358822; x=1796963622;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKm/lVZ8pmombeqppCByA/k81I+aCwCY5yeOFau0rFU=;
        b=xr1AwosxsM+08qmXptWDovGWhwo9Vy0OjXeD+oSe1ZMd3g62CAJfShxcllxWxg+oZf
         Ya5vJE8krX6pk1358cs+pwI3AsTVgKB9r+lV5cF+XjqxAAmamofXpxeDf3Wp24cGKEwz
         fZMC4DACjP6lSLpO2hegYvqaKcf38YDab3gb4LAcKzvzkPOFHavrbvMb68ZNkZmKsvZe
         Sx5EEd4xr9fa1j+KYPIJcmPjLdEMA3P360dM2YrHuDP/Rm7bAIxbSd1lnu/b1q/hEBhq
         PzDvde2wNpdQ9ySoo+Ava1mLegCIiEoVqqkfVsGe9kkiZkBI6iqLtToIRA1jvWbpO0fP
         njIw==
X-Forwarded-Encrypted: i=1; AL+hErHn7qYlJhH4NExLcQ9E3I63mPoDa2Q5vB+2qlkWiuy2I8oK42Z5que/Xn8KMnOT71Ted1ZwP4R4dgPLuvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N/pR2hhBBYiI/xd2V2tPCWrR2mIN68j1YAxKtIYSkn8Aa0/FK
	i0p5sYHXGleLN9RIdkOxRVZtogq7jlT1hWL7j51R77e3G/UBeOhGeosvq9A9y8mssgSTxEYqHLA
	J8loOUF+t1E5r6RnVR6xHiFPxujJ1zfW7sePZMwPDiWRDGAK8SlSF0dVAkEY=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c2cc:10b0:71a:f794:49c2 with SMTP id
 006d021491bc7-71bf20764eemr543945eaf.55.1796358821977; Thu, 03 Dec 2026
 20:33:41 -0800 (PST)
Date: Thu, 03 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1242a5.22b41460.29d412.0205.GAE@google.com>
Subject: [syzbot] Monthly netfilter report (Dec 2026)
From: syzbot <syzbot+list1b69d18386a0eb9cf6e5@syzkaller.appspotmail.com>
To: fw@strlen.de, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pablo@netfilter.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello netfilter maintainers/developers,

This is a 31-day syzbot report for the netfilter subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/netfilter

During the period, 0 new issues were detected and 0 were fixed.
In total, 11 issues are still open and 202 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 162     Yes   INFO: rcu detected stall in rescuer_thread (2)
                  https://syzkaller.appspot.com/bug?extid=d5f7a5097c24c7c2dbbb
<2> 9       Yes   INFO: task hung in nf_tables_valid_genid (3)
                  https://syzkaller.appspot.com/bug?extid=83439cb981624bd8d068
<3> 207     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
<4> 160     Yes   INFO: rcu detected stall in NF_HOOK (2)
                  https://syzkaller.appspot.com/bug?extid=34c2df040c6cfa15fdfe
<5> 152     Yes   INFO: task hung in nfnetlink_rcv_msg (5)
                  https://syzkaller.appspot.com/bug?extid=c4b20b80ee6a7a2f5012
<6> 112     No    WARNING in nf_conntrack_cleanup_net_list (2)
                  https://syzkaller.appspot.com/bug?extid=122256c3e2bf6ec9f928

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
