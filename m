Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657252;
	b=2050oViJw3hoTvF/44EJ06YhnYgEJdFchBSe8Brho4ywA4H09eX88ofij1Px+hwzmt46
	 Hkyo60SlqcOaTqKQHxUHXxDVFnA6ir0SMAmE2larb3m5wdT1z4IpE0+r295+CZwqdyOzc
	 cQFQeIOjX1LsqyNJfv7K5pUneMh5ZGlwMTaFhOzgr1C4LZZ5WSoi01ajDOd7e47652HMG
	 I9zmf/UcKj1kEFZglFfwWJMruOOg9i85Tn0GrJ6xTYl/afohgyok5KFC6WNbK0BVJo8Vm
	 uGOIfHAX0HqRb7K6xoykPI4IZiGGxRzSTfC9YslVLF1mbYcS5nAe4/17R/XYFdMGKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657252;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=ttOlk2lF8BNjj6sL6hRyeLYpHn/6PWjOZ/j1U2Q3oyU=;
	b=R9JlvMyOICNGtMNZ2eTOmzwZnF3DDmkVC4vfU5c/vz8JwcykKko4pJUKt1GSFCWtRCIC
	 YQOP4lqzsyb0khwTRI+kUikXLmBSdCszkg0PWAhekvVxkqeMn6JQG6lf4L5Gzm2NKo69u
	 y4ZMIDFOlVznrMjnB2OwwYZJQs5gKic02WXa3s33/jUdMXudiuvLNGf0AneQpi8nHbRj2
	 P88FwUHiwj8BDUXnt9SgydurjiCqf/OYBaLA2neruEeU0lBqbthzFDBtfnLzhpc8fhcEp
	 rEx65fBb6TSbP2t2mpxYKwvm4M3FUqyNKvSvBXttgXVSs63WVuNQAtDwCoKyn5nQnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HHwJUOYd;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C7C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HHwJUOYd
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-560203069c7so33504631cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657251; x=1798262051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ttOlk2lF8BNjj6sL6hRyeLYpHn/6PWjOZ/j1U2Q3oyU=;
        b=OXGSsyqxhJ1zGaf9moChXj92dSbnAf7dHvue1nLShZ7YZxt4I4/ObF6qr1BxcGLlJO
         IA/k6WIezT+FTj+HVI3Zr7jbDfsB8wqLAjI2Zzyd3wPBOGxs3SQVviBtF25b7x84A9RE
         mNm2IiqQ5MH6iUPo6je1Q6eka84PIACoh0LK+aW34M7TBJ0WBrZiugR6wiD4VqsmA674
         oiKJHQpYc4IafWuh+/QLKxwb3eK0FPD9zRNvw7yb2HkzeoxsUNxEiQ15Kwh94MsxqxfK
         X2jquBYiy0RlJEcaqyu5+/AaVnyE3ycKoQf/DPc26fS4aSTbiNNSaqbvdu2Q8NGSG2gl
         cKOA==
X-Forwarded-Encrypted: i=1; AL+hErErRJMbKNyIOL3HjV38UsB9J/u+4AFi+jZFpQ4vZkmfvTK2xGuxlwJ/QTUqH3wGU8OjZ+5aV8rokjKWiZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERoG5vnjuVmcydsegLEvl0z8oLGp6oCKBThYWF2lkVyeg/6K3q
	t52l3AOkzN9nM0DRdGRzAg//VPg1qMY8OdT1d6dHj16/B3RdR+zmUOM/KnBL4T4qtQX0KgYKCJz
	KOQmCmrNAZRsnIIL2fStxiup+smWdgFMu4Zyq9t5yfMGZLEoQTBEw6OIydy5KrMGuTJvSulxktX
	oVzUzB39S66HxsRuiFZwwDRN/oyd+qf2MO5h2heRONpD+CChKQ503tWTdCsfrARzQt8nve7hrQN
	298HB0Y51lLpluYMA==
