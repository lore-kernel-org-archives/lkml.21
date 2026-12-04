Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394597;
	b=OZa9yqwsgfuxc+Wz4GwwMui8XPx7xyYMS692Z1/rUo/bzmVkD+moUsXVkEgZfffMqTLU
	 3SNL8nOhKkEMnaBol1IN+8TUrlPesO7wxq4AyTKLtd93LbOyXGMK0hbKTQ20jh61nHlM3
	 bJVIV01x1125jmY9PbFdpGs5CKGFKqEE0yT/Ty1PjOji+i+bTmfXtooM0Pc0mtnUNKYRq
	 vaevBt8nPD0nfmVl330+a3zXUCb9QfDpNDLIXVrgqRhF67Xm6ReYevVdH5uiZ0HVSSp1J
	 lDUmSe09c4xiWq1hgJ5Cefh7aObg8ds6/deQETOG/X0m8wLPR9KVf2VuGqs9XYhyqUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
	b=PKWsEJFEwxICrRTaGJhNNtkh7hKIQ1UxvH4Q82TwA2PsXLZa1iiSj+2azo7HZZpsO7p1
	 9aV9YQNbmbjU3m6b0/an9KgZckLPtODW3tztQkYlMrItWv0LumkDoVecr17FHRIXvMBm/
	 OSSKdi8q6ghJsqrb+eUueJYlD+vpkOa0gbjuSxSqlgyHQlPjb5/4+4ufCBm76XZOSJ9F8
	 zf+E3MmskDKXhYcZnjtwQlVAan+NgcPKif/g+CNR3Gvj0vfeuM+KXvJXLy4MlVIv4Nu/3
	 O7GUgD+R2Rm19uYBrorTuH7HacUuUAdXD2Wpt8bPAOrbz1o7dqZcetAi+6VyH+F8VQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l828DDpx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED22606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED22606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l828DDpx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so9728795e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394595; x=1796999395; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
        b=l828DDpxuSE/AR/Nb5BYO+4d5HRBredJ2we7xaHrA83ev37SgSpQZGaqe1Xc9Oy8th
         LCU2bXo58JdCTwYn/ZFJpkTMHKdlmlnTLqxkHireKm9lqJ4d94OXXhdGPHAQhhP+HTpX
         iCZQg1rGlFBzIL6wObGij/DDf0rR7+KMVVWqQdbFFo423chCHviBJq2uJ9zpTIY72t8M
         I9+aDbIt1meXLbH2doJU4rpQUHXax62SwgNLuw1SaszL6VRZ425806zLetXBWRIQRegz
         egFuuV2DZwG5eH57TwN8xPlWpA/xr+W+FIlP/VfyGqcWuBOj+g8Z1W6uczsnglvPCMI5
         PLew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394595; x=1796999395;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
        b=vWqoU30YDQsCPgjp1UpMe8nJE3dHlf+AcBwwzXwpmslj8uonQ4nGAU6bt8wtpWwZ6g
         m1d4Wzn1K2RCUK0OZ+3pNtfyFZ3O4FZGn+sMfzXkc1i/bHPeYkaYrH5vRZj/PgyBkneQ
         nv0TtkpUNE4SlrMeq2mQMF/UoOkVE23+ZaR1gaItcvOyIiYHXBXPf0J58XVXq1Vmjn27
         u8cq44EU27tyHGMaqpAtBwdWVP+X5w/5OentLQju86rTbJSqD8B1jwnJfbUTRTTcPMgO
         Sxrngpxv4X4csGODy8+6Bu87TDBY1g0uadLWahghUUMx7CudGVdUmebWg2YLgQO3jQ29
         goFw==
X-Forwarded-Encrypted: i=1; AL+hErHlhlRQrPOf9nWD7mzLH649HAeFCMyLr6eWzvZvvY4+Ve9epE5WIUD817oXQGLl/DR7k6x2u29mpdAKFa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pfzDn2aiAk41SGmqu7L2Y0usWC+Gviz64BhoRkQqZMeeTqCUJ
	eJrIqHAMJgMwXVyDMBFDoY9hlsfRn4DRJWvLHVWmKYD+laQFn/53S9wM
