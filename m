Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597496;
	b=q26NFT4OXfE8qqJxUgxI1hIhetMlkvH52ZO8KTmC+AS0Ns/KMDVONIonoPdmPuSFo42g
	 2+bY5h+UmyPkH9f64oxAygazqdJyuZREGhmRYLpIMpJtyF7QxYYa4iK0WH7UAySNiJfa/
	 nBFX5loo0HYUuH83JD7+KwGbWQhqVRItpWzT7IIFaxjtnTgsz9Fw6/ZRR16cpkBZyH4pD
	 dIA6KBMmAcByevctu1Dvxj5cLJlmNZ/LrZ4o0d3NJzsZ2CovyH8epEtFE7SY3gArOBH4o
	 NcaHtZPLG2sdxwfFOiFfd60Pfv6J4kN6Y+xpEiB/ijh1+REfksnx4YCbBPMh5lAZEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597496;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=43MGJ30VN0kfuExxmNbbwcCMRE6DDlYHAQR/nxkCiBY=;
	b=XIwPjqlwRuTFe7c88oqhQdTGiD1nIuk9PdqEy/t3OGtBFFKMbTGFDTXweeVtP8Rt7jBN
	 F12NNJNVUgH37U+CvJ/1+nrQtEntoGXT6qjiHN5ULoZG4YNvkPFW7itJ+lSjcJ4+nGwyj
	 7Pr9acL1idxDmK/WGKecOIUwSXrEOFIjU7IoJxHNqNhweSK3/5zH+I5iNZeKYVXKbem3F
	 xPQNuCXL5dcqmNaek7AkLiQ/UVPF5OGQ0k6pCqCi8jR0oLvvNCuJjlb0zhQ0p8RSpU8Rt
	 xnDkS6SdlrBlEVk4IyHdE74TwC5HLlGWuWI7i1WkhOXiNnO7EVwMkmGtKaqlCfzLIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSzzp4mV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033C9606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSzzp4mV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5ADE1F00A07
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597495;
	bh=43MGJ30VN0kfuExxmNbbwcCMRE6DDlYHAQR/nxkCiBY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DSzzp4mV/DaoHK1lUyOgZYAKva0rZnaFcOgp3FOBCqkuiFJ9h0bV7Ga04G+d3gyNO
	 nVehIFVbOOLnz2U90d7Z5FAqbIq+88IgT3g1ZqfoHHOOyjc/H2Y5ZGPkm/F5FvmiDo
	 fjt7N947vA/826aT0kZmZbe9Y6ft1Ea+ntT8axaSFw4C+PlIBdPRK16jEW8X2bd7iN
	 jp4Zo032+G5xLCpyNHWUssrrJA1MkakB3oIAn+hEkWCMxgwcJEGUxzvkMnzunmtO/s
	 z7yCkzaXefntg34JMJSnLXSwWYrVvFci/UxP0YsYxYNyvNxRYJJjzeRniYM6Tl3Pnd
	 wuCfmBzY06DUg==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso187352966b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:51:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHg5PlnfNBDV14FqakQaap84KzT4G/ZLeSz04XGHBQVYR5d0cir0kItswhLw6vg4txOGMGlwRVHBRaPYPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RrB14e/DR/ThnY8gikVITN3tPkNDlZXZ7E2dtXbka29zVeLrn
	Mv/OpbH07GTvbXWR2bLrmabyQdtM6MXi/x3Y1365wWuEQVEXAZEEaWea/bIj/G6Y4GXdbPYxCEq
	54ShW0EnQcSF9J9cqGPrhXWVTSzgAqUo=
X-Received: by 2002:a17:907:9618:b0:c52:5552:4fc0 with SMTP id
 a640c23a62f3a-c526223e763mr517637266b.28.1796597494562; Sun, 06 Dec 2026
 14:51:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142120.HZZ7Krp9-lkp@intel.com>
In-Reply-To: <20261205142120.HZZ7Krp9-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 07:51:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-mschmbQG1=MYyYfCDNjVp1hmO9YHUsP3PimkAPzrLgw@mail.gmail.com>
X-Gm-Features: Aa3M54oEKcAlcaSNfJNPRK13DtZNS7UDGlyNUkUJRriO9Y58HVlaCjeHdfxmJso
Message-ID: <CAKYAXd-mschmbQG1=MYyYfCDNjVp1hmO9YHUsP3PimkAPzrLgw@mail.gmail.com>
Subject: Re: fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits from
 constant value (ffff7fff becomes 7fff)
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:30=E2=80=AFPM kernel test robot <lkp@intel.com> wr=
ote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
> commit: 48996054b7069c4107956d685810535ce90486b4 ntfs: add named stream i=
octls support
> date:   7 weeks ago
> config: hexagon-randconfig-r2305-20261203 (https://download.01.org/0day-c=
i/archive/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c=
81a35549c5c976f799dc394e6eaf41da1ff2f64)
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261205142120.HZZ7Krp9-l=
kp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits from constant=
 value (ffff7fff becomes 7fff)
I will fix it.
Thanks for the report!
