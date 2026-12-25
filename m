Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173695;
	b=uvMJVqmCsmZuw/sHHMwGiztBFTHMqdVlrk5plZAT7kF+KjtMIBPsXrF3SxYMNbnxJedu
	 GE+LmN4vAwM5VvonD1kcwB/h2nSYjUUDmn3aDTIUfPyCOzX+OVGGIvBbb4uvvtUrbk4pA
	 47glubqCk+EALTvZNfRxfhk7PUHStzSLJVQfMQpB3sENACJVN2hdEiHP9bpOqOfaIU6Rg
	 3npG0hR7f/1N06SLBF6VDVj8Oq9dz/NJzclgCi3q9aJoFLStqaY70OIEyg+mWLm/evQHO
	 xjnALuZK0fg9zjV0wi/CceCp+RzebF5OWkGZnEiTuKC5Z77Yy6SI+ZrgvcZprqcaPbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=k9zlUbfh+P2Cd51ydiYbkSmvyQO19Je/4MI+1ElLH18=;
	b=kCpulhfb5LBfwolNkGtbwSr2+aUtY0R4s71YJdVk9qnncSIK4QB3dlwxRyznJifnrbxW
	 gnHbxp6nLz3JKw/KrgQQwgqEwwSCz8uJ0f+yrrvdC4URM2ZaFPA0N3A4TyUhu5htPoE1L
	 vwLKUjmD9TKTfHWy7NL1emTkuNdkExl2wrUKta/YNOpJE/VNu+lYiwULEZ5y2F4edMXeB
	 7xK0DB+QsgjmjctQ/aPsaUADDJyduI1vYL8Ouhhoct6DuWMkht21uDOiQrDrJLRX4ezTZ
	 9kmBhLZpKqje9G4eisUVhyUkZznl/RURt9pzAHyZjPfqJku/XsjNlHVY3/yYLVNpcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0C3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8668acf2465so326618a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:41:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173694; x=1798778494;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k9zlUbfh+P2Cd51ydiYbkSmvyQO19Je/4MI+1ElLH18=;
        b=b3seyZyXhx/k3cG19wCInCyMq6asG8R4M6x1PmhVS9k5pDkdLRPH6OrUa9VEerWb4N
         8PAg3aM/hBH1jb+EvYM+nEZNQpoJOoduGOiG+oEpJfMH5JvMW1uJRo/ebzpyfG+5K5sA
         +GeU5u+Xi8HXCvQ3k59rqVuONyT/XzqC4BOqA5eMuw+YUv56hJr4C2SENlUD9G+J9QvF
         yymJNuVq0Vne6YXW5YmFMq7KVhh8WnGhv+LPbAnWKaeMCSWlDBYfGph+/Tu9KZqiUKik
         ZGTfMQ4bpBZhA563MxV94pVUsZKkfYeK/xsXGchTPLj9Sr9eklvcmaD8f9pd9Sn0a5QR
         KbKA==
X-Forwarded-Encrypted: i=1; AL+hErGpGcISIUrDwguoQVgThOAzaWxj+zVHiRvE9aCdYzf3szEFn0YwzvC69NO5zrS7s+tVS6Ul3YNnBXAMq1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhYCMq6DQlGiXc3IDCXVQkJ23pDvNmKvaeGO4i6siD5SY67RBt
	6tqsqmE9SPpEhgpN1oL7/HaUJwBiczCuvOe01rMJat93SdEcz6exuIoje9ThtAPhU7amz8WQ4ig
	Gy/oYE8ljYCNlKBCi0u4bKrFx2oHEvULruzcCA92KK8f+MsCjbvDsc0plgko=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5395:b0:588:2177:92aa with SMTP id
 5614622812f47-5899d4b95b0mr7849184b6e.10.1798173694273; Thu, 24 Dec 2026
 20:41:34 -0800 (PST)
Date: Thu, 24 Dec 2026 20:41:34 -0800
In-Reply-To: <6b09fccc.15291bde.1a1328.0230.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2df3fe.80a2ead0.1ca5a7.0008.GAE@google.com>
Subject: Re: [syzbot] [block?] WARNING: lock held when returning to user space
 in blk_mq_freeze_queue_nomemsave
From: syzbot <syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com>
To: axboe@kernel.dk, bdas@suse.de, bvanassche@acm.org, 
	care@chinamailservice.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, listout@listout.xyz, ming.lei@redhat.com, 
	support@mslogicmx.net, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=16c4ce87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=39b9a3d735fff91e
dashboard link: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1206d8ed580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12af2511580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/4736154c06a9/disk-19ccdec1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/5bfdf0c05928/vmlinux-19ccdec1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/3afd738ac7ac/bzImage-19ccdec1.xz

The issue was bisected by AI to:

commit f6661b1d0525f3764596a1b65eeed9e75aecafa7
Author: Ming Lei <ming.lei@redhat.com>
Date:   Wed Nov 27 13:51:30 2024 +0000

    block: track queue dying state automatically for modeling queue freeze lockdep

reasoning:      https://syzkaller.appspot.com/ai_job?id=6c65907e-a9c9-4263-b0ae-ceb09f07d1ee

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")

================================================
WARNING: lock held when returning to user space!
syzkaller #0 Not tainted
------------------------------------------------
syz-executor209/13652 is leaving the kernel with locks still held!
locks held by syz-executor209/13652: 1, on CPU#1:
 #0: ffff88802f3f2f28 (&q->q_usage_counter(queue)#59){+.+.}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x15/0x20 block/blk-mq.c:206
