Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798605140;
	b=DhRDm/UxGhZOZw9glefoGT2mbn1Vpa/hXC3EoMWozc/eAVWBpwCc479rpmhe/g4XMKh0
	 lZ8kco0VVzIHkI1zM0hM5qeAA9o67zdJHFNFdlBjkbyWMM6H12J97mgT8CiZJWh+lkoKA
	 V8Nlc4Uy5diiAxAu5CChSS4UyA+oWyB3u4nlkmSpfc2+2CrC1ABj9eghxcM6hFdx5AJGb
	 QF0maSCfBQAu2qJrVvUbevPnZbGijCK4R8d3qm8Goe/sbRl6O7ro6ay4YqgOdu3wrzzUp
	 9YCvAI8caqTqobpuRpuhqBVHaqSMWyQf4/ZtyRd7hjagZM0MlXjBl/0qfQCrGnTyL/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
	b=YlgyxJ29i9JbMMBId34nnfC+tdiWHGja4r5hDKvxFllNYgyG2O2Ml1U/PqfTtTWlkAKi
	 0jNyeu0nwUCtXaPmnnRZYApbpsBqEiSalOp8CpHPENjK9aAGeizpllh86yyYHkItL6MLQ
	 HZdaRecPm4wJeEO/8dxHQEsaarHnTPoSWlqeBstkzY1ikHxWxtGEMg8hfk2JSYjjVfUuF
	 Az1s5f6K7t6QRh5NyXIaKOAJ7ss14sAJGuFUkfEtbMoIqI3OkyNoyPctni7nOy89rs9iH
	 +qst0BGhMjwK2YrGukC73Lu378sQhZNvl3m3sG5L6uAZxPQMf2cdIl7jRQQVOQu00ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="MS0wg/Ri";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5497E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5497E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MS0wg/Ri
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7607efdb3so60346635ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798605139; cv=none;
        d=google.com; s=arc-20260327;
        b=KaGt5EelG4oI65ZyWYs9cn5K7xTF52Yo65Wj/x8YiF24FsrdS0HYNG61A6s5ki8aQd
         +jQXS+aZjaJenRJMp5RUOXNA5tNjeut3t3DpBMObdjohyU76Gr1R4sE5Py9NfquxStdm
         99Mq1hy0JXb+jyloJv10r+mr0VEr+Ji38lhk0y72c6W/vZjQIZJfxJi3NeI6pIHAJl95
         lq58cfzc2fErIKxFHdYxLWKSgEMuqAGIamZhwG6nNnCYXtQeWFOtozBKv6Wdxj+G6QgQ
         EkdOBeMGBrGXwG6HnWIcqZf3Ve+9GyvQLDHOO/oyf4oT6L68K5j9rHqCIxC6ZOpF0NqL
         V1gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        fh=ZjPPYCYtpGp317dpe5RcG4ZLUf9wsAf3WFxSZLmXvlI=;
        b=cv9snF08SG3pl8AbvQWK6mbpA+kveUMjq/2HqLw2Q1+ldCN4xO5qRa4zWYQ09IU1se
         6B1VecMGSklS5l67NGydCafTE3cOZybKt4lpWJN4bSr5/l9r16tPAkS1dHdtozdlBznL
         vYe9IMJpOvuWHdSUP6+sg4M4aHs/ELiaTDlG5Zjl5uwR7k+t4cBFRPzniSz8BGsvJNuf
         tYS5b62AeDDR4i7yaFeYiZHyy5BvBok6KppbPoj7oRL1sGxx47x1m0ynwMt61bzBW4Fn
         TDHHS8QkTkfYjIQMGBJiCL/Q+DDWS3QWv9++E7ClVt+aGdLOHYyyGPTmvwejHCZUliCf
         f6ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798605139; x=1799209939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=MS0wg/RiLQsHfFinDdkHbtlWs89hxb3Nh0ENrdpfmNnIhfJHAKfWyeCbl2kUX1QcOM
         r8cflWlqCgyfoE/oymU3hSr5HnHBS0Web85ElwUrWUksJRtg/YYlomeDpEbt6JDH0sxm
         ZuIyK2dZovXjiTClHTmZLRq0QWyIU3Af/QIvTMKN5Qj54OR1+6pSlpxYN01gjAsIZGMG
         IJiNzCX2g80wdwuKq8wE5vW/iT8GvwN5Sq+fEWWZEMjqHcPrDw6tzGJ+k0Fkjh8Pyt74
         F9K2od+ynbIuX/CVSA585AN6d8/rGm2M5/+d1O174q0xK1bTmLjrb1Z5M8gSrfDCuD7u
         Beog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605139; x=1799209939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=fdWtRjZ18jdVoeeJZXYav1rZiFES9JwX59lzXoRlkgZVEqNhchCbqKJySQbrny3Fe8
         bRjqThCXEPcSz0576eyMcDDbBfliw41RbSgT6B6TIUitZmnfDFnUXIAFh5Zi6VlDeBMA
         W+UdCPW16yhhh239AGZtoHpkrVGHluwEUJkRTzF/Dezojh5SAQW2ziooeqas9rw2NQIt
         bSiGE0GeYnx0hMLIyf0XeyqcX32RDv5f1xj/6JBiOU85/zVV3BzZR1SZ+/u44OBJciIT
         n7GtyERcBrDn7ol2AY50TIL1aNd3JZ/7Ch2vgGdmdmMmekxtSSkmHD13xZ1PsFiEcjDd
         Esqg==
