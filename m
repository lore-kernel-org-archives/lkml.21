Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971901;
	b=guJ0ex+s8NGhPdGOc5t1YhNBWpjjVtAJyAnKkgRe2gSp7+j4wpFtzsZ/jVSmhw3XA3EN
	 3HQch7WjXw+liA3bs4OXAT9Dp5g+o2POejViznMwlpLlLI7f3UGYu/MX01XBSfmHnsyuA
	 X9E+WRzzUlTrMQ+crvcyfq5PP01SNxIW8NabxyA21Iq3dFSHZ+gYfaSGPhCQj9QUesfcu
	 CyWcWZ0AVNWy/nsNTFan1wZHoo9vrB4emaiZyA4XnfdgqIgEfWUBsrhrVLZMaX6liTqGy
	 5comb2LtBCGAgA3yBtEH7Uzg5mdimU904Y0iTbJQ9qFn4ccK54TYVBAsStatNjAV7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
	b=GhZAsR7y6NFi1FmDRMls9SKQpP22huKANUehzdBuA6To4w4u5aJmI12WeoMR0Jgj/hfb
	 HSA8dI7n/EEr6Ux1zdlRCXU1N8BbQT/yKqLXKjkIMx7ekk1RP85TScOCcye5ZvYTkMtfu
	 5jFCyzPSnmOy/fa4VbmQC1i6Z3Vn6Z3NDQH9jtEz6J3HWFsJdcvfQUm9ST+SkEki95wU7
	 kO9GvDGSq2OUqiHEn4CJHSL6S+GPRZjpv83GTkNXmn4dY8NnkiMvbY7IG5OrOLi8utCzX
	 sr2fROeGCgGKiUTAAbZe9h/eAs9j1QdVQ9AmcUblzUG1YvChLbw66wU7ufIHo/5k2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZgj3pb5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6710E606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6710E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZgj3pb5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso375596eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971900; x=1798576700; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=zZgj3pb5KuRk/5sbamfY+epBY5OLpYFb6D10BsZmS6JXQgh1OlR/itjMPhDWZN+gT2
         ZNdphm0Rd66wcOetINSHGBPu2b+Xz3vgJLFjpq9LabmT8E2PSRWoyMrDlb83zSN4OQyu
         /PeTF3PLRw+MzNc+5XIPDwtvao7WRWj0rcuRyqZn6McH4YtDkV2DwTlkg6hZnQowg55F
         xteKmieqM1JBcsCfEt7a38NwQLN6A6MA9Tjv50gwDumxBVWaKGaDhjWDsSy31t7kZkyx
         IGdPY2nxVVPCcaqxAU2wD+Up32ZpEeuCfYwyQWVI3pt8l2y+B23nMsuqOgaCFfY28Qx4
         1rSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971900; x=1798576700;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=ItGr0DCktsfwP5+rcLHTQy+SY7dlsO/VhdE1UENPB8br2MS6kMIQevSWQWLNjoDY2D
         ZiBzLuPW3c6tmd3zZY5MO6khCPjRshNObd2E3VkalPIBNoLHtoQZV9DAKgKXq9+T6oyh
         BBwT7MgqvBLp/2/w2mhjTIvMJBqyQsths7ihrtobGgzlDZRGAO9Ajtb8HaP3nN9TddNF
         L6HerWx/oRM/dGR4m1cQKktrFELzbFHZJBvd2r44RC2SAq9lC53Cr7M7NivV5FzYAkyS
         83E9AqqWVpaUN7vmnJMzDkhH7vlVibmlt9t6bXSLOLwbsCtwpYFmKY3lHjO5HV1g/9QG
         pyVw==
X-Forwarded-Encrypted: i=1; AL+hErF06oQ1IzH0fUpPfG2LbIx0fXkNctXoXxTg/GMGFZXkWyKGkzHsKALgXEWZ6rj4yWW/5/yRL/hD9UKtJhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLWDUdxbnChYrk4STOsi08udbGRLGvndkglZUpR6fwq0bmuvRr
	a0RolcqySD+azBqXV/z4bDKMegaTTa6qBVm7IdxtXZhFoVMq/ujkPi7YWzDP6HjUxY8rOw==
X-Gm-Gg: AZFdTZflWe9diJQRJBoioA6r7QvscA6KuIygfVGEly5xFQnDnwGgTrzkZeWuWhQsYvM
	GGvdx9hi/8driMo524Jhepf9YmiArAmsituORenEUnGit/tlK4kW5Wiy11m68ZbXN58cb6lH5Mv
	1k3CCW0nabcglbdswOX+SLRMxKpOPt4dHdW48M9TuH7XuPzE3S45BBY72a7OSqqylhvTsLdoXiO
	xm49R8IfszxmdBTL6fJloP5c4DDNzM0JMrXrhmsgLoJ2+Yv3L2FDwFQdi4ci0ioujPdIvipO7bb
	uN0CG0VK9Z/isI42jgcoGpm4YVzn3mY7HhsTjsWD72IF7buFBEw9izG4UD5XE5bU7UEx/iDnd+W
	Af/IQYG/81QMdgQsVU/BEnt3AkQUi6sUQ/m4CGChvUYv3e6VVHJrYOkFpGjZle6aES0OW1ybggX
	YoSCJUulXdcjSX/L+XQnjDcmXEWqv8CauSU0vmdsMEuH74wnOaEdymasEkFnKKO9CvH0TgJBzn+
	Tir+f4cjUhbX/lZN4ikpIKtHEaot0Dg41XMJG3tRt451Xe21j+lldW885KKgh6yJYK37eH0B7yX
	V/Gv9o8l5E6T8F667gRhrX6tKuspjrL0bnydbUS+0hAcHXvkk/bIzPPWADsN
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr4837207eec.5.1797971900262;
        Tue, 22 Dec 2026 12:38:20 -0800 (PST)
