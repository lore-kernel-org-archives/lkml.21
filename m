Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560024;
	b=Cb6sSsgg5BMPNKRE+xEODnLEOuEuiY9LitM+dtD3Hn5/Ltfifbpx/7DM74lNPfL8odqh
	 FLheXZca0ms4E9co0E5lcyOyKzKvddi/EIGAysxu9oRau/KwshJt0oporehPO/wniSQWz
	 NOSS3LRN7mVpdH20uyZBP86sJHF72Yo2bmr4q4wQpvezDHW2eKSvraq/xfM6eF3b/dbRo
	 ZCRXpbnzWCJczmi00uNHb7dKCAFD3Bbcy/1vT4LHAmggPhkjtwOymlCxHaukoPjEMGTis
	 5ga490n9MokGqY5Qu6QLpbVB6aFEoqhu0BM9ATxWzwN8gfOg5B8gky6TcNzLAoUpYSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
	b=gjwKO1+pfmwcFrKSDsZOqV4TaopT3/vOS/oxIjMapp/cJ/CMBSlFt929QqW6KzwrjxCC
	 9shDdNOgHF+GkznBHxDI4BlTED8arN3B5Fo1ovYA+lkCHz8Yw7d83V8+CijZOr3Xqtr62
	 Pqwd5T7DltnqELgw4HJYs1Zp2hCZZ860UMDrWod3CtB2xJLSAleOfrmXcBnmaYMqkpE1Y
	 sly5PWI4AlpxNuL26KOVVpHtCXz/Vlsl/1XudcErIhOb7H8+WkkIeKcN7a5Io2HU0cGsW
	 P5GD4zE4/6j/jJzo6mNoaoustcsjuQCLywm+jN38sHjfBOVFCqvHyjmp0ziPMUYYXiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qltThe3D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7FA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qltThe3D
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c24619b19so1991412d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:27:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796560023; cv=none;
        d=google.com; s=arc-20260327;
        b=F0Ti5l3iuBD83EGkfYQ2CQAUUvP/oRSiHWiPD+5R28PwIvn6QeEoKqJ588JzuWaYBB
         JeznjpPpWcLry0alSY9DCDRnGYxpj48/8hLTbIae1MKvHQ49pLb0PkZ0FHtQ6eG12mKL
         KWlBFtjiWXQZceKbeLJCyfofheDvnWMMHadyaAlqi1TzjrpLqr/3/wOil10cmNIEsmzu
         mCeLNU+9woKtF9ZnOxUMKejxswrFRchtwx64UACUmWHZYDctvI8hdYwvTHNGSEa0p01D
         /VbT5nM13lCWWJ44KFym5yor24rZLWqzF8kU+ghwr3Jlc1txb7U684dJelt8euw7JHWA
         ehXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        fh=YmW2s108vsguAWhu6x8kd7u3CTAjcPGiBYM8zsv9608=;
        b=CM89Oqi0CNaIHyjg2NcE59VbcrtcmU/IbuRb2dY95Riv9Qa42Sm97eqLmln5isHrvh
         lujV8UhPD/tqfuF19BayENLJlwEwKxoWKvcmVL8kKgmzkK7F5bU8h8oewYNJensyDaIG
         2f2CPuozqft8i90vjkUh2zJ7p0mllLVLIfBon4eJixzS56z+caW19m6fifLR8zKYfJPS
         APImtveeNnN09LMli5+1oToau9jF/dz2bue581QoSbTRMX9PnZwmQOBhsPJ4ZSX/NQI6
         StQriWOAH00ywnMM4ZcFTxAM6ql07gpk93PfT8HK49RjZ3EXIZm9cSGFhaiaTCs1i4qI
         X8dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796560023; x=1797164823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        b=qltThe3Dff/e/aIqaXwKIdzW+nMnB5bkKCcpR533FKzGssvzvwHlTu0X1o648SiVtO
         hf1g0VyLxfkwXRa1Q2/MHWm36AOHrJys7aNiPwRNkO07ZkzPj1tZKvluLGGf55osZr1s
         h2V6i2nicU2UUxuMjG01Dy79fEt/kLWcGiOeO5h33Lnue8YA5E3IF6usrpqcNncN2Tde
         Es3kskTpdgwlQHC0zjTiEJH84kDrPCvuOmard3KP1IxsrU2w8LplR/xvBozcB70SiAFR
         c+SvgDq4zXgfkqgOTOmZ0OgPyj1MGcHS25hWH19l16RdFxoOnXW9MBqOHh6Rpo7EZNhx
         B3jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560023; x=1797164823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        b=sOAHzXy73PrvdPq6KG1K5WDruuJ6ZFftSL7zNcctpxGhcDO+NI2WpKZwCoEcdqMkQ/
         oBKPL/66SnfB8NhLi18IS+dQdeSduY/WdlmfH3hBCt9n3aAwxQAqVcWWWHJZVnmNAoVd
         aubcnyRZnreivWiFPA7P/CrVH7scp/y1HCbWOKflWaFo/NaqnBIksjT/Eo953cn1ITCy
         zWrcEjZ86QdzYatxAmz0TV3sh9EyCCGqxPsAmeR6gGmtFkDRCD8ytNKJSHUmT3S0I8n/
         F7jsrlvHn1hh9mIcfVo8+owSDBlaaBQDXwXxM6mPBbbzlFFKGRC1P4VA1Ahau2iIdpW5
         /P3A==
