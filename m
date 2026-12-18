Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607140;
	b=EJ2i0J23zsCovk+/PxC76iuuqzDdS5ewtejmrkZMYxyY80xtaYe5VldCZjSyo2eCo8dQ
	 wcHPvS0BG2gwThHeIUDcxp7ZiMsM/PFzICRPO1WALFIk+16Di7h/3UpK1seSR1MqCFCFq
	 4iPaxhDiemPRLqYAE1LUpw9ile9hKUtQiDANIHZjiCe9wyJCkXszxa8S6UtT72ht2qviV
	 SanF29MwU6kzw7ID9FZCIScZnRFnSuX9TICeeGx8FV//LFYrffd+oaiEeZostjw+jeBvs
	 fxMTW43ykOye/6n9NB6pVPHhvllzYpFMWPwoOict5L77obHs8zw34MlOaW3zBJK559w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607140;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E3rV10q4ynzlkndlkntI/8uCyQncK2H8OtG/HsQlGZg=;
	b=sIUo2dEX8rlSV8qbb4f646d7LJsarBZ0cZqaFRKY2UraHDadlMeqV3+MDRszYQHzS3J5
	 m8737DwuiGEyMmURClwtThUavB0jth8f2ZFY4BzwF9yIAw/tI+rnJEmihAAwIIfwWrsqw
	 zeRcoYyNAdC+0HcIsQ4XCHY+b8wfWPKoJhes8JgsYAUo5+Nh7JPy9E8eOttuMof+iWz07
	 Dugum5HWSlNy4xM3z3pPAyg4zpZDje18XeHVjXpCu/ASNpcUYwe+LdA1/P9HvCWscULst
	 m2stDei1rdVDFIXhUWRjmYsO1bzHbXaxXZcnzqR/l2/XQEUQc1UmmO+OI55FM2jMUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clzvd7Ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671AA606A6A6;
	Fri, 18 Dec 2026 15:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clzvd7Ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DA41F000DE;
	Fri, 18 Dec 2026 15:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607140;
	bh=E3rV10q4ynzlkndlkntI/8uCyQncK2H8OtG/HsQlGZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=clzvd7Ibx5hXcD+8VXRtxSwwDUuvcx9ErwWK0htBcPbxFJWeNoGONVVMwajzIh/MD
	 KL3O1L31+U84i+rUIvWkLVLGDygXqpN1hveS3gOswyCFvzQqIscIJHIAOERp54cnUZ
	 IBEURrGLX4Vna0U8sqK4Qz6P0aulLvXUDV3Hf6coBDctx3xSkmlktK4eLFHntivv91
	 MU0bkYZZS2dtt24MNijUXo/QjH/3YI5UN1bOvrlpseAtb/9Od/KCyH8ULmazqSG9qD
	 iBucYCRLF+hPWkHNI9sWCEBB9R0Ehh2v5o18m/onFKyz5sZ1u5L0dfGLicrw+K0Bhe
	 hdcxT318kdk8A==
Date: Fri, 18 Dec 2026 07:18:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
 RSS contexts
Message-ID: <20261218071859.5672865a@kernel.org>
In-Reply-To: <CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
	<179648197746.3146.17151739096735720714@kernel.org>
	<CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 14:08:54 +0530 Vikas Gupta wrote:
> > > +void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
> > > +{ =20
> >
> > [ ... ]
> > =20
> > > +     if (resize) {
> > > +             if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size))=
 {
> > > +                     dev_warn(bd->dev,
> > > +                              "RSS contexts cannot be resized to %u =
entries\n",
> > > +                              tbl_size);
> > > +                     return;
> > > +             }
> > > +             ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
> > > +     }
> > > +
> > > +     mutex_lock(&bd->netdev->ethtool->rss_lock);
> > > +     xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> > > +             if (!ctx->indir_user_size)
> > > +                     bnge_set_dflt_rss_indir_tbl(bd, ctx);
> > > +     }
> > > +     mutex_unlock(&bd->netdev->ethtool->rss_lock);
> > >  } =20
> >
> > [Severity: Medium]
> > Will user space get a stale indirection table in the RSS notification
> > here?
> >
> > ethtool_rxfh_ctxs_resize() sends ETHTOOL_MSG_RSS_NTF for every context
> > before it returns. At that point each table has only been resized in
> > place:
> >
> > net/ethtool/common.c:ethtool_rxfh_ctxs_resize() {
> >     ...
> >         xa_for_each(&dev->ethtool->rss_ctx, context, ctx) {
> >                 ethtool_rxfh_resize(ethtool_rxfh_context_indir(ctx),
> >                                     ctx->indir_size, new_indir_size);
> >                 ctx->indir_size =3D new_indir_size;
> >         }
> >         mutex_unlock(&dev->ethtool->rss_lock);
> >
> >         xa_for_each(&dev->ethtool->rss_ctx, context, ctx)
> >                 ethtool_rss_notify(dev, ETHTOOL_MSG_RSS_NTF, context);
> > }
> >
> > rss_prepare_ctx() copies ethtool_rxfh_context_indir(ctx) into the messa=
ge
> > when it is built. So listeners receive the table as spread over the old
> > ring count.
> >
> > The loop after the resize then rewrites the default-table contexts with
> > ethtool_rxfh_indir_default(i, bd->rx_nr_rings) and sends no further
> > notification. bnge_hwrm_realloc_rss_ctx_vnic() programs the hardware fr=
om
> > the refilled table, so the last RSS_NTF matches neither the context sta=
te
> > nor the device.
> >
> > For example, if RX rings drop from 100 to 60, the table shrinks from 12=
8 to
> > 64 entries. The notified table holds entries 0..63 of the i % 100 sprea=
d,
> > and entries 60..63 name RX queues that no longer exist.
> >
> > bnge_reserve_rings() already follows the opposite order for context 0:
> >
> >         /* Notify only now, so the notification reports the new ring co=
unt
> >          * and the reset indirection table.
> >          */
> >         if (indir_lost)
> >                 ethtool_rxfh_indir_lost(bd->netdev);
> >
> > A related case: when the ring count changes but the table size does not,
> > no resize happens. The default contexts are then rewritten without any
> > notification.
> >
> > Would it work to refill the default contexts under rss_lock before call=
ing
> > ethtool_rxfh_ctxs_resize()? The other option is to send a fresh RSS_NTF
> > after the refill. =20
>=20
> This isn't something the driver should handle =E2=80=94 it belongs in the=
 generic/core
>  layer rather than in individual drivers.

Why do you touch the indirection tables of additional contexts in the
first place? This looks wrong. They can only be correct or lost (latter
only on fatal / "should never happen" device error).=20
The driver should never mess with the indirection tables of extra
contexts.
