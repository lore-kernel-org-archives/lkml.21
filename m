Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119940;
	b=h5ZH9KdSOBT0xGl8DKCudsVImGxjpEan4REzHIk8456QPSY9NHZJQf773mPVzXrvjBbj
	 lw352+JQro8vDeUluZRbo6Pf/botkSCzoAbMe13JBbyuMZ3iaOBi4bxJfehWzfbAYsIij
	 /t6zzX7JBDvuUOK6XuhFFAcVYNdgodrARLYXNM2Cs1LX4otd9zM00NyN7CKnGsjAb4dlR
	 XlY/tCFdgssxxMPs82ZQMzgzS2RsQKKEnlkj1Nj96G94cCH4Ot74himWYYwPDd/xkJY79
	 cabgWdPwqOsoPTA8ETz/WAnCDv6nmQvX5XT019Is+J9HifuQ+p5jBY11PrB0DT2BZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119940;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=e3X+J+51ocF04u/06afVnHTpmU8+8lLsiV2dtFT5bTM=;
	b=SDScJUUkIMIDCXlC8CoFqU19bIjZ1Xzf6j83jJREXW7wev5z51qQv811wyhwNvRYjpvl
	 4EpmbZi9nFXyw3u2WtojfpkF6FpqtNjXuvP3Su9wm0YO4Ixzhkm/rye2PV62Hj7RDmlyG
	 QWgQTpp5ZR5akPIgoTsn44CUcUD+7XQFjfsUigmTq2hBKj8W+lzZfqZOPoWwEO3k+DQL2
	 SQHrd2sUu+ltJwun4cv9lZkFJh8gei33Jv0QXSQu5MDusYYX/B1nJhaxmraguDNwNVI3Y
	 9k2rmt7y2RtCn1pf/KkF2uR4GXTyr+gq3azjborqBFuezYjlvJJhc0l8icxZjllmkcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Ce/YkgHq";
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E96606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ce/YkgHq
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdb2893531bso6173493a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:12:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119939; x=1796724739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3X+J+51ocF04u/06afVnHTpmU8+8lLsiV2dtFT5bTM=;
        b=uTLgCs4u48ujGY0yE8eiwlEwdI5jB74fw6U6yyeXw5zTduxgyPmxxr9rnqhNNiaPrz
         gPWOzErriSWSHHtpo88ITycQ8YyxREeSD3F/QJxo1oMrX2R+pj/Eq2vOavlTSpjJWNVg
         XE9DLLtupe+xfg/kbH3dljkh+U5AjS4sgWgdVPC1My+vcfKNlSil+KfFQtjrRUa+xmzG
         nSXm0uf7DXTp95UEz0tbBhfjHvVGDKtn+zTpRQZIOVx3igTtyZoYVQuSzPx27Q4sTE9G
         yUgqxlVuUuxvx3LBhFgvNbA2ywTrtCVc5O5HppQKfAQWOIh+aP2W7jLlyT0LeX1C9/wS
         pw3w==
X-Forwarded-Encrypted: i=1; AL+hErHPX1HeEz9AC3mByiNowrGuI2LXJRwZcdIWe+BqM3Wr0BV5w2RJyDzzfeT5Z9AdUoOm2pChM6X43SIRf4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IZ1bpMFiLkXrPF1H7jAU8rfg2mhwUx44cqgS0PF3nABMN4ehC
	+TABvgCPATzi+BPq1tku3Bo0MILX42fDVtdimfPbroNB2b24uv67uwmmdlx4xbEF9mYCigC83Uu
	EWfz9U2vd9AyghlqWejLzZ3uyeRumUNsCCOTw/4pZAHpgwDL/BwOeOyjF5WMKQgdCBHKwImAiLU
	MzmDBl0LLPtL1+vjwjx/ZQ5J3D64lOjuXPs8fHvQlPew68B1iRhAAQ2F9NEGlvkd6lvQI1sTcrr
	W6PpKC5TdnAPoeEDQ==
