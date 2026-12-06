Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597481;
	b=T3rkLowkBSWy07k+ZrnB5NtjTU1MhNk7BUxIhdH5w4x67eYUuQdg6JG8SkPfohq78m3O
	 7ISeSm1nSZxtxk+V09r2yJyd5/2hlNXk1Gz0tqSDBrcGkuPGkY1CpO95k6zFCB+WmgPEl
	 s25TmnLJ7u0KxNc7W/LQfK5AM05oItU0p2uQSZBu7xOF18l/3fLbSyovNIhk7hmyekMOg
	 gauXMV6aLE4PeI+kXGljvToMeM0/IZmf620sOwZXzrpqJSiCA1KUUDxOkV4Oh6ztlORYI
	 oYY005wwmKdt6Lt6NCvDK0WGcDeyAQU5/uwqqchQFvbAguSjwXSvIoUrjm/ErNlmhYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597481;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PTzRqxd2aS2QRv6vzp186byiLBXAFzX4rm4VHgHyLgQ=;
	b=SbyoUcEDPNNukIItxqhHAtbtEdhKZ8yaZZCsFJgF1smVfyGjxNxsztv86D+A23Quf7y3
	 qZC7QmH+rA3SB8FthApVLZoEdW4FiXsIbik3OI5pIpshozQjNjJHFpX2G2jbtyMw8dhQI
	 BTMExFP82mvZH3OExeecHjo2beK1HgSDBJTOF7EXuInX8oi9vLFrL3QOmOZiaprvbOx97
	 x7MLyw7S5EoWj9ZxWFdTGao2DQkJQ5BtuTFaCOnro4L7ifSmdkUneOhpGB6BdnjWuKfzw
	 tXNlGcwXy1ekI0cE/km6N27CO7BLyNQdSuRQLpf5UIHes7sStq/s/TUfZYookjN4GEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aqn/ihs5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2592606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqn/ihs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C251F00A10
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597481;
	bh=PTzRqxd2aS2QRv6vzp186byiLBXAFzX4rm4VHgHyLgQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aqn/ihs5wPe3Gr1K2N1aSKZNUkAqwtojS5ZpWeE7fusbduUL68fETqwNn1p8d3opO
	 lqYi0tObkVxcMRazDhGmMrDXsrl08OPY3uqbj5CZpeEeKqoF85c9/TsUx5QFM1zMeG
	 W4PYbWyjk2NYjfOk8KTyg98tzvu0NIfDPLv3aHwlhom/v/DHfjiaMgXfh4bhnvllkM
	 4cY1/TYZqFdStjPm+i0PR0LNVaJV3s+FpFR9aStUmD/UMhQQw1gNzFqjqkOCrC74gK
	 yZWcWe2DpwPYa5uNwKmzmAkQCrOrV9eR/VQ9MSpy2PyRyZQsizz8bUu9Lu5PnmYSZh
	 vYkFMlTq8YWog==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3245643a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:51:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEU+du3EVA05/S0MvWnPcE53tvveZcc0z1eZClJcOXsy1ZaAjVUGSVsNqZ/Db/jiaSj1d1NGwM5nURdPZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEi6QPttzZXhPKeh8jz70GCq9qNRBdCjxhjIgCo4KDtkLZoFNv
	jAAXvG/oFRNtgWVLVb7wTE8dNfKNuiFL1ip4CCrfS+ppxws1hLTpPUv61wid/YSk+lomdq/i0aN
	2lkaBsv1te5U3Sc8FAdnY4U12vZHg0G4=
X-Received: by 2002:aa7:d7ca:0:b0:6bc:df72:a660 with SMTP id
 4fb4d7f45d1cf-6bcdf72be28mr2142738a12.25.1796597480143; Sun, 06 Dec 2026
 14:51:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204200749.M5KLEwCb-lkp@intel.com>
In-Reply-To: <20261204200749.M5KLEwCb-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 07:51:05 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-mm9Ryv+ZSP1uPrABdFXL=VWzLu=J-6_CBa+pfrTDZtw@mail.gmail.com>
X-Gm-Features: Aa3M54ri8tXSlhIPf7gG5y_0_RfNVCWwSrk9ZrFYVAlIy2zWeSbajPmRi9Sp8is
Message-ID: <CAKYAXd-mm9Ryv+ZSP1uPrABdFXL=VWzLu=J-6_CBa+pfrTDZtw@mail.gmail.com>
Subject: Re: fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates bits
 from constant value (ffff00ff becomes ff)
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Amir Goldstein <amir73il@gmail.com>, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:29=E2=80=AFPM kernel test robot <lkp@intel.com> wr=
ote:
>
> Hi Namjae,
>
> First bad commit (maybe !=3D root cause):
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1
> commit: 47503f989736d6c4c9f8bfca1c28d267473ccd4b ntfs: add Kconfig and Ma=
kefile
> date:   10 months ago
> config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/=
archive/20261204/20261204200749.M5KLEwCb-lkp@intel.com/config)
> compiler: sparc-linux-gcc (GCC) 14.4.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261204/20261204200749.M5KLEwCb-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 47503f989736 ("ntfs: add Kconfig and Makefile")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261204200749.M5KLEwCb-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates bits from con=
stant value (ffff00ff becomes ff)
I will fix it.
Thanks for the report!
