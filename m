Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546350;
	b=wI+BvW97sbCp3S5nHxEvvwBp0okYZ0QQgW2xDIK0w1BhtWpNQe0SHbYOPWd/DOJhbmPN
	 W34pn+m9ugrKPhNWekL9TaVDPKTBBUtDZWhOeks/ErG1aATyzeqXQwp5sNX40vIzHksB0
	 DMDHEYVUnZHs6Me0qBknDPsOL9AQARmtSrNdBCD3uSuKGtVxCR+JE8BhD5I4XLvu0J1Mi
	 o182TpEhZIa6MhRcR7dBV+0Pgucp99+ehEIk+sMUbkZT4DT5H8L6pnpRPApzAPzzc1D97
	 9icCF6GTzCmyQdW6fmAuizhBiAAHge6B5HrZG8vpcAalxEiHlnK3pPdNgwE9oFLKJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546350;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=o0jd49O/rq871pBpAuiykjqLEo5vHE5Kz81rtC/piAs=;
	b=WEQV15eG6OXk03x2mOeHZaoviZ/4sGm8lok1DSoN/3RNcJcEwRGA4a2ZMSjqTHqvl9kj
	 TcQvJO8re8sOp0bMio/2HICflP4Fp+iR4MLDiPe+JLzaho3gi2ci2aAqjeVl+Uhx4lotZ
	 9oq7Govw4VJmCR5IMoFsZuFvjTojUlmof5WT9sI2L65YvEaeYyzPZhLETtqHp19yiEYdT
	 Gd2psf+YUiuK3T3VUQDVqS8TajgpPHjMuMes7hgEknyiresORusXjpnuGS1PxXNRN5aym
	 otRFqRaLyo5UHpZdHa2OXIL77QonlnwSH6m9RkXyvBa4Hk1GKOIXd06JUSB/2Hcwt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aU3f5I+2;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9407606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9407606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aU3f5I+2
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33fb4680717so1509122eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:39:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546349; x=1797151149;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0jd49O/rq871pBpAuiykjqLEo5vHE5Kz81rtC/piAs=;
        b=RlNtPCwtVnl0fHbb3pvzqr21sUO9Slfob/qw8EBhrM1upIpwvSw1V08nnHyD1A1bnS
         n7ak6O9JWrTAeFy8fs0TyGz+AOTqnthC5y56gexrT8m1kpshkwTr0pV57L2m18hcVToN
         wvz6YuS2tXj2GR5+m5nJ6c9mUx01MChNR9GcsKSTXJF2Z1v5oac8HxAzyC0+TmQVmiGj
         RvwHeo1kLZ2LoOyNkP5EljO7in9nLd5Y8whdMC2qGbXCxfppp4QAhsfWpQM10VD1+ywr
         7+q/907ZOOeFsQ5ho79N3Y5kmfMtmuTImFBKhegUKIvNjXB/cVArt9dWgWM+ZGU47SlF
         IzQA==
X-Forwarded-Encrypted: i=1; AL+hErGGkGA+xTQNKa8B1RvaAfNvTLBUNnES375bjhB9Zya1sasxyYgyJMKWov6SwSeKldYD6vaIjVQN/3Ajcs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBFFzPCL4/qZQcZdZIjzY4u075EoCJ6dzO7RY5L3vfU+neFReX
	r1Mw1qaZDmfEFVzr0FStQb5bEGrkDvivD+ge/jkvt97GwzoYs/Cf6yd/+x1+I+yZ++9JNJsEfMF
	R3t180WQmvtc2Ac/AfJBtFG1zmgZpTrEumMZbj2CrcQdjQdI+hGSmKj5i9RjaBU6yRxQo4yNvhJ
	9INCVgTKTHYZ03dMaDs7JcP5qPpuAWaFnT8epqBSopksoRCnyxuCfIfKrZC5S6NcngwsMjbVw1b
	Z2Btj7wYqRe5ZmVvQ==
