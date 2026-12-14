Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266146;
	b=ihD1d+cTat7vPWRs4Cr8ihCrlsCDSi2Ee5etlZ8QPe7cyyljOi8A41KYG8cPki1oPo2c
	 h0pduRK/R8qZibAKwK+PKXeA9fj4L/OuK2hR4sO4/7gVrBmQvovLu0D/tHtmHL5ZCN9Te
	 dwk4KWF7QU8AjCHwpRW0XyCHpRfzZve/A3/L5lr+3zCCyOq87INLGsSMg8vWTwg7jckjR
	 hyR8zEAuagLHdE5Pezl4RRYdvm/j5Zahss60nBCYFWuGMyahjvbFKC1Wy3VZarr5jMhmi
	 hcqMweL7Pl/lx/iiWpYacWI34wnYh76ng8UzehwGSvNjm9uiNplaKmVsnqrFDggaG2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
	b=JfCOSxQ4OWPcKRJs/psE3KVvd+a+X29LxVLdDJIsgK9a61zDstxQnuhRQpf2rQ35M+DY
	 kON07uvfDilH+oOxn5yJd71n66tuBD8CpsBJK3zUIP7kN4q/UuT98iAwPnczwNJTRdFk6
	 VUEGB5BtQp4A3jpk46LnbzBxdF8QCjFoCCVsci/2/JyGAMzykKdG2GeQHhDrxHDipcBIF
	 BUWRtorfFzS4O0spT+LeQvYNRaWsk5wIJxBZmwome6AsMLLT/V9fTTfhyKnmTefdEKXnW
	 sEQaWn2KwddMXuwrEolU8m3pIbHqGofFiT1CMqqI+UPra1CBdPBwutwQvBuww/gqs5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfhY8ljc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E03606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E03606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfhY8ljc
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so19061cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:35:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266144; cv=none;
        d=google.com; s=arc-20260327;
        b=axC4KBa6XP2DNY3MAfv+lPVvk28ei8y1C0Y3tDteNoU37erj7KQcnm8aZWdRMlcXua
         13B0sM/VknQzlP3X9jJlByfVjCUx5FqjwmIPLr6uffiQ4re04mF/XNdMXzhpru44G6yh
         Z4pK3c592+IUugXxvwiQbIuwUZHlOCbd8huZ8sSFs04jttu5Y6gHm0+nXrjC+620E7DS
         vaESE5wbPN+CYcn71etTFH0f+47+8k1Ej8LkneERkr9fdG8HFwqbJXbIrWcGRxVSYGxB
         rc43ZQXMeXHp8rxWjRPA+20Mw5HcbnxGunabBW+fO/VfIIlOJjTPOgkYyVK/BvJxhBo3
         KhTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        fh=4RdSU3rTCWQFIN5UP0lIT7U5jup1QpNE0p/qkhxCjCA=;
        b=Po41IA87AbmHsj+miJfocFMeJNMcfKa3al8JRDQ2znUUJd6MrHUaDmPRTcDi37iR6A
         Ngq46FKTBYvDeq/wk3JLkQke4lYDrMJ+xfiCKnmkwEui/cXCGqx3Zlx0MHSvzYEFkp4U
         jcAQ320kqBj1bk344rWJNVmzrCpPhiMj2zbTfpnpxTaa4xV0T46jP2RxS/RnAdKejVoJ
         8HodJNUl5g8YdnVBoportrmrDAYE2YmKIAIwKIg5qtKNh5enE+2IoeKMp75Wr6iafezX
         v1JrQzalsUDc3muKNIvZFehUW+oRPohlYRqbDtdLeMBxsOwghmG7YnP+g6IeK0DoQJxH
         sK3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266144; x=1797870944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=SfhY8ljc4r5Pqr6PuI3xEuH90kE8GkCIh0RW9j8POREz5gchc/PDPgXs7N8qpUfqhL
         ZkqcmUGxOaK3Sw9DSX1mUTOm4LUFG2rA/Ao1yBOoSVxKn2uArM8BKofQIJmd3GzBukgZ
         yifILVmxkd2Qkn7fU+en4juvVzoB6VG1qKepYFZvmFjMf5HrtnwQPra5x6BSRBeBtML/
         BwKGQzpvbPMzFVK6Uq2g9dWnohbOzpLkVZ/dDzplSNpf2yaUxo/+lJcTVhLA8lh1Mpqj
         g7qi6+2b/7lLcHATVmVzW8faZPFY6A/06tyZdmEFtNIvvMXMSfMnpQ5Xxay58lLFfIt6
         YvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266144; x=1797870944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=Vciv0X/ZnpnTYjzyLu/CT06YArJkT+F+U7uPCA2OEIPENKPn8y28alDT0YXlv8l6X+
         PDAOX2KxGkWZDuyj3dHBhcqXWs5H/UcD10xDUDP4FmBMoKSvzZgQGNX6h6ihOsrZ2fHH
         SqgjG1ODIRGWF4EFKNE92iD4tgXLiJc9BZLc5K/w/bBUCg+1NeMZpmlSgdRC417Q+kAz
         /MRta6oqZGjEyyPRU5xTOqQeBhCaV3xrad28B1mh2QkNpBW/Jm3prNpcd4vw1gv8BxMH
         n15FnonG96/sP5xS2+uysGFEDiUVH9O3GtgtTaehOXzyOCvuCogYpsdAV7l4DBOC1jC8
         VZlg==