X-Gm-Gg: AZFdTZe/dgb/ZnHcw3pPgNs7dMPo+jHjOerQYFC/quEjyvg7dxwAzxtpSdCfMgyefFP
	Eibqq6VM5ql59V23tJ9wPz6a+KIPNetiwpzweOqMI7mrXPsCoQfolylkDt9Fml+SURNH2Q6fYt+
	XKHDupC7h41WjYuPwsE3j8BxdsdWdpyh+ZXXbmmaad0Z+kuqtZKIassRXVB+oG7yvyxJQ1xDkYC
	Z5ytix3AQon7fWyBaTX9HxpQiDjVLT0QzbGTt7bLNgRTkqzDYYrk43tLAo5a8OxoRC8konJCgjc
	VkyHJzFqfQoZ0vvtgPdab0xdL8MEnkxkoMLpGJe+cnGhINzcTDJfURYPcWSxvKdvf6Nw6+/uj8Q
	dtf0cTytiBCG0XsmtDM/yt/kC4AP8ZwOgc90vS9pkOPPFgVqe2Vng9ZJoHQGQTJtxfoiL/9YVAf
	WHcggr48qKVq5Lb9ydq9UnHy7T+TP/kaxhFsWc
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr37861616a91.32.1796119938668;
        Tue, 01 Dec 2026 02:12:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm23703844a91.6.2026.12.01.02.12.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:12:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec8c86fb91so3313356e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796119937; x=1796724737; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3X+J+51ocF04u/06afVnHTpmU8+8lLsiV2dtFT5bTM=;
        b=Ce/YkgHqcbRQmPSRuy4Gt7NeE/+5pgMcgYNYSv5LioBOmxzOS/+W0jicOEDthKIrEh
         R3n2Rvk9bAaIXmuckyarJSoGAJOFeB57Jbyk8psFHjor6O8mB+6/wT2cQO4swaWxhZYn
         u4ydjM2//fxZCiaCaExqc+fCRORHAD+3NhgiY=
X-Forwarded-Encrypted: i=1; AL+hErEIpFjpMYiOL8L8RfdkIwAXm3TEHMLHqGwIvHiFY2ftvgHY92XivvzCyYHErDCbDiVZYfgfF7ZcFckqdcs=@vger.kernel.org
X-Received: by 2002:a05:6122:d91:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5ee8aeb4a46mr23816480e0c.7.1796119937386;
        Tue, 01 Dec 2026 02:12:17 -0800 (PST)
X-Received: by 2002:a05:6122:d91:b0:5ea:b1f5:a657 with SMTP id
 71dfb90a1353d-5ee8aeb4a46mr23816470e0c.7.1796119936922; Tue, 01 Dec 2026
 02:12:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130055736.2306367-11-vikas.gupta@broadcom.com> <179610718694.3146.14417433453170301894@kernel.org>
In-Reply-To: <179610718694.3146.14417433453170301894@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Tue, 1 Dec 2026 15:42:03 +0530
X-Gm-Features: Aa3M54oDViElDfP9_2tCKxVwuT0p_VP_sodREjtRwLvUvN3kJ55pNLkdM0kEF4Q
Message-ID: <CAHLZf_vX7bKfgxv-LeLS6ab9sM7nUMyjR5OgtHDoNjvTMpe4TQ@mail.gmail.com>
Subject: Re: [PATCH net-next v11 10/10] bnge: add cpu_rmap support for IRQ affinity
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000dca90506618fc2ca"

--000000000000dca90506618fc2ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
  I see a valid comment in patch-10 and will send out v12.

Thanks,
Vikas

