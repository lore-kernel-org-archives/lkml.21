Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657064;
	b=xflG9gt39nZqExn35mC/aHMWxDwsAIHCt+m66n+zutmQrcJoAwZUNAZVRMHn5heqznC0
	 SKAcqI5MEx5hH1snty6fuBtWFS/eXut8pTaa/Lt0xuPhq7+qWyTH1l+DzUKW572p0zNce
	 J9bEDJ2ue4uYWvbwc/yW30+YWzikie9XLpK5WJXW5PZ+b5gseHmCjfcLVOHB7d2yalCVz
	 1DuffOK2+Yxy20poeH5h29poG0BeGToY3JUx7DubmchjF3K4uNrnVGwBYb7fM+T+qjluB
	 mxQ4PXhUUMQ4tc9RA6bijNQPi65kQnwIhohf614ZyZCP+TdaIK1qut6B8zh3fxexpzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657064;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=nlHdx8HV/MnHqflQrh5u8klIVBzAakXQ8M5sJruHJRo=;
	b=3F2a0z1O7mChquWlNMdWsEudw5gxs5L7C1GM5HToCtxD+crI0Cju+phZ3PrwM0ZyUZzH
	 Fuj1QOgPvLEfvy0+cKddxBemnoDZrevZ6qB1EFcMtinCYwzUVd8Z0+OesD0zAyw4xmx5e
	 yLQSggoAR75LGJDzMWfLktXdCRqAuIMjoGFH01vr8GZjIrLL3c94g+sa2ZW4pRP+1A+1a
	 Dvh0amT4weNetO6KXxiitVIZm2GI7DowzYVETctQkQsXqsDaWlCVbUevOGSdWnY7JG9iw
	 ZlaClXy7Mf8FQnzJXrLocCoCizXjA4IMiCV3BslncCk46ZNynys9Ap91PDQ1zrlVoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521D7606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b2d1eb484aso3792452b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:24:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657063; x=1797261863;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nlHdx8HV/MnHqflQrh5u8klIVBzAakXQ8M5sJruHJRo=;
        b=Y3JfFsEZG0OqujonDS3l10AgUafyi5Wnx2CHfc+QnniskuOY1+y3CiwVGFNXmBgqVs
         KZGkBa479VcPSCcULLe5lCR7AHFox3evge5xjwiR81W+fNrKjbD0Xus5asgO9awtlQbd
         N6JAYzMZfC7OLFoir5cMQOmEVd01HUYyK8Ek/u4Dz2FNvDrjq6iEGyCnT8+DLph6pZNX
         JUVczV1kqecuGnxLQZjdxgSZIx9rEs7Xn99XVxc6kH858cnPy9hlPuY8xBC6hBJJ+aLN
         pNb2RT+/2b4qm+AUQ6UrhqXu4o12AIFlvly7UBZIRqyooJ0hCgVqkggvbEaoMn/SvLH+
         gysQ==
X-Forwarded-Encrypted: i=1; AL+hErE50HzX/DA4QVhqtDN86fGPu2aR0dxuhnMN7PchbqGll/Y7a/8jK3Sh7RToT1xM+2funoFmr3yf6kSzlAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sMrs1k85OUWRW6U0MQ/l9MKz2Iu98OONY7zooY4X5Yt5q9SsD
	mGZxzWfnek2j9Blq3nb2jYSAAtYIKAaIUSWsWLUVoCKXSrzxTdtryK/ICuquwLgn3m3L7z9T9yJ
	/g6XZqEKLJnX6KnFo46dAAKT/NbOIVSzc9VwLJbCwp3HAh+BWdiY9SS7Vh1U=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fcb:b0:573:b33c:1e6a with SMTP id
 5614622812f47-57f20791d34mr11214115b6e.12.1796657063396; Mon, 07 Dec 2026
 07:24:23 -0800 (PST)
Date: Mon, 07 Dec 2026 07:24:23 -0800
In-Reply-To: <00000000000034ae0f05e9f94c79@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16cfa7.8e7d6985.3a952.016c.GAE@google.com>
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

1. for-next branch of
git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git

2. master branch of
git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

3. for-kernelci branch of
https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git

4. master branch of
https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git

The full list of 12 trees can be found at
https://syzkaller.appspot.com/upstream/repos
