Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593567;
	b=CV5eYL2qPDKm5WiOEh0ATXB3z2mj8N1QuJxX7rUHM7+3hYyn0f/Tp+lOHwkx9/7M6WnY
	 9GnAesNsPSptcETHaYZulrMj276b5d2ulHpv3uycYlcROGm5dHL6CLT4g/taVpEeIgpe6
	 9u38PyhjD9lf48BoB8Jo4nLtOYrgvhGiG8c+93o2D65ph4+FZ8P/tpYNKzp1b55YfnFYI
	 M5AcBdNuestY4uDJgMgSkwkl22hoUsRvTdrq6W9lrBB59FgqXGJZQ4DVyLcknluufjFEA
	 36hmNRV+JQ4++usTN7G4Pmex9g4htCH6x6rgF+2M53ddllg6vpImACK6hk8EWO4pvJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
	b=fslr/zm7ni+5S189sCzqIseV3uA9KYyhtizTLkyWKYR8gjo+ZkYQ/OHUNLoJ7PCURLo0
	 bimQ37SHhXpTKPR9QaEyfrvpVRL3sCJ98pPdXKO/95BqJXS4w+pexr5zBQovLaZm5zbKI
	 DwWfqa2kfBh8wCfjscUBXvphe8XBLY33Vl4OuWccAUlq8uJvQGKbzh0/0quovr6QBCN6f
	 EtH+l3MZXdDXg014/3hBQqlqS/rSiVIpAYrLcC4KeSU8/h2Hj7mJhEBjNdjI/Mbw8u5ms
	 siql9GJAYWSaSLKkA2PYiUEKFRTlEr4Ic0l8xTvRQK9O/GA3VTvdryUoBVlnNy4U0Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9heURfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF6E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF6E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9heURfp
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3243683c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:46:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796593566; cv=none;
        d=google.com; s=arc-20260327;
        b=r7fLG9/SU1i7NfWnCdZjyZOWNDH9gro0VqD5NvdKHJeXoX9SV4m+Fva0vrt85YQV4v
         yrJ6wt+bnd6wHs7+7yAdkVhEIVWYiSGHrHJNMD5QJMnt8GslmK4Qc4WERVSWonR2umIC
         EkJXS2U+38DOOgvTA0K7OXKes23tz+LMrsOOSEo7+ilhVffMavi+azyp49SZRhRkkOj4
         OBYNo9dcrT4JrrrN59P/AbG9V5PWAG9inaupa6MESpTkjv4eC27JG4AtU1uuEceGSjJB
         Do9Zz7l/q7W13L6jlb6b5IlzgSARS2z81J9ujlEvjtgGvcS0J+YHof9wl5Q1H/P2dHR8
         ZFAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        fh=3maVFiWBgiFY1eG8YpTllsyh30QlHu4OeDBncgKv9P0=;
        b=f3PK5i4hti8ff9NAfubAKtCGaxgthu4/YE56f4N+iS5SVl8oQsJa31TnR1I72mj/MO
         IbdMN17Xo+iROSD8gjcPrQoIsRyd7FVQtc3RBByJAKxNxJSUnO0FHVtG2r5C+PbxWE6X
         m32ycnSntKSiTfMv7su4iI+bedilh4yTaA+OVczU08sysc75gOdMnI4DHxj4L2i5ZlGK
         VDJ8+6uBCqDz9Lgf4H8LcxGohAc5Rnf+/Udf6PqDsZ8UqpLNveSE2EY+kFhDx4Se10+Z
         lhr+jT0XVRT9QobvBrM2glcOYGoR7+jmcDiG+eigXMRbCwmZy7L2cI1yM5fGVkq/BK1X
         +Y6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593566; x=1797198366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        b=r9heURfppWeRyjQlE4Y0PE7QaPASWwHRRCUXdDEqZqwVBdTdBNXGAPvqjTgjocdXze
         6cGVFzdZUF4Xw8fc/6OPqStuEvgMk/mUXdwWd0SMZUYmjG0SchjW+fjI7KeJEQtk/NlM
         4uYyY5xPje+0iTeGNvX6L3AREyGBuj5uj/aM/Gxhs1f1T4IYeSg42O9tT6bd46ep7ynO
         9Y1huI5hWWbENSyiCTOCT/ofKXPwaklMMvThh6j1W0Lf/0UKCPbnf4xZBEQvtCeExuM9
         ++BQ7YX/kSlPuZLbEFBSeEyXoe37503Jliobn0vlnnaRnmPKWUGaJ1GAmaxlxfGEonKl
         nn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593566; x=1797198366;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzHmzdY+u8qp259/hnpaTfRj45ET6hWaP0TNC77WjQs=;
        b=czbmZwYYcpwZY94eW8w4R6HaOuBbXxX3p25Q3js5eQtDZGWua3o1f8s8TAMJ9TSNwm
         vDw3mdyLZyboAWw7BK8Q2WtCp9e3fAmVmWE99FXzIeRS0vMXU825NH5vEmbmeR5drXnz
         BIaZ2SWxMW1eHlzDEnB2g1YDTv0heIpayLzRXwUVg0LI5/VRK+brqdfTsie02zplCuRR
         M9IL8KMwzfrrwOQMi+mIRDPnT3jNMfK6aGmeO44uqQV4LW4cNdXjLu7jwHmYnVLb8T/v
         QuZMXoMRrIJ/x8BQLFSJwyFOfe3irBR0zAbyWP8uzkQ9bb78topbZY3KZkZ8aggEAzWo
         LIKA==