On Tue, Dec 1, 2026 at 12:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The commit message describes an irq_cpu_rmap_add() design that
>   the patch does not implement.
> - [Low] If one ring's rmap entry cannot be filled in, the driver only
>   warns and keeps aRFS on with that entry left at its default.
> - [Low] bnge_nq0_seed_cpu_rmap() (bnge_netdev.c:2658-2677) takes NQ0's
>   mask from irq_get_affinity_mask(vector), which is=E2=80=A6
>
> --
>
> bnge: add cpu_rmap support for IRQ affinity
>
> When CONFIG_RFS_ACCEL is enabled and ntuple is on, this patch allocates
> a cpu_rmap sized to the RX rings and publishes it in dev->rx_cpu_rmap,
> which turns aRFS on. Per-ring IRQ affinity notifiers update the rmap
> entries, and entry 0 is seeded from the affinity of the persistent NQ0
> vector at open.
>
> > If adding an IRQ to the rmap fails for one ring, aRFS is turned off
> > for all rings, because a later ring would otherwise take the free slot
> > and map to the wrong RX queue.
> >
> > NQ0 is requested at probe, before the rmap exists, and is not one of
> > the open NQs that bnge_request_irq() loops over. Add its vector to the
> > rmap first, so that the index of every vector in the rmap is its RX
> > ring index. Otherwise each vector lands one slot too low, and aRFS
> > steers a flow to the wrong RX queue.
>
> [Severity: Medium]
>
> Do these two paragraphs describe what the patch does?
>
> The driver never calls irq_cpu_rmap_add() or cpu_rmap_add(), so no code
> hands out rmap slots in sequence. Every update passes an explicit index:
>
> bnge_irq_affinity_notify():
>     rc =3D cpu_rmap_update(rmap, irq->ring_nr, mask);
>
> bnge_nq0_seed_cpu_rmap():
>     rc =3D cpu_rmap_update(bn->netdev->rx_cpu_rmap, 0, mask);
>
> With explicit indices, a later ring cannot take a free slot, and no vecto=
r
> can land one slot too low. The NQ0 step only copies NQ0's current affinit=
y
> into entry 0.
>
> The failure behaviour also differs from the description. On failure,
> bnge_register_irq_notifier(), bnge_irq_affinity_notify() and
> bnge_nq0_seed_cpu_rmap() only call netdev_warn(). dev->rx_cpu_rmap stays
> published and BNGE_NET_EN_NTUPLE is not cleared, so aRFS stays on rather
> than being turned off for all rings.
>
> Is this text left over from an earlier version based on irq_cpu_rmap_add(=
)?
> Could the commit message be updated to describe the explicit-index scheme
> and the warn-only failure handling?
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_netdev.c
> > index de7320521a3e0..d336c0f580b6a 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
>
> [ ... ]
>
> > +static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
> > +{
> > +     const struct cpumask *mask;
> > +     unsigned int vector;
> > +     u16 map_idx;
> > +     int rc;
> > +
> > +     map_idx =3D bn->nq0->nq_ring.ring_struct.map_idx;
> > +     vector =3D bn->bd->irq_tbl[map_idx].vector;
> > +     mask =3D irq_get_affinity_mask(vector);
> > +
> > +     mutex_lock(&bn->rmap_lock);
> > +     if (bn->netdev->rx_cpu_rmap && mask) {
> > +             rc =3D cpu_rmap_update(bn->netdev->rx_cpu_rmap, 0, mask);
>
> [Severity: Low]
>
> Can this seed write a stale mask into entry 0?
>
> irq_get_affinity_mask() returns desc->irq_common_data.affinity. It is rea=
d
> here without desc->lock, and any pending affinity move is ignored. The co=
re
> notifier that drives bnge_irq_affinity_notify() for NQ0 uses the pending
> mask instead:
>
> kernel/irq/manage.c:irq_affinity_notify() {
>     ...
>                 if (irq_move_pending(&desc->irq_data))
>                         irq_get_pending(cpumask, desc);
>                 else
>                         cpumask_copy(cpumask, desc->irq_common_data.affin=
ity);
>     ...
> }
>
> On a chip with IRQCHIP_MOVE_DEFERRED, such as x86 PCI MSI without
> interrupt remapping, the following sequence looks possible:
>
>   - NQ0's smp_affinity is changed. irq_set_affinity_locked() only records
>     the new mask as pending and schedules the notify work.
>
>   - bnge_open_core() calls disable_irq(vector0) before bnge_request_irq()=
,
>     so the pending move cannot complete in this window.
>
>   - The NQ0 notify work runs after bnge_setup_interrupts() has published
>     the rmap and writes the new mask into entry 0. Alternatively it ran
>     while the interface was down, when the rmap was NULL, and did nothing=
.
>
>   - bnge_nq0_seed_cpu_rmap() then reads the old live mask and writes it
>     into entry 0.
>
>   - When the move later completes, irq_move_masked_irq() does not
>     schedule the notifier again.
>
> Entry 0 would then stay stale until the next NQ0 affinity change. aRFS
> would steer flows from the old CPUs to RX ring 0 while NQ0 runs on the ne=
w
> CPUs.
>
> > +             if (rc)
> > +                     netdev_warn(bn->netdev,
> > +                                 "aRFS rmap seed failed: %d\n", rc);
> > +     }
> > +     mutex_unlock(&bn->rmap_lock);
> > +}
>
> [ ... ]
>
> > @@ -2590,9 +2746,12 @@ static int bnge_nq_request_irq(struct bnge_net *=
bn, struct bnge_napi *bnapi)
> >               irq->have_cpumask =3D 1;
> >               cpumask_set_cpu(cpumask_local_spread(bnapi->index, numa_n=
ode),
> >                               irq->cpu_mask);
> > -             if (irq_set_affinity_hint(irq->vector, irq->cpu_mask))
> > +             if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask)=
)
> >                       bnge_warn(bd, "Set affinity failed, IRQ =3D %d\n"=
,
> >                                 irq->vector);
> > +     } else {
> > +             bnge_warn(bd, "No affinity hint mask, IRQ =3D %d\n",
> > +                       irq->vector);
> >       }
>
> [Severity: Low]
>
> What happens to this ring's rmap entry when zalloc_cpumask_var() fails?
>
> In that case irq_set_affinity_and_hint() is never called and the notify
> work never runs for this ring, so its rmap entry is never written. But
> bnge_setup_interrupts() has already published dev->rx_cpu_rmap, and
> alloc_cpu_rmap() only sets placeholder values:
>
> lib/cpu_rmap.c:alloc_cpu_rmap() {
>     ...
>         for_each_possible_cpu(cpu) {
>                 rmap->near[cpu].index =3D cpu % size;
>                 rmap->near[cpu].dist =3D CPU_RMAP_DIST_INF;
>         }
>     ...
> }
>
> The same applies when cpu_rmap_update() returns -ENOMEM in
> bnge_irq_affinity_notify() or bnge_nq0_seed_cpu_rmap(), since both only
> warn. A failed irq_set_affinity_notifier() in bnge_register_irq_notifier(=
)
> is handled the same way, although it can only fail for a missing desc or
> an NMI.
>
> Would set_rps_cpu() then keep steering flows by the cpu % size placeholde=
r
> while aRFS stays on? Those RX queues' IRQs may not be near the consuming
> CPU.
>
> This needs CONFIG_CPUMASK_OFFSTACK=3Dy and an allocation failure, and it =
only
> affects steering quality. It does differ from the commit message's
> description that a per-ring failure turns aRFS off.
>
> >       return 0;
> >  }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261130055736.2306367-1-vikas.gupta%40broadcom.com

pw-bot: cr

--000000000000dca90506618fc2ca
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIBaLo14946IK
Kf51gKUNOGdutyfb0ImvEbZB+3il2S8GMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwMTEwMTIxN1owXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAFSzcOThPnYrt8aWfjvBUY4QZG5LA9FF2m4dsRossjKKGhhC
hiKTe6ikBfze2skK8M5YVSDMoxQY3O6JgmbcUV0ddixAdA1Tuels9smyiOCSaSWXbNhNwc9oKrRZ
A2GpR+TD9rtYnGvSqynAXaWIHqarvyXzodS+gGmH8HY9OIkhIjftBeY8erTRGxN/F9IyGFVpTIT3
FU4J2SXrs0W3zoiDY/S0FYy756zKh9Gb3sQjwEyAMFjI31GThUYlyn/YMoJu0wL+LHDQAG+R/bYu
fn7sHX8IBzxgqNPjj/yGKqlfvQSn4i99c0HSiZwcpdxBT6l0szmegI7M6LY3d+kT6V8=
--000000000000dca90506618fc2ca--
