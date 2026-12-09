Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778722;
	b=QEqQPzky4Wmbao0cf1kG+KwbfL6Tt9wK07VSBl9Gm2qHVp4nAvEY1yCKT2kHvhmBIFul
	 /LhjYY1sG9W+ly0i/cNPrZgdq72tIYx9SlfcZv+Cu2xF5ATAXNS4nhPq94YUF0+vtuze8
	 Aynp/MAwALlAKtjBFd55o9ioyAWvDx1bGW4Qfz6rPZTeNURKpv5GpuxoqDVzsmqUO872D
	 ypgi8256JPJUf35OmpYNI6TmASKnJMPrx6sQkwiRtFtAvesdDY+ZgwWyCJSAv8v1wYuUr
	 NENUpZDp+lOM9XwaCJs5Ckrbcsbix4d60qwChz9m6+qZ8nmkgtP+UERh+BfXOeLx6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=NjhBp1kwI371XmZZVmEpZfSH02Rn+jZFhhspLeZWmlM=;
	b=GqZB+BVdRG4YYW1GJRm6poCNRzfRwtkHApszVqSCO+ti/5rdToFMGYTCmr6LEfvGj8lV
	 1bGbgmEprnnzRg+I9XtPqDB1yzN5FoK4i2HvhtdBpc7y3B60xt5nsYEJP9CnL/ns499Nr
	 tlMvE6r+Db3I+vM3NxFO2fcdpWnp2Uz2WehNwtH22JCTPZDgGLmk1VznEcNUD3/wAJABO
	 s5hKQiH/JPBFXbxsB9bRZE6kdPxi82lj2el07OecjY01G6GsNthv2bdh96LFghkIfSnfF
	 T8HRkF83C6uYQlNazGABLJrwrB6ZoJ13iUt8NsuvR6k2jQDPPFMrHlroJ57Wem1WWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BsRBkUA0;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877CE606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BsRBkUA0
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923b32790c6so4649006d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796778721; x=1797383521; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjhBp1kwI371XmZZVmEpZfSH02Rn+jZFhhspLeZWmlM=;
        b=BsRBkUA00ZFuogeCfcNVAL3zx0aaqKGII7499P0nJvH3Fmcs4CUHqoGFC9tqyy7hwx
         Ha9bJ6vOlJ4DmPJ3j1SlXgy7h+/1W0znJt+2igAWU/JXgqk4LSHgEHIChK3QcRbgAkxl
         oB3onkh3meYaSoT15y+vQ9J/quW/EwhEip6jei2JyzHJ0U02S/S1pAtKeC2lzcOx7s66
         pyBgZFFxPZoHLQZ2bnJ+eGvI2LvRPVXSxY2y0GFJC/ZNo/GZPPc4IpSP7W/bEw1rJ/yz
         T19LkE5mtRVmlI2swzasxeq0btRcWDhZmIu2JPG6ZGESRs+GtkvYcRjKoTlg2xWfmOW3
         6YRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778721; x=1797383521;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjhBp1kwI371XmZZVmEpZfSH02Rn+jZFhhspLeZWmlM=;
        b=yHIGEIEesn1rx0IjDevQo0U5aQ9E110DvoDuxpJbXQuDYee4PDfrdU9TPSnWv2QNVW
         H9HRUU7uGzMzR9+qL/rNmrmlESrhnDjNaSSRoMulT5rbJHFuzBV5/Qnwx/Xt5MIILHn9
         i2puV55QBYLNNMs9nXrXO3+X5TYb5Fw7/nVtfn0xe8jUa8YB3wrMKkX/YCcWfJ3ivve0
         7Chm7KYINJGTj9TSQUIlvyjN8pIh7DmMnBAiTYFo9Kej9zKdTEtXXEPm6EL7LhO9ddET
         dOsQ6lVwB7KeHvevneXct0GGm+bH/5RmmGJhTiUVtZSRTocOjEqJcA5n2Xzw6SsZTieZ
         FWPw==
X-Forwarded-Encrypted: i=1; AL+hErETpe7BIQ9l2Njh3TNequyBgodSZO8ukPegvKNp5Bq55II2JBrGhdIqfrooPM5sg9eAJwJfOxexSWx4raM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdv3kPKBwrtRIh20bpUT4n+wqkr2ZijVGueLg/UiF3j8AdQlRo
	l7OKBMKjyZobgSX8ODcHlKHDb/P53QKD9cZOB0bn6GtyZcjrLhLTZeosPkwMNsS/gRP7malShkY
	8JsuZ0Q==