X-Forwarded-Encrypted: i=1; AL+hErHnossVxQuM+WhsHCF9RWc5AUxNJd4MRkSa7eRi4V3DH6E2+wrCbhoId5EdsWpMyACz9DsvPHbG3bASmZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jk5CYyPsOBHNm09A1NLRUdrmtynf2dJUZ7Zq7XZRqpteSM21+
	s5pepxSNklb1cFVMxhOzrmz+/jeeL5WxEeyo6zDh4QSIwjP2GgPTplr/5cgf1ZJuxQq3KnrMjwD
	wa9bqsjArcBEgEWnN8Z7btPcHGvofCCw=
X-Gm-Gg: AZFdTZcgZtZjHEsijZSxzlmRPHp3cCM00257+doPP0aEChkdGU04yI316DzYB0FUmRz
	NrRLCikXEGDyMRigpXtr5l1svzR6+YsW1o/8LzrFDRQQerhf2o8v+ZRp0UFL+h8fqqVpVr5B8tf
	s7eYi5akKGfWrY6jrXQnj4AJv4a79lY2ccljcK5sBNaeGsv/AyTzd/gEGkMc+F4rFuL+iXEdkRd
	okAERxTVExLYm0bBEhkv1fUFHb0T/6mjo3MqXDcpkgH1rV8+R6NmcGiBq4wf6R8jSrBb8LYXZTv
	ooE7HgGoZc/50QICLfSE8vlygl8GkPyq+sZHF46RUZB/pCV8hksoGd3yRoPtQE0Brg3wl/3Yxjv
	eu1x/6Bp+e+W40jrN8uiCcgHuclIk8eshOnTl19vSult1PCJwNQx6NCRVSjGdC/gEpKuIMEPvmJ
	zJ2rnRbkbDopc632BDpeZrAvOM0b9E
X-Received: by 2002:a05:7022:ea4e:b0:1a9:cad6:5b58 with SMTP id
 a92af1059eb24-1b5d7270c99mr7801054c88.39.1796593566005; Sun, 06 Dec 2026
 13:46:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203113106.n3lyAHPh-lkp@intel.com>
In-Reply-To: <20261203113106.n3lyAHPh-lkp@intel.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sun, 6 Dec 2026 22:45:54 +0100
X-Gm-Features: Aa3M54qfmRpV1y_XtBU9sf9iMzGgBCHr1-7PVLecMjjgkCjnslT52IIB5BcgmDU
Message-ID: <CAGudoHFLsd-4KaJReBSUo3xObNnn7Gps_WiaC7SUVGMxNteO6Q@mail.gmail.com>
Subject: Re: kernel/time/namespace.c:481:10: sparse: sparse: Initializer entry
 defined twice
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:33=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: c0aac5975bafc86f6817b14e9f71dcb5064a9183 ns: pad refcount
> date:   12 months ago
> config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/ar=
chive/20261203/20261203113106.n3lyAHPh-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261203/20261203113106.n3lyAHPh-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: c0aac5975baf ("ns: pad refcount")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203113106.n3lyAHPh-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> kernel/time/namespace.c:481:10: sparse: sparse: Initializer entry defi=
ned twice
>    kernel/time/namespace.c:483:10: sparse:   also defined here
>
> vim +481 kernel/time/namespace.c
>
> 769071ac9f20b6 Andrei Vagin      2019-11-12  479
> 769071ac9f20b6 Andrei Vagin      2019-11-12  480  struct time_namespace i=
nit_time_ns =3D {
> c2bbd2db521b01 Christian Brauner 2025-11-10 @481        .ns             =
=3D NS_COMMON_INIT(init_time_ns),
> 769071ac9f20b6 Andrei Vagin      2019-11-12  482        .user_ns        =
=3D &init_user_ns,
> afaa7b5ac7c874 Dmitry Safonov    2019-11-12  483        .frozen_offsets =
=3D true,
> 769071ac9f20b6 Andrei Vagin      2019-11-12  484  };
> b36c823b9a4be5 Christian Brauner 2025-09-12  485
>
> :::::: The code at line 481 was first introduced by commit
> :::::: c2bbd2db521b018c59fb0ff8e1cdfa8ee907ba88 ns: drop custom reference=
 count initialization for initial namespaces
>
> :::::: TO: Christian Brauner <brauner@kernel.org>
> :::::: CC: Christian Brauner <brauner@kernel.org>
>

This is definitely not mine -- my patch merely shifted things around.
