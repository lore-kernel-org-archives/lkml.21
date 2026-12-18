Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581407;
	b=iGHDwtu3lL+VmCV3LN+fIbxfSVfdDQnDih5wblEmuLtdRj0vST8WpX7WWoFppCNoca+5
	 LcEKtFEr0Ar3+BhaBpNu+rkL9CYq8Hgb34XDiF1YOvCsfKwL6kDzOVrA4/tcTta7tyKUq
	 prb2EwO7W3BwbvkPzq5W1W+8XVso11np4GNgt4JYD0NGaUst8wGlmbzW3XckSkJ5Y/dhl
	 capv9KZbipe7wA//jlo+tPnmSzDKACF/gYlE92IzS7eoCHMoaltEhhjSxWWBnTjJcfGAK
	 +/9HhWkHajBfeZRpJVKl8vYarQNo2xkVCY6oDYABqaYiIc6ROl96hilnvDvVV2wOo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2t4fZejDXS3fM2Z4Q3oF17Ni5m9a5MyJ8CS7qTS+H4k=;
	b=KbO/FASBVMxxk+hfaFHGuzA7DKfRdtOg/aTkdkg/M6BFOSP2d+sTPmltvUpuZUaQNDhl
	 dZ6j9a9JBj7vrTS90lvk55m3P909TJZ/PbT5zGuaSFgU0MNcqQScASS4SAwoRh+FEOAiX
	 JQrsTGY84y9lqKsQ1VHBKrWGeyKEVFgjFKrlgS89PV8lLNjf3TxB5jEVW9RZJXso/SOj7
	 JjTAfyxt2d89k/SyLfgQiO8bHkNHBaF/KO3Reh10ex4hcJE6AVOtZPH0vO/6mU1HlS7KN
	 V0M4dsCNue3siEzWqnoq3lzthwEQxItg+SAUtRAiC6LlcZl/xddXwLNLmFxbXWoAeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byi+2g9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E241F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byi+2g9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9461F000DD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581406;
	bh=2t4fZejDXS3fM2Z4Q3oF17Ni5m9a5MyJ8CS7qTS+H4k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=byi+2g9tLT6SLEye2m0Gbg1aOk7+5B1tvK9S03tLRZ6jdCkeMyorHg/ddk9vvatvJ
	 vM+cLJzc8L1Bt8Vob7z3+mwENIbdSZ/pvTwopOmOEXsOQKlVOldhWfswtnXOvDA8ZA
	 OtzZlg5QS1z/yWPzRoC7/A1r2kD1Jl1Ptx8Iply7UvgDzboQSckCwK3JRvf43Me4R0
	 4m3i3cIgbaIQFWRsZRsIu2wF0zjH+tEQh55y1vteWQgKYkrtQTWTxd+0xXJ2JMgixm
	 uTsDtheZT88BmgnJVwvbhETdu7WYp6rboH5XVw9cSqURl3C7RC4tdEc+mXgzDeLC6B
	 Ec/S60rqwRfhw==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1819607a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:10:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdn6pZ9pwuuKOfoSHb8kpTQD3Y4nVimN68h9dbk2p6S7SR824MUKNtPJVkuMFw5JKoRrbc//Eb0Ams2f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9BG/gTs5hz5DJBlSqTcHT9iyZX7Qk1EC7E20C6wYt9v5vTZHV
	BlD86EpqnE3zLcrX8jawbHeul7D37BHK0yQWKQmm8R4zK2i+9zD+gNsKoXiv5rpJWTggWtbID4x
	XLbiHukDSj2jRZT1saM9mbe8l3LCUGMo=
X-Received: by 2002:a05:6402:42ca:b0:6b1:c7d9:b631 with SMTP id
 4fb4d7f45d1cf-6cb35d413d1mr2496438a12.23.1797581405434; Fri, 18 Dec 2026
 00:10:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218085258.jNEbDpik-lkp@intel.com>
In-Reply-To: <20261218085258.jNEbDpik-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 17:09:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Hk=nzMBx9pHJ7RG3kgc8rupabnJsENwZuQ599j+OWEQ@mail.gmail.com>
X-Gm-Features: Aa3M54pEzzvN_ujddHp_QhzDK-IilWZUiirrQTsY1Qy7Yp7cIuX2_b4EtFviIBw
Message-ID: <CAKYAXd_Hk=nzMBx9pHJ7RG3kgc8rupabnJsENwZuQ599j+OWEQ@mail.gmail.com>
Subject: Re: fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used with bmp_vi
To: kernel test robot <lkp@intel.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:57=E2=80=AFPM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
> commit: 56cc42a7b3878ad1450d04713beabeb3e7447b14 ntfs: return errors from=
 ntfs_attr_readall
> date:   4 months ago
> config: sparc64-randconfig-r2111-20261217 (https://download.01.org/0day-c=
i/archive/20261218/20261218085258.jNEbDpik-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 0=
38a67bd2ec183fbab25d528267965ae7f74ce5c)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used with bmp_vi
I will fix it:)
Thanks for the report!
