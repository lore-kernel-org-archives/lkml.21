Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127006;
	b=ykrv1ipqWyZbKkdC8tM2WHH1qk73JnSwXVkhS4/UsNiF0u5cXG3rB9SebpaG6oPlV0OH
	 BstMUtVttwAfHH+o3/bewgdZ6IpI2hPrIE0rFKDicwj7OFmcSjTLypIpRxgqfXFctP92z
	 +mK+Wyd3J4i0ZXeksdJRwbbnKuVNS3CJWl8ffJyJkMVhU84k4Nk+NAnrlJVwAP0+dcNze
	 IHVbQVNjIS6EviXo2T2oQhJ/cF0Nq4hA62VGI6O+Bh/vZjYelpEB35pAfMClCOnklwvQs
	 aN7BPL5hLXPP8Tm8WNEuDFiLr6a8iijKb0WOZgZo6B3YKxRCEglNL0DrH7Jwlpx5PYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
	b=yYAVt9wXyVg7aBDcbjeUDaeaoTYIWJzXNdpp68stAeySUmECJY4ycrZEITAAdlHUYCwi
	 A6V8a2KPta3on4dr2KDO8aecXb/Hd2h+C3PVf1jh8hO6IBCrvyjRi8/QQafhfmpIUjArw
	 1jYi+Bpe6qBcTcfJ+Bl7Mn9K8ameuYz25R/RxeyZlsFwD/DPVkVmB1s9Jq5tJVqeu4bI4
	 17/eghJ6ucj1Hx/4tS3jMuisbTY1K0ENSz8Rcdd6StvG7TC2IwVh3YMkbWeJYcfZnHspW
	 jCfgJELidQxvp/IfC/Bu8QAzRdlF/qIjZmW451CcZvNKl2d6GU8DS64Mah231wo376Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=HDk2SkOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09956606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09956606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=HDk2SkOs
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso16762206a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127003; cv=none;
        d=google.com; s=arc-20260327;
        b=He0RH2AY3HLhUZYbhYiDgiLcD3mTOMVi83Vp2b/cFGDNVaQBgTDakTEIdeCcmMQGZK
         3iv+33XeaHqEhNKvCCXcy4hE41IhX8Ggiwn0NHf9Wk9IMOTQR5X+nXEh0p5vWppno0Vp
         rzLhbd11JkClogPf3B1qStjTibobhHp3CuYJ9J7w3Blz/7x4cgifVGXJIDhREiXWifSw
         4jXS0cId31y7PXv9wRsjpUzlpNuj5phcnt76cocaWrWtj1AIkM3zVo0zRTBG3avcxva7
         WWfJ6n9UX+yGWd8wxGIG8SXwuP5uoLOt8cGadcaQAhoVHQfLdSjP0UF+f9nO3SWNfrcI
         taeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        fh=/KF9w15JkR40vdvwmKDuhyvtXAkDL7wHIlSikpV8aRY=;
        b=Bgflw4s8dqjpFU9/REchpIMk41jj3PjNhvvX9XocNDaXO1d7o7lI1CjPHPzcAX7z2s
         Qg+tDDORni7XyxEup7QO09QUpd0yIVAN5jc0Nb8kNCG8lsb4DreZJkLgqUNKC4/SapiB
         AIrEYBdDBongt2aZg884j+AveIBwBwfL5AWNB7Trblv1s3ayy4oD830F5PjRTuVpdwce
         yih9Wht0gROdknUgpXmg1Nco/z0NUt8b5+jIzuZNw624fu8MmRWrpoxvi2n1zmOJBsRS
         /ibh6TqwgtaNbOYytvnbi0H1m5qTN14KWti1oLVEQTYoeSipKj+awV+9q8RPfPlzzWtG
         snFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796127003; x=1796731803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        b=HDk2SkOsT4Fi2/6AWxoXrfTN7G6H9b4Q4fpUJkbWm5LMH47T/wjtWkdbd1whdBt00B
         7MfG2EqhRH2d50Z3nOIUsckzhLz6iXypuF/LW6TBsfUIjfX31z+ObTukAtKjCTHcHzL0
         92FFD3Xf60TJsQFTAvDuCdPIjzBLxVcX0D+MU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127003; x=1796731803;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        b=WcuRiwBPusp9o4NsJS15Qn/7kFOqlxrNI2iVt2MBiNhZK0jmu7bZQqIDqL7jjicTtK
         NyU7yek2DUM5XAWAwr6iwr/EzkHek5uQ3V+9fleWyK/DKx831pc+dSgVMQxuv3Eozsfp
         cnbFn/1OXYTzFhiPMS1EmRBKUwMNBd2EWYdE9wfS8PaVf/LqC2FFqRWfmBgmGzzrNJsq
         XrEXyZ1P+YX8Ov8kBBjrQMHwzCOuJOPZACYmIpqum+j456fl1gCsMbS8yJivIcp7JKZ4
         YQsOyYgsTVDUgjI6XNfUkPdVwRJhfwxjq+W4226LuaBGfeghaKdUwe3Zk8KQbqRTvgwS
         GA2w==
