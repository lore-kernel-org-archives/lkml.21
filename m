Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797561027;
	b=D46GMQlJbC/iAU0RMgOERqC69uucVpkpzMALAQfd0CV/qO+ngPuL0VUMBx4uSAtfO772
	 hSj0C3+mIjblBktISpunIfJ7RKQ1+XG7fyPddjHanTAjrLL1jdPPAI0ABh2LluV1Os0dw
	 nBpEVAdDMGyI3suXUcrg0h8vj7qA8hakFY9f3SwKTWsuCFWfNrFRoOg8yIpT7fnXfMdko
	 ED8bDfmqTh3HERlwSUlOEDUErYFq9usLbMC+FalE+gMHn/3EexHLop7Zy/1oM3Iyxh/fu
	 R8KlN7dryvUXN6PztzSNJBU4eO711l9XpSRln/MOE4nwonb0rJoD97ITQhePGTHhJ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
	b=RXfcszuTJkySELyDf5fQYmtEo1dI8NinfJiQ9Fq/8iHDBR2AUss8u34PzZ0UNzGRrrRF
	 TPPBPih2ZGzJHWDVVty+P4eMKPTcQqVup0wKyPB6XndsbLkGo2mbBGUkJYx9iKD/eCysU
	 jyrKD1smRcKIWzavfEFlEdX72Qrs3nt/tyBpomt+LDzq3E8VpGoDBL/0WJuD8Scfk78tQ
	 4mH6JuV2yESMwkUPMMn3ZJzzf8ptBMfC6wN3f6u8xpiWuA6A6rgBy0TrDRfOCvSXCTIyy
	 v80ruYEAOmZtUG3cclDbi9F7igJ2XOgBXCiGx2YUAkvRCyVP/G6DHDVVmXgvwDmALYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RY+B9LW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99981606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99981606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RY+B9LW8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2157423a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:30:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797561024; cv=none;
        d=google.com; s=arc-20260327;
        b=GADw8XVOBc2n8IDY3uLDGvWvwPt+4IOOEPdK+SOBMtIxe/XEaXOzHX5B9yeZpMlPUR
         mt4c06pEDHPlwuhOV3mjUs32Fy2Fck5EyBno7Ey6sSz0GRsZTlQjRzw+UsA3Qb7Vjxzz
         pcYgwTWGTzzPv8fyAuha/btnTVKNqGfF2h5w2K01rPuKqAzL6ua5g3tlpPzgN+o4nPe0
         IJcXI9DE5TbavEnUNrNraCaeYGzKPbOiL9tY6+/ExY1r58GGdVbFt97wMyolEptlakvG
         PYmkXXh/V862jceCOLg8KzSBTTmRBou6V1wtLRabMZ550msJIf3CGW9OZmKT7DYzKWyJ
         Uzdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        fh=yx9iWC4CV1+B3nYjKxRSTeESwl8VlBzploEt+z6Ivwk=;
        b=Ld6I6G8cvWrnb/j8BUKpG33p40MvfBJf1mjXZysn9SwW8x2YBBZRJ2u3B9isK0gG5n
         ZMVhPSgBf57m3X+LbrnztSAIt9vxq9rmh9WqScOJFhZpi3Q3Q+Q0X/Qqw7I+q3jXvlx2
         6V0iJWIFhLCfCofu7VLeW16vyjpt2rZoEY69A9dz3rThn3Spljx0H1k59mL6hjbQ7CVK
         GtK6MdDTCU4ZQGHNFsy5RutXTLeuP3UH0gl0HRyAgOcWvktZZvamAnIQVDAqZlCKrMHs
         uikSrW3vDb0sBjBHPHD8ozjyKl7E5KFifIomWu0ELZz0RTilqXKNKBulCEylYRqEBZ2g
         3FNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797561024; x=1798165824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        b=RY+B9LW8wZkr3rEr++gFvbr4mt+/eDC4bUc/X/TaZWaeBwFI8v6+b55255hOHNUR3w
         mZ1gqHL6gZnE2yKboPdlBcIK949NQ4m8zcKc4k298fzsQTNttL5UMwWmuFGy35J3zQFd
         nihHr7PPNKAAQEqKSh/9ZyPKqkaYNcQJ2+FkQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561024; x=1798165824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        b=oe5kb13vXf/cV1Wn057FTi/xV5i0WSi9YoCleFFGfqeMrLHA2b15djGFZ8txv9euxM
         wL72FzUIA4/rxfppnBGNaLIu7+6y7+MPRp8tVKs/0jFU9Nl5iodPviJ9XBr2KfUxdPpB
         8lU37nglDHh2Kg66h//X2t5/j/px8UhunPo/fN+F9P2t5xrxx1sw+NoGnM6VDGSemhfp
         9Mexmj8GKwoOzjgyC7uuFwyeUM5fLI5vZQv/svHotUlhFUEa5sgl28sI+XqbHs3y+sEv
         DpqSreaTNSysooWddU1LzqIzM/Dr3yl4TtMsSb9BvKCmHV3MfYyp4mdspYlhKCLYxcsF
         6kLg==
