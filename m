Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434103;
	b=WPUhj4T8mBEVMy2PN1FFiEMaqryRhZbQeEtBAWKqJEvxsNA1tKWV2iCsvNfC3k5pTpeG
	 bFGlUAZl+VhwoE/V62sWmsEt0ju1F24pU3dQwUo2Vp50ADyBRgOoa45eKMpn2N4YCLX+a
	 d2iw3ftHBwVTqnC+tEDrkCpOPdg8dV7C2jWKLIxMTPzAAg0qRZIH5AIOLEqgDvkIhMInG
	 jrAgyNnB0w4QEtn9uAYD29dkR2htmS+EhDz9CS6SwtAfA3JiThcMh3i8Ocg0ZBap9eI+c
	 APGyvEh3jzsp2S4FcyeD8MZYdiiek5aTdOE70rsMI9ZhvPZIFTJtMzqSgzTzDdm26bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
	b=xBhsQcRSj0Am8JmFci6sxDxLGjMPq2MPibVxgRpb5hAvTd8PkeOg6WSm3kU60BoFZXfC
	 DQ4rErt+/yEvMmw3RReclwJBvhmDGcCllETtuXLkzy3/0oubhQoOIRM6t+QhEmHnUnPG6
	 JZUivcHDLM/nze3FK9Zt4uE+55QISDfgiT3vYDNsPY4bzCwqJZMRjv752cz6DghpV9RY2
	 mcYcmiERBYZ3Olb2a11/RWOWfLIqjHtdhfeGRkchNWtqGc8BuT1S9nKFaM7CsOhB9S0NZ
	 CdxtuqlK5r62GcPjs7cI1BaS5jEuWbzx8S88HjBkLc2wBJ5vtUFaNz+UHyqvGSghw3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mihalicyn.com;
	spf=pass smtp.mailfrom=mihalicyn.com;
	dkim=pass header.d=mihalicyn.com header.i=@mihalicyn.com header.a=rsa-sha256 header.s=mihalicyn header.b=LZugxboY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5414D606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5414D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mihalicyn.com header.i=@mihalicyn.com header.a=rsa-sha256 header.s=mihalicyn header.b=LZugxboY
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ceef2408so304825566b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434101; cv=none;
        d=google.com; s=arc-20260327;
        b=VidsK8EKHU/+Qt25Yo2WKhUyGTB4AmArm5RP0YC4Q4v54XRzgY0ybmNA8uKzD8pia2
         3adTg77dP3SQOjyr2DRJPlQ1KjypznNulnodyjcTasQ70J4ecmfTlnTBa4iOXgk1CJfU
         XNnbQBBkhnF0QfoZ8hXfWaDaBGtD9xFo4sb1WRMcACfErATx6t7rLPSVnyq5JkF/F//6
         lLJ4vbMnRQU7BCI2aSfEBgxB1dOuVCOSlNIIFbytFkwZa4hFS+6orWvlLmojLd1omvmv
         nNrM6GdS8YkpYyhJxmi/TqpaymyWx5pGBheoH5Iz15m4YQKJ0E/O4gvKgM7TGd/upCWp
         9zSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        fh=F5WIlq7o1QbaM1NXGuGN0TN8XmJeLa3VvU8G9AM18sM=;
        b=XRC/hn45LuTL2Qp8poeKQ7LVlNNYA2HNZt5rj59rWxwTYjOZOlB6WCfOary+pbK9Gw
         /BExbF/1vIc8js1xw2zBY1RDXDCM6Gw17CMNqOmlBcU9MnyluJHottmbHcVixBX5zsIp
         n6oSqpkTQEajS9gkIc0r7j8I6YxWYVxgHQF8C3PpLxm3eaIblgs8VtBrAXUVgkSDeAeQ
         YZB9LY1eWZr+YMn2T/XEZkRtFDT0meqOHp6j7SlXQHDXJ5zuyrImQEXBsR6L31eyEhtB
         ADoBzBUW4UhAplAF4TS6P1KAuVI7WQBn/L5fEPyTkfZ4wZ5iRpirC1DPmzEktrzALD/4
         En7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1797434101; x=1798038901; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        b=LZugxboYHWJYRkcZ5vxOGfVfwZee5Mo6rf/RN9Xf2L8t1CrY/dLnN6KDaDiZNbA8JH
         pqTrZGCxt8+N2kj4ww1gWK0azq5k9hLUz99vT11flAUgar2GtNcqULO8Vh/CxGFuee2k
         Yofu6tkkVtC2aObOZUfTFkOHYKZp+Pil5enfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434101; x=1798038901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        b=EMjDBPC6zTzKR6k5Kq5Xgv3ZW5xOB3+LmY618jvYq6BU4EtSyiZSm9gcLp4O3TUUb+
         EvLNERNXlsVx5TtYVC+Dma00lSLvvZPvUbewgLnBr0RW90kC1vGJ+ovG5Z9X3AncqXBo
         a4Z4Y3I4nyGsHepDe7Ne5o6EQQj6V31SNsPoUATUbt7jSiCZRXZECELM1A2cLEPpRf/D
         gUjZ+tHvb3RGWYriPr8u8U4RHSEUkRkzCwDz9BywIywDQ1SrJ5udGtNjKehzuY3r+9Hn
         LoDKKNigZ3FHO/XbWCixkrdmsE6ytVXV19Nr4IdW8rwPpvCUuYbHfjcZB26JYbDAw9Y+
         C7Jg==