X-Forwarded-Encrypted: i=1; AL+hErFwsQC/iIKKZtjO8H2gCuLCP0diC9WLOjdIGaLovjGPXer+LbqshHKJKZEKcQt8jzdER7a/duVIjDKabgw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cDV199sUnbxoaAW9ibOv0KzpUhPojPA40Qov+POfKXAcKYp0r
	OZ6G4ZuEaX+79vOOKgO3UmiVxv/6DLxhMTsNO1d1oZlmKOCnj2gR9hE43YNqHlwpIT02TxMW/eM
	tMIrwuyYcVBt0Z12zVwXpc8iNXqoCR45l+IY/C9F80v4f8dSLmRV/8YBTsKXr
X-Gm-Gg: AZFdTZfgTkhxJUXGVHrRheEqsBAXn5HAX0yaOA5Hkcp71Nj4Yfms/savw/+LdT1Brd9
	tJct1xPcNDM0EVGMoj3zKdo2USKKStbSxCkPxohq+2hRTpKlLS6HJZp+MrfOnMoX24e2mX02lkH
	4muRjOMcaihAv3wLIF43XNvrVWMGiGt1+v2cpmoAVCy2DU4DHlsunc8N/rgmVdhlq78m/mIGlnd
	+/h0YMKqIS2zDcpqB7/3AofGt6bKdpwczpPXMUDt7kmDc58vt5iiGBblQ38VnrkQ4PXpuSCJEiX
	pA6AX8GHOT7MhPiY/agepw2Knyu5cGhCYe+nNebKUHlZFjiBHfBbIi1C1dn+r7qkYpJpbiB/Ev1
	bA0tJViKdDoQfJmCpFe25u7rUMnHiM9Gj8KpTwjztLZM3berm2PkliTpqVbiRFULe8gZ6RY3/Wx
	iWdhtXkexupkbbhUSvFkWYDk+vRP9WrKVozCueqkdpmkFVEUveifjWURONo59QEQ3FcL6nYC6be
	x+7
X-Received: by 2002:a05:6402:4585:b0:6b7:63b7:4e7c with SMTP id
 4fb4d7f45d1cf-6ba37e8f6cbmr27178037a12.17.1796127003349; Tue, 01 Dec 2026
 04:10:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128033737.467966-1-piyus@iiitd.ac.in> <044db48c2f9bcea1d814e72ed1a771ad86b28cb1.camel@kernel.org>
In-Reply-To: <044db48c2f9bcea1d814e72ed1a771ad86b28cb1.camel@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 1 Dec 2026 17:39:50 +0530
X-Gm-Features: Aa3M54o4xENfTii2VGw90u_6a85ByQoR_KD06bYYj-WL6zf1wWpLKCQZs0-RfhY
Message-ID: <CADq=QSxU5z03R4Ej-TMyFDQkdrb=1Coy3Vf63WOhB2O1x4yK-A@mail.gmail.com>
Subject: Re: [PATCH net] net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thanks for the review! We have submitted a new patch that addresses
the issues mentioned in your review. Kindly check.

https://lore.kernel.org/all/20261201120335.3527546-1-piyus@iiitd.ac.in/

Best regards,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Allison Henderson <achender@kernel=
.org> wrote:
>
> Hi Piyus,
>
> Thanks for the patch. The Sashiko review for this one didn't get mailed o=
ut, so you may not have seen it:
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128033737.467966=
-1-piyus%40iiitd.ac.in
>
> Comments below:
>
>
> On Sat, 2026-11-28 at 09:07 +0530, Piyus Kedia wrote:
> > rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and only
> > clears ic->i_cm_id afterwards:
> >
> >       rdma_destroy_id(ic->i_cm_id);
> >       if (ic->rds_ibdev)
> >               rds_ib_remove_conn(ic->rds_ibdev, conn);
> >       ic->i_cm_id =3D NULL;
> >
> > rds_ib_remove_conn() takes locks and can sleep, so the pointer is left
> > pointing at freed memory for a while.  Both FRMR paths read it with
> > nothing that excludes this teardown - rds_ib_get_mr() from sendmsg()'s
> > RDS_CMSG_RDMA_MAP handling, and rds_ib_unreg_frmr() from the MR pool
> > flush - and the NULL test in rds_ib_unreg_frmr() does not help, because
> > the pointer is not NULL, it is dangling:
> >
> >   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
> >   Read of size 8 at addr ffff888022d67010
> >    rds_ib_unreg_frmr+0x119/0x860
> >    rds_ib_flush_mr_pool+0x685/0x9f0
> >    rds_ib_flush_mrs+0x57/0xc0
> >    rds_release+0xc9/0x220
> >    __sock_release+0x65/0x160
> >
> >   Allocated by task 37:
> >    __rdma_create_id+0x48/0x4f0
> >    __rdma_create_kernel_id+0x3c/0x80
> >    rds_ib_conn_path_connect+0xfa/0x320
> >
> >   Freed by task 9508:
> >    kfree+0x1c7/0x660
> >    rds_ib_conn_path_shutdown+0xc2b/0xd30
> >    rds_conn_shutdown+0x3ca/0x940
> >
> > The same dangling pointer reaches the registration side, where a fuzzer
> > found it posting a work request to the QP of a cm_id already destroyed =
-
> > rxe reports that as "qp has been destroyed" from its own
> > WARN_ON_ONCE(!qp->valid) and then faults on qp->state_lock.
>
> The rxe "qp has been destroyed" crash doesn't look like it comes from the
> freed cm_id. rdma_destroy_qp() frees the QP and clears id->qp well before
> rdma_destroy_id(), so that post went through a live cm_id. The new check =
in
> rds_ib_post_reg_frmr() doesn't close that. So please either drop that cla=
im
> from the commit message or fix it separately.
>
> >
> > Clear ic->i_cm_id before destroying it, so a racing reader sees NULL
> > rather than freed memory, and check the pointer in rds_ib_post_reg_frmr=
()
> > the way rds_ib_unreg_frmr() already does - it is the one FRMR site that
> > dereferenced it without a test.
> >
> > This does not serialise the two sides: a reader that has already loaded=
 a