X-Forwarded-Encrypted: i=1; AL+hErGaQH+53DcNHtDhn5SkUQhdzsqUoMf58mpd/bwsHezBWJuAQFtSiPCWwHUsoDja+7VMw0Menj3z4Ev3WBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D3o+3tCvAmKrEdAWb3xU3iZud3kN2C5wgFWCX2lS43pnViwi4
	rRw2Sl9+fhHaiwnoM4m4nUVEH8hEXDqhqnILRWd80LL0Vy9UthPmzl4Z2acGpSBPiSo3weX6cew
	YeLW9GYcGs3RDPHDWY4i7lBa2hn/TVFObdzhhfgo/
X-Gm-Gg: AZFdTZd8PMR58sYOtVM8a9K+3IrxGwKehJbVLkbPqrUvsy3bvNe5ev8PUPNFL3brmOf
	6a7CrYPpVN4F2TpSde9gNcKC9a1rpZ1z4MsSXHOce/9Tm1hjYRGqfe9D/Gmfnr99u4j4dSAMYhu
	Fh0juLRP6VuofGa0zbfF1fC6dyAZ80n18SPhVcATxKbKFqczUbA5Q1ODNvgYtP7koiPfJY9iHh1
	ssqYrF6rGkLoz272Jk8quYBZ9d/JbqQt33ga4Rt5hctsKH8r+72A8EZcYQeI1w1rzW7i9dFNCvy
	C4626eWuHrSRBR75SlX8ld+lwVmMw8K3XuG17luejJEw6xnX8fju+LlZU4jrrMzx6wr/aNQ8mIg
	02gx1FMUkXcPGXZqExDi2t0PqZToAWhzHrMdSjokLJrOwe+29PajS4yTnlLWOlNvHdz62dZTw+a
	jWOk/G18rIczXiyy/Y
X-Received: by 2002:a05:622a:7915:10b0:560:2907:1a61 with SMTP id
 d75a77b69052e-56029071e6amr5649081cf.31.1797266143414; Mon, 14 Dec 2026
 08:35:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-3-surenb@google.com>
 <ax_kE5jcHZkROhBt@gremlin>
In-Reply-To: <ax_kE5jcHZkROhBt@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 08:35:24 -0800
X-Gm-Features: Aa3M54p8_I4TvMysYbcjfPDLjEwnEHm5AwHgEn2sOLOqt8Aw214DixSTjzFPDdU
Message-ID: <CAJuCfpF488U4hoA9oG=GOA_qi7H0iudXE--VFAba=Ni6=kqx6A@mail.gmail.com>
Subject: Re: [PATCH 2/4] mm/vma: return distinct error codes from vma_start_read()
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:43=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:23PM -0800, Suren Baghdasaryan wrote:
> > vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the V=
MA
> > got detached, in which case the lookup should be repeated, and NULL for
> > everything else. The latter lumps together a write-locked VMA, which is
> > worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> > which is not going to go away by retrying.
> >
> > Give each failure its own error code and stop returning NULL from
> > vma_start_read():
> >
> >   -EAGAIN     the VMA got detached, repeat the lookup;
> >   -EBUSY      the VMA is, or appears to be, write-locked;
> >   -EOVERFLOW  the VMA has too many readers.
> >
> > Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() t=
oo
> > and update its users in fs/proc/task_mmu.c accordingly.
>
> OK this is good but it doesn't go far enough :))
>
> ERR_PTR() is a code smell IMO, it's really easy to screw up and dereferen=
ce
> these things, and since we're eliminating a NULL VMA return, can we pleas=
e just
> change the function signature to return an error code?

That's a good idea, especially since vma_start_read() takes the VMA as
an input, so the caller already knows which VMA we are locking. Will
make the change. Thanks!

