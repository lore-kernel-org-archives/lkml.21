Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618028;
	b=uVj8QTSebaWBE4RTmqIbvtbSwTUBOFymOamprLgmLzFJEXZuBzuqVPaooi3P3K1LXeUp
	 je1UOVw9XtO5c8RG2G6v1WGT4wqNgWkfRmn/Z2djscW0Nsm7e0WUyfISWyYqm4YuWErIt
	 2/Ai8EwIgggZRfoQ2PbX9Lm2Nz5iRdbfe1XH9Suw55UJTMJApsydlpZ4oB1YaSRz+NdKG
	 lyOVNPt7vThjOsXtolwMUa0EuEOVImCFnSmAa+w5kjtq5h7VITyTUHVQdXwv+RS2fEQWC
	 Q7+pHW/c/HIqPuRjYXxhdJj81FKWAaO+rqZ6cq496mp0EVdX84DpVRK9GLAGgzkNvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=KRzdfTGOV+IRtkMfvq1a8RzST/ajGiMSjTIeAI9+B54=;
	b=g2fKw8cKLXZdQdVGJ4tEC+xAVVNk+2lscf7/LV+c7kG6RXe26460KWgSrudH5EnDD6Uv
	 YoWOokyGXvaNYp3r7YPA00BwwCC+AkO6oXedOfzJ2hz0xRLUF8a82D1Iy7jhQERDKdLvu
	 in9uTqyt4oEmAs8t+jhdiJxNm441d2gWJl1MUMvshMMZpE6jFxmvDObxZ32Pn7ytHpzdq
	 slK0IwJkZb9SWodAWoI/Dw0B5OEE40EqyAFz1IlcjLlp6ckqTTe9Ask1MmCsbsRTGx08O
	 9sUvBS9YDCBV2dkk6CZjFJUDu6ei9fW4Nj8/Sknlfy4w37AzRc1x0sAiOh5mFVSyLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75B8606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75B8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5727b04b81eso1475815b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618027; x=1797222827;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KRzdfTGOV+IRtkMfvq1a8RzST/ajGiMSjTIeAI9+B54=;
        b=wJy6m3xqlkdGYNkxu1JqE76yqWcNstvT5iUQG0BD7bfkicR8aCcxsZJ95lxBe20Hjf
         NZL4GdNt4x0nA/lEH5A/zV581/cLshqePML+wadYkqtodWsGWdIp+c6GLlc4tqu0ZrlZ
         Q+tEohErpjuotZFTy8dBPf4Yasc0kevYe4OlQuIllFa1IyQVmhKcb0HCug5n2nBcQl+w
         qm293c/7Cfbmwyd4yDpppnZC6Ggv0iBd2rSaStV3CKipEZ8xJcwZBIMCOUS3L8Idxc6U
         Jn0uhuN1Kx2OXH3SMtJnsNBKWOphqYwmTGhxQ+qa0+n8nzCdXBhyWaMm4qSf5vVhZcoF
         cOGg==
X-Forwarded-Encrypted: i=1; AL+hErGqF7Gpi5+AhJT2INlTfANZF7d1zOgfnfJKIzjzYf24n7OKZe56TBKtYH/zn7KBwpmEM6vV98RtUDkf54g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hJDsb2Z8bQT2XoON+N9jTMOqvdA8sy4+EuNFOYFkYOwLU9Ruv
	bTDkGwrqu0IqC1gmLM1TRglbMeC9J/rYXCXirRJSBBxjywchyfIeYDtOPU+P19trRolDDnmgk1W
	JRqbBemN7Bcbh+BpLDzR5EWaBuFBSYTeK3hAtFy4pkz0VkRnwDYE7ikiV/dc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:bd1:b0:567:cbf5:bb96 with SMTP id
 5614622812f47-57f207be077mr7107101b6e.44.1796618027288; Sun, 06 Dec 2026
 20:33:47 -0800 (PST)
Date: Sun, 06 Dec 2026 20:33:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16372b.7375a9b9.1d867b.1108.GAE@google.com>
Subject: [syzbot] Monthly kvm report (Dec 2026)
From: syzbot <syzbot+listb15383405e1ea2e0fd5e@syzkaller.appspotmail.com>
To: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello kvm maintainers/developers,

This is a 31-day syzbot report for the kvm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/kvm

During the period, 0 new issues were detected and 0 were fixed.
In total, 7 issues are still open and 72 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 4428    Yes   WARNING in __kvm_gpc_refresh (3)
                  https://syzkaller.appspot.com/bug?extid=cde12433b6c56f55d9ed
<2> 48      Yes   BUG: sleeping function called from invalid context in kvm_mmu_notifier_invalidate_range_start
                  https://syzkaller.appspot.com/bug?extid=c3178b6b512446632bac
<3> 22      Yes   BUG: sleeping function called from invalid context in kvm_xen_set_evtchn_fast (2)
                  https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
