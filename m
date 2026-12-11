Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011615;
	b=UgACYcU2SZYEHDl2SL1+hecCsOkdRXPDvno0CLuXCgRzOCit/RDZHQngKB/nq+/K5vHB
	 Gt7KUTYvogIvPT/4zsXQcyDLBr3BDkYhbSJcqkvHvLXIBj7SN/jytsjyJJXlURf69XjY+
	 DLL330eCKlMYLv6qxRpY0mHqrfgiaNq/aYxzYlbIT3HCJa8+F7/MG8i/Si78ADvnKsTpO
	 qsxFVuwC159DWsxh72bHwvkI4wffFn+nYzyRyIrPTeqEE5fCi5/IbgLMrGyMIxyIqTlAH
	 LtRQ6ddZ9gBWw+2bnO5r99G6LRMOtpNAcXxcp33aMjWo2rJsC/2Ed6trh0SEUG0U/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
	b=qy0jJbI722PZ+gHONYsa1kBJgA6K0nOVLODbvHn0n4bhOjMCOQzMdZIX+QtkCZ1sayu2
	 TeGISUQDlPttp+TfWI8XQbtL6ScTVVHduoS4N17Ds93L4aNqjammXib+5+PWoJVpfDa6A
	 thNCMoXzJV3qmsfLQiKCQuq1fw3bD/Gi9Fm73gTq20g1ojCGNr63BaiSEKOX4CaiC2Sj8
	 Q0QG/E0yBMoZTlw7ZfaijIUUeFLkfXBFWzRWJYTXZuqbSOd9zmn6SIZqJfd4oJFA5onUo
	 L2aWIARhBK/dDN6a8siI4DzOu1lFcuzzGYIT8fNHwXvlNyLC6gCKfs1JsxjHSDhi/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECDD606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECDD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso693711a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011615; x=1797616415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=cDPnfvj0H3urhjwjx1qNJQX+GuD9DoFRKGy86DM3p5KJnaeMqyS+E2Seo2ryEkzi6d
         x8hmjsgFjlAu6ayt3hs86I81Da5ZAK07wex2zBidKTEUI7RVhGDHR8JtZm7tPCoqyM9M
         jG/11ZXSpCLMqhqwpncD+ybDUvqiDu3xk1iOnNNJidnPSTM9bci0C6NqhiMQRG4RRRiE
         IDsgMxxXqgcYFgjHhcjT8CbfEd/LqwdJ1jGO8dEC5NbPcBIdS1ZeHXAi66Ywhv+NGjFg
         UrvJw77Nb4xwcAk7PG0VMbaq07Fda7MmdFd2BneD9bI5nX0c6EQi96bcqlpCn2sfYlKH
         +ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011615; x=1797616415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=Pxy6NyarXK8N7Nro2OdEuuKiw0Z1ejJR7QSefWuyCjlI8UpNzxPMBZdhTHSmLauIaV
         23Wj6GGWRufkOJMt//H5PkFZCSh0MW78x8+JDPd9gsqnIkJaRNz5rjO7toBph1I3kw4r
         aYCK3DtqFju9voANdOWGRXWR8wBdakLOUcMq2KX6jKsf3yvptaFtJeXRK1YwzaGw6wpb
         /oci5wp1yxyWxav8oYmJAq5sbpBjopioTrgM0qyA4xXXf1YKBVfKQvsgE1PJTYa+QXqf
         lUGB36shHFjzddM3jccx7jG9T6cFs716yFBYYX9Cd2KoXWD8BW3NZLZyuHBCIZso+YW/
         78RA==
X-Forwarded-Encrypted: i=1; AL+hErGbYzsv3aLUiHYpG657bBHa5WfzW0Mk0ZCo5+8Hl0H6YCD1XtE3sEuReVDAUyo/4n7/fEicH+57vMGl3rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRaLdNygyLD2LDJsUIt9p9irOICbTcdOhGBxP02Sx2VjLxe0vx
	egjhLYET779NSsyxkUX/S1AgwPs94WD7uM3DJIyK66yj//H/hsp0lRcSNg4EFSguuA==
X-Gm-Gg: AZFdTZev2j5A1lEFArFe+F0q6Al19JdVrW2YrjcJv+etJh6+V8XHFHBuj9lTr0ilIcx
	kts/+4VJ6sPDvYDB/I7fDZ6WRawEAipsBCZK/KR3jZUSP2zMm/v1XVnbjoD0aq/1K8jxdVZRjRL
	bchEux42Z4a14u6IUsap6DlRZLS0NZLO+FmTmZ209JnXULyiWNLezt5dMYOxgKDmB0Ri5mRRuMj
	t6KDFb0mKdwbdEE2XvjPy4uDHeJbnrO5o3gpi3sip5X0e5EgWrp+ULaXtN5rdphF80JNmTugNXm
	zosE53gE8wCx6mqDK+TZGS+noju96CZ00zZYQNTCleIYyCrXI1RdAxYkeHFvO2pQSbWHMZGErVA
	pjZnb2hH1Cba8dgqej6Kl77V6Wf6dR6Gp4pIiEr0r04UkUi54q0GggdeJpYlowebpg/jgEcNaDP
	jg65QEsTXAye3m3whd9LQmuwXodyV0mOo2v9ibb2pVxOQQrAwEHlLeD+6xciUK/lWhd1iYo3rW7
	JRvHqp+rnjKnIwPeAC5kPTCv25omZzz4hO4dlsVZAsQpO5Y+iXqDaAGMCWT9EUJY66PWSP5UVWr
	7FNfZx40/dStUBIwZa3n+Y3mThodNWOZvLXRycpG6OJAND+X53CIopXlnkI+O2VIQ4rYVr2LAlW
	nLlwR0+KWoXD6Qfmb5fheMZ6U5JskS8CNk5bNi9f/OTl1E27FUVCLuUyuLmwKfG8iM0kAXJsCzS
	/WLG3W5esLm+Swkgf1xC4hZJjQR60t8IaE9A==
X-Received: by 2002:a17:90b:3809:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b8ba807749mr2822406a91.52.1797011614120;
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf34407csm4653932a91.4.2026.12.11.09.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:32 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 11 Dec 2026 09:53:29 -0800
From: Benson Leung <bleung@chromium.org>
To: luob87709@gmail.com
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Message-ID: <axw4mGoYOKrZbKGq@google.com>
References: <20261209050231.387-1-luob87709@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Xrm8Zne/F/mAZEfk"
Content-Disposition: inline
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>

--Xrm8Zne/F/mAZEfk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Bin,

On Wed, Dec 09, 2026 at 01:02:31PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>=20
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>=20
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>=20
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>=20
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>=20
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>
=20

--Xrm8Zne/F/mAZEfk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxw4mQAKCRBzbaomhzOw
wt1dAPkBctD5Qhxp6UojID+/M3vEGGzJoWGlmhhD4yikcOaSsQEAp0Y+XETFtGtX
K/wGrb09HthgywDziHN1J+IYaLsi2ws=
=uYXN
-----END PGP SIGNATURE-----

--Xrm8Zne/F/mAZEfk--
