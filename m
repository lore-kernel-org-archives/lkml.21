Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083477;
	b=h9GzjZ3/t2483daHr7PCy9mfYZdMMXX2NCOaY7tjHX/X6mm7Dfr5dWif0WFDwiVGSrz5
	 NDwCZW7W6B/6aH0gnJXaT6lgJzN/RC73xyYWKomdw/it8AoB5nEIFDOjE91TkBtMEpWYZ
	 PM1ZBKgH/2BBobzn+jjmXbvuC+25YSEtZhfb6JyFXTnkl3vM8abZyflHoBS7pllWY0E1T
	 LywzPFDdo7VQxw6CDlUgJKgH6/cMDtkfj1y1evVEvPfhoMXhw2Qpz1ob2nL0rzlQxSjs/
	 fcg0u9pVmCBtqOo5q2bzvEESAmDkNFxizC0yQ3Um6IvsdZ/u8jzYpJvrDx1KE/ms6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083477;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
	b=byoeGfM3fHWJogfxOTS17TljSRAM2jPkQgvTf98bZkrVaPtX1RUu9DVj22dgKfF3DLde
	 h1DBkgZv/oQQxzjurunJeM06B2C3VaqgEWkPn8YAO18Try2OGz2rcroECD4de5JnvX5B7
	 Rf8WqPu+58GlKO0VasmlXbrjhU9Paypj8gqviuWKqE0nyM6vj/rNbFGkkDWt0wFYnf9+d
	 h97h4opqmqYuA3YYSUFhetLZtTlu2IC3wxPrprmoHe/+rDZvIPS0rzDCNmkGoiCeomicj
	 SF3EBeCw8KGlymzzmsK7PD6yaWhYVLZ1GSSvH1nVduuVjX9tg2jSeKhgiGu6yI8rp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NTDBAoF3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SXNa2S79;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B91606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NTDBAoF3;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SXNa2S79
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796083475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
	b=NTDBAoF3dmAduyMAPZ0Z66Mw5MFKbbwuUv39bLq1Yb7b5eRCX39RS+2Kx8L8IGvQTrUm1I
	gG9GKYQvronLArhfstNKACoHcYJuowL/4EU2cZiHlqnR11R86Q2ZxuzsnsDpUCodPXfItc
	fj7rtbgsmlziHmgQi3RDFWn4hofKAxA=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-gt4ICfuPPxO2086eIwn_5g-1; Tue, 1 Dec 2026 00:04:33 +0000
X-MC-Unique: gt4ICfuPPxO2086eIwn_5g-1
X-Mimecast-MFC-AGG-ID: gt4ICfuPPxO2086eIwn_5g_1796083473
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c5caceee8so181810731cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796083473; x=1796688273; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
        b=SXNa2S79WuPbZLTzL6t8bT+C6KeF684Q/mo4u0mbgEzLJ1g4PNgrxDXOHmzJRZU1Cg
         XclLrfaPTWP0XeZHFyvI3ktF2cc7HGh3D4u7fIcj5bAoVzpz1PhOKbtcv97BSuOHc8dK
         l2RWlBANjwv9VglCyRDlrmKhX8oZeGqBlYYllIq7h/gRQF7fQ88g17SW5eO5n4r2YdgB
         zfWy6emwRiueeAXHC5aEsm+7nYnufKqZ5L4ymPEtd8syZY2T7sR4Rbnoq0heEfANzvuK
         RN66I51GknqKU6y6CEv6jpwFzHH+fb+9ro0TGTikTdBCrHFRZURsIH3xNBSTTPFnqiu/
         aMbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083473; x=1796688273;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
        b=TG0NXjC/aIFFAsgDyeaGJ/BUUZ7p16uwGXUxx/b/Qr4jQtBWayViQl8RgE4Qys7YwG
         Ek5tmlvYB+RxcNLh5WTTCOiYx0YdoeKGCUGQG9QVSYGeQhw1TiSRkTK4PjmskiWmUvyg
         bdDXLVv1zu3Bqw1u2AkkqmWc693aMzFtjh0TGSCw7LCPcRPBc1h5elIIsvXShkQmPX9D
         0pdYfl7LAGwL6trjcTc0lpG8hyFH84y95dXjl1RQet+pgmH7xmj9XSvcRXlZhKASnlo6
         BDQeKCDeviOd/JV7kpgCdxQZ8gHm25/dCZUZQOU4bJs0byb9wognUVd2dLH4FmtfRjBM
         BXGA==
