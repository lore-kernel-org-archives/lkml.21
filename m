Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286557;
	b=TjRZSSbNRdGy56PCx9RDyM7tzPmlJQ8I7gXKPZ6p5dqPD2oNP5D/bbWfUpkLah/kEY9F
	 gKFR/228r0w50ipkMZR2Lo+zXniGTnf5d9XOfcsstnuqPwJUKE6jurr0d2IzSVoErta9N
	 Lpxx+/wTYafac40woTS4kLEmUSr34cRuzGkf+E3ANjdGA+whITfW7A27EdpKLMlp1vfbE
	 BNyCogpKydGL+yoUaKHoyBvL01fntxyCwjmlMR95xvWsQzeXsgB4blGFN3gzI4d+IlBCU
	 9VG+ZVo4TqrSgcSt4NOOMaY2eDhFYlhuJ6B3XCrgzSLYLRLouqVcGaU6009OcMTiYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286557;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=syNTwcgxDvlihfyBmgnYuLhHcn8aShX5tJWOYAm7WCM=;
	b=Y7HPvguCI+BnBuPKQCt1OLgS9oFG/mZZqO+L9zKB4NBCEbbxZ1jByENuX782zO3Nbo3V
	 H7M3+0ad3DZ4oikRJ5tRMuNMszMhiC5/k/XLkX6aa6UtvBFkCSflhwTUnestCTReYnVwl
	 uPl3gznFu2f0lAk4CyKS2NiR+NsQ1wXAvPTI9AMu9BBxR+5YZPlcZRSm6r9e1+rRAVay3
	 HoNxO+Fajl9yi36ZZsJm0CM3FHqksI827ep8M3V8uK1uhsZbYxyZPGkPO9tvOBZyijjyl
	 GRtTaq5oGea/ZyFAnWu0/u2fQuvHsYTsUpLc2HUnJA/3EL1UCq0ZL+AzDXkEhqMPqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="H/btniZt";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70F8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A70F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H/btniZt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D079D4E4185B;
	Thu,  3 Dec 2026 08:29:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9B120604ED;
	Thu,  3 Dec 2026 08:29:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E837711EA0AE6;
	Thu, 03 Dec 2026 09:29:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796286553; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=syNTwcgxDvlihfyBmgnYuLhHcn8aShX5tJWOYAm7WCM=;
	b=H/btniZtnQ6pMsOD0Oifc21GZ3e0A3DrZL/vfatOIaHaoa474sbT/yW+Gbx383Eia4HySO
	1V+ioEillMTRyA2x6xYMXFSofPV6CupR4biBftrcEpb1cwBS9V+O719tofIke6zod5zmA5
	XIp+VUFPw5P8032C2QJCzNsBnwGzKvtJxu5LRE5C5oX/fZ4TTmUveZO+Znvh2qSlrKvZCi
	gHzZtQibFh0bC01SJyem8OBxDKz6/fLzS9/KkLVgprWempIGZZ24xXmtQ0ksHp8/l/KbhR
	N8fGDYf6W861gyVX4K+FJWoVN8xtlGrGDnnmcI/6DM5SjBNYfdcZ/szgIIf32w==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 09:29:07 +0100
Message-Id: <DNAYFRWZU3KN.1DOUVH72FOTK5@bootlin.com>
To: "Mark Brown" <broonie@kernel.org>, "Dave Airlie" <airlied@redhat.com>,
 "DRI" <dri-devel@lists.freedesktop.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: linux-next: manual merge of the drm tree with the
 drm-misc-fixes tree
Cc: "Intel Graphics" <intel-gfx@lists.freedesktop.org>, "Linux Kernel
 Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 "Osama Abdelkader" <osama.abdelkader@gmail.com>, "Simona Vetter"
 <simona.vetter@ffwll.ch>, "Stefan Ghetu" <stefan.ghetu@nxp.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>
X-Mailer: aerc 0.22.0
References: <axAaSgBp9AknfglS@sirena.org.uk>
In-Reply-To: <axAaSgBp9AknfglS@sirena.org.uk>
X-Last-TLS-Session-Version: TLSv1.3

Hello Mark,

+Cc drm-misc maintainers (Maarten, Maxime, Thomas)

On Wed Dec 2, 2026 at 2:16 PM CET, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the drm tree got a conflict in:
>
>   drivers/gpu/drm/panel/panel-raydium-rm68200.c
>
> between commit:
>
>   69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")
>
> from the drm-misc-fixes tree and commit:
>
>   9ebe0565cf49d ("drm/panel: Use managed helpers in Novatek and Raydium p=
anels")
>
> from the drm tree.

This has happened already after I pushed to drm-misc-fixes commits
conflicting with drm-misc-next [0].

And just as last time:

 * I am sorry about the annoyance
 * I had used dim following the correct procedure as far as I know it [1]
   to apply the patch
 * I had followed the documented procedure to fix the conflict [2]
 * I'd be happy to know what I should do differently

Additionally I volunteer to fix the process documentation when I know what
to fix.

Otherwise, I guess this is bound to happen again. :(

[0] https://lore.kernel.org/all/abq4YV8QgsmpUoHI@sirena.org.uk/
[1] https://gitlab.freedesktop.org/drm/maintainer-tools/-/blob/94101f796143=
e7be8d3f584123c529498d8eb375/committer/getting-started.rst?anubis_answer=3D=
mango#basic-usage
[2] https://drm.pages.freedesktop.org/maintainer-tools/committer/conflict-r=
esolution.html

> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc drivers/gpu/drm/panel/panel-raydium-rm68200.c
> index cc87f587ca78f,07de94ee45606..0000000000000
> --- a/drivers/gpu/drm/panel/panel-raydium-rm68200.c
> +++ b/drivers/gpu/drm/panel/panel-raydium-rm68200.c
> @@@ -360,14 -343,13 +343,15 @@@ static int rm68200_probe(struct mipi_ds
>   	if (ret)
>   		return ret;
>
>  +	ctx->panel.prepare_prev_first =3D true;
>  +
> - 	drm_panel_add(&ctx->panel);
> + 	ret =3D devm_drm_panel_add(dev, &ctx->panel);
> + 	if (ret)
> + 		return ret;
>
> - 	ret =3D mipi_dsi_attach(dsi);
> + 	ret =3D devm_mipi_dsi_attach(dev, dsi);
>   	if (ret < 0) {
>   		dev_err(dev, "mipi_dsi_attach() failed: %d\n", ret);
> - 		drm_panel_remove(&ctx->panel);
>   		return ret;
>   	}

This resolution looks correct, and I'm pretty sure it's exactly the same I
did and I expect to be in drm-rerere.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
