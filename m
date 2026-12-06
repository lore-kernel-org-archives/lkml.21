Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546258;
	b=ONaLdR+zkO4Jlly2/dRQF7fClOxpig1+/I9ALuCeh55CEAl8VxB4HSTM1Gr42mY98gTH
	 IKYEXiBCtfGhMPfFXk65L09AHZVTJY/TwkZv/XnBOFYcc1c38xqwrM5LxIeoEJldfPgxw
	 uuDezNh7YBOx+q2zDiQXU5rb/pDUweNF1TVBLxVK5Axgv3QhpCtmGUjNBW4fxlpEZpMt5
	 MYLhc7YuvAqxBAYN1v/mYadxAluQ1LWQ13+/7SrocyPPsPA3IUA+DhBtG7NhrRPuXQxy1
	 Ta4KeJaU/brrAIvMa2EmrF4xoQSe51Xkjp8J9NfEu3WYpGGpqZGq9WjYZNkCeqjPDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546258;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=76xSsUl9QlcxPyeaJkwgBl41+Sz64sJveYJ3tug+QBw=;
	b=oUXf87X6E81sTGKeLaSCTmWxAJmComPvhVlxrq70EEaiaBfEZinFROXH43OV4kiR99WD
	 WC+EYC7FcMFl29JN40XLk6gWPy0CkBaPKl5v52h/NEh36ltoF+pRhCqWZyH/3pxKwWZ0w
	 rYD9wej4/gzp2pTuG/dKah4mDLYUo8XL5Xq8x74yRmLbaiyOxJ9dIK9srmiYM8Hlp5Vr+
	 VBLz8OgGJoaU5gyEQ42Ox5UL/mEsjp4OCX31Tjgr0orxA211WV84Er0Jrc4Ds5ErRH5HJ
	 V7IwqQ3D8+zyKm9mktso1EZmOAYNkRvOh1yaW74wdDfg73b1JSp1zPT7BVat7sryU0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UNGZEnpo;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9A2606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UNGZEnpo
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1132995a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:37:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546257; x=1797151057;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76xSsUl9QlcxPyeaJkwgBl41+Sz64sJveYJ3tug+QBw=;
        b=Nlbr54pp2kJtmtPCHZLbgmKi0QeyBa8NIoExUfui+LCOiYPZiaSQ3RIP7i68CkvBY/
         SfMYIaM8Ni3EnEahsfzw+LpcevRFstSf6cpOnGr/nhbi7EyGU32ZJ1PTI1aLV0LaVu6w
         R78Bdg/6FxzN1asO0kw6LqKdMp4wka15m1ax1Ox2Nep5rfk0wMYt5MkiJEWzrjmpuvhC
         2PdCcNOW8D2/OspZ0e56Na98KOiuX/4Z6VeTvXDNbUT0eZSBmVjf1aW5htoB4/Ciev4B
         9jRr6rJ2vvGQn4+kUsbTiJ8GAJf3H5xAyeRH5T9LFpfbIAcy5rSLjhb6OfJMbXPf3nQ4
         3n8w==
X-Forwarded-Encrypted: i=1; AL+hErEd+Uvq1DxKnG0tqLTPwO3flsd576sP+w4yoZsgpGrx0Ra02391x60nq5K4hPTkM8+zFXlsg49XxCm9lkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPmvcnVhQ0+WrSoAOx8rO+lGsP4+ts+4MAEKLoaatBZ4+7e2lO
	nP8ELxNRG+wBcDjE9l39/BPgtuP9qOj9+kVp54Z2LxxGpD/q/DLzH3rm6T/0qhGFoS0ChDPP7JJ
	wQ/kLeQCSEP6aD4Thlk5gdYYfQ+anxz1bbvrP6yC1kVB1rsNjbyXUEqKR2ZH0Vgrilu/J6rIm/6
	2KxooF6BTAjNqH1/W/kyAH2gkr/4MEN/8fVMe7O7/splLci44ffFsAKffGnVP/mLobrb8LLiwMQ
	z/RjwEI64fjkGODSA==
