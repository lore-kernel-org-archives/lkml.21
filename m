Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272618;
	b=A3EHV2DlYn5DaO5qMkl3wm3TjQwSTLqe55Nd/83OF/RL9fV2XqvI7RKl33MFxEP4doyp
	 mbWJ/E/S9g5ZYnLaPcerOVop0glqAz7Eigx6PN+RBZ4mUXWdpWrYyJAjAhBrB47pqfAX9
	 RECi9bxntJqWiZ/SHpAfGhb0EzeSiO3klPG4gc9Pfxy7Ahu8TdVyKxuNSg5JudSLkp65v
	 QJDRJionEcRFYie40oQ+d/5h8SEGVwi+Opm0mPvd8OoHSsG3q/plU8DrwOdXSwJXtarPp
	 XFykRnKcCpc80hXW5M4xEaFS/CkoNkok89jUZixixcseKw+/96npjrDwSYXWrympnKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
	b=3FU2JC44xJVAj93S8jgTI5sHZYV0vY3Kte4Dkh5X0rbQFO/BIy8GoCUwBc6hakUgxr0b
	 rEtPeOFC3DSPcZyhBMGghMIEbGyZXizWaDwgFUy91X0OwovO5k+PlAFPbIVOh6zPLrD3f
	 a0kAXTqZhgVR7jK7ry9BGe5jEv4RFqJRX6+EaxXQU5KdXJ3Z7jHOcUS1Jos0T6sYPDcwB
	 7wslxk+wErfnBOZPu6Q1pgxzPJTivS3xxMEtChM6kqj6u6bjzt5KMpjlZqCVYFZmmwLIY
	 +6k9Y5QvR1vp93uGVdRFxQrkYaoQVs2tynn5WgDST1lI6umjtFQ24hpmnVoj8k3si4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KBQ6mZtZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC6E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KBQ6mZtZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so1455e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:23:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272616; cv=none;
        d=google.com; s=arc-20260327;
        b=W9huGVfQDoPr3CIDJc0ghu89ay7Ae18d2GBWVpAPzJ2UZhOCtQsZXsigl9ypWtX2vJ
         a4uUYiSLTiSIFU6BK4vfS6PjWR9+ptGst7RChMAA2++JUGLN5/LRjtQmGJCjOzllIUOW
         Pqe3LGTyl32hx5I5mEr7eKDN9Srp2OVumGTSuAkO4efpajaR/NwHvw0qEAZtASrQl2b0
         2O5pqW3fkSxBLzpmW0VramR/dFnMNfd2hZ/dNS9crNIWm+laZ1ZJM73jYOSUJSu8Wek6
         Iq6d5WkCM3y9Q9KCASMXBF0AQlvvit98uifHHhkYtPey8pu1qBMwfH4PnK/07AlPLdqI
         j2kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        fh=i9HgN/JOt41q4xIO+mKibK4mSthIMAnAbj5+6fRRi+s=;
        b=osF1wwL8NX/F4jUIpT6yD82Ltn8bHkwuBife5sMnsYy4vWQn9GNvAj0QOfzGRZ6XQK
         Cq7ife3TuDvF5xfkPzLCBKuzFHsuSghER0rsOlyZXA95UfmFJIsipCt4Qye4s+pP/WNx
         7Y6mmw40IW6uRGyTYFGcs633FnmFcJcap0vixvP1cYwygBdf+Xa5oef1J3E1yOxIqOoR
         HL98hDPHLWdkoEbMlYFK+vNAGSNuqeId5Gno9mPkkNPGaXVibmHmha+u3xR+ZJrDRpdn
         ER9W5FP0RMdUrLqeQqdGTd24k/i7mpumL02FdYeYoohjeKKc+a749uEZPnKaJFyArak/
         SfPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272616; x=1797877416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        b=KBQ6mZtZWUu+3Uzx+EPJY9FozW84MWSZ5LY8sXuc06NYbXcuGn56oVDVa6v6NhiMAl
         OHbggBl4+srYuNzNn8i8oiDSw6zGOStMYiiY4zb5tSlAYKRHf4ShVKofvuEnCbUrMf/U
         L2yTswjUO430KlFJrJTWEe36WzMCsWky1Fqie4TWkC4WGEseAsH9wuqMOI+3ZoelboIU
         w4I1FHETdOT+EQ/n8LRCaiLk5Am78iEElBJ5x/uwb53lGRKSahu6lNEEFqKwx19/6n52
         oClLsN91v+UKBjl9jYI6szeB8zQ63DhHpcIoXC62bXPisSkfOJzK0PikZByzrgvXbRb0
         kyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272616; x=1797877416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        b=sOLTwofRkJRBo9cAvVYp/oX8pcbgYOqJk2pk28ZQ/bilolZmW03UyIYYTlgy1y0uP7
         kcIvgPGe45sjgYN+3ooAxSz6fV3JhGepduHJ6eROiaV97VjYgbiO03ja29ejylnhnl5t
         BEHklJvkN4aOrTv4/zuN24+0X7lg9xY7jyT0EA9I3XFOWdLDbJxPWH1E2O3uId1UtUYu
         Itv/M5eVyEDsIlcEGcBshSRkUUEL8dlDNtUJfk+IP2jCAleZeZGW8fN7SXHbC23VqfTW
         X2/Ntta7g/p7dcH92RAdeINT1+kTKd7PIawuTPSKBkT8snrKs8YM7+z2MqOCVcAGF956
         399Q==
