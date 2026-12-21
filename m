Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866730;
	b=SarvH4eeh336q9SyfmI9vatbJeDuuXZLr0QxmbYhF397cV3dloveag5Ti87G25JZv9pe
	 0mTWLu9o+JtPda50oajQs+DB+9Jmq1ApQLxxIXEiMSrXxIXnkniUhv3KTbvajuO4l4nx+
	 IqcJSDjy04vlbMlfNL5LJ8Zh450JAo6er4MaomW/HzsJFWNUhDLLev9XaRbISgS0uvWYf
	 wzzwX4AmZfsUUBNxczIPmTj4ZpOflFe00D4f5qyb/n+yICv94LoZziE/jLSJXFTeYm2RY
	 w8GyfycYTpdGaBTuSwxizoOBxa0Y68nXFdpvRKIK+urW1P2tN4a1OmxUGvaVlr6pPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866730;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=25WU+13qZrzO0SDaCx29b+Kk397asNaZKHA2Nf/7FmU=;
	b=2I37jZU4ZXDMI4esSZvDmy3ym3v8ezNRyoqV0T5orba4oNEXrL5P2emL5sWq0in1BSvD
	 8Q/DQhzbNazhDt/1YvbAz8yJBMlHmguSJmk+XdXavwF8uZgHJ7DXZ5d6+gHzL3BHMwp1f
	 I+6J2qZF0quk1lz8zz/gYrYFZt5LKrt6Sme7EPFySnXpCX8lMAh0xKkgDcV6XgDGvEJYL
	 bHwT0xuVcNkM3zEVyBdmZOsxboXPRiUTOwKLzpCg9yTCjW4gryvKzAn1y4YNXDkTsEKr9
	 a/Y6bMkwdsWbNokbHKybkgFqLS7HgPEHLU4AOr7d+tBFd+6/GVqCkCG0wCsjOruHMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACBF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5735cd94235so4870437b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:25:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866729; x=1798471529;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=25WU+13qZrzO0SDaCx29b+Kk397asNaZKHA2Nf/7FmU=;
        b=ZwjNkQuMx6G5MmRRdUGDEBiCjpy4/H0IQOCMWoHBHqinJdf178adBaFBsc6OFYvjjg
         VC6CNpQn3sxA6R3EW7W6UaAfM0MaGT/ZYUc8m16FN9hYSEctrDzBvl0Yo5tTJuzzq90j
         MuvdxxlJ8mRMKOGJgw9vwVVl//I10BaDcFLabLzwEwBvcfudPc+MqCRaSMURI2JDtfjj
         imuXGq18/3/4XcsqlZbhLjfsCgQE3C32FllZdk+WuNmSc/wLW/4h6O19w3msI8ntTOoS
         sq+8/u2fORgLnHy1PjoXXaB7Y8nptUpsJ6n2B1QOyAbOAkwXLIosGK+iuPcFUUfjt2p/
         vZzg==
X-Forwarded-Encrypted: i=1; AL+hErEJ/TZvkFDCYyofzaaaMFrOKayu8hfs44zmHu3r3PU7H3B8lmdekF7HjeOcRqeP/YyTZbkEnmm69538j6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUrb3RE4Ay/CqGvt9gA/jRAc3pqJjFUyPKNwjcT3QQXcxKf430
	8s3aFxCjmH/+wRf/ql6tUnktDxRPSo8ENiP/sWLMtavw4tTdPwrT6sJUtnmBc2D+OijoUROJwWG
	Tl9UiFbIqHas882GA3rdnCZlUQEtRYdxO03eFzJefhjtD+SgWh2M6CW9PVWA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a28:b0:4f2:ac42:656b with SMTP id
 5614622812f47-5853e56e53emr6204581b6e.7.1797866728742; Mon, 21 Dec 2026
 07:25:28 -0800 (PST)
Date: Mon, 21 Dec 2026 07:25:28 -0800
In-Reply-To: <00000000000034ae0f05e9f94c79@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2944e8.17e21be8.380889.028e.GAE@google.com>
Subject: Re: [syzbot] KASAN: use-after-free Read in jfs_lazycommit
From: syzbot <syzbot+885a4f3281b8d99c48d8@syzkaller.appspotmail.com>
To: dave.kleikamp@oracle.com, jfs-discussion@lists.sourceforge.net, 
	kapoorarnav43@gmail.com, linux-kernel@vger.kernel.org, qianqiang.liu@163.com, 
	shaggy@kernel.org, syzkaller-bugs@googlegroups.com, tristmd@gmail.com
Content-Type: text/plain; charset="UTF-8"

This bug is marked as fixed by commit:
From 7e1a0b91e9efa8bec40fc5397ba6c4e683d72df0 Mon Sep 17 00:00:00 2001

But I can't find it in the tested trees[1] for more than 90 days.
Is it a correct commit? Please update it by replying:

#syz fix: exact-commit-title

Until then the bug is still considered open and new crashes with
the same signature are ignored.

Kernel: Linux
Dashboard link: https://syzkaller.appspot.com/bug?extid=885a4f3281b8d99c48d8

---
[1] I expect the commit to be present in:

1. for-kernelci branch of
https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git

2. master branch of
https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git

3. master branch of
https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git

4. main branch of
https://git.kernel.org/pub/scm/linux/kernel/git/davem/net-next.git

The full list of 11 trees can be found at
https://syzkaller.appspot.com/upstream/repos