X-Gm-Gg: AZFdTZcqFUlJYe2Exys1tzPbdwrrSxPv+Ux37pVhbPwxT0X3SQiCtGkIYPTziyoSd3W
	mnQY/GsycD880bqhKFnMep9v8JEvEuUPdqgYd/GDNzwinLB+YwD0ZXc3dWwqGzU0hBCspjcsjLG
	0r3i2i5176U2G6HKUv9N9Ml+a6b11O9t77Q/EVQbm4u0PSTOph5ctW/Y02OigNsn3q9h7aBPXiw
	jJddcdZkdFgVrlGPPq2Vc8ffVZj9I09BtJpeLGGdxTGLGJilH0OAGu2kLuhP9vgHcq559E5zxth
	DViiL8YcfoMRx/SSoGzwDxoyeWR7mQKuqXAdH4qMp/K84XPWMY55CAgJbXbP0jLTbL4gPpCwv2W
	TfFZPO5ZTzWRBqrzoJzQ1Y6B3TOIXwOsI7P/CoJgTpBSSUUYm0pTVrT9MHa9CXeLz6TRUS3dicT
	t32R+1K7dNy4OK/zb7JMPIX0bs3uGTie0qBQ==
X-Received: by 2002:a05:693c:8206:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38752127cacmr8098383eec.17.1796546348347;
        Sun, 06 Dec 2026 00:39:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752172ab1sm1203581eec.7.2026.12.06.00.39.07
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 00:39:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e14fa4868so551595241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796546347; x=1797151147; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0jd49O/rq871pBpAuiykjqLEo5vHE5Kz81rtC/piAs=;
        b=aU3f5I+2+uN8k3kOKXQDog8WJQREopzWB/BzWUrvbCX6Id5G7Ola98blPQUKH3d3WG
         34mnCdZzdv+VJfZW3pfeEjyCdAcQ7sErhXbShA2QEzrbSBx5jBLF6EkhMOMHdBDWH1aq
         1D/XUrydB9zpzYmdDsII5T70otim7Q53ujDtM=
X-Forwarded-Encrypted: i=1; AL+hErEvVlYwsoKPFVXzMTjfi3/XRHkSstCki1p7rFZn2aNbsyiL5D5ZSIM2+LFo8aUu17NESAfpVllFsX3o+Fs=@vger.kernel.org
X-Received: by 2002:a67:e115:0:b0:7da:dbbb:2e37 with SMTP id ada2fe7eead31-7daec7badd1mr4965852137.16.1796546346770;
        Sun, 06 Dec 2026 00:39:06 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7da:dbbb:2e37 with SMTP id
 ada2fe7eead31-7daec7badd1mr4965846137.16.1796546346326; Sun, 06 Dec 2026
 00:39:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com> <179648197746.3146.17151739096735720714@kernel.org>
In-Reply-To: <179648197746.3146.17151739096735720714@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 6 Dec 2026 14:08:54 +0530
X-Gm-Features: Aa3M54pqf7Qt25ncCtw7p6fNh7p_am4J8csxjzuKnmKu_HfYBZeWUHclOKXMcqE
Message-ID: <CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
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
	boundary="000000000000d8b4b00661f30a65"