Received: from strix.localnet ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm4025860eec.29.2026.12.22.12.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:19 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev,
 Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject:
 Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
References:
 <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <GeX11p9TRk6WFUNHgqnoWg@gmail.com> <20261209065644-GKB92780@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartWn3SnbMFQDC1_4AzPs3wKQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
MIME-Version: 1.0

Hi Yixun,

My apologies for the late reply. I didn't notice the Email even though I wa=
s=20
CC'ed :-( .

Am Mittwoch, 9. Dezember 2026, 09:56:44 Ostafrikanische Zeit schrieb Yixun=
=20
Lan:
> Hi Stefan,
>=20
> On 22:33 Tue 01 Dec     , Stefan D=C3=B6singer wrote:
> > Hi,
> >=20
> > Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb
> > Yixun>=20
> > Lan:
> > > Connect downstream Power Domain consumer with the supplier through
> > > the device link API, So when the pmdomain driver is unloaded or
> > > unbinded,
> > > the consumer can be automatically notified and purged gracefully.
> >=20
> > I ran into the same issue with the zx297520v3 pmdomain driver I submitt=
ed
> > [0].
> No, it's not the same issue..
>=20
> The problem I'm facing is the pmdomain act as a provider and the other
> devices, like GPU, Display as consumer. While your case here is
> parent/child relationship, the pmdomain act as a consumer..

That's the same issue here: pmdomain is an MFD child and acts as a provider=
=20
for USB. My pmdomain is not a consumer of another pmdomain

> Stefan, can you confirm that the patch I submitted here will _NOT_
> solve your problem, I think it's two different issues.

Your patch fixes the issue: With your patch, when I unbind the MFD child fr=
om=20
the pm domain driver, the USB consumer gets unbound too. Without your patch=
,=20
everything seem normal, but the USB controller has a dangling pointer,=20
resulting in a kernel panic:

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# [  287.4849=
64]=20
PM: genpd_remove: unable to remove usb

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# cd ..
root@OpenWrt:/sys/bus/platform/drivers# cd dwc2/
root@OpenWrt:/sys/bus/platform/drivers/dwc2# ls
1500000.usb  bind         module       uevent       unbind
root@OpenWrt:/sys/bus/platform/drivers/dwc2# echo 1500000.usb > unbind=20
[  306.997591] 8<--- cut here ---
[  306.997614] Unable to handle kernel NULL pointer dereference at virtual=
=20
address 00000001 when read
[  306.997626] [00000001] *pgd=3D21ca4835, *pte=3D00000000, *ppte=3D00000000
[  306.997656] Internal error: Oops: 17 [#1] ARM

With your patch:
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
[  561.127383] nfs: server 192.168.5.4 not responding, still trying
[  561.127607] nfs: server 192.168.5.4 not responding, still trying
[  579.367333] nfs: server 192.168.5.4 not responding, still trying

The device chain gets unwound correctly: USB gets unbound, then the pm doma=
in=20
driver, and genpd_remove doesn't complain.

The device de facto crashes because I booted it via nfsroot through the USB=
=20
network connection. But the pmdomain provider/consumer relation worked=20
correctly.

Cheers,
Stefan

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsq330bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiMQ0P/A5OwWXl3u8GZg57WQc1
paiQAzNd9mb7LGSTEIda4IEsAAzw6CoQxMPoaP/3aYOB7aetwQFkh3CNIkja+4k9
Y+rY0AUq7/onoYYg3ODAeR8j7dqiuYFmnt0O+qc4qfyaztekARPkN66ExMsz+04h
vbr3Qq2ty/MOWFrGbv/Uu16mudLxD2cWLAzsvqiX03Jh8XLHRJnQq73dTJ/kZakq
dyyIgWnx58wgA+PBeZOJpa7kR2N7IrumHgYYhbxcM0uiW6JIuG8zu/7yH4lzWxKJ
rUzctb55Ucbugy8p5bXrmTTlrXmr+yeEuH+Pv491hqS0jWkIPBMGhTOGnaQ2AtuT
8YRLSozPTPSVOBAk00LSP2z4QRD1OEibgapAmc2R8wEVCYtbVtD7VUq2LERgXWBI
Qv/vY7cBvnpJTguz3Vv0HUJpmNWAXQYSjJlBNr8Wndir0mMDMLgbq7e3VThG2y/m
7cCSjM8Tx6/l/5G3LF8omPWuK0UuSDk2mnukWzhZKVeJYq8l4KqqNoE7BedOMo7/
9YcGr36+zVZ9wshvhchtLXKjGHSZ7b1h48WX61o+CaptmaNjUP+TR2zcG9G1E8Vt
/gt/VosjxqjsUqH3dxbl5rpeNjrHYZRqDXrP3gKGM5U3zE2jg9PXQLPzsL4ZEIHs
bTNCb8g+cSywaXhapiwDPwe4
=61/R
-----END PGP SIGNATURE-----

--nextPartWn3SnbMFQDC1_4AzPs3wKQ--