X-Forwarded-Encrypted: i=1; AL+hErFWzIL6n6oF8ljvwK/TOrzDSqipTmhhpSdk9ukZCpMQnafhdnEr5MS2XbTRLAuadPOccsFFKuEe8nVTKcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ccR0xMbJavDO5OBn16gcMdzQ67rGSLyCKH5Ds2bcTnVh0gJS
	dO80NpPKM06rYsvLsQcI3jRNGjAJr8Y7ZqMbeATjEl6G1tx5pbxtK29JQ8Zu+ehHwQYBuzbXUBO
	jykSOhWTP2mUAakqNRrBGokBP83QBi9A178pmh+Tr
X-Gm-Gg: AZFdTZfyGUL0FY5x3jtxfSBU80w7hpSqESnKwBRnQUv9p+DRm3/WuIebXSumY4cUfFV
	s7sZU1V0msp1Wes94PmVR0ieRjScLRLLKxQiqFlcqVGXpFqPq1Y3zhO6+Fme+V8pz5gAIvld4zk
	SPQP+aK8BUbVip0QcECTlYFLbZddDILiNMuzR1g8Fl5rRxg1vNo/jBH4xZh2k5Gsr4SGhLdNlOE
	JfRbugs+X2PT5pGpuJb2x431inX/HrF4Sy1th8KRyIQd/a8o8W3LzuLRkONptY+RQwr1n1IQmlW
	9kt7w6Wak//OOg2NxYBNcnoKNmQ30z/jgcVtfSJDi/4yD+8SfnBf3jpv2+ED4zvWgR+8WMrpijP
	+4I25bApwAR04H1Eo+cOdyLxTOLw45ARfKf51spxIQ0WiIFlwn+0MBAYIFo6ppC3yPgF17xoWI2
	9R6q5dOctbJ0hnxz4OsMq+Nh34ewbpW3pttwiIrhrR7NFRUbXspA==
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id
 98e67ed59e1d1-3bbbb6bbedamr19036341a91.57.1798605138611; Tue, 29 Dec 2026
 20:32:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