X-Forwarded-Encrypted: i=1; AL+hErFUzCDOu4f42M2rIKYMyy48Z6RTYcO3wmCDjCQzWq+SzvJUieow/Yy6yGpXwQgK9nmCDSv5lw1Q6KqL6Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3NyILrTcLvAmgw69fs4QYfA7GGvXXKUM4Gvk8XFdpFtkiMLNi
	RL23w4LrAZIcgILCH1fMxtE3klVTgAvodar+R6Oy/25L+TUVf8mBhsfO3oOwwb0KVsYv15KawAN
	50Q/5URGmAOuq4GozfcwfMxHMMAD9yDdUwJJHLooJjQ==
X-Gm-Gg: AZFdTZcjGdIYAmWT7RUbY8NT1q0VAhkd0cGEl1t2k7Onx2n0mFWHR5HJPikI3PR7QCB
	AOckmsc+I0sB3mCIeK0XESxHdBcICzFEN4fLISSPMH/sPzqUpD8bp5fGBA4HzeV529A6lYqzbDa
	nNKU1GRXdQK81xUAbINRcAegDV8dzCnGhDKN3nCHHnsxT6rs3VXbu7Ok7MLlRX45y0aWLO1RGJ7
	z/VDcfB8fUkUN+DOVEwjQJYgjTxJmkwPgaJ2vO6WaEUQDlnxPqBrfcU+n0eSv90Qs68b1HQKEei
	Nyg3LlwvHkdftNC5saJ+0aWocmfAj7vEPvwO9QE47WSGQEUTlxyNPVyxMp3fcwL67Nm1f6VdIbS
	w9Nobj6iH/4ZT03akHpLPGePsc3faSjv4uGw90oDPFKZhhuk6EVL3B5QEp+9cL4x8rGihMFeQVY
	dWm4WFY2R7dKzNcRzjHyVSQ4Qf6JMJdMMHvoKeWh6Qna207rb6Uw==
X-Received: by 2002:a17:907:d0a:b0:c55:a0c8:f8fb with SMTP id
 a640c23a62f3a-c5674a5e003mr179082566b.7.1797434101336; Wed, 16 Dec 2026
 07:15:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
 <20261207-work-pidfs-inode-owner-v5-2-0ed934e3fd23@kernel.org> <457e4ca187409f73164f8b8eb9c17d8af58a516b.camel@amutable.com>
In-Reply-To: <457e4ca187409f73164f8b8eb9c17d8af58a516b.camel@amutable.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Wed, 16 Dec 2026 16:14:49 +0100
X-Gm-Features: Aa3M54o-TGIaD_ys_xq0fnz6vi24qiK9t5nET6lGGKXLQv1Gdg1eusRvuljr6ac
Message-ID: <CAJqdLro0HFDDKChmByDei8KwDhyzAhkr-v4vSPqYWiOO8b2jXg@mail.gmail.com>
Subject: Re: [PATCH RFC v5 2/9] pidfs: add inode ownership and permission checks
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Jann Horn <jannh@google.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