--000000000000d8b4b00661f30a65
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In bnge_refill_dflt_rss_ctxs()
>   (drivers/net/ethernet/broadcom/bnge/bnge_vnic.c), the driver calls=E2=
=80=A6
>
> --
>
> bnge: add ethtool support to manage RSS contexts
>
> This patch adds create, modify and remove ethtool callbacks for additiona=
l
> RSS contexts. Each context is backed by its own VNIC with its own
> indirection table and hash key. When the RX ring count changes at open,
> contexts with user tables that no longer fit are deleted, and contexts th=
at
> use the default table are resized and refilled.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/n=
et/ethernet/broadcom/bnge/bnge_vnic.c
> > index a44971a7c74d3..7d587290c33ab 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
>
> [ ... ]
>
> > +void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
> > +{
>
> [ ... ]
>
> > +     if (resize) {
> > +             if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size)) {
> > +                     dev_warn(bd->dev,
> > +                              "RSS contexts cannot be resized to %u en=
tries\n",
> > +                              tbl_size);
> > +                     return;
> > +             }
> > +             ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
> > +     }
> > +
> > +     mutex_lock(&bd->netdev->ethtool->rss_lock);
> > +     xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> > +             if (!ctx->indir_user_size)
> > +                     bnge_set_dflt_rss_indir_tbl(bd, ctx);
> > +     }
> > +     mutex_unlock(&bd->netdev->ethtool->rss_lock);
> >  }
>
> [Severity: Medium]
> Will user space get a stale indirection table in the RSS notification
> here?
>
> ethtool_rxfh_ctxs_resize() sends ETHTOOL_MSG_RSS_NTF for every context
> before it returns. At that point each table has only been resized in
> place:
>
> net/ethtool/common.c:ethtool_rxfh_ctxs_resize() {
>     ...
>         xa_for_each(&dev->ethtool->rss_ctx, context, ctx) {
>                 ethtool_rxfh_resize(ethtool_rxfh_context_indir(ctx),
>                                     ctx->indir_size, new_indir_size);
>                 ctx->indir_size =3D new_indir_size;
>         }
>         mutex_unlock(&dev->ethtool->rss_lock);
>
>         xa_for_each(&dev->ethtool->rss_ctx, context, ctx)
>                 ethtool_rss_notify(dev, ETHTOOL_MSG_RSS_NTF, context);
> }
>
> rss_prepare_ctx() copies ethtool_rxfh_context_indir(ctx) into the message
> when it is built. So listeners receive the table as spread over the old
> ring count.
>
> The loop after the resize then rewrites the default-table contexts with
> ethtool_rxfh_indir_default(i, bd->rx_nr_rings) and sends no further
> notification. bnge_hwrm_realloc_rss_ctx_vnic() programs the hardware from
> the refilled table, so the last RSS_NTF matches neither the context state
> nor the device.
>
> For example, if RX rings drop from 100 to 60, the table shrinks from 128 =
to
> 64 entries. The notified table holds entries 0..63 of the i % 100 spread,
> and entries 60..63 name RX queues that no longer exist.
>
> bnge_reserve_rings() already follows the opposite order for context 0:
>
>         /* Notify only now, so the notification reports the new ring coun=
t
>          * and the reset indirection table.
>          */
>         if (indir_lost)
>                 ethtool_rxfh_indir_lost(bd->netdev);
>
> A related case: when the ring count changes but the table size does not,
> no resize happens. The default contexts are then rewritten without any
> notification.
>
> Would it work to refill the default contexts under rss_lock before callin=
g
> ethtool_rxfh_ctxs_resize()? The other option is to send a fresh RSS_NTF
> after the refill.

This isn't something the driver should handle =E2=80=94 it belongs in the g=
eneric/core
 layer rather than in individual drivers.

>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201132011.2705569-1-vikas.gupta%40broadcom.com

--000000000000d8b4b00661f30a65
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
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIKol5X2EFsdm
2uPOk6iELhhU2b+qXdhWKukXnx1l7vvFMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwNjA4MzkwN1owXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAKMbV46Z9+nd+mdjUHSfkxQm0Yqfpg+0gn4xug6awijERSuI
xVRfSq8KTZHQC/xyjYVaGa4edXMSxb465neT1YBQTFgDise5RDFcFbxbFdnQKNsriF3ZCdoAA6C3
stu287b48usGiaOWeBw0nm+UHKAC7EJBdUbZGS9oEWxLQPl9NPbL1Dwn5iNH0n/qPgYG17F9RDBi
Q0qfTmixGeO/P7rR00rrrzM1GupwE57HAyBnTOTIH2fTFRMfkJuLOEj7VdTY1dj71ngHP0zYkcfv
JjRRMCvVYTbf3pXx5Wm0fd4fy+pmFeW0Guo7Vuv46M6pkRRiWKGuHKabWw50zhEQpto=
--000000000000d8b4b00661f30a65--
