Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546999;
	b=VKBzsjdGnfAtopOJwEXTNoKR6wgF9+6aizg3HFCbw9I/Nv4fjtJDcf5xOigwcHYNvN78
	 2epWELunh2rMHkU0igmn7OZODpK23eJxxe5l8kzzkCVBDnStz9bSy9qpn6YHzL37opqIJ
	 NT+fkCcgunRykg0K+gtUM4OHUHDAiSwBl3CLXooxyIaTo/McK6FQQ5bktpM3DKTLRxx1m
	 TKu2iz5ljQYnClMOyxg313SKmmjkoHerP3iUXlcSwn4Lvm4HxbPswYVW+3zjeF2r71eJr
	 6jkggpUON74ccj3NVKeDtxa9G5ODwQwywQSITOLEzKorAjbkCnpU9CqZy5RFs1JUf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546999;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=qIPuOjAi0Rnpyx6NNDTr1VBSv+HniPWLkT6Xv+zlDjA=;
	b=E0EIxoUMIJ1smBPQRyIJYS5OvwQv2Z8m6zNOkYUo9CoTb2mmh3IgVSKiXbVdLPfqez9/
	 5e2IMve6eKBMKfsZi5ZiKEE2HrQhz6o3yqRXXOxAsW2MgshK1dS926rD0LM5KXf7ZOOp2
	 UKPyprYkC92B3pF/fmvWiD3Tpz4LjoSICA14gZRJJxFoYg+CI5zLXeZt5J+rstp179Z2X
	 39HQDeAX+xfmFWVGVeKdvR1lnvduDXJT0yKVRkYLvAmZkVRCuN2NRUEMolodsVALVaprV
	 XwQVxMSlsL91/4o9YbyWdFS7nGfy8qaS24bhQyhNcJqvTNc1pvBOO4+jeH1g9dMF2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kq9nD2fW;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20914606A33F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20914606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kq9nD2fW
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso1691311a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546997; x=1797151797;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIPuOjAi0Rnpyx6NNDTr1VBSv+HniPWLkT6Xv+zlDjA=;
        b=ziE6cwQQvgZdzxVt9EYzAn61yeogBi5mMbXlJ930ENPOFMJY0/t6Hs1hLtyEtrZkvu
         rdo/Pc+hgF5KdPCszL0LtZB9TbkdlTBRdD8/4rf542Lp+/APRiY8NGIgNsdSygcciOFE
         DCP1yBPj3Gx+msrQ6G5cHuo0XNswAIb7XPrHM3sv8L/2xgwteXr1L3tqW1Eo45QSilkA
         7N2mIBOvA4UoWC0p8x/Wm2iFyYDMXE1SU1gUstUBUTpRz/NnhKElJW4kL8gz5NkfxJtp
         y76fl35yVJEGQrrdPCI/x4FXV57/1E9E+CeXmuneAl5uF4yQb+2OqC29AT1+KAdLhPgU
         5Qgg==
X-Forwarded-Encrypted: i=1; AL+hErFFajcv/6DxCpO1pjjKC+F0bkxURkcBlcEFHjKQTP/QHXefA8RHY2zrUoRYz5nNow9QS/JBa65BMwm4kx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmpWyy6SNMrcKCxL+0BC+F1PifOH4y07/UQBYik+nTURZ0AJqJ
	bRobUnRbE5bhIXLqCchMlsZGViZAn9FR0n0uVlVGGN0wNf5lZj5EJd0B1+vrBABCN3fgir905oZ
	EH1rvEViTkSxKfVJRICwhhy77EDtxVuk3iMtQFXs3lbwB//wBcZsritfrM7749mhc2jNrp688P0
	Zw+s9XQ/Pmfmo3bRfnFoQcsjZ39YTznm4fblxwGYQMJvwwfDyMR/3/JxHZSdJWK0SUFdOcSYNwZ
	audvQAc4sAPtoqG4A==
X-Gm-Gg: AZFdTZfKik9H7lJZEYQF08uRBpHucAxSSfSbqRiLhaeWYcpsbKtyrKzwNIYZPCw9nRe
	x0uZnOmQNws52Bx0VISv4PW3VbvMB2vc2lHnsshPpwrl0ee2B5WmKCPhhlz0mSpcCQ3PU5bA8SX
	F1/SOG0zaXs8TNf2Twtue3znySKE9ZUWqgR0zBmum1qiiACTboO+7U+M3rIP63kt02gc80kvfky
	7m/Fqcf9pG4ogSoN6LLN0Z4UYBm6mFiZ78EJHmARFx6XvUZponue6P/+zQ3Tur3QyaEf8nikVDK
	dOqLo2VijRTdM6Em0Sx2RdfwRLGzIurlk4BST0iuMq5BVZ9T1BpNt82esIlhxZHS1gRBqCG2Cz0
	VFd5opANsxHr6frG/rdNtu/9FnFny3zwYm8IJUBajjbFbfCMb5iRDRm3OV+YiWo3n59Z9XIuYBl
	3v5ZhlOeFyQmGSuRXXerfcDSd2s5wYFA3NDQ==