>
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  Documentation/mm/process_addrs.rst |  8 +++++---
> >  fs/proc/task_mmu.c                 |  4 ++--
> >  include/linux/mmap_lock.h          | 19 ++++++------------
> >  mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
> >  4 files changed, 36 insertions(+), 27 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index 04b649818cc1..e2f00cf3f12c 100644
> > --- a/Documentation/mm/process_addrs.rst
> > +++ b/Documentation/mm/process_addrs.rst
> > @@ -801,9 +801,11 @@ reference counter and sequence numbers belonging t=
o the containing
> >  :c:struct:`!struct mm_struct` and the VMA.
> >
> >  Read locks are acquired via :c:func:`!vma_start_read`, which is an opt=
imistic
> > -operation, i.e. it tries to acquire a read lock but returns false if i=
t is
> > -unable to do so. At the end of the read operation, :c:func:`!vma_end_r=
ead` is
> > -called to release the VMA read lock.
> > +operation, i.e. it tries to acquire a read lock but returns an error p=
ointer if
> > +it is unable to do so: ``-EAGAIN`` if the VMA got detached and the loo=
kup should
> > +be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` =
if there
> > +are too many readers. At the end of the read operation, :c:func:`!vma_=
end_read`
> > +is called to release the VMA read lock.
> >
> >  Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lo=
ck` has
> >  been called first, establishing that we are in an RCU critical section=
 upon VMA
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index 1a3e04c4fd78..c7394f80157e 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct s=
eq_file *m, loff_t *ppos)
> >       /* Store previous position to be able to restart if needed */
> >       priv->last_pos =3D *ppos;
> >       if (IS_ERR(vma)) {
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN && fallback_to_mmap_lock(=
priv, *ppos))
> > +             if (PTR_ERR(vma) =3D=3D -EOVERFLOW && fallback_to_mmap_lo=
ck(priv, *ppos))
> >                       goto retry;
> >
> >               /* Advance to avoid spurious buggy seq warning in dmesg *=
/
> > @@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >               return vma;
> >       }
> >
> > -     if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +     if (PTR_ERR(vma) =3D=3D -EOVERFLOW) {
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> >               mmap_read_lock(mm);
> >               vma =3D find_vma(mm, addr);
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index bada7a03ddf4..e42f391a8ab7 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_=
struct *vma)
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> >   * function can fail only when there are so many readers that vm_refcn=
t overflows.
> >   * The failure case is very unlikely and is already annotated as such =
internally.
> > + *
> > + * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> > @@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(st=
ruct vm_area_struct *vma, int
> >       return true;
> >  }
> >
> > -/*
> > - * Use only while holding mmap read lock which guarantees that vma loc=
k is not
> > - * contended (nobody can concurrently write-lock the vma). vma_start_r=
ead() need
> > - * not be used in such cases, as the mmap lock already excludes VMA wr=
iters so
> > - * its sequence number checks are redundant.
> > - * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> > - *
> > - * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > - */
> > +/* See vma_start_read_locked_nested(). */
> >  static inline bool vma_start_read_locked(struct vm_area_struct *vma)
> >  {
> >       return vma_start_read_locked_nested(vma, 0);
> > @@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu=
_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR i=
f the
> > - * process was interrupted.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > + * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > + * which case the caller may fall back to using the mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index e2651ebfd689..83dda71b59c4 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned =
int vma_seq, unsigned int mm_s
> >   * using mmap_lock. The function should never yield false unlocked res=
ult.
> >   * False locked result is possible if vma gets reused and attached to =
a
> >   * different mm before we lock it.
> > - * Returns the vma on success, NULL on failure to lock and EAGAIN if v=
ma got
> > - * detached.
> > + *
> > + * Returns the read-locked vma on success, otherwise one of:
> > + *
> > + * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The calle=
r should
> > + *                       repeat the lookup, it will find a different v=
ma or
> > + *                       none at all.
> > + * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait =
for the
> > + *                       writer by taking the mmap lock.
> > + * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may us=
e the
> > + *                       mmap lock instead.
> >   *
> >   * The RCU read lock must be held by the caller.
> >   */
> > @@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_seq =3D READ_ONCE(vma->vm_lock_seq);
> >       mm_seq =3D READ_ONCE(mm->mm_lock_seq.sequence);
> >       if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >
> >       /*
> >        * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> > @@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struc=
t mm_struct *mm,
> >        */
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT))) {
> > -             /* return EAGAIN if vma got detached from under us */
> > -             return oldcnt ? NULL : ERR_PTR(-EAGAIN);
> > +             /* The vma got detached from under us. */
> > +             if (!oldcnt)
> > +                     return ERR_PTR(-EAGAIN);
> > +             /* A writer is excluding readers. */
> > +             if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> > +                     return ERR_PTR(-EBUSY);
> > +             /* Too many readers. */
> > +             return ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       __vma_lockdep_acquire_read(vma);
> > @@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       mm_seq =3D raw_read_seqcount(&mm->mm_lock_seq);
> >       if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
> >               vma_refcount_put(vma);
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >       }
> >
> >       return vma;
> > @@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_refcount_put(vma);
> >       mmdrop_async(other_mm);
> >
> > -     return NULL;
> > +     return ERR_PTR(-EBUSY);
> >  }
> >
> >  /*
> > @@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_m=
map_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EAGAIN);
> > +                     vma =3D ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       mmap_read_unlock(mm);
> > @@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       }
> >
> >       vma =3D vma_start_read(mm, vma);
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     if (IS_ERR(vma)) {
> >               /*
> >                * Retry immediately if the vma gets detached from under =
us.
> >                * Infinite loop should not happen because the vma we fin=
d will
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo
