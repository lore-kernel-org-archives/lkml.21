Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665107;
	b=X/a7uU+4OpUmIyDy1NoQzXZSxBRduvQtL76qOgVqss6QjQy9WMbGx/r0JnWGhxOAx4+8
	 0zQ7DhNNFoI9lEWsGqINlQrXM5i9ilzIIESvwxwhagila6C7iWSKlW8Q82FU19DpE4jz3
	 5oG4NmQRpFqvqh/72fxg2DnzfnEZxk4R96sS+2e/b7XvNUCN3cfou9egeXZ5olYG085p4
	 3AaQusbWY41tqe1iJmDwT5Dp9EJjpUFOJhIIX19b0nhm22RpA6ZodWNUSq46rKScTgW4U
	 4l7NxIhiPgb8ynzIR0vb/bTshkxqrqIDCWwfGZuHRcoAjshArobh2eRONLEXGhn3mUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
	b=L9XNGiKrItJoIrKB3CiAPfLtsWUNAjFe0SyggUctnBtElvv+Jef6/Jbz/BSKS8osahnR
	 SrudY3sjt+ze8kdyVDOT4ep6tukDyrTj3qjhrD7S/AaTdJcD9JDdClsNw0WUc349XqhnZ
	 GeM9STjs6V2jBXVdgR/EPL2tD9/SmK7MB36cKC2Kqimcxl/DauR2q7NJbKWBRPgdRg19v
	 j7pZTziSAZ4v1SfF1PBr35CqoQUISrVcj8MqAIPbgrj9DrKPpWqAphJ6dQEqtUU4lA/b0
	 P3NasFE/zNPRehsSZVZpjdhTCfjLZoXyUXLgDRl/Fk3BlK4RBtpmYjVyTxfKXm4/0Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5L8vfUl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909A1606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5L8vfUl
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso3727707d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:38:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796665106; cv=none;
        d=google.com; s=arc-20260327;
        b=pt9uqJX0ahZ9dTAikEbpdNNYeeixDXvDZpir5x3ghyVVoqn2FYiLKK44FR4HZcn2gh
         ZhzwmQe3VRwrlge149spBMMdf8air8YHMys0Ch6jAin+SUt/AO/Z+skzRGKv7R4L/Ifr
         ZUfKFxIy11WwJOxKiWr3jPgj0xT49Bcl3GkuPiSUU3pSz1pTsu0kt+37g4CjSdxIT7zR
         N7GF1TRyLyT4rx2C8oUG25xN1vjpuG0DRGiKBrr9TOl3dNgOG0EqWFqUvgP3Mp4UhGLU
         SCwjDJRcS3pVaGhLv7EPqTAhLrc8mJR9so1iT9IpuAvKJp3+1TudEsExLWCIYkzPnTg3
         Sj1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        fh=gjz7mGSAXvTMjrh3joiQFmYY6s7HRlFefKwp3cm/dsk=;
        b=FTc9xsinSLEGmWsgs0xfRa8MPeQkmw7k02oh05M+uJgS5FZeNarLNgMvfDlaGbV4Id
         HzQAQ1YvXvbArgDOZgTitqiHPZCdXyAf90OzeQvPMxPqu9d1+QKFr+unZj94+mY2VL84
         fWO6bQS+WiWYIKJiKfqYrWG38JMXq29+fKp9euMP3Wb9Wj0pCxK6moVASJMlGRh6iqEL
         wFpZgkrrKXesluTuTZ1ZFcLzf1cexPcj1CPXAS55VTho2Nf+3MLLkZRJWENF0d9NK1b7
         1N3I1cHMFfP4sguyO6PQ56oa+iNHUch/fi8CF04UIaBTdr2Bo3J3t18a4u5C4a5ri3xH
         MRug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665106; x=1797269906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        b=t5L8vfUlVRwWwVHBznii4Sk/ZnI+CyoSEfLxBPwhYzWzmIvXvlpr3RgcauPg+13X6v
         KDd6yMrKAmHQi1MBudTnEXogd4Vp/AB2nO4t2sLTPmEMPkuW9EPUMdeYiiQ4BYCAfKSD
         KKuRFw2Q7tlfwEPl44ogEAQsrwJuoK8MVqLCSfkE/hEGPqdoKMdJPvTWrIx8C65xGe/M
         qSBUUFO/iw33PqU3bnVUhvQeLR82rM4djNgfeplUkM6aMgvhj7ZMcrvL/+pLJePTteWK
         643trlwUCRH8ub0NL6OoGh4bsayKUOorF5Polqn0wH8QIlFRNygg0q7cvZ0VJ2kHdMCp
         8I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665106; x=1797269906;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        b=mbCVOWBabwoNir68Ug6nQc0+3AUSELoh2+V65/tZyv1EHpgZbRnMzxk4OMSHIJKJH7
         HoOk4PNkoVHdmJouMT7NSZSknaKBRqXZ8NbVDhUNB/YuMvSlx0I8rzdOWutUUbYKjUO8
         NTd3hDFH8QejnuN+HnaXLDg3U0ci8GEvkAdhw0ueAFmuudFHBgAlMkpCaaUwK09I3JSp
         RblCHfJ0Y9eu2qNCObv2lgCePH7HL5HmJisZG2CXdYE7FMc+6vdVb/D0pAGQFVoInAhM
         91qEasE6aL4vsVVjfEaq0x/6u+SBp74RS6PnCfcRhlrcjDvK1a2Bwf0m2nBCQefdDewP
         16YA==
X-Forwarded-Encrypted: i=1; AL+hErFqKtXLMO1TvONNaXf5pbLmtwojOCXhw9C25biKCikOTimfwas0w+2TswFNtvuQd3iEmGAqceZORG0+xdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB2oeZFSQd2lKr6R+bbZ+N9GXHrLGJprqXmmKJczs8bHmPuR3E
	+gjcI4xnTJYAAjbRU3Bur+hcxVcQDXCBsWp0PU/xWaHOLiohgrt/e1yDvDOfL2fERlrWNwpGqMO
	eboHF3uik8zU4JainlQvwXHm4nmy8ON4=
X-Gm-Gg: AZFdTZdIcMUIhzkcmjPXyPI2Mqgsq+FKMBW2VwSCpqAVgg3Lb5TMCe/jAicVmYpXpnn
	d7BVvE2cQ6imVG9EF2z02/0L3RM46nHpPeKA2Z6zR87hBwEMKOni4KYOvzjTFzsE3caV/yGBVMM
	G2z7opd+fu+UDKtkWY6zeqpK06e9pNZbe6m9qhLsFSWXrDNYKemjjwAnOb91C90JjEw5FiBrwt/
	NVi89fCI3jZZ9uxk7rG4lXqjr9eMqv2qV+FbtQ9ZHJamcQ4Uvhkbi+pKm+P8a1lx00x0vBcVC1e
	b0DShgfxD2NbfaegmNKAVlCjFbJp2hWFOdyxGKkD3DvRRBGfPBvxN8T1qin2KZUtmB+cXQKXHgi
	zjgBSLxna2556cSPyHEoASrj6qQZWhD6cXesizLtwyfL0ebhyN3hePDxhDPpqHEu/freLdAz3Es
	cRBIQmZet1M8yaReeIeZbSmvt4RQyFNv2E15ihQ8qTwVejbUzh94MzjG5bI4xfSbie5LXM7yEuu
	Fp9lLQ=
X-Received: by 2002:a05:690e:4011:b0:67c:f8c:228c with SMTP id
 956f58d0204a3-67f72480fd3mr4172944d50.140.1796665106570; Mon, 07 Dec 2026
 09:38:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 12:38:15 -0500
X-Gm-Features: Aa3M54qhnJWRtLL6j_lUZGjBiNdJEOxOof-gZY2ziE2MIsQ7m-C6AvHZpTbKCDs
Message-ID: <CAEjxPJ6haWgFyYP9jJJcf+kodoCG47uh2Gz0BhZAWLPQrDO1cQ@mail.gmail.com>
Subject: Re: [PATCH] selinux: read the inode SID once in selinux_inode_permission()
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:40=E2=80=AFAM Jiayi Zhang <zhangjiayi1014@gmail.co=
m> wrote:
>
> selinux_inode_permission() reads isec->sid without isec->lock. On an
> AVD cache miss it reads it three times: in task_avdcache_search(), for
> avc_has_perm_noaudit(), and in task_avdcache_update(), which stores it
> as the key of the new cache entry. If the SID changes between the
> second and the third read, the new entry pairs the new SID with the
> decision computed for the old SID.
>
> The SID of an inode in use changes when selinux_task_to_inode() stores
> the task's current SID in its /proc/<pid> inodes, which pid_revalidate()
> does on every lookup; when a directory is relabeled through setxattr;
> and when an invalidated label is reloaded. For example, task A walks
> through /proc/<pid> of task B while B executes a program with a domain
> transition, and a lookup of /proc/<pid> by another thread stores B's
> new SID between A's two reads. A's cache then holds the decision for
> B's old SID under B's new SID. /proc/<pid> is a directory, the only
> class the cache holds, so A's later checks on directories with B's new
> SID use that decision until newer entries replace it, the policy
> sequence number changes, or A's own SID changes. Children that A forks
> in the meantime inherit the entry.
>
> KCSAN reports the unlocked accesses:
>
>   BUG: KCSAN: data-race in selinux_inode_permission / selinux_task_to_ino=
de
>
>   write to 0xffff88810d82b7d4 of 4 bytes by task 4030 on cpu 0:
>    selinux_task_to_inode+0x160/0x1a0 security/selinux/hooks.c:4740
>    security_task_to_inode+0x39/0x50 security/security.c:3374
>    pid_update_inode fs/proc/base.c:2035 [inline]
>    pid_revalidate+0x82/0xb0 fs/proc/base.c:2057
>    ...
>
>   read to 0xffff88810d82b7d4 of 4 bytes by task 4029 on cpu 1:
>    selinux_inode_permission+0x3e6/0x740 security/selinux/hooks.c
>    security_inode_permission+0x73/0xb0 security/security.c:1865
>    inode_permission+0x1e3/0x3c0 fs/namei.c:661
>    ...
>
> Read isec->sid and isec->sclass once, with READ_ONCE(), and pass the
> values to the cache search, the AVC check, the cache update and the
> audit record. Mark the stores of the SID and the class on inodes that
> may be in use with WRITE_ONCE(). The two values do not need to be read
> together under isec->lock: only directories are cached, and the class
> of a directory is SECCLASS_DIR once its label is initialized.
>
> Fixes: 5d7ddc59b3d8 ("selinux: reduce path walk overhead")
> Reported-by: syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b118362.8e3793c5.1bab8b.1377.GAE@goo=
gle.com/
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Thanks for fixing this!

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> ---
> Other lockless readers of isec->sid in hooks.c (inode_has_perm(),
> selinux_inode_follow_link(), ioctl_has_perm(), ...) are not changed;
> they do not put the SID into the per-task cache. KCSAN can still
> report them against the stores marked here (syzbot extid
> 8619c7745c88e275aab7 is one); I can mark them in a follow-up.

That sounds reasonable to me.
