Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155503;
	b=crB0NAq8KtZHztsedVpSw3LvQMlcvQbdk8GoZrAOhN2WTPtvrzIrVV+lbvCW/PuBwlgI
	 dyY2vJUmqudpUoBzhPcP5g0ParBUAO3yq6rRm+8O/LlIumqJRJaj/TAMZKe6mt70fd4KH
	 zLiuoamg6JBpCiubD6ah/xvHn4rbfNL18vDmTwTTQnl+9wkIR7zHGgsWynG4dD7pj0/fV
	 1CZn5HawZ4X6PbHaLL41fc5+LraROOFQehEB0OugHLLosUmctdtAINW2DuqyRujW1oKwQ
	 tw9nkBm1MSNFLh8HVJaDJ+L6Vd09xTXJJuN5HFajfVkl4dNSjW7/2NeOc0l8PCaQVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155503;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=j5kMCzp7LwETT+dQk+zcvBSvmGjGiDlb5ciqyt6G5Mo=;
	b=Y5Z+ePc/mslUQV2Qp1RLRiNUL4DjpnD1CE7GChG4oGk+OFvHEEWJNiIt0THj/BRRzjPb
	 Apf2duJhT8HTA0thjdaVB8qpw4tUg7xtd0/46xqgBS762iUifD5X9dSIcoRaWCmpoV8A2
	 amyg1S+N+CbE1Ezpnl79rGHhKCFXiCGP/+u7d3CCV5Gjr2gn0XbscWJ5YFXsDK2M+B1eW
	 u4KTLp6o34qoiQxffEmqa2r6N8aHSV4qgU/KO0liX1GhRdtzLbbMETMmqDFVihkxPlJpy
	 5rhXxVlFNS9liTgtwPed7PKY7Ky6PqjT2O+/HgU2OOHXsZKHHiSJSVTUJ4gcLZtcdJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LikXW0A8;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB97606A687
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB97606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LikXW0A8
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f01f296937so20269135ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:51:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155502; x=1797760302;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5kMCzp7LwETT+dQk+zcvBSvmGjGiDlb5ciqyt6G5Mo=;
        b=R95/H7xMwUqEhS66W3ryaue4vQMVc4ZD6s1UGxP1T4oBdSJzF/NjRwcR18Qdas25E3
         AmGBPa1uYMVm8YrhEGperilMOfC/hpVOQiwnQ7mseKnSBYf7yQD7amafM71fx07fUUW3
         JdYEdtEV7fCPAoZGKHsvxh59YpJVFOvDscIqMOA13/anRw1SsPFltvz6gWGp/eoUW+Tn
         GDvCHljcj3IwCbtZMFsi0VdqSu1AQe8BVjrMtaBuEuXtGX0WghqcdEtxJLPjNi2dP717
         s0qpfzjGn5+l562h6dGr4CiCvx2ogmWO0ftHZOZjbz8vprLadpahcSh5S6HEn2eUnkHo
         OVbQ==
X-Forwarded-Encrypted: i=1; AL+hErGNfVS+g+zhhTxSJ5u06I8lfAolh0mA6taF3J0SnGco1t0LWfs8igpTMoY2UCNLdqODABM/UFR3yaHSndE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX+4y/sJnUqDkSt1jw7X6tJR3LIgxemjihHt6jNWBEUKlppzvz
	kq7Hx7ucosI4yejltfQI5mk2o6ugps4GGv25rHPgcca6Jtn8MS+dzSbvSJtLo286UhaiUpYN5h4
	xr01KcS0HOy0cBFugYZFv3u4g7pIzOkqc2a8rHXjs6e1Kc1LO3Q9XssgvJPqxOCflpSkXGh12Vl
	NsMLyFqqV31nGi5zHmEKhVI9KjP3rrkOZ2SI9+6dr333ujE9+Uj/R1oDFVbwsQ9C0KXVU48/yFr
	S5KvWgHVhNUOMtCfA==
