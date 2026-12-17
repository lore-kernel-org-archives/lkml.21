Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537086;
	b=5d+qI7OB9dvqfFF663LmRmW27zH2W6q3mk/sSu1WEBnC7IhlnqabAU+I1OTtgX+tH6Z5
	 o2kzvpjO4zg+7beela3Itb2eDmVcHQ1foGE+5FvawoI9XlabQ60scYdUJFC3qPINfEYSH
	 +whpGcUUWgENd59QMxH+NtS6LbpF3w+vzBsn1bTZhgKB1g8t2bu/5We8dYcb5dhsaUUPw
	 LAvcVR3wvaMUHEfk2lu9kq4sDfn1N2uufECcaZTKMnYnym3mMIuoOneKSHwnQNJ0KSoP8
	 gpiCrkmKixbrpbR/8cBsm44wG2vjkSfeTOXfRrGLjO0RqHJZYFAkT8Llb6+2R/TrTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537086;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=U7UP7ny1EmpaFkaX60GmZmTBX0WunWTRgDl4+Yy2pHE=;
	b=uSegliudYTf4tI0kilVGcN9U+k0Zgj4zVi8jDBvMC6mxcxWiB1J1h7E1OPAmABEX4Nn1
	 5T0KYK4CZv9xBrHfWo6ABvMV0MRObzIHchKcbvyVzfuT8yAj3fo67+Jki9XoZu7uV4/Yi
	 t/dRYsHhUS5H14YLIZlHxyw5aggL7EEv8kgKfn6RJ2YiRsrK1l1EXyZke9WZPMBX1xl9L
	 xpfSYFS8T6jZtZiTObhlSkBwIrmXJl2nncXhgCCzybrp3HzBWV/RT+NJiuDuHfa9tBEFU
	 66w0J+ysLH2OWFQ4axPScTpNzeP3dqxgiVW3u5rAlI+znsxOlbjrXv2rCdf+ClCjKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A43E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A43E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5735cd94235so1140103b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:51:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537084; x=1798141884;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U7UP7ny1EmpaFkaX60GmZmTBX0WunWTRgDl4+Yy2pHE=;
        b=KuK75AT/spRHJeIZTDPMY1VvNa6WXMIP9n6fCiLAs8KrHjU2g243Rf91cadM8I+pj/
         VhdK/QcxNmBECz7tLECl92P81GjRWIo4oLDs7469PSwagDkPDAT54byLdUtV/bV8ckOI
         kK9nsJpmJ+3N1qNyQCl+IHi+coxWJ/9xu5g07Wt87J9tzjUAOnjPv8M5E/lY/9uifR18
         sLdgL7r2bkKDfgVITfCGLCOj/1qAoAd3TNOnJJpRMDGKZtHBBDFDi4k1DKsDjUi/P/uD
         9s9hmD0HoxY2NmGTEgVFzi6FeekBijzqOm6WsofQpguV+itoV8TPvJkond9SR/wyFozJ
         nDgw==
X-Forwarded-Encrypted: i=1; AL+hErFvSF59w1FJaniUG42sbYfFuIPuysrhizFAt0LA7owg6T82/xR9DZC7mMQ9tAiEV7Pubjz1YPWP6lkNTn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZziL3vbt4kkO6LII6cQAkDb42KL/izdyzLGKWkfiQ0jVaI21n
	Tbjs1FFqAo6Gzji6ZeBlPk2/W7Q2Jl3EeP3W7wmJOz7CIbqGmJmgj9v0mUKbGszSgV0GYMsOtFg
	IOx1ES8r8Ltq3sR9Kjt1muIdOBRxnV68cbbjGKiDzK+WhIK7qcZM1cly4ogU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:250e:b0:580:4716:dfb0 with SMTP id
 5614622812f47-5826ec9aff8mr2288717b6e.3.1797537084770; Thu, 17 Dec 2026
 11:51:24 -0800 (PST)
Date: Thu, 17 Dec 2026 11:51:24 -0800
In-Reply-To: <6a2c4b8f.be3f099c.2836ae.0001.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b243d3c.24c498d1.e8363.000b.GAE@google.com>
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