X-Gm-Gg: AZFdTZfQsfWnUQJQeHGgFzppGIXKe1bV4mPLt50vmUDgcnyxJFhUH9S31LoJSZYL+R9
	43ddsXNVmChOGyvTDE4PDSmdR+VQzfusM+dOx7gAeyRMLm45cjk51UcmoWrZqsnU1B+XVzWyFQq
	E5Q1pzyhjgw84RyEMTxIj6FNsm4kHyYZkC1/swO1Su0SOb3WfAzmcuukXv6zcKihu7RTTKXX8HP
	jwj9C035b1BGxB8/s5TZ8krV0DXCoI06Yyybl+yWhCNCG40GmtfZ4ibGPYnGo5AZcBqUqrG/lFO
	q/EOR4+RhxUCcjoDCw1E/74BG6I64ZGt4dyjslDjucRytAKv/J9/LvxSToxTCX8LZtUDaQqV5My
	x1MaV2GkcDhRU1AP81Qb48P3+Qls91Dlh1VrnXtbNJtluV/gOaAwQKDzXtrwA4QKvVPp3Fy2loN
	9IVn6qxfXoAe9v3l0CLLQlMKmcun5n1Xo+Ow==
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr6407768a91.60.1796546256812;
        Sun, 06 Dec 2026 00:37:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c762ab3asm7204175a91.1.2026.12.06.00.37.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 00:37:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f011f4a9dfso1764087e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796546255; x=1797151055; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76xSsUl9QlcxPyeaJkwgBl41+Sz64sJveYJ3tug+QBw=;
        b=UNGZEnpofpnHOEuB4xiLz1rXLF7moXVuvzbPTknCO6gBoS/LT4RS6sJYdjjjj23j3i
         zzYMWWLcnDxYhKW4k7a43/Eroo9mxG6RSkIMKoKOJ+OAtN3Sf5h2iM5YGau7S+Mv8zmw
         3UqPsBAPnGTVHjiiNV4ts0zbIDYwDIxE8slQk=
X-Forwarded-Encrypted: i=1; AL+hErFuGJkuM1zp+yZ/JIrUR7EIzSYOqw0//TvdUTiuOiVA992I+SdBwZeJRzyH3u3hBAvAUlSVIyINLT9bF9k=@vger.kernel.org
X-Received: by 2002:a05:6122:509:b0:5f0:147e:a89 with SMTP id 71dfb90a1353d-5f01cfc2be4mr6730776e0c.15.1796546255488;
        Sun, 06 Dec 2026 00:37:35 -0800 (PST)
X-Received: by 2002:a05:6122:509:b0:5f0:147e:a89 with SMTP id
 71dfb90a1353d-5f01cfc2be4mr6730765e0c.15.1796546255061; Sun, 06 Dec 2026
 00:37:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-4-vikas.gupta@broadcom.com> <179648197443.3146.16431511104934574498@kernel.org>
In-Reply-To: <179648197443.3146.16431511104934574498@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 6 Dec 2026 14:07:22 +0530
X-Gm-Features: Aa3M54ofKB0MKA0VSFCUS8hCtP9XK_pSwKMyfPS-rRKsGLbBUzRlz-V0ClAGB_s
Message-ID: <CAHLZf_vm7qFPWd6FRHoDCMT_PZEk8G3imm50imVAOGeCmnOT6Q@mail.gmail.com>
Subject: Re: [PATCH net-next v12 03/10] bnge: add helper functions for multi
 RSS contexts
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000006686750661f305d0"

--0000000000006686750661f305d0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Baseline decision is FALSE: it is fixed later in the series
>   and never reachable at any commit.
> - [Medium] Baseline decision is FALSE: the speculative precondition is
>   disproven and the code is fixed later.
> - [Medium] Baseline decision is FALSE: it is fixed later in the series.
> - [Medium] Baseline decision is FALSE: it is fixed later in the series
>   and never reachable unlocked.

I understand the highlighted items. The series is bisect-safe, no
commit is broken,
since each helper is unreachable until the patch that wires it up
(which adds the
matching guard in the same patch). We'd prefer to keep the
infrastructure-then-wiring
split in this series.
Also, no issues were reported against this patch in v10 (link below), and i=
t is
unchanged since that revision.
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125115434.2080590-=
1-vikas.gupta%40broadcom.com