X-Gm-Gg: AZFdTZcKklNWXmGGw8/9/YS0DdMGBRVQZvTkkuWClUXaL5VikpQGUb9Ns0xlNhl57hu
	exIlSgTJ4HxKoKbehicxo1XYdDf0npefgh19GFh7hfRTwiO1Q0adKd2yS8WXH8Lb1rB6KSCpdGz
	JaoOtyfOJMDn2Oy52IdacAg2dQ7cicGi778nEsZwL5128c5R20ZdP2NXmq2JvVRaLcuGlPLnTB6
	tA3waUAwMTSFZAs8AUjyDb6qQUVLsbegQbQz/TrIp7MN7kGYp6OdwhZ9CLiZbTBKPiLWQBzAY1b
	rGqOdJyAJ4sldjBsbipA/Wc4gNveJfBnMGDl2pvk7OMoY7+FoVZksbCDO3Ga//DsGPX9Q2fC3Rd
	fTvZY1Akd+6Jcu9q3pZkV01N+ZEr0bsDJ3YdMpmrU84dK0uHr6aTvoTK9d4Bi7Wu22I325ebbr3
	2vCbIgLv7yZJQ/vUjVHfqaZLRFppopD5J23WjnKrn9zrWq
X-Received: by 2002:ac8:5396:0:b0:560:6e88:c96c with SMTP id d75a77b69052e-5606e88ca59mr289691cf.52.1797657251171;
        Fri, 18 Dec 2026 21:14:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a4cbb8fsm121971cf.8.2026.12.18.21.14.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 21:14:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a189df53acso1859425241.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797657250; x=1798262050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttOlk2lF8BNjj6sL6hRyeLYpHn/6PWjOZ/j1U2Q3oyU=;
        b=HHwJUOYdNQED35fPUNeiC8CrFs0m2TsRm7evB0StydmRdXlDeZR+ZXpqKNmemo2YNx
         Qg6HtQfx8VhXpxooMOcFU2EokulYbAdX1lH1nGpcvQeaw9S7unkh4NbxHLrCM+fCeA9j
         72pOtjVP9w2aZD90uELjK1P9PUAyY+JDFwh04=
X-Forwarded-Encrypted: i=1; AL+hErGjOKMXFqzfHHXv9EqiCbViA1TXcHW4ckesth++AyDur7YhXT1suOX0sama722t7OC93wdjocbe1AiHp8M=@vger.kernel.org
X-Received: by 2002:a05:6122:4d85:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1d899dfc5mr239512e0c.8.1797657250438;
        Fri, 18 Dec 2026 21:14:10 -0800 (PST)
X-Received: by 2002:a05:6122:4d85:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1d899dfc5mr239506e0c.8.1797657250081; Fri, 18 Dec 2026
 21:14:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
 <179648197746.3146.17151739096735720714@kernel.org> <CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
 <20261218071859.5672865a@kernel.org>
In-Reply-To: <20261218071859.5672865a@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sat, 19 Dec 2026 10:43:57 +0530
X-Gm-Features: Aa3M54r9zMtLD7UHzNobdYzbj4dMNXZlgFZC8NyDVB9raO2Iigkm66XJ-1Goo_U
Message-ID: <CAHLZf_ticqZP0P8NZx8pW9+YmPkfY-BfwDaSsHNnBSzi=JAByg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
 RSS contexts
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@google.com, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000dbe4c40662f5b18b"