X-Forwarded-Encrypted: i=1; AL+hErFpuyUJDmR6oKklpXJigWkRfFzG1FWP7eTBRO1csFCVMPGAUSZ/lkAMksZe4F/+ydXhe+xQXRmdPem6tzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z91pMTsBi8GOuDCk07riSxNaBLrSdVUIelF35B9DvCMRqvdy4sN
	nJkFJ0mrbnCDxllhlvNKae/YJwWXnAhv+TCYDFJwud3tyFZhzqdMUH7g/4GO6O0Soplh5BTk0pi
	nbHKTJzL5/SFOwbkqsV0rs27bK0MEvEtTWm1729oq
X-Gm-Gg: AZFdTZdbQw0yvatvGwvAZKro9AMgfRsRX+O7XbKYOMmpShtYLED7aWZm1rtEovnWN8V
	QoX1zxZmeXsxRuy5h6KZ3CVyE/0O/prbChZvw6QGSX9H+pT+aK7JbEePd5D18fVeTVKj3v86cAE
	qa5/7ow/0iQ08mouqKJdA/UTKw20Dnd2yQwuudzSXh4VRguXHunwIu/LXwZU9Wuov6uPincefEy
	L8lVAFY9Pzd44UQI0KUixdwIHdIBYGNcKaLdi3bWrlwdp+Kc3FnTGmSFXF4JmOrjCuwML72f51I
	E1weS9JFKEQ0ZGztV8v7V3F+1gC/ddhSpRs9kZn6kXFPw4wzaQQOPEQ+rscyDgW2XGx1tstVcc5
	9QCleF1SF7zIkJG/ATV+Ix+kmGIS7tIR8ccteFme6yNTJTWBsvMyytMfAOLXY/d+AadNRQ608vH
	6BiNMdMJpWBtiCTw==
X-Received: by 2002:a05:600c:34c6:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bd8aed1993mr8305e9.10.1797272615585; Mon, 14 Dec 2026 10:23:35
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210010619.2951903-1-namangulati@google.com> <willemb.287ec29690adc@google.com>
In-Reply-To: <willemb.287ec29690adc@google.com>
From: Naman Gulati <namangulati@google.com>
Date: Mon, 14 Dec 2026 10:23:22 -0800
X-Gm-Features: Aa3M54pCvhXwKC_bonbogaYn91oEleUfAoGOLdiVPnKbfrS36ixYMHiKPoIYIzc
Message-ID: <CAMP57yWXydRMGrbr3iACjOK6B+By0_GVcJR1Dv9z_dchWsEf4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:02=E2=80=AFPM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Naman Gulati wrote:
> > veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> > of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> > in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > because attaching an XDP program used to force NETIF_F_GRO into
> > dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> > when using XDP") removed that manipulation, and per the documentation
> > dev->wanted_features should never be referenced in drivers.
> >
> > When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device=
,
> > ethtool sets NETIF_F_GRO in dev->wanted_features before calling
> > __netdev_update_features() and leaves it set even if ndo_set_features
> > fails and the napi was never enabled, yet still causing
> > veth_gro_requested() to return true.
>
> This part is correct: the user requested the feature, so it should stay
> in wanted_features.
>
> This driver has a weird history of (ab)using wanted_features to learn
> whether the feature was set or arrived at with XDP.
>
> > Subsequent paths that use veth_gro_requested() to infer whether GRO NAP=
I
> > is active then operate on uninitialized or deleted NAPI state:
>
> This is the issue, and indeed renaming to veth_gro_enabled() and testing
> dev->features is correct.
>
> > - veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
> >   a NAPI instance that was never enabled. On error rollback,
> >   netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
> >   napi_disable_locked() loops forever in usleep_range() while holding
> >   rtnl_lock() and netdev_lock().
> >
> > - veth_enable_xdp() sees napi_already_on =3D=3D true, skips NAPI setup,=
 and
