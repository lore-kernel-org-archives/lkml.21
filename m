Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003253;
	b=PqANpA7WBCpMRoRdvq3KxGU3FuO5bly37ITKLUDxEfuSdw+oG3w9l7e9Nlr1YcX+VxlB
	 bfLkrBfqmbHwNgUNcgWjTL+gu2gxLv36jENtmsfeF2Mv1XSjatPG2K8v//CaGtXmeP7zW
	 jfKfuMxmaeq9bw44/yZUoJg5GV9ct78e6yzolZ6UgzuEVvX+HlNbmdH/nAFR4fPGe+DVY
	 USlUEmWnQT6/4258QANa5GZFW23YLORl4rSVlBQScShXwg9muEyAce2NB89Uf8DGtydo6
	 JjJY0sm6DGJ0U/BN+r7EQdkbHqxTkXXQI1sF7DGPxexXbbbyhmiGz8IRrzHxwXGemRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003253;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=etufQe/jqZkhD5tVHfsfy1U5LLnDRth5+T6nM/W3KmQ=;
	b=C2e53pQo5F13mvbCiCZ0I2fXvPu5kaK6j1XXcnazZWR4l5GSHkWIc+0ePPpuXb/zJxkv
	 p36kIgGxZtmtXXI7uehm3SDEbeXJoQ9Q86pIU+8R413l1I3INIsFMW/5glJLtq7XI0L7l
	 UXURpVepcGnx0RSPCsxYlEDqD7UHXqGQaokcZnwAJs27/GUFflvgphtKieOVQGMI39rVa
	 w0xw5ouGfY2PxC5cducNGt0Qs9qS5pZGttwg8yqIlnkkVdiVCjmWmj+PFpulqSPPJ/aId
	 TXMsFir+iDsmYAr49cdwyYLs0KDpNkJd6k1HCHLCII99PKaUbyoATdcqc5CdLGU7jpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HAA4T4kt;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736CD606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736CD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HAA4T4kt
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cddc250d815so3709479a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:47:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003253; x=1796608053;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=etufQe/jqZkhD5tVHfsfy1U5LLnDRth5+T6nM/W3KmQ=;
        b=zrK01XlQvxNQHdaOvCp4RlT5GuMQkFfkBn0waGULXEy8qeVjHtCetZNMjMQ1ig2S4o
         Homn6ieHf+6kuxkW4ACzUafOPy5lsKjnEKGevynKoZX08hQh+hObK91Yp+p4J9hB6qSo
         VHDQoFEUUhBgDDuzbRre0ny0MS4Z5Gujx4kOba06znChAZ0bXyXTZqz8E0j/xPBYjAx6
         Koy/cLw1529igwhs4kr4+xo9XOuB02Hb2yy3XoYA4Q5YQVwgL3dmFCD118CQx0WGLChE
         QTA6dBNEioJx+kc9RJfkj2QMgMOUly30xbotZHBApr8n2ksY3Eqq4bAQOiY7tf3eMD9P
         Bt3Q==
X-Forwarded-Encrypted: i=1; AL+hErG4FT9k1lw/C/foh6EUI3akMJjwMWYID8Btqi9lFfAHvM2ynwreY8uqUUWVhZgvyTg8QwE5lhrNP5LAMvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kNE3dm3tO0Y/23gEJR4M32i4a/7Rb5wTaDFhVCHkm8X9qnZSi
	PZRt/tAnzdx2Co4QsAhpa/5v1cyc9m5EY61UHOkbAeS/jeK5sr5sfvZ8B9clnqSYsg/QbgtXXbv
	74g81901W95WlEIJ2BLnmpAdj3Ixg89/MiW1VdFE4LTMbN9iK2d6PV/MAGE/wyC1Yo2L1UDmVNj
	4e+pQqnaGlv0Rl2D5kBqm8nBq1EGerNigl6awsT/2aCbVlN23ugj9h35r8fFovvf6sVL/FlHmsu
	1UF1bE5gXdmvF0ueg==
X-Gm-Gg: AZFdTZenejOnNN3I6kPLLd4KqOftHFRh4/aV2Q/3/8hCxm7g69nilm+k2U/3L6pbhMT
	9iHGZCW3ZWbpWYGDNCQv1RDQI2gG+byvC0GtpA/12SaNqj4U23qbL5kRVSbN3Q0zZO5vdER+sfH
	jupoTuSt7hNg/uWQAWLBz5sRcQeCpupaAtH3jHnu4T7nbk4KpGSMdNOI2XYRpDJXJ0dlgmHFkxb
	5pjkXrt9VAoPxvcCrR8fISO2lHtxJw15drLxSQpOunbFP7rerqKvydvlwX8nFwR5FGT0VgCBuW3
	eJbcZFhUw4gXH1px39fak4CGsj+pcaTaDVQSypaxPVwmvV3cP2uCwe4AqYXAhMjx+AOuV8ihI58
	ILSDpzhGkAu3O7aLv9UoZr7laKbz7BnCBfGMuAY+yXxL85cSeYUKeCeegVgiHiocmxqo3kErXLN
	EuyK6HbwJfq89NCDAyZz/s8OvN2ZiXkQSREnES
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr29541848a91.24.1796003252467;
        Sun, 29 Nov 2026 17:47:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm20505019a91.8.2026.11.29.17.47.32
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:47:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eabb3a1bd8so7951296e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796003251; x=1796608051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etufQe/jqZkhD5tVHfsfy1U5LLnDRth5+T6nM/W3KmQ=;
        b=HAA4T4kttkihK4efPID2/vJU978cB6dMNWQZpGQZ1uHBQQKFD4zHJt2KguRZyyx9RD
         bAiL6xxmI7pOPLBIueZ7jGHHu4x73AgWZ3nSL6T5cucG0FM+HCGlrQQqSjsjWp/cXPVY
         TAaCR8Gt+z3DQrd8F2uGdc61aacZePdw+UQbs=