X-Gm-Gg: AZFdTZduKuQo7HdLOcGpt60d8QAhgNyLTTiU3kdF3ERlca5wWNyhQIPuNyr1C5bQWOl
	c+vJdusXBiLADRgF0EB2ulhYefpF7XvkP99ZFSVjEaQnSwfLUDT1loTR+jKnRFhTa6QXb/121H/
	zDDNJXsUpr7myePtTgbcZkqZ0aV9XfrUFNz5PMxRLVaymtp1lJZskJ5IBj3GQj3gMeZgyqD9uPg
	g2pmRE6NsxYsoew4AokiV0cswNAIIEYqlo1TxCVldB3Jt08fiMkHP0FVNA3DapWGuSXIrJaOd9C
	DGKvg67Z3NREyGvK6L2tfI5M85SS8FrfRqBBxLWT2Gmns2GN0A0tB3iTKG0H5dBeuva/jy8Mb4t
	RNExsGQnxiaqG3gA6+260fHFGtzThq0xm0OcSc25VA0mptjeIp/DvOLzwpM/ZdDbZMTU8yfDWt4
	cuzBkBi1+GMfBUo7A3YM+gRwPTiVpftPOWf0EX5mr1cL54YZQbm/OPCAzzAJVm48KtnuIYdhxF+
	0zWkQLM7bho63i52rW9PlRCWIF30HwMjBCV95KKhXXgXhr3wJzbVPwFuavB/VVhZWHot48x0nfx
	jW4+uzhEyPp55FwAOFiXUXnEEz2NJFAKweV10zXkSkkPylaALeiZ5p2opPGfmT/enNzSpep65Bu
	G78h2Z86W8yBOrKrtJlgp
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr39516755e9.18.1796394595258;
        Fri, 04 Dec 2026 06:29:55 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm159475325e9.5.2026.12.04.06.29.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:29:54 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <22852354-3a65-427a-a438-477a1b34d217@gmail.com>
Date: Fri, 4 Dec 2026 14:16:46 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in Conf
To: pavee.zheng@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Ua3ZWw13JMmcXFf2PPVuDoNz"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Ua3ZWw13JMmcXFf2PPVuDoNz
Content-Type: multipart/mixed; boundary="------------vO7wU61wZV54Pvx1zKo5B09v";
 protected-headers="v1"; hp="clear"
Message-ID: <22852354-3a65-427a-a438-477a1b34d217@gmail.com>
Date: Fri, 4 Dec 2026 14:16:46 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in Conf
To: pavee.zheng@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
X-Mozilla-Draft-Info: internal/draft; vcard=0; receipt=0; DSN=0; uuencode=0;
 attachmentreminder=0; deliveryformat=0
X-Identity-Key: id1
Fcc: imap://julianbraha%40gmail.com@imap.gmail.com/INBOX
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>

--------------vO7wU61wZV54Pvx1zKo5B09v
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/4/26 10:26, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
>=20
> Ruff's B006 (mutable-argument-default) lint flags using mutable data
> structures such as {} as default argument values because Python
> evaluates default arguments once at function definition time and shares=

> the same object across all calls, so in-place mutations persist across
> subsequent calls.
>=20
> Conf._run_conf() and Conf._allconfig() both declare extra_env=3D{} and
> mutate extra_env in place:
>=20
> - Conf._allconfig() assigns extra_env['KCONFIG_ALLCONFIG'] when
>   all_config is set. No existing test currently passes a non-None
>   all_config to allyesconfig(), allmodconfig(), allnoconfig(), or
>   alldefconfig(), so this does not trigger a failure today, but a
>   future caller doing so would leave a stale KCONFIG_ALLCONFIG entry
>   in the shared default dictionary for subsequent calls in the same
>   pytest session.
> - Conf._run_conf() assigns extra_env['srctree'], mutating both its
>   default dictionary and caller-owned dictionaries passed via
>   extra_env (such as warn_changed_input in
>   scripts/kconfig/tests/warn_changed_input/__init__.py).
>=20
> As a defensive cleanup and readability improvement, default extra_env
> to None in both methods. In _run_conf(), merge extra_env into the local=

> env dictionary and set env['srctree'] there instead of mutating
> extra_env. In _allconfig(), build a fresh local dictionary copy before
> inserting KCONFIG_ALLCONFIG.
>=20
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------vO7wU61wZV54Pvx1zKo5B09v--

--------------Ua3ZWw13JMmcXFf2PPVuDoNz
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxLLTgUDAAAAAAAKCRDElYPCBXNxIFK+
AP43PrkspYnG2aweoDrJsCpLzVd1J0KgvIXnYUBIjkvssgD/f3Q359GweFYZvzuulSRkLQozS2li
/+kp3qS4Rc1xCAk=
=yfiW
-----END PGP SIGNATURE-----

--------------Ua3ZWw13JMmcXFf2PPVuDoNz--