X-Forwarded-Encrypted: i=1; AL+hErGXUhqoXky3EZ2ozQbL3tLLetOkJMwSDzgswS9QxmQ9ZfTCG9OYK9nyQgA7gt8D8zFm04++ufoKAAPL2y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWPsLbSS4LtGEMMRb0kSzMO+KcULdf4uyFy8V/RrFjJ+jpStoY
	w4+pdrSw0WVn3qPOW6sx0Vkb2OvFhphZNhWfYvd1h7CE36OrB2N+ptiOOqxL2x2A/txKiYJwxJ1
	QQy8WRdhORSzpQtyEHho9ui3/UUn7ODcEQeO7
X-Gm-Gg: AZFdTZeJpPEk3YkKnKdpwMSN/gAo41+zhaFwTNYIWMw72km18R6UA3hPOFqr5a29Uty
	MXjEu70m18oZ0S/0Ekvxa0DeGpeGYKUY9AKJ4JG2zeCR05N2sWZ4slo0sOwnLmb66ceV2mwIfsa
	jCMrWEA1Z8dA5+5O6DlF06sL4NcghwZJRq9v5RO7DTLjEmUDY6t+ZfqOpLjcM6IvgDOjtlKRvJQ
	XLZa0C6z0gXAHXfJE8qiL7zhEy0fR6n4/VIhFdczvyPZkiMPRtjhx5/GZys2sLws8bheXbTksl4
	Vh9xROLZ5g7F0c1myX6UFI5TSq/QBeyk41hnv52AX7eAu/1Pxe0UgZWFd+e7U7JPcUNDMUZko/E
	q+247VTrjBsdvDEVmCciPr3JIbpquEE3r/VBjQLY=
X-Received: by 2002:a05:690e:1504:b0:67d:b9c2:3d1b with SMTP id
 956f58d0204a3-67f7247c8cfmr3150244d50.59.1796560023268; Sun, 06 Dec 2026
 04:27:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 21:26:52 +0900
X-Gm-Features: Aa3M54qA9U0s4zhlAZKpW1IUziPFy16uJfaAJMf4OO0bSSM5COnBPGWjTA0M8js
Message-ID: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sidong,

On Sun, Dec 6, 2026 at 11:54=E2=80=AFAM Sidong Yang <sidong.yang@furiosa.ai=
> wrote:
>
> rocket_probe() increments rdev->num_cores before rocket_core_init() has
> called drm_sched_init() for that core, and the DRM device is registered
> when the first core probes. An open() during the probe of a later core
> therefore passes an uninitialized scheduler to drm_sched_entity_init().
> That is accepted today, but [1] is going to reject it with -EINVAL.
>
> rocket_job_open() also reads num_cores separately for allocating the
> scheduler list, for filling it and for passing it on, while a probe can
> change it in between.
>
> Count the core once rocket_core_init() has succeeded and read num_cores
> once in rocket_job_open(). A file that is opened while cores are still
> probing only gets the cores that are ready at that time.

IIUC, the root cause is that the DRM device is registered when the
first core probes,
so it is already exposed to userspace while the remaining cores are
still probing.

Could we instead defer the registration until all cores are ready?
That would remove the window for the race altogether,
without needing release/acquire or extra conditions to manage it.

The component framework can be used for this.
Roughly:

current:
        probe(core0) -> drm_dev_register() -> probe(core1) -> probe(core2)

new:
        probe(core0) -> probe(core1) -> probe(core2)
            -> aggregate bind -> drm_dev_register()

--=20
Thanks,
Gyeyoung