X-Forwarded-Encrypted: i=1; AL+hErG+Itkjoq7Sfhlcy+UvrqIazVLmaXx1gRsdMJjlxH91fdOM8ezhP57YNneG902hDXEA7oFa1XQ3pORr34k=@vger.kernel.org
X-Received: by 2002:a05:6122:2192:b0:5ec:7589:f9e0 with SMTP id 71dfb90a1353d-5ee8af4a3d9mr21162119e0c.11.1796003251412;
        Sun, 29 Nov 2026 17:47:31 -0800 (PST)
X-Received: by 2002:a05:6122:2192:b0:5ec:7589:f9e0 with SMTP id
 71dfb90a1353d-5ee8af4a3d9mr21162115e0c.11.1796003251008; Sun, 29 Nov 2026
 17:47:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125115434.2080590-11-vikas.gupta@broadcom.com> <179595640978.3146.2248814989251776899@kernel.org>
In-Reply-To: <179595640978.3146.2248814989251776899@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Mon, 30 Nov 2026 07:17:19 +0530
X-Gm-Features: Aa3M54qBi5FkvoHQmxA-_vGV-K2FwMBXSoH0GX4BX23ssiXHNNe0mUErxfo2toc
Message-ID: <CAHLZf_tbkX8GWLJjfg2s1R0+1OVLG5uYFpEOQuuPKS2vYCZ9Dg@mail.gmail.com>
Subject: Re: [PATCH net-next v10 10/10] bnge: add cpu_rmap support for IRQ affinity
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000d5f46c066174979b"

--000000000000d5f46c066174979b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
  There is a valid issue (High) in this patch so I will send v11.

Thanks,
Vikas

