Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746747;
	b=lRhmPuKErQ35CA+eGcTFSzqxm+jwwGMAbHJMdWEU0NldHovehuhlmQozFvq2QsI4uo9q
	 lehECPVXFFyv2NxTywr1K6kTSncHuDZ9ZffAVUesO9wG3p1QjBCUQNs69sY7CsEWx6i3W
	 ZIZnAXTne/6PUaNkod6vzhSfITo96ZUKzqbjEJ5NPE1e4HivcN3J5AIv+5BCf1RHaXo/q
	 DIM8tu9wUvTX1IAl8jmTS+7upXk0Rl0pGtGZW0ui/z1n8oLyWKbtUK4HDumzLjPtHtUSK
	 S2JMYotT/fmUpDtm+pct4NbekeLmvUKCPyhwjBKtWoUJ52TcErQu1roIafOVEHAXWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746747;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=U7UP7ny1EmpaFkaX60GmZmTBX0WunWTRgDl4+Yy2pHE=;
	b=CMT2WTjJ48Cd9Q2xjPHlZMf72JYnEnOJvCtVmJymzuaI17yGQlvCsrlZuduKavUgSCzr
	 tSC5I6c6WvAowEyClo0Qk4az+E2NuoadpaEKftWpFXkUgxWZHBJb+6hejaINTh88LxJ13
	 kH7B1NNcZHxgsxCKdwtnFqscej+8ATzjsS2WGM3fwmkTV5KI4ZPid4ckmj6UTt3jK+tLi
	 Hbx1COwcXt3HmFbvQ7EtDJd4SMLQ4VQ3/+vJYgehHWoAjJMMHk435VG5mAg80khNEYZ0h
	 9Ufj9Py4Zbsc3hsx4eh1RAkqT0MkmCUY6LbG78IYzzRxuWyTFQYCmblaf3Xb66xXYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D0F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58653e4fc00so5852970b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:52:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746746; x=1799351546;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U7UP7ny1EmpaFkaX60GmZmTBX0WunWTRgDl4+Yy2pHE=;
        b=LBhDZ2SwsWNTcKIo5eZoJvnx2drZgISjUnM0BZdeZkfTGsSltgTNa/lV0u+PGl2irX
         MOFxjbHiyRpQnCByzm8IH76jKjnLq7Q1xq47ZTYlPC58tCP0qGYfItmENcruoqqiOdEz
         Id6mvmH/x2miKreGi7QAFvGYnFP3tQMdz/v0oY/H/nVDcDRAoS+TFEcCnQK5cjnP+I9u
         M5Z+u5POPTSeLTUZp8mzaYMpC3wJKfhyRFshYtP7qkK7RabKxj8K6AL/luHayoceHiOZ
         cDePhz8wSd5vVBp+GjLBgCye+wlPluuzHM6w9dUuXIDVYEG0ROxAhq86PIPLAY6YP/5b
         +iIg==
X-Forwarded-Encrypted: i=1; AL+hErFgRfLK9/U0UHlaTDjF0ElS7WkdUY9oeGqB3JSVPn1DtIFjEzFJdtRkOtK52fkeX9hd84MoR5TW4w8LPpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnPvDorz8u/ynajkykBDdXhQDQbbd0ivRWZe1esfH1xhbVwM2a
	qZBsa652mqaejWa7rh/AGv3vdMums4UwlIqse+8kcKut4XZiNdh9MoYFzAAxhZjzM/Z214s40VZ
	dhU6R7j4xyel+MMZnx/JMDR9Jb0sxmqov15qj00ZbyR5zoF06sCNvU8Bnr4I=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1246:b0:573:30a5:f24d with SMTP id
 5614622812f47-5899d4b85a2mr21399619b6e.17.1798746746401; Thu, 31 Dec 2026
 11:52:26 -0800 (PST)
Date: Thu, 31 Dec 2026 11:52:26 -0800
In-Reply-To: <6a2c4b8f.be3f099c.2836ae.0001.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b36b27a.c414113d.21e78.1372.GAE@google.com>
Subject: Re: [syzbot] WARNING in update_curr_idle
From: syzbot <syzbot+e671c2192fed8645642e@syzkaller.appspotmail.com>
To: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, mingo@redhat.com, peterz@infradead.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

This bug is marked as fixed by commit:
c095741713d1 sched/fair: Fix newidle vs core-sched

But I can't find it in the tested trees[1] for more than 90 days.
Is it a correct commit? Please update it by replying:

#syz fix: exact-commit-title

Until then the bug is still considered open and new crashes with
the same signature are ignored.

Kernel: Linux
Dashboard link: https://syzkaller.appspot.com/bug?extid=e671c2192fed8645642e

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