X-Received: by 2002:a17:90b:2ccb:b0:3b5:35eb:5e98 with SMTP id 98e67ed59e1d1-3b5e053b7d0mr6730712a91.6.1796546997320;
        Sun, 06 Dec 2026 00:49:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm7291342a91.7.2026.12.06.00.49.56
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 00:49:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso346976241.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796546996; x=1797151796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIPuOjAi0Rnpyx6NNDTr1VBSv+HniPWLkT6Xv+zlDjA=;
        b=Kq9nD2fW1ueL2V1RZh5HuvoIHNNiOIE7IdjFuTXi+ka0zvQVGUAuZXIv+818KWyF2Y
         EPfYm3rNy4boJr97DptTq14YqUSdtCVPG3I6P8YdOBwVr/FSgVx7LgvpmS8OfBrLo3Ai
         EngziJzPyQ8WG5vgtpxhEmKu8lxuVOv+nehME=
X-Forwarded-Encrypted: i=1; AL+hErFGmtqjoYO7VjyJrxrHVTOuXigBJPVyIFWwiLf8cJTlupBINDbiTHPdk6d/4tKpuc3cYrn9Z6jXAtVwRRU=@vger.kernel.org
X-Received: by 2002:a05:6102:548b:b0:7cc:2cef:b341 with SMTP id ada2fe7eead31-7daec5712a2mr5525707137.4.1796546996089;
        Sun, 06 Dec 2026 00:49:56 -0800 (PST)
X-Received: by 2002:a05:6102:548b:b0:7cc:2cef:b341 with SMTP id
 ada2fe7eead31-7daec5712a2mr5525701137.4.1796546995596; Sun, 06 Dec 2026
 00:49:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-10-vikas.gupta@broadcom.com> <179648198178.3146.7542356016116033536@kernel.org>
In-Reply-To: <179648198178.3146.7542356016116033536@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 6 Dec 2026 14:19:43 +0530
X-Gm-Features: Aa3M54o29oZCzwNYV8mWSEjDWzPdADsycq64iinQOg_3HxcgctQGDaXkiP2Z7n0
Message-ID: <CAHLZf_ugVzrzLU_uNEEieotNO4aW5sCmjmV4mu1+Db3TiTykFQ@mail.gmail.com>
Subject: Re: [PATCH net-next v12 09/10] bnge: add aRFS flow steering ndo support
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008e0cf40661f3317a"

