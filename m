Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884099;
	b=ScDnKi/wOC76GWxbLyxQXd0cydesvIWvj+4jxxDxHFuARw8h37dLNLbqijdM0MrvufKm
	 32YYeyaHspMWAVveKe3maa16coNRC9tPMW04FA5jTr70a5N5uNkgL3sVcFcEyh4vZiULh
	 u7cPJmmLiyQ0kUPy989t8i4KKOHNbvPXRDvrEMF/Q4FVhvSQSeRqh5jwh1u9BEx0Roawl
	 TtrSI0egy/BMiQPsV236w/Vj/zbzbwqNd6nlSRT8FHmP+8zlwaSTek1hxWHpmr5e6WgCK
	 50yImDlBtCShtfybtJgtWFuxOJWwymxwgyM4TtgrfvvROgPepWy8jMMtbJeumfYziyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
	b=5UZ2BzFUj6LIO8kQkpB5RXF6a4yX2QNh1scxx8bjzKhueXWxIBYz3FFdSBc3+HMgyxJe
	 JdspesZVuAK5RqdrQMU5C+dVwniXlJrAIoyb1qM2s+a81RuQHYQKh6BcfmA19Dfxbw2wV
	 7uhtw0hmx7iQc8zAysQp5wGoN7YTM0kfS7848q/gFtKNTRaYe3D5NJoIlA88N0CokOn3M
	 4q5wve+e6jym9eUrYPQ81sHycKWZDdsSFhYw84YCfnCcu27NE/I830A3VUCDE84mSV5RE
	 D15zh6B44LqTh4tI8QrP3+h8lhfIApj00Y49julRF18aoSj2cqHsWTvpNtbvBrl7vAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ROSMoQxu;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ACB606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ACB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ROSMoQxu
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-924234c90b7so229426d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1797884097; x=1798488897; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
        b=ROSMoQxu+6b8zavdShiRHALh9TCjV/7pZDSZ1Yf4uk3EuUXzwMPhdP3rXI7UJs4dX1
         eo24NxVHXFX+E7P++RNH4XF15k5tZBwW4h7jYGc5BTfUuZJEVAaB0Oh73+qZnPjLheYJ
         8COOihqjsI2Lol0Ms52fQTp2flpxX7zYT5Io70zhZ3oafle2gX0dQ+fOpkY9DsNLE48P
         VwaVj0nX3kE7XdHX8C+5vW0D9opE9vFVMDrSlhkE6DpNgdtr6gC0rU2STaOCpwgTKXEH
         cxbApwzgGDqhkanRaLcsp7ER+vrZqKQQVcqlewOHHbQ5SVuYIRO5C1XZcJNlyj2ovR48
         Lrqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797884097; x=1798488897;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
        b=sPKgcD92qqCb0qGmwmZfhH/c498NtFu4Z7+gkTS0Al6brk73kkE5VQxyIAwbBetLDh
         R1t/Jin7K61u5uCX2UUnJNhyhleL2PzC0gfxRxTp5hiWnqKQblDX/bxfera8pt6ljsTX
         EDt1qvAwqNg/agOrbXZSYvOM/FtxL33TK9Zsnj/C/XY+NpeGZjjpoWylMkpG56wmEMNQ
         OXTOF7bkCw4o+9aTEg8nCuDE1WNCyA206O2qO0ZZWkONYg8987gSBo1ZV4Z8haY4VWHd
         LHVYKvC/rohpRax1jw9zViwER4yv2aOxl2gVz+21zwTgbqsQlzXfFf2CBj784OiqVebj
         MiDA==
X-Forwarded-Encrypted: i=1; AL+hErF4HxecCMxfphcbMeGpflozfpEAYWghFXtdui/5ospigW35038anQT+Mm9QURMadGNLEJ3NRCEKLt+fbjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLi0WBKsi7G4aQqY4IsWFW089Xhmj0uWAoCI9SW4UcbnJJvdCF
	H2yhAwattNbpm3xmvEKITo9IXKrs0nWMXBDYKt6U/9P/XIBqVCdtsz2YNzXk1E9+UZo=