> >   publishes an uninitialized rq->napi pointer.
> >
> > - veth_disable_xdp(), veth_enable_range_safe(),
> >   veth_disable_range_safe(), and veth_set_xdp_features() similarly
> >   become inconsistent with the active NAPI state.
> >
> > Check dev->features & NETIF_F_GRO instead and rename
> > veth_gro_requested() to veth_gro_enabled() for clarity.
> >
> > To properly guard the code against future bugs, will attempt a broader
> > follow-up cleanup on net-next in veth to not infer napi registration by
> > NETIF_F_GRO alone.
>
> How much broader a change is needed?
>
> Can it just use
>
> while running: rtnl_dereference(rq->napi)
>
> to enable: priv->_xdp_prog || veth_gro_enabled(dev)
>
> (also, move such statements below the ---)
>

Yes that's exactly the change I was thinking of making. Figured that
can go separately on net-next.

> > Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GA=
E@google.com/
> > Signed-off-by: Naman Gulati <namangulati@google.com>
> > ---
> >  drivers/net/veth.c | 20 ++++++++++----------
> >  1 file changed, 10 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> > index faa837acea7b7..5e6260e66fda6 100644
> > --- a/drivers/net/veth.c
> > +++ b/drivers/net/veth.c
> > @@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
> >       veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
> >  }
> >
> > -static bool veth_gro_requested(const struct net_device *dev)
> > +static bool veth_gro_enabled(const struct net_device *dev)
> >  {
> > -     return !!(dev->wanted_features & NETIF_F_GRO);
> > +     return !!(dev->features & NETIF_F_GRO);
>
> nit: the double negation is not needed

Will fix and respin.

>
> >  }
> >
> >  static int veth_enable_xdp_range(struct net_device *dev, int start, in=
t end,
> > @@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_dev=
ice *dev, int start, int end,
> >
> >  static int veth_enable_xdp(struct net_device *dev)
> >  {
> > -     bool napi_already_on =3D veth_gro_requested(dev) && (dev->flags &=
 IFF_UP);
> > +     bool napi_already_on =3D veth_gro_enabled(dev) && (dev->flags & I=
FF_UP);
> >       struct veth_priv *priv =3D netdev_priv(dev);
> >       int err, i;
> >
> > @@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *d=
ev)
> >       for (i =3D 0; i < dev->real_num_rx_queues; i++)
> >               rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
> >
> > -     if (!netif_running(dev) || !veth_gro_requested(dev))
> > +     if (!netif_running(dev) || !veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >
> >       veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
> > @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_de=
vice *dev, int start, int end)
> >       if (priv->_xdp_prog) {
> >               veth_napi_del_range(dev, start, end);
> >               veth_disable_xdp_range(dev, start, end, false);
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               veth_napi_del_range(dev, start, end);
> >       }
> >  }
> > @@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_devi=
ce *dev, int start, int end)
> >                       veth_disable_xdp_range(dev, start, end, true);
> >                       return err;
> >               }
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               return veth_napi_enable_range(dev, start, end);
> >       }
> >       return 0;
> > @@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_devi=
ce *dev)
> >                                    NETDEV_XDP_ACT_REDIRECT |
> >                                    NETDEV_XDP_ACT_RX_SG;
> >
> > -             if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> > +             if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
> >                       val |=3D NETDEV_XDP_ACT_NDO_XMIT |
> >                              NETDEV_XDP_ACT_NDO_XMIT_SG;
> >               xdp_set_features_flag(dev, val);
> > @@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
> >               err =3D veth_enable_xdp(dev);
> >               if (err)
> >                       return err;
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               err =3D veth_napi_enable(dev);
> >               if (err)
> >                       return err;
> > @@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
> >
> >       if (priv->_xdp_prog)
> >               veth_disable_xdp(dev);
> > -     else if (veth_gro_requested(dev))
> > +     else if (veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >
> >       return 0;
> > @@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, s=
truct bpf_prog *prog,
> >
> >       if (old_prog) {
> >               if (!prog) {
> > -                     if (peer && !veth_gro_requested(dev))
> > +                     if (peer && !veth_gro_enabled(dev))
> >                               xdp_features_clear_redirect_target(peer);
> >
> >                       if (dev->flags & IFF_UP)
> >
> > base-commit: 39938b43216c6b673630304413616042d6cced3f
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
>