X-Gm-Gg: AZFdTZdKkp60vQ5L7tl4j8myv1qZqX74G4jL8i3nU+AQgznzA/18Etgdc52s8GXjBZW
	YN4DF2wN0OodoeOtWR/vVWzPHtQUbXDdmiKv7GgImD9GafK2SIsFaxq/BKSrPN4YIp4rOZdVumx
	H3F5EyFPQjqK3/EaCgklIRKnakkTg04ZwZ+x31zpzhIHYFsxsZLUce1VFG9tgPOxWs6siodV0An
	7DncJiy8hC0Bmqt7/jFWUWw05KVbfUiCxfVJDcm7e67PppFo4XknWiUdvVf4LtQ/AA9gABv6A0w
	6HsYNmUNFJFeMzHazCpEku5UKiF6OOLXjd1i+aaA/V7Xmo1CaqP/eVszYwY0SnqPZ5NqBxJFDgT
	DT88ffAxN7UXl/G4rZZF1zTiVqTWtVzosJAfnBaxmVt6LZeeifvvTvEKbzw==
X-Received: by 2002:a17:90b:3c8e:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b8e06611f5mr2886508a91.34.1797155501613;
        Sun, 13 Dec 2026 01:51:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b91484absm2115705a91.0.2026.12.13.01.51.41
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 01:51:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0493d1a16so721755e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797155500; x=1797760300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5kMCzp7LwETT+dQk+zcvBSvmGjGiDlb5ciqyt6G5Mo=;
        b=LikXW0A8Kmct7WT+zJaWRJG2xkmZMQS0be61CwdzvXyCuccepL78R8BpTz41OfYfxg
         XVYWuNiMOxJM7Ft6b1z72teZzdhFQVn0vZGIFaKrysNSnJKfCg96hvURlUqk+03rjXKP
         55LBCq3BAbW/s7FCSl4UPV7TFwLBDjt9PPHjE=
X-Forwarded-Encrypted: i=1; AL+hErEwY3llfHXL5a46J6Ad4H1vc021VjtmRgDIjHqvXMaySIs2ygsxms4neVldJRGTbKo7yOPxXZS5BYcVf0E=@vger.kernel.org
X-Received: by 2002:a05:6122:3d0e:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f17eaa7cf7mr2049847e0c.15.1797155500160;
        Sun, 13 Dec 2026 01:51:40 -0800 (PST)
X-Received: by 2002:a05:6122:3d0e:b0:5ea:d32a:16de with SMTP id
 71dfb90a1353d-5f17eaa7cf7mr2049836e0c.15.1797155499621; Sun, 13 Dec 2026
 01:51:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212085541.500764-6-vikas.gupta@broadcom.com> <179715525153.3136.15998332038477269266@kernel.org>
In-Reply-To: <179715525153.3136.15998332038477269266@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 13 Dec 2026 15:21:26 +0530
X-Gm-Features: Aa3M54rSI_YbEFw-rj14jwgOMLfEcfNEddObdimfXOrsyV0Au_5H9dki6vvz-Hk
Message-ID: <CAHLZf_v-XED=BALTnsZVJfXpc3jppuadyV9WHQdnJeeEP0+_rg@mail.gmail.com>
Subject: Re: [PATCH net-next 5/5] bnge: add ethtool set_channels/get_channels support
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000375b75066280df73"

--000000000000375b75066280df73
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
 I see few valid comments so will send v2 for this series.

Thanks,
Vikas