--0000000000008e0cf40661f3317a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Installed aRFS rules are not revalidated when the L2 filter
>   they were programmed against is recreated or deleted while the=E2=80=A6
> - [Medium] In the expire loop of bnge_cfg_ntp_filters(), the return value
>   of bnge_hwrm_cfa_ntuple_filter_free() is ignored and=E2=80=A6
> - [Low] bnge_cfg_one_usr_fltr() now writes ntp_fltr->l2_key and
>   l2_filter_id under ntp_fltr_lock.
> - [Low] The comment on bnge_net::ntp_fltr_lock still says it "Protects
>   the aRFS/ntuple hash table add and delete".
>
> --
>
> bnge: add aRFS flow steering ndo support
>
> This adds bnge_rx_flow_steer() as the ndo_rx_flow_steer callback. It
> creates aRFS ntuple filters, and bnge_cfg_ntp_filters(), run from sp_task=
,
> programs, retargets and expires them. The ntuple rule matching now
> compares the L2 filter key instead of the firmware L2 filter id.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_filter.c
> > index 639c36d571f24..b7261018216bc 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
>
> [ ... ]
>
> > @@ -643,7 +658,11 @@ static void bnge_cfg_one_usr_fltr(struct bnge_net =
*bn,
> >       if (fltr->type =3D=3D BNGE_FLTR_TYPE_NTUPLE) {
> >               ntp_fltr =3D container_of(fltr, struct bnge_ntuple_filter=
, base);
> >               l2_fltr =3D bn->vnic_info[BNGE_VNIC_DEFAULT].l2_filters[0=
];
> > +             /* bnge_rx_flow_steer() can already run and match this ru=
le */
> > +             spin_lock_bh(&bn->ntp_fltr_lock);
> >               ntp_fltr->l2_filter_id =3D l2_fltr->base.filter_id;
> > +             ntp_fltr->l2_key =3D l2_fltr->l2_key;
> > +             spin_unlock_bh(&bn->ntp_fltr_lock);
>
> [Severity: Low]
> Does ntp_fltr_lock order this write against bnge_rx_flow_steer()?
>
> The first match in bnge_rx_flow_steer() runs under rcu_read_lock() only:
>
> bnge_rx_flow_steer()
>   rcu_read_lock()
>   bnge_lookup_ntp_filter_from_idx()
>     bnge_fltr_match()
>       ether_addr_equal(f1->l2_key.dst_mac_addr,
>                        f2->l2_key.dst_mac_addr) &&
>       f1->l2_key.vlan =3D=3D f2->l2_key.vlan;
>
> Those are plain loads done without ntp_fltr_lock. The lock therefore only
> orders this write against the second match in bnge_insert_ntp_filter().
>
> bnge_open_core() sets BNGE_STATE_OPEN and enables NAPI and interrupts
> before it calls bnge_cfg_usr_fltrs(). RX and aRFS can run while this
> struct copy updates a rule that is already in ntp_fltr_hash_tbl.
>
> If a torn read causes a false miss, bnge_insert_ntp_filter() catches it
> with -EEXIST. A false match returns the user rule's sw_id, and no aRFS
> rule gets installed for that flow.
>
> The impact looks small. Should the comment be corrected and the lockless
> accesses annotated?
>
> [ ... ]
>
> > @@ -716,3 +735,105 @@ void bnge_clear_usr_fltrs(struct bnge_net *bn)
> >               }
> >       }
> >  }
> > +
> > +void bnge_cfg_ntp_filters(struct bnge_net *bn)
> > +{
>
> [ ... ]
>
> > +     list_for_each_entry_safe(fltr, tmp, &install_list, base.list_node=
) {
> > +             list_del_init(&fltr->base.list_node);
> > +             /* The firmware id of the L2 filter changes whenever the =
filter
> > +              * is recreated, so look it up again from the key before
> > +              * programming the rule.
> > +              */
> > +             l2_id =3D bnge_lookup_l2_filter_from_key(bn, &fltr->l2_ke=
y);
>
> [Severity: Medium]
> The L2 id is looked up again only here, for rules on install_list. What
> happens to rules that are already BNGE_FLTR_VALID when their L2 filter is
> recreated or deleted while the interface is up?
>
> In the non-dev_addr branch of bnge_rx_flow_steer(),
> bnge_lookup_l2_filter_from_key() can return a secondary unicast filter
> (vnic->l2_filters[1..]) or a vlan 0 user ETHER_FLOW L2 filter.
>
> On a unicast list change, bnge_set_rx_mode()->bnge_cfg_rx_mode() frees
> all of them in firmware and recreates them with new ids:
>
> bnge_cfg_rx_mode() {
>     ...
>         for (i =3D 1; i < vnic->uc_filter_count; i++) {
>                 struct bnge_l2_filter *fltr =3D vnic->l2_filters[i];
>
>                 if (!fltr)
>                         continue;
>                 bnge_hwrm_l2_filter_free(bd, fltr);
>                 bnge_del_l2_filter_rcu(bn, fltr);
>         }
>     ...
> }
>
> bnge_srxclsrldel() does the same to a user L2 filter, through
> bnge_hwrm_l2_filter_free() and bnge_del_usr_l2_filter().
>
> Neither path touches the ntuple rules that depend on those filters. A
> BNGE_FLTR_VALID aRFS rule keeps a firmware entry built on the freed L2
> context until the flow expires or moves to another queue.
>
> Depending on the firmware, that entry either keeps steering with a stale
> context, or it is removed silently. In the second case, later
> bnge_hwrm_cfa_ntuple_filter_free() calls fail, and the driver state no
> longer matches the hardware.
>
> The new comment on struct bnge_ntuple_filter also says l2_filter_id "is
> reassigned by firmware on every open". The commit message says the id als=
o
> changes "after a unicast address list change".
>
> Should installed rules be revalidated when this happens, or should the
> comment at least describe the limitation?
>
> For reference, bnxt_cfg_rx_mode() also frees the firmware L2 filter while
> ntuple rules hold a refcount on it. That refcount only keeps the software
> struct alive, so the real effect depends on how the firmware treats ntupl=
e
> entries whose L2 context is freed.

Those rules have no NO_AGING and are aged out by rps_may_expire_flow(),
after which aRFS reinstalls them with a fresh id. The teardown uses the rul=
e's
own ntuple_filter_id, not l2_filter_id, so state converges regardless of wh=
ether
 firmware keeps or drops the entry when its L2 context is freed (no
leak in either case).
Persistent user ntuple rules always bind to l2_filters[0] (dev_addr),
which is never
freed mid-up, so they're unaffected.


>
> [ ... ]
>
> > +             hlist_del_init_rcu(&fltr->base.hlist);
> > +             spin_unlock_bh(&bn->ntp_fltr_lock);
> > +
> > +             bnge_hwrm_cfa_ntuple_filter_free(bn->bd, fltr);
> > +             bnge_del_ntp_filter_rcu(bn, fltr);
>
> [Severity: Medium]
> Can this leak the firmware ntuple entry?
>
> bnge_hwrm_cfa_ntuple_filter_free() can fail in bnge_hwrm_req_init() or
> bnge_hwrm_req_send(). On failure it leaves filter_id valid:
>
>         rc =3D bnge_hwrm_req_send(bd, req);
>         if (!rc)
>                 fltr->base.filter_id =3D BNGE_FLTR_ID_INVALID;
>         return rc;
>
> bnge_del_ntp_filter_rcu() then frees the only copy of base.filter_id and
> releases the sw_id. Nothing retries the free.
>
> The firmware entry keeps steering that 5-tuple to the old ring until the
> VNIC is torn down at close. A later aRFS rule for the same flow is either
> programmed next to it or refused as a duplicate. If it is refused, every
> later attempt repeats alloc -> sp_task -> firmware alloc failure ->
> delete.
>
> The update loop above checks the return value of the same call. Should
> the expire path handle a failed free as well?

Yes, on a failed free the firmware entry can be orphaned, but it's bounded
and there's no host-side inconsistency or corruption, so we treat the firmw=
are
free as authoritative and accept the leak on the rare failure.
We will revisit this when we plan to enhance free HWRM return values.

Sashiko's comments were all Medium or Low severity, and after reviewing the=
m,
 we don't plan to respin this series. All Medium comments have been answere=
d.

Thanks,
Vikas

>
> > +     }
> > +#endif
> > +}
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_netdev.c
> > index 44637152b075c..de7320521a3e0 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
>
> [ ... ]
>
> > @@ -3433,6 +3442,146 @@ static int bnge_set_features(struct net_device =
*dev, netdev_features_t features)
> >       return 0;
> >  }
> >
> > +#ifdef CONFIG_RFS_ACCEL
> > +/* Called with ntp_fltr_lock held. Returns true if sp_task must be que=
ued. */
> > +static bool bnge_ntp_fltr_retarget(struct bnge_net *bn,
> > +                                struct bnge_ntuple_filter *fltr,
> > +                                u16 rxq_index, u32 flow_id)
> > +{
> > +     if ((fltr->base.flags & BNGE_ACT_NO_AGING) ||
> > +         READ_ONCE(fltr->base.rxq) =3D=3D rxq_index)
> > +             return false;
> > +
> > +     WRITE_ONCE(fltr->base.rxq, rxq_index);
> > +     WRITE_ONCE(fltr->flow_id, flow_id);
>
> [Severity: Low]
> This isn't a bug, but the comment on bnge_net::ntp_fltr_lock in
> bnge_netdev.h still says:
>
>         /* Protects the aRFS/ntuple hash table add and delete. ...
>
> This patch also uses the lock for per-filter state:
>
>   - rxq and flow_id here
>   - the expire re-check and unlink in bnge_cfg_ntp_filters()
>   - the hlist_unhashed() check in bnge_rx_flow_steer()
>   - the l2_key and l2_filter_id writes in bnge_cfg_one_usr_fltr()
>
> Could the struct comment be updated, so a later change does not write rxq
> or flow_id without holding the lock?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201132011.2705569-1-vikas.gupta%40broadcom.com

--0000000000008e0cf40661f3317a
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEINTfAVbN9lZ7
QT4tvEWG2qOaZF0WoApKb9EgFOmBCXrxMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwNjA4NDk1NlowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBABF3RDNIUj6LnUgyVx1olKiYxWByuMmfTNUKYuOQteIy+xCV
QjD7evW+hR+18P40RbxRdaJDwzmuoA7Ay5Y/O03uws1o0ittWAxQDIUsgcwb82CE70OejcvItt+s
xUH5px6DnId/C5Ru4klAF3NueDg596MgV5uqxRhy6AkJkLmSPLfp9yCc00Gt5JGLtKuZ7PebGzsh
vhEr0jawWkuqTAo5BNkXUdazVbbaFENNlUxgdg2N/O7NaGX0VIRXPwMruRDY6Wkde73XIa+AtR2p
mOqr8tsMDeTP9lj1Pb8jIiCuntkRWrMpNgvXoB7/OKL3EbbhNHQ+PDxGw/djn7ZIJYk=
--0000000000008e0cf40661f3317a--