In-Reply-To: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 29 Dec 2026 23:32:05 -0500
X-Gm-Features: Aa3M54o5rF_YZ40u2vJLW42iJq_Pnb08pGNdhc0PzIj-yMDng9qxz7PRUmn0c1g
Message-ID: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security xattrs
To: xiubo.li@clyso.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:52=E2=80=AFPM Xiubo Li via B4 Relay
<devnull+xiubo.li.clyso.com@kernel.org> wrote:
>
> From: Xiubo Li <xiubo.li@clyso.com>
>
> ceph_security_xattr_wanted() and ceph_security_xattr_deadlock() take a
> set inode->i_security as "the LSM reads a security xattr of the inode in
> d_instantiate()". Only SELinux and Smack do that, but i_security is set
> as soon as any enabled LSM asks for an inode blob, and Landlock and the
> BPF LSM do so as well.
>
> With Landlock enabled and SELinux and Smack off, readdir therefore does
> not link a new inode to its dentry ("security xattr deadlock"), and the
> inode and its caps are dropped again. "ls -l" then has to look up every
> file and get its attributes from the MDS in separate requests. If another
> client has just written the files, those requests can also wait for the
> MDS journal, up to 5 seconds each on an MDS that does not flush it for
> them.
>
> Ask the LSMs with security_ismaclabel() whether the SELinux or the Smack
> label is in use. Nothing changes when one of the two is enabled.
>
> ls -lta (cold cache) of 1200 files of 4k, 3 seconds after another client
> created them. Ceph 18.2.8, SELinux and Smack off, 3 runs each, seconds:
>
>   MDS            LSMs                 without          with
>   18.2.8         landlock,apparmor    34.3 34.3 34.5   0.72 0.79 0.81
>   18.2.8 + fix   landlock,apparmor    4.2 4.5 8.4      0.62 1.45 1.53
>   18.2.8         apparmor (2 runs)    0.56 0.74        0.75 0.80
>
> "fix" is the MDS change that flushes the journal for such requests (ceph
> commit 483c915d482). With it, the number of requests drops from about
> 2530 to 1600.
>
> Number of the 300 new dentries that readdir skips, by enabled LSM:
>
>   LSMs                                without   with
>   SELinux (enforcing)                 300       300
>   Smack                               300       300
>   bpf,landlock,ipe (SELinux off)      300       0
>   bpf only                            300       0
>   landlock only                       300       0
>
> With SELinux in enforcing mode, a confined domain that may read only one
> of two file types got exactly the right 150 of 300 files, and EACCES for
> the others, with and without this patch. That was checked after readdir
> with a cold cache and after another client had changed the labels.
>
> xfstests (652 ceph and generic tests, 480 of them not run, KASAN and
> lockdep kernel) gave the same results with and without this patch, both
> with SELinux enforcing and with SELinux off. ceph/006 fails in all four
> runs. generic/030 failed once with "umount: target is busy", which also
> happens without this patch when several tests run in parallel (31 of 238
> runs without, 28 of 247 with it).
>
> Fixes: 315f24088048 ("ceph: fix security xattr deadlock")
> Reported-by: Zhipeng Li <qiuxinyidian@gmail.com>
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> This was found with "ls -lta" on a directory that another client had just
> filled: more than 30 seconds for 1200 files with Landlock enabled, less
> than a second with this patch.
>
> An LSM that isn't in the tree and reads its own security xattr in
> d_instantiate() is no longer covered by the workaround for the deadlock.
> In the tree only SELinux and Smack do that.
> ---
>  fs/ceph/xattr.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
> index 39634c777c4e..dc3a448eba7d 100644
> --- a/fs/ceph/xattr.c
> +++ b/fs/ceph/xattr.c
> @@ -1381,16 +1381,23 @@ static const struct xattr_handler ceph_other_xatt=
r_handler =3D {
>  };
>
>  #ifdef CONFIG_SECURITY
> +/*
> + * SELinux and Smack read the label xattr of an inode in d_instantiate()=
.
> + * A set i_security alone does not mean that: other LSMs, e.g. Landlock,
> + * attach a blob to every inode without using any security xattr.
> + */
>  bool ceph_security_xattr_wanted(struct inode *in)
>  {
> -       return in->i_security !=3D NULL;
> +       return in->i_security &&
> +              (security_ismaclabel(XATTR_SELINUX_SUFFIX) ||
> +               security_ismaclabel(XATTR_SMACK_SUFFIX));
>  }

Aside from the fact that there are other LSMs beyond SELinux and Smack
that rely on xattrs, we try very hard to abstract away individual LSM
details in the LSM framework, and I'm not sure this is a case where we
want to add an exception.  I'd much rather see us add a LSM API to ask
the framework if there are any LSMs that are enabled which use xattrs,
something like the following:

 bool security_inode_xattrs_used(void)
 {
   return (blob_sizes.lbs_xattr_count > 0);
 }

>  bool ceph_security_xattr_deadlock(struct inode *in)
>  {
>         struct ceph_inode_info *ci;
>         bool ret;
> -       if (!in->i_security)
> +       if (!ceph_security_xattr_wanted(in))
>                 return false;
>         ci =3D ceph_inode(in);
>         spin_lock(&ci->i_ceph_lock);
>
> ---

--=20
paul-moore.com