--000000000000dbe4c40662f5b18b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:49=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Sun, 6 Dec 2026 14:08:54 +0530 Vikas Gupta wrote:
> > > > +void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
> > > > +{
> > >
> > > [ ... ]
> > >
> > > > +     if (resize) {
> > > > +             if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size=
)) {
> > > > +                     dev_warn(bd->dev,
> > > > +                              "RSS contexts cannot be resized to %=
u entries\n",
> > > > +                              tbl_size);
> > > > +                     return;
> > > > +             }
> > > > +             ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
> > > > +     }
> > > > +
> > > > +     mutex_lock(&bd->netdev->ethtool->rss_lock);
> > > > +     xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> > > > +             if (!ctx->indir_user_size)
> > > > +                     bnge_set_dflt_rss_indir_tbl(bd, ctx);
> > > > +     }
> > > > +     mutex_unlock(&bd->netdev->ethtool->rss_lock);
> > > >  }
> > >
> > > [Severity: Medium]
> > > Will user space get a stale indirection table in the RSS notification
> > > here?
> > >
> > > ethtool_rxfh_ctxs_resize() sends ETHTOOL_MSG_RSS_NTF for every contex=
t
> > > before it returns. At that point each table has only been resized in
> > > place:
> > >
> > > net/ethtool/common.c:ethtool_rxfh_ctxs_resize() {
> > >     ...
> > >         xa_for_each(&dev->ethtool->rss_ctx, context, ctx) {
> > >                 ethtool_rxfh_resize(ethtool_rxfh_context_indir(ctx),
> > >                                     ctx->indir_size, new_indir_size);
> > >                 ctx->indir_size =3D new_indir_size;
> > >         }
> > >         mutex_unlock(&dev->ethtool->rss_lock);
> > >
> > >         xa_for_each(&dev->ethtool->rss_ctx, context, ctx)
> > >                 ethtool_rss_notify(dev, ETHTOOL_MSG_RSS_NTF, context)=
;
> > > }
> > >
> > > rss_prepare_ctx() copies ethtool_rxfh_context_indir(ctx) into the mes=
sage
> > > when it is built. So listeners receive the table as spread over the o=
ld
> > > ring count.
> > >
> > > The loop after the resize then rewrites the default-table contexts wi=
th
> > > ethtool_rxfh_indir_default(i, bd->rx_nr_rings) and sends no further
> > > notification. bnge_hwrm_realloc_rss_ctx_vnic() programs the hardware =
from
> > > the refilled table, so the last RSS_NTF matches neither the context s=
tate
> > > nor the device.
> > >
> > > For example, if RX rings drop from 100 to 60, the table shrinks from =
128 to
> > > 64 entries. The notified table holds entries 0..63 of the i % 100 spr=
ead,
> > > and entries 60..63 name RX queues that no longer exist.
> > >
> > > bnge_reserve_rings() already follows the opposite order for context 0=
:
> > >
> > >         /* Notify only now, so the notification reports the new ring =
count
> > >          * and the reset indirection table.
> > >          */
> > >         if (indir_lost)
> > >                 ethtool_rxfh_indir_lost(bd->netdev);
> > >
> > > A related case: when the ring count changes but the table size does n=
ot,
> > > no resize happens. The default contexts are then rewritten without an=
y
> > > notification.
> > >
> > > Would it work to refill the default contexts under rss_lock before ca=
lling
> > > ethtool_rxfh_ctxs_resize()? The other option is to send a fresh RSS_N=
TF
> > > after the refill.
> >
> > This isn't something the driver should handle =E2=80=94 it belongs in t=
he generic/core
> >  layer rather than in individual drivers.
>
> Why do you touch the indirection tables of additional contexts in the
> first place? This looks wrong. They can only be correct or lost (latter
> only on fatal / "should never happen" device error).
> The driver should never mess with the indirection tables of extra
> contexts.

Thanks, I agree with your points.

In the in-flight series the runtime firmware reservation is gone =E2=80=94
ring layouts are
validated against a local pool reserved once at probe, so the firmware can =
no
longer grant fewer RX rings than requested on the ethtool -L path:
https://lore.kernel.org/netdev/20261218055227.1230321-1-vikas.gupta@broadco=
m.com/

Please review the series above. On top of that I'll drop the
extra-context resize/refill itself
(bnge_refill_dflt_rss_ctxs() and the ethtool_rxfh_ctxs_resize()/notify path=
),
so the driver only refreshes its own default table and never touches
additional contexts.
If this looks good, I'll post v2 with those changes.

Thanks,
Vikas

--000000000000dbe4c40662f5b18b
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIOj9v3bUf1zy
Yg1CId5UkCT6CHyVKcgdppiQdQ7JR40sMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIxOTA1MTQxMFowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBADH2uAz1J/Q3zEEIWp4SrR1sMsX71bTQErZZo/cO8aMO/Rr5
zE59cPC74gpfS8bxU2f0hbUGXTjaSo918/rz3yN8Hk6J2HCUoCot85HX3YvHyDOxwR3ymtSNoHiL
cdwfZzezStQag/ImLv1sOivYvNeXGc96NRt9ORT2TDsXg7wJPJt09u2GUEmu8YOsDGEGYTuZh1Wh
HMnw7w7u4yxJetD323PtCjC5BD0DhYSJK5enGyLKxU6s5f52vTL3UmkszycDcjOWjF4bGz2CTGSS
ykom96PxZGmFgIo2zegbNRNJ96r6JbWYP1cXYC2hpfYnjjkKRcTOSxHoxElCXL9qYrY=
--000000000000dbe4c40662f5b18b--