X-Gm-Gg: AZFdTZfQXVLe337lHp1zIdheHafAfXZZjHOcMVWnMBeWISNJF8Rb3sKFKsKzXislthh
	/RviGJUuDZJTjI5A9uv8bDQw/Za1qKtavwO8nqyxq0IhLlRmFbyc8tQoYf5LBKl1hIBT/Pb4Jek
	rfeNqaKII4W49ujI4zKv8trMP8jj9TZUt6CDopR3zKqEK10Qrol0YCeQ0arnyVxF/8cuHj0KE7O
	PSjOyWWhd02Kwa8uQKIui+Kdr2xwWZT/prxl6hg90YXuxKmcpz9yuGlLoPrv0c6mgLM4YWTzHi3
	yoDToTcEKSEJA5QpDxBuwvjqzOr1PL2u0lpUlubQCxKgp3Vf4SQTOI8RmhGB2HhJ9IRMZTx25X/
	3FxrlpB68yCfeYEC9KMSZG/YWj0nOKEWBvoVSon9Ff8CkUq/EiXOfPq56kf4kF2Vab72eWzteFj
	0HaIXXZTEJaakaWVJ423pGT0HDtjV2sBI35rk+rdn+r7Ru1Yx+sHpM+PbWZ0Vyc+DAYgAzeD2lU
	EvJ1oYAAwvy30qp+b6aNiStsA7KZ08qRzbhTpC8d3ghNjD0x9jCtb8yZRa2GEitdqXhWLUIplAk
	2liy3GCjaN6xRd3IRnQbUSp8dNOazJkc1nMXWCW8OqYK7jSIRGzg36oho3qAxBx+q0UTTZpXGkO
	MlR36muWcWfMzJpufVZpUnMh0/6UKnF8ozuSj9bnuVajukw8R/b0u
X-Received: by 2002:a05:6214:ccd:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-923c35ee56cmr17578766d6.8.1796778721263;
        Tue, 08 Dec 2026 17:12:01 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3128c6esm7038576d6.14.2026.12.08.17.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:12:00 -0800 (PST)
Date: Tue, 08 Dec 2026 20:12:00 -0500
Message-ID: <2f2bba933aae2c3fecd22155e8d331e1@paul-moore.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Ondrej Mosnacek <omosnacek@gmail.com>, selinux@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] selinux: read the inode SID once in  selinux_inode_permission()
References: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>

On Dec  5, 2026 Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:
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
>   BUG: KCSAN: data-race in selinux_inode_permission / selinux_task_to_inode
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
> Closes: https://lore.kernel.org/all/6b118362.8e3793c5.1bab8b.1377.GAE@google.com/
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> Other lockless readers of isec->sid in hooks.c (inode_has_perm(),
> selinux_inode_follow_link(), ioctl_has_perm(), ...) are not changed;
> they do not put the SID into the per-task cache. KCSAN can still
> report them against the stores marked here (syzbot extid
> 8619c7745c88e275aab7 is one); I can mark them in a follow-up.
> 
> The patch applies to selinux/dev as well (offsets only).
> 
> syzbot has no reproducer. Tested in QEMU (2 CPUs, kernel 693c2e04e3f1
> with the syzbot config, built with GCC 12.2; syzbot uses clang; the
> image's policy in permissive mode) with a test program in which 16
> threads in 4 processes keep opening files under /proc/<pid> of one
> sleeping child, so that the revalidation of /proc/<pid> in one thread
> meets the permission check on it in another. The SID stored there does
> not change in this test, so it shows the unmarked accesses, not a
> wrong cache entry. KCSAN was switched on at run time with a report
> filter for selinux_task_to_inode() and selinux_inode_permission().
> Without the patch all 5 instances reported this race within a second;
> with the patch none of 5 did. One of the 5 patched instances was
> stopped by the test harness after about 6 minutes for lack of console
> output, with no kernel message; the same happened to 1 of 5 instances
> of the unpatched kernel with the same load and KCSAN reporting nothing,
> so it comes from the test setup.
> 
> Build tested with GCC 8.5.0 and W=1 (security/selinux/hooks.o): no new
> warnings.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  security/selinux/hooks.c |   66 +++++++++++++++++++++++++++-------------------
>  1 file changed, 39 insertions(+), 27 deletions(-)

Merged into selinux/stable-7.4, thank you!

--
paul-moore.com