>
> --
>
> bnge: add helper functions for multi RSS contexts
>
> This commit adds helpers to modify, restore and delete user-defined RSS
> contexts. Each context is backed by its own VNIC. It also moves the RSS
> table and hash key allocation into a new bnge_alloc_vnic_rss_table()
> helper, so the next patch can build the ethtool commands on top of it.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/n=
et/ethernet/broadcom/bnge/bnge_vnic.c
> > index d98a6196c859c..a44971a7c74d3 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> > @@ -129,3 +129,116 @@ int bnge_alloc_rfs_vnic(struct bnge_net *bn)
> >       vnic =3D &bn->vnic_info[BNGE_VNIC_NTUPLE];
> >       return bnge_alloc_and_setup_vnic(bn, vnic, bn->bd->rx_nr_rings);
> >  }
> > +
> > +void bnge_modify_rss(struct bnge_net *bn, struct ethtool_rxfh_context =
*ctx,
> > +                  struct bnge_rss_ctx *rss_ctx,
> > +                  const struct ethtool_rxfh_param *rxfh)
> > +{
>
> [ ... ]
>
> > +     if (rxfh->indir) {
> > +             u32 i, pad, tbl_size =3D bnge_get_rxfh_indir_size(bd);
> > +             u32 *indir_tbl =3D bd->rss_indir_tbl;
> > +
> > +             if (rss_ctx)
> > +                     indir_tbl =3D ethtool_rxfh_context_indir(ctx);
>
> [Severity: Medium]
> Where does the hardware pick up this per-context table? At this commit,
> bnge_fill_hw_rss_tbl() only handles the ntuple VNIC and the global table:
>
>     if (vnic->flags & BNGE_VNIC_NTUPLE_FLAG)
>         j =3D ethtool_rxfh_indir_default(i, bd->rx_nr_rings);
>     else
>         j =3D bd->rss_indir_tbl[i];
>
> A context VNIC programmed through this path would get the default table,
> not the one written here:
>
>     bnge_setup_vnic()->bnge_hwrm_vnic_rss_cfg()->bnge_fill_hw_rss_tbl()
>
> None of the new helpers has a caller yet. The follow-up patch "bnge: add
> ethtool support to manage RSS contexts" adds BNGE_VNIC_RSSCTX_FLAG, a
> vnic->rss_ctx back-pointer and the matching branch in
> bnge_fill_hw_rss_tbl(). So this does not look reachable at any commit in
> the series.
>
> Could that branch be added together with this helper?
>
> > +             for (i =3D 0; i < tbl_size; i++)
> > +                     indir_tbl[i] =3D rxfh->indir[i];
> > +             pad =3D bd->rss_indir_tbl_entries - tbl_size;
> > +             if (pad)
> > +                     memset(&indir_tbl[i], 0, pad * sizeof(*indir_tbl)=
);
>
> [Severity: Medium]
> When rss_ctx is non-NULL, can this memset() write past the end of the
> context's indirection table?
>
> pad comes from bd->rss_indir_tbl_entries, which is the size of the
> device-global table. ethtool_rxfh_context_indir(ctx) points into the
> buffer that ethtool_rxfh_ctx_alloc() sized as max(indir_size,
> ops->rxfh_indir_space).
>
> In the series this is covered. "bnge: add RXFH ethtool support" sets
> .rxfh_indir_space =3D BNGE_MAX_RSS_TABLE_ENTRIES and .rxfh_priv_size, and
> its only caller passes rss_ctx =3D=3D NULL. "bnge: add ethtool support to
> manage RSS contexts" then changes the check to "if (pad && !rss_ctx)".
>
> Should the !rss_ctx check be part of this helper from the start?
>
> > +     }
> > +}
> > +
> > +void bnge_del_one_rss_ctx(struct bnge_net *bn, struct bnge_rss_ctx *rs=
s_ctx,
> > +                       bool all)
> > +{
> > +     struct bnge_vnic_info *vnic =3D &rss_ctx->vnic;
> > +     int i;
> > +
> > +     bnge_hwrm_vnic_free_one(bn->bd, &rss_ctx->vnic);
> > +     for (i =3D 0; i < BNGE_MAX_CTX_PER_VNIC; i++) {
> > +             if (vnic->fw_rss_cos_lb_ctx[i] !=3D INVALID_HW_RING_ID)
> > +                     bnge_hwrm_vnic_ctx_free_one(bn->bd, vnic, i);
> > +     }
>
> [Severity: Medium]
> What sets the INVALID_HW_RING_ID sentinels for a context VNIC? struct
> bnge_rss_ctx lives in the zeroed ethtool private area. Nothing in this
> patch sets fw_vnic_id or fw_rss_cos_lb_ctx[] to INVALID_HW_RING_ID.
> That means this function could send VNIC_FREE and RSS_COS_LB_CTX_FREE
> for firmware id 0.
>
> vnic_id is also left at 0, which is BNGE_VNIC_DEFAULT. As a result,
> bnge_hwrm_vnic_alloc() called from bnge_hwrm_realloc_rss_ctx_vnic()
> would set VNIC_ALLOC_REQ_FLAGS_DEFAULT for a context VNIC.
>
> Nothing calls these helpers yet, and the problem is fixed later in the
> series. "bnge: add ethtool support to manage RSS contexts" adds
> bnge_init_vnic_mem() and sets
> vnic->vnic_id =3D BNGE_BASE_VNICS + rxfh->rss_context before any HWRM cal=
l.
>
> Could that initialization be done in this patch instead?
>
> [ ... ]
>
> > +void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn)
> > +{
> > +     u32 tpa_flags =3D bn->priv_flags & BNGE_NET_EN_TPA;
> > +     struct ethtool_rxfh_context *ctx;
> > +     unsigned long context;
> > +
> > +     xa_for_each(&bn->netdev->ethtool->rss_ctx, context, ctx) {
> > +             struct bnge_rss_ctx *rss_ctx =3D ethtool_rxfh_context_pri=
v(ctx);
> > +             struct bnge_vnic_info *vnic =3D &rss_ctx->vnic;
> > +
> > +             if (bnge_hwrm_vnic_alloc(bn->bd, vnic, bn->bd->rx_nr_ring=
s) ||
> > +                 bnge_hwrm_vnic_set_tpa(bn->bd, vnic, tpa_flags) ||
> > +                 bnge_setup_vnic(bn, vnic)) {
> > +                     netdev_err(bn->netdev, "Failed to restore RSS ctx=
 %d\n",
> > +                                rss_ctx->index);
> > +                     bnge_del_one_rss_ctx(bn, rss_ctx, true);
> > +                     ethtool_rxfh_context_lost(bn->netdev, rss_ctx->in=
dex);
>
> [Severity: Medium]
> Which lock protects this xarray walk and the erase? On failure,
> ethtool_rxfh_context_lost() calls xa_erase() and kfree() on the context.
> It also warns unless rtnl or dev->ethtool->rss_lock is held:
>
>     WARN_ONCE(!rtnl_is_locked() &&
>               !lockdep_is_held_type(&dev->ethtool->rss_lock, -1),
>               "RSS context lock assertion failed\n");
>
> This loop does not take rss_lock. With request_ops_lock, the caller may
> not hold rtnl either.
>
> There is no caller at this commit. "bnge: add ethtool support to manage
> RSS contexts" wraps the loop in mutex_lock(&bn->netdev->ethtool->rss_lock=
)
> in the same patch that adds the caller in bnge_open_core().
>
> bnge_clear_rss_ctxs() also walks the xarray without rss_lock. That one
> looks fine: it does not erase entries, and its only caller,
> bnge_close_core(), runs under the netdev instance lock.
>
> Would it make sense to add the rss_lock locking here, where
> bnge_hwrm_realloc_rss_ctx_vnic() is introduced?
>
> > +             }
> > +     }
> > +}
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201132011.2705569-1-vikas.gupta%40broadcom.com

--0000000000006686750661f305d0
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIKm2YCtEsd2y
qMdQPvby5gzjMSNWr2JSImzf06XSSJn7MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwNjA4MzczNVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAA5n573+ZY4BegFo30PMuPgAWNIt0UiZ5wvsReswG3rxa6fL
1upadCi+fG9TxjNTDhc7dIAO23IXvzUt6mslsXB87NiRIEQzX6mQK63VXPNlBeQmvU1vxK1278Ep
XCRNCUagAeBMPWtYtc9VNteIhOjXtrxsvAgW8L6376d5VKxsV8JXgQL0e2/wY24umioJMV0Upq0F
iX2l1tpo6dh8byjlKMpVziHWhG298gsEjujmlEpsW642ITTJlvQqN2LoFBUCxfb2X+dFrThvuQ5Z
dw52a4hGUAv56Dc1l5pfpTwlBR2i6kzKHxTOosfRmuRrnP2i54uLFNsfbLgra7VGqBM=
--0000000000006686750661f305d0--