On Sun, Nov 29, 2026 at 6:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] RX ring 0's slot in the aRFS cpu_rmap is never filled, so aRFS
>   still steers flows on ring 0's CPU to the wrong RX queue.
> - [Medium] The teardown in bnge_free_cpu_rmap() assumes each reader loads
>   rx_cpu_rmap once, but set_rps_cpu() loads it twice.
>
> --
>
> bnge: add cpu_rmap support for IRQ affinity
>
> When CONFIG_RFS_ACCEL and NTUPLE are enabled, this patch allocates a
> cpu_rmap for the RX IRQ vectors, which turns aRFS on for bnge. At open,
> NQ0 (requested at probe) is added to the rmap first, so each vector's
> rmap index matches its RX ring index. If adding an IRQ to the rmap fails,
> aRFS is turned off for all rings.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_netdev.c
> > index de7320521a3e0..b031b3c0af0b4 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
>
> [ ... ]
>
> > @@ -2569,6 +2583,50 @@ static void bnge_nq_free_irq(struct bnge_net *bn=
, struct bnge_napi *bnapi)
> >       irq->requested =3D 0;
> >  }
> >
> > +#ifdef CONFIG_RFS_ACCEL
> > +/* set_rps_cpu() reads rx_cpu_rmap under rcu_read_lock(). Hide the poi=
nter and
> > + * wait for readers that already loaded it before the rmap is freed.
> > + */
> > +static void bnge_free_cpu_rmap(struct bnge_net *bn)
> > +{
> > +     struct cpu_rmap *rmap =3D bn->netdev->rx_cpu_rmap;
> > +
> > +     if (!rmap)
> > +             return;
> > +
> > +     WRITE_ONCE(bn->netdev->rx_cpu_rmap, NULL);
> > +     synchronize_net();
> > +     free_irq_cpu_rmap(rmap);
> > +}
>
> [Severity: Medium]
> Does this sequence give the protection the comment describes?
>
> set_rps_cpu() in net/core/dev.c loads dev->rx_cpu_rmap twice, with two
> separate plain loads:
>
> net/core/dev.c:set_rps_cpu() {
>     ...
>         if (!skb_rx_queue_recorded(skb) || !dev->rx_cpu_rmap ||
>     ...
>         rxq_index =3D cpu_rmap_lookup_index(dev->rx_cpu_rmap, next_cpu);
>     ...
> }
>
> Suppose the WRITE_ONCE(..., NULL) above lands on another CPU between
> those two loads. The reader passes the NULL check, then reloads NULL, and
> cpu_rmap_lookup_index() dereferences a NULL rmap. Because
> synchronize_net() runs after the store, it can't prevent this.
>
> To hit this, a reader has to be in set_rps_cpu() for this netdev while
> bnge_free_cpu_rmap() runs. That can happen from
> bnge_close_core()->bnge_free_irq(), or from the irq_cpu_rmap_add()
> failure path in bnge_nq_add_cpu_rmap().
>
> bnge's own NAPI is already disabled by then. Skbs injected into the
> device with a recorded rx queue can still reach get_rps_cpu(), though.
> One example is a TC bpf_redirect() with BPF_F_INGRESS into bnge, which
> goes through __dev_forward_skb()->netif_rx(). is_skb_forwardable() only
> checks IFF_UP, and __dev_close_many() clears that flag only after
> ndo_stop returns. This also needs RPS/RFS and NTUPLE to be configured,
> and the window is narrow.
>
> The double load is in core code. Would set_rps_cpu() need to read
> rx_cpu_rmap once with READ_ONCE() for this teardown to be safe? If not,
> should the comment here be changed so it doesn't overstate what the
> sequence guarantees?
>
> [ ... ]
>
> > @@ -2616,6 +2678,13 @@ static int bnge_request_irq(struct bnge_net *bn)
> >               netdev_err(bn->netdev, "bnge_setup_interrupts err: %d\n",=
 rc);
> >               return rc;
> >       }
> > +
> > +     /* NQ0 is requested at probe, before the rmap exists, and is not =
one
> > +      * of the open NQs below. Add it first, so that the rmap index of
> > +      * every vector is its RX ring index.
> > +      */
> > +     bnge_nq_add_cpu_rmap(bn, bn->bnapi[0]);
>
> [Severity: High]
> Does RX ring 0's slot in the rmap ever get filled in?
>
> NQ0's vector was bound and given its affinity hint at probe, while
> dev->rx_cpu_rmap was still NULL:
>
> bnge_nq0_init()
>   bnge_nq_request_irq()
>     bnge_nq_add_cpu_rmap()      <- returns early, rmap is NULL
>     request_irq()
>     irq_set_affinity_hint(irq->vector, irq->cpu_mask)
>
> At open, irq_cpu_rmap_add() only calls cpu_rmap_add() and
> irq_set_affinity_notifier(). irq_set_affinity_notifier() installs
> desc->affinity_notify but does not schedule an initial notification.
> irq_set_affinity_locked() schedules one only when the affinity changes.
> So it looks like cpu_rmap_update(rmap, 0, ...) never runs for NQ0.
>
> This also goes against the kernel-doc for irq_cpu_rmap_add():
>
>   Must be called in process context, after the IRQ is allocated but
>   before it is bound with request_irq().
>
> The open NQs avoid this, because bnge_nq_request_irq() adds the notifier
> before it calls irq_set_affinity_hint().
>
> alloc_irq_cpu_rmap() starts every CPU at CPU_RMAP_DIST_INF. When rings
> 1..N-1 get their notifications, NQ0's CPU would therefore be assigned to
> the nearest other ring.
>
> For flows consumed on ring 0's CPU, wouldn't
> set_rps_cpu()->cpu_rmap_lookup_index() then return some ring k !=3D 0?
> bnge_rx_flow_steer() would then program the NTUPLE filter for that other
> ring.
>
> free_irq_cpu_rmap() removes NQ0's notifier at close. That means this
> would happen again on every open, unless something outside the driver
> changes NQ0's affinity (irqbalance, or a write to /proc/irq).
>
> The comment above and the commit message say the NQ0 handling stops aRFS
> from steering flows to the wrong RX queue. The slot order looks right,
> but slot 0 doesn't seem to get populated.
>
> Could NQ0's affinity be applied again after irq_cpu_rmap_add() succeeds?
> One option is to call irq_set_affinity_hint() again for NQ0's vector.
> Another is to seed slot 0 directly with cpu_rmap_update() from the IRQ's
> current affinity.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261125115434.2080590-1-vikas.gupta%40broadcom.com

pw-bot: cr

--000000000000d5f46c066174979b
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIEfNtj7cmXlB
BcY1OoBLFugOsMlnWlAA+Y0OBzIAPO4nMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTEzMDAxNDczMVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBABNOUzvZNy2Sh2LsUUbzYIDBVHtA7E17u6Y2YGTji4BO+UeU
Z3oG3g4gNGsdVCSe6qt4TUcEprV8bzWo6C8kXwouqCIVyXsSs0+kkfcI+EDu5Ma5qf/6YBmHIwBP
EuvujUdgMjLH+t8ZDWzhbMjBbtJGUxNFuzySim8gIOA9XiWs4qg2uuKW3NgZHxH5ThnZVcfp0eG+
UBuWVP6tH2qewJnEfMRstKDD9MV6jxw2oyg23tFoeb/pMv1yont8XQSiEQoWAF0xmzSYqP1TQEgR
a8/KkvoVgTA7r+S8/+GUPi+N5+iLbpmmJ2A5FUFsbczn6kZCrBFYC1fcXrgvxQ1xSk8=
--000000000000d5f46c066174979b--