X-Forwarded-Encrypted: i=1; AL+hErHlKum1RP+/H2lMBJ4sPEQ0nS0GKFIBbFPrpbDFZloq2hbSyYmjJreDOE+vL22xMrkNAkMm00wUyp9T7IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQZaCGuUhFbY7Vbnt7lcVJXC/tNxP0+kApfN82EJ5aHGk4gtEq
	x8OL0jGyQtc5K0K5Y1wq8A6CFeFHjeXI9D2+mqhchcChkqlDqgHd8xOHQJWQg7T95i7y93gRdDC
	tki3WiyUJj6PGfEOZxjejPVvlHkjAgvNmBWukwySVGQ==
X-Gm-Gg: AZFdTZeSGyEnjNdaB9WAStKWTbdD7ohAbla9e3wM3DVV20COEl7m3AFVjJy2B6uA9n0
	WUIH1bxoVCTH0OQFI/TnKKufzsSSARMfPTnVyVk0Z9aXGlGmnQmM/LJbfkxhfxd8P/C8lKnu50n
	xDdtQMQYdg0G9ril02aIRQRbpTRMwIIRl0uDHU1Y484ndr+ZM2EvPuoz8Pvon6L+cI8V8JQACZi
	xFp2f0wXH3nLV2347Ud6SxdkpElF6xFoNTALM5qTPD5HImjg+9fUI5+l01/pGl0whtAt/0A4bg6
	a2fLX1HR42wwbB/07nWf0ru5WJLOXMRRIIA6b+9tY31UrmxacToXR1FA5FFj0ipoxsMyhX8M98m
	egXkREMf5+yIA0vblIy4QtjDCucD/oR21bXGtu9ScbHYVcd9H4SUDVCmHUOzd+w/LzB8EZRWofh
	ZPzJeROoBq25eEAO4RkNSM7rag0QP8QSCMqMpN9FDPxnn+gKBecsi4sl4Q/2ypr6qYbCQKCI6kv
	urk9KqbZqxmWcTtU8qgN9AXjA==
X-Received: by 2002:a05:6402:f2a:b0:6bb:2a86:1a37 with SMTP id
 4fb4d7f45d1cf-6ccb0231efbmr200519a12.31.1797561023921; Thu, 17 Dec 2026
 18:30:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208162436.291968-1-piyus@iiitd.ac.in> <a9eac73f68a39731e3b158bd1d5c7f9d6b7bdfcf.camel@kernel.org>
In-Reply-To: <a9eac73f68a39731e3b158bd1d5c7f9d6b7bdfcf.camel@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Fri, 18 Dec 2026 08:00:11 +0530
X-Gm-Features: Aa3M54rTpzhy9sP3KytaU-duhD4wLN4jsK4EEwDnk3IADk1OzvWcjLP8kUD22DY
Message-ID: <CADq=QSyHnrME0pEVLsdWsPKo19khfwYU0xmz7NzRL7O7NtSU5g@mail.gmail.com>
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
To: Allison Henderson <achender@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
	Simon Horman <horms@kernel.org>, rds-devel@oss.oracle.com, 
	Santosh Shilimkar <ssantosh@kernel.org>, Avinash Repaka <avinash.repaka@oracle.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	"piyus@presceralabs.ai" <piyus@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thanks for pointing us to the UEK fix.  We=E2=80=99ve sent v5 based on it:
https://lore.kernel.org/r/20261218020425.3353819-1-piyus@presceralabs.ai/