X-Forwarded-Encrypted: i=1; AL+hErHtHV1EPAu1xz94wxLy+euCqNlkd7myUKN0dCF6ytsk0HEL2lFf+PpxG4OlAED3kIUzBN7J10Qyj14BKYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f/TjsQkRXUtdqZ3e7zjvGWrjBknnrCsHH/75pA7qSJGhK7WEX
	PouVDpS+mT8BAuqwDp8lofle6Qfg5SeEISLPFVPe1N4zjZRGU3yTb3BANc6jlj0hNUvWIgTu0Tt
	60Gj7Xlk5iXZo61S3yCQgmz3mz8nxKXa5XMhamv1t0UM+fgaFvnnqElicxOSY9U/Chw==
X-Gm-Gg: AZFdTZcrgZOBga4va35V3iP8Wv7mWTMAxccHxzrYGMM8uVJL/7RS78BotUIIb1rRQvN
	nTa7SkFAofN2pP/KNr7Tg63WD3fu5lMNGUw1bEGER3hNGOfPVH4V79TSeEGx9gVei1FpWfZUaI0
	cCAlMs5li2/RrcbfWaSkBkLhCBI4kNZCnOBf82S9uIdveb4Cqgj2K2PCr52TpK5MN0UbJ4x1t1P
	8vXxIKnCLWRJ43fGRKjRSveImdmU4skSd8rzYxGuW1omV/tmUFuhKFOCs5gHVjZjlmzaCpzkgQ/
	DeWXPY/Rj/8SgnZmXyAZtzUeiK6acCNSRgUkP8RE7FVOYbBKnbAmQFt0UGEUWiOxY8rQi2q/1t0
	RN+vq2gFni2TRW+cQnPY3YUuX8+ddeA3TQ40Ydpdc3WWa8rgdRKJ9MpV8FCECBQHPIAxmXJhj5/
	E=
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id d75a77b69052e-55d76a8793fmr662219651cf.48.1796083473148;
        Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id d75a77b69052e-55d76a8793fmr662219261cf.48.1796083472658;
        Mon, 30 Nov 2026 16:04:32 -0800 (PST)
Received: from [192.168.5.11] (pool-108-49-8-79.bstnma.east.verizon.net. [108.49.8.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm296016381cf.9.2026.11.30.16.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:04:31 -0800 (PST)
Message-ID: <b428ecca73fe06438bbf676e8ef1176999308fb7.camel@redhat.com>
Subject: Re: [PATCH 1/2] drm/nouveau: Handle NVIF_CONN_TV and fix error
 cleanup in nouveau_connector_create()
From: lyude@redhat.com
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Mon, 30 Nov 2026 19:04:30 -0500
In-Reply-To: <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
	 <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In nouveau_connector_create(), the switch translating nvif connector
> types (nv_connector->conn.info.type) to DCB connector types omits
> NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
> NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
> handles DCB_CONNECTOR_TV_0.
>=20
> Furthermore, the default branch returns NULL without destroying
> nv_connector->conn or freeing nv_connector, whereas both callers
> (nv50_display_create() and nv04_display_create()) check only
> IS_ERR(connector) and immediately dereference connector on NULL.
>=20
> Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, and clean up nv_connector-
> >conn
> and nv_connector before returning ERR_PTR(-EINVAL) in the default
> branch.
>=20
> Found by enabling Clang's -Wswitch-enum on an x86_64 allyesconfig
> build,
> with AI coding assistant help to audit the warning and prepare the
> fix.
> Build-tested with Clang; not runtime-tested on NVIDIA GPU hardware.
>=20
> Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based
> on nvkm info")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 7 ++++++-
> =C2=A01 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> b/drivers/gpu/drm/nouveau/nouveau_connector.c
> index cc3caf8de64b..51580824df36 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -1394,6 +1394,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0
> =C2=A0		switch (nv_connector->conn.info.type) {
> =C2=A0		case NVIF_CONN_VGA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D DCB_C=
ONNECTOR_VGA;
> break;
> +		case NVIF_CONN_TV:
> +			type =3D DCB_CONNECTOR_TV_0;
> +			break;

Make sure that the formatting of patches that you send matches the
formatting of the lines around it

Also, this should be split into two patches.

> =C2=A0		case NVIF_CONN_DVI_I=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_I; break;
> =C2=A0		case NVIF_CONN_DVI_D=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_D; break;
> =C2=A0		case NVIF_CONN_LVDS=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D DCB_CONNEC=
TOR_LVDS;
> break;
> @@ -1403,7 +1406,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0		case NVIF_CONN_HDMI=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_HDMI_0; break;
> =C2=A0		default:
> =C2=A0			WARN_ON(1);
> -			return NULL;
> +			nvif_conn_dtor(&nv_connector->conn);
> +			kfree(nv_connector);
> +			return ERR_PTR(-EINVAL);
> =C2=A0		}
> =C2=A0
> =C2=A0		nv_connector->type =3D type;