> > non-NULL pointer can still be preempted before using it.  Closing that
> > would mean giving the registration path the exclusion the other users o=
f
> > ic->i_cm_id have, which is a larger change than this one.
> >
> > We found this with a syzkaller-based fuzzing harness driven by an AI to=
ol.
> >
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> Nit: as written, the sob chain says Kapil handled the patch before its au=
thor did. If
> Kapil co-developed this, his Signed-off-by needs a Co-developed-by ahead =
of it.
>
> > ---
> >  net/rds/ib_cm.c   | 12 ++++++++++--
> >  net/rds/ib_frmr.c | 12 +++++++++++-
> >  2 files changed, 21 insertions(+), 3 deletions(-)
> >
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b97..17d748f08607 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -1077,6 +1077,7 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >  {
> >       struct rds_connection *conn =3D cp->cp_conn;
> >       struct rds_ib_connection *ic =3D conn->c_transport_data;
> > +     struct rdma_cm_id *cm_id;
> >       int err =3D 0;
> >
> >       rdsdebug("cm %p pd %p cq %p %p qp %p\n", ic->i_cm_id,
> > @@ -1178,7 +1179,15 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at.
> > +              * rds_ib_unreg_frmr() and rds_ib_get_mr() read ic->i_cm_=
id
> > +              * without holding anything that excludes this teardown, =
and
> > +              * rds_ib_remove_conn() below can sleep, so a pointer lef=
t
> > +              * behind here is one they dereference after the free.
>
> rds_ib_remove_conn() doesn't sleep, it only takes spinlocks, so the "can =
sleep"
> part should be reworded here and in the commit message. Also, the load an=
d NULL
> check are in rds_ib_post_inv(), not rds_ib_unreg_frmr(), so this comment,=
 the one
> in rds_ib_post_reg_frmr() and the commit message should refer to that ins=
tead.
>
>
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             ic->i_cm_id =3D NULL;
>
> Since the readers are lockless, please use WRITE_ONCE() for the store and=
 a
> single READ_ONCE() snapshot in the readers (rds_ib_get_mr() currently loa=
ds
> ic->i_cm_id twice). Also, the same free-then-clear ordering appears on bo=
th
> error paths in rds_ib_conn_path_connect(), so please apply the same chang=
e
> there.
>
>
> > +             rdma_destroy_id(cm_id);
>
> >
> >               /*
> >                * Move connection back to the nodev list.
> > @@ -1186,7 +1195,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >               if (ic->rds_ibdev)
> >                       rds_ib_remove_conn(ic->rds_ibdev, conn);
> >
> > -             ic->i_cm_id =3D NULL;
> >               ic->i_pd =3D NULL;
> >               ic->i_send_cq =3D NULL;
> >               ic->i_recv_cq =3D NULL;
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac..09e732ac2324 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -124,6 +124,7 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *i=
bmr)
> >  {
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> >       struct ib_reg_wr reg_wr;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret, off =3D 0;
> >
> >       while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <=3D 0) {
> > @@ -164,7 +165,16 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >                       IB_ACCESS_REMOTE_WRITE;
> >       reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> >
> > -     ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> > +     /* Check it the way rds_ib_unreg_frmr() does: the teardown clears
> > +      * ic->i_cm_id, and nothing here excludes it.
> > +      */
> > +     i_cm_id =3D ibmr->ic->i_cm_id;
> > +     if (!i_cm_id || !i_cm_id->qp) {
> > +             rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > +             ret =3D -ECONNABORTED;
>
> This should return -ENODEV like rds_ib_get_mr() does, so that sendmsg() g=
ets
> -EAGAIN and a reconnect is started.
>
> > +             goto out_inc;
> > +     }
> > +     ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
> >       if (unlikely(ret)) {
> >               /* Failure here can be because of -ENOMEM as well */
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
>
> Lastly, the CI shows a conflict with commit 5b61d9aed8f6 ("net/rds: give
> cm_id->context a reference on its  connection") in net-next. This patch t=
argets
> net, but we should mention the conflict below the --- in v2 so the mainta=
iners
> know to expect it.
>
> Thanks for working on this!
> Allison
>