The shutdown now waits for any RDMA map that is still running, and new
ones back off once the connection is going down, so they never touch a
freed QP.  We also added your suggestion to check the MR state first
in rds_ib_post_inv(). We dropped the other changes from v4, but can
send the RDS-local ones separately if you still want them.

(I've moved to piyus@presceralabs.ai from piyus@iiitd.ac.in.)

Thanks,
Piyus

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM Allison Henderson <achender@kernel=
.org> wrote:
>
> On Tue, 2026-12-08 at 21:54 +0530, Piyus Kedia wrote:
> > rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and clear=
s
> > ic->i_cm_id only afterwards, so in between the field points at freed
> > memory.  rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv()
> > read it with nothing that excludes the teardown, and rds_ib_post_inv()'=
s
> > NULL test does not catch a dangling pointer:
> >
> >   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
> >   Read of size 8 at addr ffff888022d67010
> >    rds_ib_flush_mr_pool+0x685/0x9f0
> >    rds_ib_flush_mrs+0x57/0xc0
> >    rds_release+0xc9/0x220
> >
> > Clearing it before the free is not enough on its own: the CM event
> > handler tells rdma_cm whether to destroy the id by comparing it with
> > ic->i_cm_id, so a handler running during the teardown would see it
> > cleared and have rdma_cm destroy the id the teardown destroys too.  Add
> > rdma_destroy_id_and_clear(), which clears the caller's pointer under th=
e
> > id's handler_mutex, in the same hold that stops further callbacks, and =
use
> > it wherever RDS destroys ic->i_cm_id.  The FRMR readers take one
> > READ_ONCE() snapshot, rds_ib_post_reg_frmr() gets the NULL test and
> > returns -ENODEV like rds_ib_get_mr(), and a new cm_id is published only
> > after its IS_ERR() test.
> >
> > This does not serialise the two sides: a reader that has already loaded=
 a
> > non-NULL pointer can still be preempted before using it.  Closing that
> > would mean giving the registration path the exclusion the other users o=
f
> > ic->i_cm_id have, which is a larger change than this one.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Allison Henderson <achender@kernel.org>
> > Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > v4: the Sashiko review of v3 - a CM handler running during the teardown
> > could see ic->i_cm_id cleared and have rdma_cm destroy the id twice.  I=
t
> > is now cleared by a new rdma_destroy_id_and_clear(), under the id's
> > handler_mutex.  One patch for now; I can split out the rdma_cm part.
> > v3: https://lore.kernel.org/r/20261207121006.2416725-1-piyus@iiitd.ac.i=
n/
> > Tested with KASAN and lockdep on rxe: with debug-only delays forcing th=
e
> > review's sequence, v3 hit KASAN in _destroy_id() in 2 of 2 runs and v4 =
in
> > 0 of 2; v4 also ran the v1 reproducer's 600 s connection-drop loop clea=
n.
> >
> >  drivers/infiniband/core/cma.c | 11 ++++++++++
> >  include/rdma/rdma_cm.h        | 14 +++++++++++++
> >  net/rds/ib_cm.c               | 39 ++++++++++++++++++++++-------------
> >  net/rds/ib_frmr.c             | 20 ++++++++++++++++--
> >  net/rds/ib_rdma.c             |  7 ++++++-
> >  5 files changed, 74 insertions(+), 17 deletions(-)
> >
> > diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cm=
a.c
> > index 337a49d1acf7..d3ced8c4e823 100644
> > --- a/drivers/infiniband/core/cma.c
> > +++ b/drivers/infiniband/core/cma.c
> > @@ -2126,6 +2126,17 @@ void rdma_destroy_id(struct rdma_cm_id *id)
> >  }
> >  EXPORT_SYMBOL(rdma_destroy_id);
> >
> > +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp)
> > +{
> > +     struct rdma_id_private *id_priv =3D
> > +             container_of(*idp, struct rdma_id_private, id);
> > +
> > +     mutex_lock(&id_priv->handler_mutex);
> > +     WRITE_ONCE(*idp, NULL);
> > +     destroy_id_handler_unlock(id_priv);
> > +}
> > +EXPORT_SYMBOL(rdma_destroy_id_and_clear);
> > +
>
> Hi Piyus,
>
> Thanks for sticking with this.  I missed that clearing ic->i_cm_id
> before rdma_destroy_id() breaks the ownership check in
> rds_ib_cm_initiate_connect().  The new helper does fix that, but I'd
> rather RDS not need a special rdma_destroy_id() variant in the RDMA
> core, and I think the exclusion work makes the reorder unnecessary
> anyway.
>
> If you're still working on the map pending gate for the registration
> side, I think the invalidate side then only needs a small change in
> rds_ib_post_inv(): test fr_state before loading ic->i_cm_id instead of
> after.  Shutdown waits for i_fastreg_inuse_count to reach zero before
> it destroys anything, so an MR that is still FRMR_IS_INUSE should mean
> the cm_id is still live, and one that isn't never needs to look at it.
> I haven't tested that, but your forced-delay setup should be able to
> confirm it.
>
> That would shrink this patch down to the RDS-local changes: publishing
> the cm_id only after the IS_ERR() check in rds_ib_conn_path_connect(),
> and the checks in rds_ib_get_mr() and rds_ib_post_reg_frmr(), which I
> think are worth having either way.  The KASAN trace and the
> Fixes/stable tags would then go with the patches that close the race.
>
> Thanks!
> Allison
>
> pw-bot: cr
>
> >  static int cma_rep_recv(struct rdma_id_private *id_priv)
> >  {
> >       int ret;
> > diff --git a/include/rdma/rdma_cm.h b/include/rdma/rdma_cm.h
> > index d639ff889e64..346c7b9b86fc 100644
> > --- a/include/rdma/rdma_cm.h
> > +++ b/include/rdma/rdma_cm.h
> > @@ -168,6 +168,20 @@ struct rdma_cm_id *rdma_create_user_id(rdma_cm_eve=
nt_handler event_handler,
> >    */
> >  void rdma_destroy_id(struct rdma_cm_id *id);
> >
> > +/**
> > + * rdma_destroy_id_and_clear - Destroys an RDMA identifier and clears =
the
> > + *   caller's pointer to it.
> > + *
> > + * @idp: Where the caller keeps the identifier.
> > + *
> > + * *idp is set to NULL under the identifier's handler lock, in the sam=
e
> > + * critical section that stops further event callbacks: an event handl=
er for
> > + * the identifier has either returned before the pointer is cleared or=
 is
> > + * not called again.  Code that reads *idp without a lock sees NULL fr=
om then
> > + * on rather than a pointer to freed memory.
> > + */
> > +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp);
> > +
> >  /**
> >   * rdma_restrict_node_type - Restrict an RDMA identifier to specific
> >   *   RDMA device node type.
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b97..8ed802aaa463 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -901,7 +901,7 @@ int rds_ib_cm_handle_connect(struct rdma_cm_id *cm_=
id,
> >       BUG_ON(cm_id->context);
> >       BUG_ON(ic->i_cm_id);
> >
> > -     ic->i_cm_id =3D cm_id;
> > +     WRITE_ONCE(ic->i_cm_id, cm_id);
> >       cm_id->context =3D conn;
> >
> >       /* We got halfway through setting up the ib_connection, if we
> > @@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
> >       struct sockaddr_storage src, dest;
> >       rdma_cm_event_handler handler;
> >       struct rds_ib_connection *ic;
> > +     struct rdma_cm_id *cm_id;
> >       int ret;
> >
> >       ic =3D conn->c_transport_data;
> > @@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path=
 *cp)
> >       else
> >  #endif
> >               handler =3D rds_rdma_cm_event_handler;
> > -     ic->i_cm_id =3D rdma_create_id(&init_net, handler, conn,
> > -                                  RDMA_PS_TCP, IB_QPT_RC);
> > -     if (IS_ERR(ic->i_cm_id)) {
> > -             ret =3D PTR_ERR(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +     cm_id =3D rdma_create_id(&init_net, handler, conn,
> > +                            RDMA_PS_TCP, IB_QPT_RC);
> > +     if (IS_ERR(cm_id)) {
> > +             ret =3D PTR_ERR(cm_id);
> >               rdsdebug("rdma_create_id() failed: %d\n", ret);
> >               goto out;
> >       }
> > +     /* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> > +      * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> > +      * only, so they must never see an error pointer.
> > +      */
> > +     WRITE_ONCE(ic->i_cm_id, cm_id);
> >
> >       /* rds_ib_laddr_check() only vouched for the local address being
> >        * on an IB device; the address resolution below picks the device
> >        * on its own, so restrict it to the same kind.
> >        */
> > -     ret =3D rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
> > +     ret =3D rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
> >       if (ret) {
> >               rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >               goto out;
> >       }
> >
> > @@ -1045,10 +1049,9 @@ int rds_ib_conn_path_connect(struct rds_conn_pat=
h *cp)
> >                               (struct sockaddr *)&dest,
> >                               RDS_RDMA_RESOLVE_TIMEOUT_MS);
> >       if (ret) {
> > -             rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_=
cm_id,
> > +             rdsdebug("addr resolve failed for cm id %p: %d\n", cm_id,
> >                        ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >       }
> >
> >  out:
> > @@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at, so=
 a
> > +              * reader that loads it from here on sees NULL instead of=
 a
> > +              * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_fr=
mr()
> > +              * and rds_ib_post_inv() read ic->i_cm_id without holding
> > +              * anything that excludes this teardown, so a reader that
> > +              * loaded it just before can still use it after the free.
> > +              * The CM event handler sees no change: for this id it ru=
ns
> > +              * entirely before the clear or not at all.
> > +              */
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >
> >               /*
> >                * Move connection back to the nodev list.
> > @@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >               if (ic->rds_ibdev)
> >                       rds_ib_remove_conn(ic->rds_ibdev, conn);
> >
> > -             ic->i_cm_id =3D NULL;
> >               ic->i_pd =3D NULL;
> >               ic->i_send_cq =3D NULL;
> >               ic->i_recv_cq =3D NULL;
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac..358916c07c9c 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -123,6 +123,7 @@ static void rds_ib_free_frmr(struct rds_ib_mr *ibmr=
, bool drop)
> >  static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
> >  {
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > +     struct rdma_cm_id *i_cm_id;
> >       struct ib_reg_wr reg_wr;
> >       int ret, off =3D 0;
> >
> > @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >                       IB_ACCESS_REMOTE_WRITE;
> >       reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> >
> > -     ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> > +     /* Test it the way rds_ib_post_inv() does.  This catches a teardo=
wn
> > +      * that has already cleared ic->i_cm_id; it does not exclude one =
in
> > +      * progress, which can still destroy the QP or the cm_id under th=
is
> > +      * post.  -ENODEV is what rds_ib_get_mr() reports for the same
> > +      * condition, and __rds_rdma_map() turns that into
> > +      * rds_conn_connect_if_down() and rds_sendmsg() into -EAGAIN, so =
the
> > +      * caller retries once the connection is back.
> > +      */
> > +     i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> > +     if (!i_cm_id || !i_cm_id->qp) {
> > +             rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > +             ret =3D -ENODEV;
> > +             goto out_inc;
> > +     }
> > +
> > +     ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
> >       if (unlikely(ret)) {
> >               /* Failure here can be because of -ENOMEM as well */
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > @@ -270,7 +286,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >  {
> >       struct ib_send_wr *s_wr;
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -     struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +     struct rdma_cm_id *i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> >       int ret =3D -EINVAL;
> >
> >       if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> > index db7e92e7bd29..b85486734a4b 100644
> > --- a/net/rds/ib_rdma.c
> > +++ b/net/rds/ib_rdma.c
> > @@ -549,6 +549,7 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigne=
d long nents,
> >       struct rds_ib_device *rds_ibdev;
> >       struct rds_ib_mr *ibmr =3D NULL;
> >       struct rds_ib_connection *ic =3D NULL;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret;
> >
> >       rds_ibdev =3D rds_ib_get_device(rs->rs_bound_addr.s6_addr32[3]);
> > @@ -604,7 +605,11 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsign=
ed long nents,
> >
> >       if (conn) {
> >               ic =3D conn->c_transport_data;
> > -             if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
> > +             /* One snapshot: the teardown can clear ic->i_cm_id betwe=
en
> > +              * two loads of it.
> > +              */
> > +             i_cm_id =3D ic ? READ_ONCE(ic->i_cm_id) : NULL;
> > +             if (!i_cm_id || !i_cm_id->qp) {
> >                       ret =3D -ENODEV;
> >                       goto out;
> >               }
>