Am Mi., 16. Dez. 2026 um 15:59 Uhr schrieb Alexander Mikhalitsyn
<alex@amutable.com>:
>
> On Mon, 2026-12-07 at 15:36 +0100, Christian Brauner wrote:
> > Right now we only support trusted.* xattrs which require
> > CAP_SYS_ADMIN
> > which doesn't really require any meaningful permission checking. But
> > in
> > order to support user.* xattrs and custom pidfs.* xattrs in the
> > future
> > we need permission checking for pidfs inodes. Add baseline permission
> > checking that can later be extended with additional write-time checks
> > for specific pidfs.* xattrs.
> >
> > Make the {u,g}id of the task the owner of the pidfs inode. The
> > ownership
> > is set when the dentry is first stashed and reported dynamically via
> > getattr since credentials may change due to setuid() and similar
> > operations. For kernel threads use root, for exited tasks use the
> > credentials saved at exit time.
> >
> > The inode's ownership is dynamically updated via pidfs_update_owner()
> > which is called from the getattr() and permission() callbacks. It
> > writes
> > the uid/gid directly to the inode via WRITE_ONCE(). This doesn't
> > serialize against inode->i_op->setattr() but since pidfs rejects
> > setattr() this isn't currently an issue. A seqcount-based approach
> > can
> > be used if setattr() support is added in the future [1].
> >
> > Save the task's credentials and thread group pid inode number at exit
> > time so that ownership and permission checks remain functional after
> > the
> > task has been reaped.
> >
> > The permission callback updates the inode's ownership via
> > pidfs_update_owner() and then performs standard POSIX permission
> > checking
> > via generic_permission() against the inode's ownership and mode bits
> > (S_IRWXU / 0700).
> >
> > This is intentionally less strict than ptrace_may_access() because
> > pidfs
> > currently does not allow operating on data that is completely private
> > to
> > the process such as its mm or file descriptors. Additional checks
> > will
> > be needed once that changes.

Ah, and another important thing here. ptrace_may_access() checks capability
against task's credentials user namespace, while VFS checks capabilities against
current user ns (with extra check that UID/GIDs are mapped into
current user_ns).

This is also something semantically very different.