X-Gm-Gg: AZFdTZcAnwoWB8xNpq0ipSGYCetZi2axPzhCEApWJp6k8aeBNn/tcDR7wcNTj91E9Hi
	AI8juWqqVh2w/MiINx7M+gbRtTOkI3HhZGGcTE2+zyPiqc/wrCGfZyPHPE/rH7ajYvSywNLEfAT
	KpUnPwU9zFI6xHbPo7d7GuN7TjAx+aEXSpcmmX13m5vk/HigJARGvYJ4qfkiWtmmWOWfvXMe7sr
	gzDUg4UPftHyKBHanH1C5g6ygYpDNMUwdkf9nHxbQO64pZ65Ilx22xPICggZqLImL80kR59ZgaS
	T8rfahy9WEfUpaZJ8eO6RxPxqjeOXY0tH5dV0gVjC4YmagHW9A3kO4iPa2RJAKZW26YNdgHeryC
	IrMgKfIFQL52txTFUxTVodS50yId2QvJv6E1VCxTfGZhCma8TTxqOHRBxv8iC9lRrWl1ivPPiyJ
	qv1ZyFJ1IdQuu6hDFuW+BrKaEgAYABgkaj2PPZCGciFfEDG6tvJ5n/LdzPAeoVAXgI++1yMRSsA
	Lhx++t/eAUja4ZmKJ4pkezL4r04Ikwkp0tXx8NP90Il1Xh1iTy3Yxcag82pip6Rvow8qs7WMiuK
	N9DYri+Ilc/bfv1YuoeA1RLXfN26Ly/LA/L3zZWhhlAbqUIYzADIRMRIA9WBtGIffDfTfP0vprN
	C
X-Received: by 2002:a05:6214:d8f:b0:924:9a11:5e2d with SMTP id 6a1803df08f44-9249a115f0fmr36944546d6.31.1797884097597;
        Mon, 21 Dec 2026 12:14:57 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:46a9::c07? ([2606:6d00:11:46a9::c07])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm62353476d6.27.2026.12.21.12.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:14:56 -0800 (PST)
Message-ID: <38f6fd9c9cd1728fe34d1c93d630236b7066c1f5.camel@ndufresne.ca>
Subject: Re: [PATCH] media: coda: destroy vdoa context on coda_open() error
 paths
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>, p.zabel@pengutronix.de, 
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 15:14:55 -0500
In-Reply-To: <20260527022353.2069271-1-lihaoxiang@isrc.iscas.ac.cn>
References: <20260527022353.2069271-1-lihaoxiang@isrc.iscas.ac.cn>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-ra+fcRjzZHzW96tOv+HF"
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-ra+fcRjzZHzW96tOv+HF
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mercredi 27 mai 2026 =C3=A0 10:23 +0800, Haoxiang Li a =C3=A9crit=C2=A0:
> vdoa context is not released in the error path. Call
> vdoa_context_destroy() to do the cleanup.
>=20
> Signed-off-by: Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>

Your patch was missed, feel free to ping when this happens. If you didn't
submit close to a release and it wasn't replied to by the release time, its
good enough delay.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

I'm also adding a fixes tag, I think this one is good match:

Fixes: e7f3c54810350 ("[media] coda: use VDOA for un-tiling custom macroblo=
ck format")


br,
Nicolas

> ---
>  drivers/media/platform/chips-media/coda/coda-common.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/driv=
ers/media/platform/chips-media/coda/coda-common.c
> index 33f712ff8556..bdc597781e6c 100644
> --- a/drivers/media/platform/chips-media/coda/coda-common.c
> +++ b/drivers/media/platform/chips-media/coda/coda-common.c
> @@ -2721,6 +2721,8 @@ static int coda_open(struct file *file)
>  err_clk_enable:
>  =09pm_runtime_put_sync(dev->dev);
>  err_pm_get:
> +=09if (ctx->vdoa)
> +=09=09vdoa_context_destroy(ctx->vdoa);
>  =09v4l2_fh_del(&ctx->fh, file);
>  =09v4l2_fh_exit(&ctx->fh);
>  err_coda_name_init:

--=-ra+fcRjzZHzW96tOv+HF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaymIvwAKCRDZQZRRKWBy
9F4FAP9a5EEth1BYjzE0vo0i0vbNE0R7qZI7Nc4smZWfnlHQlwD+ILT6i357l6ML
cmlhbya6d68V64KWB3Y4n9Ox1nI7ZgU=
=oU4i
-----END PGP SIGNATURE-----

--=-ra+fcRjzZHzW96tOv+HF--