On Sun, Dec 13, 2026 at 3:17=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The commit message says "Tables that the user did not set
>   follow the new count".
> - [Medium] In separate mode, bnge_max_separate_channels() grows RX and TX
>   from (1,1), alternating one ring at a time, so it always reports a=E2=
=80=A6
> - [Low] bnge: wrong TX queue index in bnge_get_strings() with separate
>   channels
>
> --
>
> bnge: add ethtool set_channels/get_channels support
>
> This adds get_channels and set_channels ethtool ops to bnge. While the
> interface is up, the memory for the new layout is built before the old
> datapath is closed. If bringing up the new layout fails, the driver
> restores the old counts. RSS table sizes follow the channel count, and a
> size change is refused while the user has set a table.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/n=
et/ethernet/broadcom/bnge/bnge_resc.c
> > index f3bcb4c7e906d..0f70e6b125a79 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
>
> [ ... ]
>
> > +/* Largest RX and TX channel counts that bnge_check_channels() accepts=
 at the
> > + * same time in separate mode. RX and TX rings each take an NQ from on=
e shared
> > + * budget, so a count that is valid on its own (the other side at 1) i=
s not
> > + * valid together with a large count on the other side. Start from one=
 of each
> > + * and give the next ring to RX, then to TX, while the pool still take=
s it.
> > + * Every limit grows with the counts, so any RX up to *max_rx combined=
 with any
> > + * TX up to *max_tx is accepted too, and ethtool -l only shows values =
that
> > + * ethtool -L takes.
> > + */
> > +void bnge_max_separate_channels(struct bnge_dev *bd, u16 *max_rx, u16 =
*max_tx)
> > +{
> > +     u16 rx =3D 1, tx =3D 1;
> > +     bool grew;
> > +
> > +     *max_rx =3D 0;
> > +     *max_tx =3D 0;
> > +     if (bnge_check_channels(bd, rx, tx, false))
> > +             return;
> > +
> > +     do {
> > +             grew =3D false;
> > +             if (!bnge_check_channels(bd, rx + 1, tx, false)) {
> > +                     rx++;
> > +                     grew =3D true;
> > +             }
> > +             if (!bnge_check_channels(bd, rx, tx + 1, false)) {
> > +                     tx++;
> > +                     grew =3D true;
> > +             }
> > +     } while (grew);
>
> [Severity: Medium]
> In separate mode, can the maximums reported here end up below the current
> counts?
>
> bnge_check_channels() accepts any separate pair with rx + tx_per_tc <=3D
> bnge_l2_nq_limit(bd), so an unbalanced layout such as rx 5, tx 3 can be
> set. This loop always produces a near-balanced pair, though.
>
> If RoCE registers after that, bnge_aux_alloc_msix() gives RoCE every free
> slot below the lowest L2 slot:
>
>     if (bd->nq_nr_rings > BNGE_FIRST_OPEN_NQ)
>         lowest =3D bnge_nq_irq_idx(bd, bd->nq_nr_rings - 1);
>
>     msix =3D min(bnge_aux_get_dflt_msix(), lowest - BNGE_FIRST_OPEN_NQ);
>
> and bnge_l2_nq_limit() then drops to exactly the current NQ usage.
>
> As an example, take 13 usable vectors with RoCE enabled but not yet loade=
d
> (aux_num_msix =3D BNGE_MIN_ROCE_NQS =3D 3):
>
>   - the L2 NQ limit is 10, and ethtool -l reports max rx 5, max tx 5
>   - ethtool -L eth0 rx 5 tx 3 gives nq_nr_rings =3D 8
>   - the RoCE driver loads and takes 5 vectors (with 4 or more online
>     CPUs), so the limit becomes 8
>   - this loop now stops at (4, 4), because (5, 4) and (4, 5) both need
>     9 NQs
>   - bnge_get_channels() reports rx_count 5 with max_rx 4
>
> ethnl_set_channels() starts from the current counts and checks them again=
st
> the reported maximums:
>
>     if (channels.rx_count > channels.max_rx)
>         err_attr =3D ETHTOOL_A_CHANNELS_RX_COUNT;
>     else if (channels.tx_count > channels.max_tx)
>         err_attr =3D ETHTOOL_A_CHANNELS_TX_COUNT;
>
> Wouldn't ethtool -L eth0 tx 2 then fail with "requested channel count
> exceeds maximum", even though bnge_check_channels(bd, 5, 2, false) accept=
s
> it? A balanced layout such as (4, 5) has the same problem when the limit
> shrinks to 9 and the loop reports (5, 4).
>
> To get out of that state, the user would have to set both counts at once,
> within the reported maximums.
>
> > +
> > +     *max_rx =3D rx;
> > +     *max_tx =3D tx;
> > +}
>
> [ ... ]
>
> > +/* Commit a checked channel layout. The datapath must be down. A table=
 that the
> > + * user set keeps its size: bnge_check_rss_resize() has refused a size=
 change
> > + * while one exists. The other tables follow the new count.
> > + */
> > +void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc=
,
> > +                         bool shared)
> > +{
>
> [ ... ]
>
> > +     if (rx_changed || old_size !=3D new_size) {
> > +             if (!bd->netdev || !netif_is_rxfh_configured(bd->netdev))
> > +                     bnge_set_dflt_rss_indir_tbl(bd, NULL);
> > +             bnge_refill_dflt_rss_ctxs(bd);
> > +     }
> > +}
>
> [Severity: Medium]
> The commit message says "Tables that the user did not set follow the new
> count", and the comment above says "The other tables follow the new
> count." The updated comment in bnge_refill_dflt_rss_ctxs() also says "onl=
y
> default contexts are resized and refilled here". Does that hold for
> additional RSS contexts when the channel count goes down?
>
> ethtool_check_max_channel() in net/ethtool/common.c calls
> ethtool_get_max_rxfh_channel(). That scans the indirection table of every
> additional context through ethtool_get_max_rss_ctx_channel(), whatever th=
e
> value of indir_user_size:
>
>         /* While we do track whether RSS context has an indirection
>          * table explicitly set by the user, no driver looks at that bit.
>          * Assume drivers won't auto-regenerate the additional tables,
>          * to be safe.
>          */
>         current_max =3D ethtool_get_max_rss_ctx_channel(dev);
>
> A context with a default table is filled with
> ethtool_rxfh_indir_default(i, rx_nr_rings). The table has at least
> rx_nr_rings entries, so its highest entry is rx_nr_rings - 1. Any request
> below rx_nr_rings then hits this check:
>
>         if (channels.combined_count + channels.rx_count <=3D max_rxfh_in_=
use) {
>
> and returns -EINVAL before bnge_set_channels() is called.
>
> Once any additional RSS context exists (for example after ethtool -X eth0
> context new), doesn't that mean the channel count cannot be lowered until
> every context is deleted? It also means the shrink path in
> bnge_refill_dflt_rss_ctxs() (ethtool_rxfh_ctxs_resize() to a smaller size=
,
> then the refill of the default contexts) can never run.
>
> Context 0 is not affected, because the core only checks its table when
> netif_is_rxfh_configured() is true.
>
> Should the commit message and these comments describe this restriction?
>
> [ ... ]
>
> > @@ -337,6 +448,80 @@ void bnge_get_ring_layout(struct bnge_dev *bd, str=
uct bnge_ring_layout *lay)
> >       lay->shared =3D !!(bd->flags & BNGE_EN_SHARED_CHNL);
> >  }
> >
> > +/* Check that the RSS tables can follow a change to @rx RX rings. Thei=
r size
> > + * changes in blocks of BNGE_RSS_TABLE_ENTRIES entries. A table that t=
he user
> > + * set, the default one or that of an RSS context, is not changed behi=
nd the
> > + * user's back: the user resets it first. Nothing is changed here, so =
a
> > + * refused request leaves the device as it was.
> > + */
> > +int bnge_check_rss_resize(struct bnge_dev *bd, u16 rx)
> > +{
> > +     u32 new_size =3D bnge_cal_nr_rss_ctxs(rx) * BNGE_RSS_TABLE_ENTRIE=
S;
> > +     u32 old_size =3D bnge_get_rxfh_indir_size(bd);
> > +     struct ethtool_rxfh_context *ctx;
> > +     unsigned long context;
> > +     bool user_ctx =3D false;
> > +
> > +     if (!bd->netdev || old_size =3D=3D new_size)
> > +             return 0;
> > +
> > +     if (netif_is_rxfh_configured(bd->netdev)) {
> > +             netdev_warn(bd->netdev,
> > +                         "RSS table size change required, RSS table en=
tries must be default to proceed\n");
> > +             return -EINVAL;
> > +     }
> > +
> > +     mutex_lock(&bd->netdev->ethtool->rss_lock);
> > +     xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> > +             if (ctx->indir_user_size) {
> > +                     user_ctx =3D true;
> > +                     break;
> > +             }
> > +     }
> > +     mutex_unlock(&bd->netdev->ethtool->rss_lock);
> > +
> > +     if (user_ctx) {
> > +             netdev_warn(bd->netdev,
> > +                         "RSS table size change required, entries of R=
SS context %lu must be default to proceed\n",
> > +                         context);
> > +             return -EINVAL;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +/* Commit a checked channel layout. The datapath must be down. A table=
 that the
> > + * user set keeps its size: bnge_check_rss_resize() has refused a size=
 change
> > + * while one exists. The other tables follow the new count.
> > + */
> > +void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc=
,
> > +                         bool shared)
> > +{
> > +     u32 old_size =3D bnge_get_rxfh_indir_size(bd);
> > +     bool rx_changed =3D rx !=3D bd->rx_nr_rings;
> > +     struct bnge_ring_layout lay;
> > +     u32 new_size;
> > +
> > +     if (shared)
> > +             bd->flags |=3D BNGE_EN_SHARED_CHNL;
> > +     else
> > +             bd->flags &=3D ~BNGE_EN_SHARED_CHNL;
> > +
> > +     bnge_calc_ring_layout(bd, rx, tx_per_tc, shared, &lay);
> > +     bd->rx_nr_rings =3D lay.rx_nr_rings;
> > +     bd->tx_nr_rings_per_tc =3D lay.tx_nr_rings_per_tc;
> > +     bd->tx_nr_rings_xdp =3D lay.tx_nr_rings_xdp;
> > +     bd->tx_nr_rings =3D lay.tx_nr_rings;
> > +     bd->nq_nr_rings =3D lay.nq_nr_rings;
> > +     new_size =3D bnge_get_rxfh_indir_size(bd);
> > +
> > +     if (rx_changed || old_size !=3D new_size) {
> > +             if (!bd->netdev || !netif_is_rxfh_configured(bd->netdev))
> > +                     bnge_set_dflt_rss_indir_tbl(bd, NULL);
> > +             bnge_refill_dflt_rss_ctxs(bd);
> > +     }
> > +}
> > +
> >  /* Fewest usable vectors (K) that let L2 load, plus RoCE when it is en=
abled.
> >   * With fewer than that RoCE cannot load, and with none the probe fail=
s.
> >   */
>
> [Severity: Low]
> This is not in the hunk above, but clearing BNGE_EN_SHARED_CHNL here
> makes a labelling problem in bnge_get_strings() reachable for the
> first time.
>
> Before this patch nothing cleared BNGE_EN_SHARED_CHNL after probe, so
> the TX rings always sat on NQs 0 to tx_nr_rings_per_tc - 1. With
> separate channels, is_tx_ring() starts the TX rings at tx_base =3D
> bd->rx_nr_rings. The TX rings are then NQs rx_nr_rings to
> rx_nr_rings + tx_nr_rings_per_tc - 1.
>
> bnge_get_strings() walks i over 0 to bd->nq_nr_rings - 1. It names
> the TX entries with "txq%d_%s" using the NQ index i itself. Take
> something like:
>
>     ethtool -L eth0 combined 0 rx 4 tx 4
>
> Wouldn't ethtool -S then show the TX queue counters as txq4_* to
> txq7_* instead of txq0_* to txq3_*?
>
> If bnge_get_ethtool_stats() walks the NQs in the same order, the
> values still belong to the NQ they are listed under. So only the
> names are wrong.
>
> That still matters for tools that match the txqN names in ethtool -S
> against the netdev TX queue numbers. Such a tool would look at the
> wrong queue. For a txqN beyond the TX queue count, it would find no
> queue at all.
>
> Should the TX name use i - tx_base, the same offset that is_tx_ring()
> applies?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261212085541.500764-1-vikas.gupta%40broadcom.com

pw-bot: cr

--000000000000375b75066280df73
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVVQYJKoZIhvcNAQcCoIIVRjCCFUICAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghLCMIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGizCCBHOg
AwIBAgIMbfHmsZjcB+HruaVKMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNDMzNFoXDTI3MDYyMTEzNDMzNFowgdQxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEOMAwGA1UEBBMFR3VwdGExDjAMBgNVBCoTBVZpa2FzMRYwFAYDVQQKEw1CUk9BRENPTSBJ
TkMuMSEwHwYDVQQDDBh2aWthcy5ndXB0YUBicm9hZGNvbS5jb20xJzAlBgkqhkiG9w0BCQEWGHZp
a2FzLmd1cHRhQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBANg8
iuIMIJTRhFElF5kiGA/iibojGqPcfDgZCPyMvuucV7LpWj77dMx05lOtPOr5ol6QoQf3DzLny2Fm
ZKzsTDzWEhPsCM5DcbMg/B7eD9n+rBWHxsk+yKJKdkLpkpTKdxxTd1Y5Ln+k5KCTjxlCUQQ7Q2Zz
qYU8bfRq5ZMwUVJD3NZCqEKbEIgSX2vXFS61zdPwnLyHyaC/erAWmgHLu4kzpk/V10NcnUjX9FYK
f/Ggi9MeMNG20gEIUbCg3RgYf89YLXUJDOuoz/Yajw/VuiVlwS81wF44DmJhAVcGzrI00uydpksG
oQY2qVlhYsvNTqU2V/uaBrKQnyM0PkU140cCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlrYXMuZ3VwdGFAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQI6pBWVwIN47wGrC1m7lYfqN94QjAN
BgkqhkiG9w0BAQsFAAOCAgEAOdSnSEyuTvTtsnmEilB0JfgRKx1MM7kNdv0pfWcINJhssfHD8Fc5
wm+JzenYR9yJAkntX0Lr9yv+OG0Jqhvy7u9gKljfI4jXO4qxZ2jf1YvI+fDK29/NV3JAQuipT3Vs
IxBI73CQO11VwMePOTsUNM1s+9cWT5zLuqOEEu+95jRo5KEtH1/4nahrToLU1Y+flylsBaAUhB72
KoBBzdewa+psa32lY8X23AWDoczIlUBmPt0hmApBvHOUCYszSiBu4/VhVDuq2iMBtnYAj2j9Q7Ct
pZHPj6fQv247S9dTDDym05r8arHAsUw7B29KvPfxeaqexL4gwQQjIsfdZeh88XYLXA+mvEej6OlO
YO3546G7bczFxIjO6V9RrvYEeAb+n7udXYymuIm02XtxIkr/Uk0gRuFoOpG2Dw1OH8xsOUER1+16
qGb2QKMgaKL/IIM3gXAuCxNVBOT+Fj/wh5hw7MFvTTXPFA8IKusoHZYpxdrr9xjoJ/wt6j4/E6K4
IO/WuSc4nM6kshiwIu5c6r97213ZtJFOrjoITiBIYFP0WQsTsEbWvaBX/7daT5IVr9rvCOCk2JA8
bOWwP4OYXCKJY5nZOntb0ECSI7RM0kGelGY4MAD42+OBWHxKU1Qvt5WK4kIXdKpdFp9Drv17PyCU
dR4AvAJyWnkqZyi5QuRg/hMxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIFHIHk0rB6zI
W76u82dsT17KLht32+ckVaqDp9ZeyIaiMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIxMzA5NTE0MFowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAH8rz6EJ8R7Pd2NWVJBEcAaYOzuBFMZTeDDGUofmuSlHwI61
7mX/0NAy60/DTS5dIwocu70nV1iqAxywBUPiHeWOIXW/SyVAm4HzJ5DLNISF0lPq/hIwe9OY5Lme
wU/7eW2N5c7JQxwv8N55wKXB21CIFmZLSj7VgNhzCBRcXVuwZFwZY6YpKYjWZsRhEf6D1/3povKM
LvHXI+uo2obQfuxEv12qaeUpdcoWoOCqggxOcy5jvBaycC79zJnvVyO6hUkDGHA1PKI5iQDouzRf
gc7SoOESClDM0Ee+T/+CMHzc1r2SNd/JTEUUnjhYr8zRTtnHp7bpeIuVW2czBH2yoGg=
--000000000000375b75066280df73--