> >
> > Link:
> > https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.inode.seqcount
> >  [1]
> > Signed-off-by: Christian Brauner <brauner@kernel.org>
> > ---
> >  fs/pidfs.c | 116
> > ++++++++++++++++++++++++++++++++++++++++++++++++++++---------
> >  1 file changed, 100 insertions(+), 16 deletions(-)
> >
> > diff --git a/fs/pidfs.c b/fs/pidfs.c
> > index 114d2713a79e..2566b69facdd 100644
> > --- a/fs/pidfs.c
> > +++ b/fs/pidfs.c
> > @@ -47,21 +47,30 @@ void pidfs_get_root(struct path *path)
> >  }
> >
> >  enum pidfs_attr_mask_bits {
> > -     PIDFS_ATTR_BIT_EXIT     = 0,
> > -     PIDFS_ATTR_BIT_COREDUMP = 1,
> > +     PIDFS_ATTR_EXIT         = (1U << 0),
> > +     PIDFS_ATTR_COREDUMP     = (1U << 1),
> > +     PIDFS_ATTR_KTHREAD      = (1U << 2),
> >  };
> >
> > -struct pidfs_anon_attr {
> > -     unsigned long attr_mask;
> > -     struct /* exit info */ {
> > -             __u64 cgroupid;
> > -             __s32 exit_code;
> > -     };
> > +struct pidfs_exit_attr {
> > +     __u64 cgroupid;
> > +     __s32 exit_code;
> > +     kuid_t exit_uid;
> > +     kgid_t exit_gid;
> > +};
> > +
> > +struct pidfs_coredump_attr {
> >       __u32 coredump_mask;
> >       __u32 coredump_signal;
> >       __u32 coredump_code;
> >  };
> >
> > +struct pidfs_anon_attr {
> > +     struct pidfs_exit_attr;
> > +     atomic_t attr_mask;
> > +     struct pidfs_coredump_attr;
> > +};
> > +
> >  static struct rhashtable pidfs_ino_ht;
> >
> >  static const struct rhashtable_params pidfs_ino_ht_params = {
> > @@ -106,6 +115,9 @@ struct pidfs_attr {
> >       };
> >  };
> >
> > +/* pidfs_attr_cachep is SLAB_HWCACHE_ALIGN so stay within 64 bytes.
> > */
> > +static_assert(sizeof(struct pidfs_attr) <= 64);
> > +
> >  #if BITS_PER_LONG == 32
> >
> >  static DEFINE_SPINLOCK(pidfs_ino_lock);
> > @@ -409,7 +421,7 @@ static long pidfd_info(struct file *file,
> > unsigned int cmd, unsigned long arg)
> >               smp_rmb(); /* pairs with smp_mb__after_atomic() in
> > pidfs_exit() */
> >
> >       if (mask & PIDFD_INFO_EXIT) {
> > -             if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> > {
> > +             if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> > {
> >                       smp_rmb();
> >                       kinfo.mask |= PIDFD_INFO_EXIT;
> >  #ifdef CONFIG_CGROUPS
> > @@ -421,7 +433,7 @@ static long pidfd_info(struct file *file,
> > unsigned int cmd, unsigned long arg)
> >       }
> >
> >       if (mask & PIDFD_INFO_COREDUMP) {
> > -             if (test_bit(PIDFS_ATTR_BIT_COREDUMP, &attr-
> > >attr_mask)) {
> > +             if (atomic_read(&attr->attr_mask) &
> > PIDFS_ATTR_COREDUMP) {
> >                       smp_rmb();
> >                       kinfo.mask |= PIDFD_INFO_COREDUMP |
> > PIDFD_INFO_COREDUMP_SIGNAL | PIDFD_INFO_COREDUMP_CODE;
> >                       kinfo.coredump_mask = attr->coredump_mask;
> > @@ -784,6 +796,8 @@ void pidfs_exit(struct task_struct *tsk)
> >  {
> >       struct pid *pid = task_pid(tsk);
> >       struct pidfs_attr *attr;
> > +     const struct cred *cred;
> > +     unsigned int mask;
> >  #ifdef CONFIG_CGROUPS
> >       struct cgroup *cgrp;
> >  #endif
> > @@ -813,17 +827,23 @@ void pidfs_exit(struct task_struct *tsk)
> >        * is put
> >        */
> >
> > -#ifdef CONFIG_CGROUPS
> >       rcu_read_lock();
> > +#ifdef CONFIG_CGROUPS
> >       cgrp = task_dfl_cgroup(tsk);
> >       attr->cgroupid = cgroup_id(cgrp);
> > -     rcu_read_unlock();
> >  #endif
> > +     cred = __task_cred(tsk);
> > +     attr->exit_uid = cred->uid;
> > +     attr->exit_gid = cred->gid;
> > +     rcu_read_unlock();
> >       attr->exit_code = tsk->exit_code;
> >
> >       /* Ensure that PIDFD_GET_INFO sees either all or nothing. */
> >       smp_wmb();
> > -     set_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask);
> > +     mask = PIDFS_ATTR_EXIT;
> > +     if (unlikely(tsk->flags & PF_KTHREAD))
> > +             mask |= PIDFS_ATTR_KTHREAD;
> > +     atomic_or(mask, &attr->attr_mask);
> >       /*
> >        * Whoever sees that the task is unhashed must see the bit,
> > see
> >        * pidfd_info(). Taking tasklist_lock does not order the two
> > stores.
> > @@ -851,7 +871,7 @@ static void pidfs_coredump_pid(struct pid *pid,
> >       attr->coredump_signal = cprm->siginfo->si_signo;
> >       attr->coredump_code = cprm->siginfo->si_code;
> >       smp_wmb();
> > -     set_bit(PIDFS_ATTR_BIT_COREDUMP, &attr->attr_mask);
> > +     atomic_or(PIDFS_ATTR_COREDUMP, &attr->attr_mask);
> >  }
> >
> >  void pidfs_coredump(const struct coredump_params *cprm)
> > @@ -864,6 +884,50 @@ void pidfs_coredump(const struct coredump_params
> > *cprm)
> >
> >  static struct vfsmount *pidfs_mnt __ro_after_init;
> >
> > +static int pidfs_update_owner(struct inode *inode)
> > +{
> > +     struct pid *pid = inode->i_private;
> > +     struct task_struct *task;
> > +     struct pidfs_attr *attr;
> > +     const struct cred *cred;
> > +     unsigned int mask;
> > +
> > +     VFS_WARN_ON_ONCE(!pid);
> > +
> > +     attr = READ_ONCE(pid->attr);
> > +     VFS_WARN_ON_ONCE(!attr);
> > +
> > +     guard(rcu)();
> > +     task = pid_task(pid, PIDTYPE_PID);
> > +     if (task) {
> > +             /* Kernel threads don't have an owner. */
> > +             if (unlikely(task->flags & PF_KTHREAD))
> > +                     return -EPERM;
> > +             cred = __task_cred(task);
> > +             WRITE_ONCE(inode->i_uid, cred->uid);
> > +             WRITE_ONCE(inode->i_gid, cred->gid);
> > +             return 0;
> > +     }
> > +
> > +     /*
> > +      * During copy_process() with CLONE_PIDFD the task hasn't
> > been
> > +      * attached to the pid yet so pid_task() returns NULL and
> > there's
> > +      * no exit information as the task obviously hasn't exited.
> > If
> > +      * copy_process() fails it never will be. Nobody owns the
> > inode
> > +      * then.
> > +      */
> > +     smp_rmb(); /* pairs with smp_mb__after_atomic() in
> > pidfs_exit() */
> > +     mask = atomic_read(&attr->attr_mask);
> > +     if (!(mask & PIDFS_ATTR_EXIT))
> > +             return -ESRCH;
> > +     if (unlikely(mask & PIDFS_ATTR_KTHREAD))
> > +             return -EPERM;
> > +     smp_rmb(); /* pairs with smp_wmb() in pidfs_exit() */
> > +     WRITE_ONCE(inode->i_uid, attr->exit_uid);
> > +     WRITE_ONCE(inode->i_gid, attr->exit_gid);
> > +     return 0;
> > +}
> > +
> >  /*
> >   * The vfs falls back to simple_setattr() if i_op->setattr() isn't
> >   * implemented. Let's reject it completely until we have a clean
> > @@ -879,6 +943,9 @@ static int pidfs_getattr(const struct mnt_idmap
> > *idmap, const struct path *path,
> >                        struct kstat *stat, u32 request_mask,
> >                        unsigned int query_flags)
> >  {
> > +     struct inode *inode = d_inode(path->dentry);
> > +
> > +     pidfs_update_owner(inode);
> >       return anon_inode_getattr(idmap, path, stat, request_mask,
> > query_flags);
> >  }
> >
> > @@ -890,10 +957,22 @@ static ssize_t pidfs_listxattr(struct dentry
> > *dentry, char *buf, size_t size)
> >       return simple_xattr_list(inode, &pid->attr->xattrs, buf,
> > size);
> >  }
> >
>
> Hi Christian,
>
> >
> > +static int pidfs_permission(const struct mnt_idmap *idmap, struct
> > inode *inode,
> > +                         int mask)
> > +{
> > +     int ret;
> > +
> > +     ret = pidfs_update_owner(inode);
> > +     if (ret)
> > +             return ret;
> > +     return generic_permission(&nop_mnt_idmap, inode, mask);
>
> I really like the idea of this series, but what worries me is that
> we start using CAP_DAC_{OVERRIDE, READ_SEARCH} caps basically, against
> process object.
>
> For IPC namespace, for example, we have CAP_IPC_OWNER (allows to bypass
> uid/gid-based checks).
>
> On procfs, we sometimes rely on ptrace_may_access() checks and it in
> turns depends on CAP_SYS_PTRACE (also, allows to bypass uid/gid-based
> checks).
>
> I'm not against this, but just want to make sure that we thought about
> this. ;-)
>
> Kind regards,
> Alex
>
> > +}
> > +
> >  static const struct inode_operations pidfs_inode_operations = {
> >       .getattr        = pidfs_getattr,
> >       .setattr        = pidfs_setattr,
> >       .listxattr      = pidfs_listxattr,
> > +     .permission     = pidfs_permission,
> >  };
> >
> >  static void pidfs_evict_inode(struct inode *inode)
> > @@ -952,7 +1031,10 @@ static struct pid *pidfs_ino_get_pid(u64 ino)
> >       attr = READ_ONCE(pid->attr);
> >       if (IS_ERR_OR_NULL(attr))
> >               return NULL;
> > -     if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> > +     if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> > +             return NULL;
> > +     /* Not attached yet, e.g., during copy_process() with
> > CLONE_PIDFD. */
> > +     if (!pid_has_task(pid, PIDTYPE_PID))
> >               return NULL;
> >       /* Within our pid namespace hierarchy? */
> >       if (pid_vnr(pid) == 0)
> > @@ -1136,7 +1218,8 @@ static struct dentry *pidfs_stash_dentry(struct
> > dentry **stashed,
> >                                        struct dentry *dentry)
> >  {
> >       int ret;
> > -     struct pid *pid = d_inode(dentry)->i_private;
> > +     struct inode *inode = d_inode(dentry);
> > +     struct pid *pid = inode->i_private;
> >
> >       VFS_WARN_ON_ONCE(stashed != &pid->stashed);
> >
> > @@ -1144,6 +1227,7 @@ static struct dentry *pidfs_stash_dentry(struct
> > dentry **stashed,
> >       if (ret)
> >               return ERR_PTR(ret);
> >
> > +     pidfs_update_owner(inode);
> >       return stash_dentry(stashed, dentry);
> >  }
> >
