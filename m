Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799582;
	b=oD07Ck722udTefX6aWNmYoc3bwPuj08dae5aZKLzFjnWW3gI1jRyVN/BdiOn0OZ5itSS
	 CuE6ZF28XadKYOAcOGkk6SyxhrDvjWnOVMb+Jw5x+wvrmZPPz+GXXi/qbdZFhDB6vrvKj
	 zDDRrgIZJ5R9qhzGudCHZEto1K33EYYAbNJN/AXMifCB+d2QTnlaBSVXM3KyiehujDYtg
	 4EhdjKTdq9jN7+DGr1MG+pgP4PTz+UDeVHM5rSjJKdmnyfVhZ2mAKxQDGLr1ZnK5eiQRr
	 q3OoP0MpCCVY6BhCqgmBJ+T+GMRyVXt22imZNRya5vgDjBSe2AXpuxeDrufkBtW3jyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799582;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RUq90tY8eTy5SEAJOfo+nywqAj3xUagrnKJPus1Zcqg=;
	b=eiWWIaMcTMB4C3injTygSqghOAu+M5atH4cUZn8Kos/jKyvFbjgBQafz+VY6z3Axx3KR
	 PpL9TRYv1K+VvZ/pbhqyYaEjozO1wsp+E7MzqV7XZN5N/SOjByOXVv2Pfd4Pgr5qkR2N7
	 FnICa3OhnK7MW2dQmBVPZcnNs4P2M47iCv8lg63fLpehggwsqUL8kB2VOa5QWOiYj65HJ
	 918jxbcY00ry3axJlhdFqrOyhKw1Pn3pXOTQfhBQD8i5ALgf+t8AgNyEK/k2b6IyGJWPw
	 M2iN/dK8lOB1YQhj5LcdU9lkW78QIOW4vMexBWGGcyECJ4hsaHx/GgC4uh4eVzrjIGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejuVbxts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05FB606A6A6
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejuVbxts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D581A1F00A1C;
	Wed,  9 Dec 2026 06:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799582;
	bh=RUq90tY8eTy5SEAJOfo+nywqAj3xUagrnKJPus1Zcqg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ejuVbxtsBYeo2oVqT/v5cc7DL4DQIGISAK6KMRMtBPQKQ5VIYsx6PBc7PX89+KdIi
	 xtqMOMRTWaEaZ/jJmkXpMfKRcAk8gDbhy/1d1+GE+jxdxsAwG7chROc98Wzdw0u0+E
	 q5eWpetyhGvSNSxqu7iOsjQgyk7aQ3i0IIkC3rnaPT6xhSo50iXfkq1RodECf1gWaO
	 JWYepLvx2mwpPhmDsdIzq6lOuDcg7/JxDkAaYqIn64y1hShF8ip/Jlzyd7W12DEC+I
	 7kElI6Jh8QaVvQSZUHvG4bXrjmMxQWZqmYQAv7K1qI4z8OHiymmRbZXSYhWxV3Kip4
	 Q/7iH2Jp8gNvA==
Message-ID: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
Date: Wed, 9 Dec 2026 07:59:38 +0100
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
Subject: Re: [PATCH v2] soc: fsl: qbman: fix OF node leak in
 qbman_init_private_mem()
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>, Li Yang <leoyang.li@nxp.com>
Cc: Roy Pledge <Roy.Pledge@nxp.com>, linuxppc-dev@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
 <20261209015356.508-1-zhaofeng2@cmss.chinamobile.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261209015356.508-1-zhaofeng2@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Le 09/12/2026 à 02:53, zhaofeng2 a écrit :
> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> qbman_init_private_mem() obtains a reference to the reserved-memory
> node via of_parse_phandle() (falling back to
> of_find_compatible_node()), but never releases it: the
> of_reserved_mem_lookup() failure path, all the reg-property
> insertion error paths and the successful return all leak the
> reference.
> 

I have the feeling this is already fixed by 
https://git.kernel.org/pub/scm/linux/kernel/git/chleroy/linux.git/commit/?h=soc_fsl&id=a8404977c6f938435e88f6d3e17a21c1b4c05413

Please confirm.

Christophe


> Converge the failure paths on a common out_put label that drops the
> reference, and let the successful path fall through to the same
> cleanup.
> 
> Fixes: 42d0349784c7 ("soc/fsl/qbman: Add common routine for QBMan private allocations")
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> ---
> v2: rebase onto v7.4-rc1 (devm_kzalloc_obj() was converted back to
>      devm_kzalloc() treewide); no functional change.
> 
> Verified against v7.4-rc1.  Leak found by code inspection (OF
> reference-counting audit of qbman_init_private_mem()).
> 
>   drivers/soc/fsl/qbman/dpaa_sys.c | 29 ++++++++++++++++++++---------
>   1 file changed, 19 insertions(+), 10 deletions(-)
> 
> --- a/drivers/soc/fsl/qbman/dpaa_sys.c
> +++ b/drivers/soc/fsl/qbman/dpaa_sys.c
> @@ -39,7 +39,7 @@
>   {
>          struct device_node *mem_node;
>          struct reserved_mem *rmem;
> -       int err;
> +       int err = 0;
>          __be32 *res_array;
> 
>          mem_node = of_parse_phandle(dev->of_node, "memory-region", idx);
> @@ -55,7 +55,8 @@
>          rmem = of_reserved_mem_lookup(mem_node);
>          if (!rmem) {
>                  dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
> -               return -ENODEV;
> +               err = -ENODEV;
> +               goto out_put;
>          }
>          *addr = rmem->base;
>          *size = rmem->size;
> @@ -70,24 +71,32 @@
>                  struct property *prop;
> 
>                  prop = devm_kzalloc(dev, sizeof(*prop), GFP_KERNEL);
> -               if (!prop)
> -                       return -ENOMEM;
> +               if (!prop) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  prop->value = res_array = devm_kzalloc(dev, sizeof(__be32) * 4,
>                                                         GFP_KERNEL);
> -               if (!prop->value)
> -                       return -ENOMEM;
> +               if (!prop->value) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  res_array[0] = cpu_to_be32(upper_32_bits(*addr));
>                  res_array[1] = cpu_to_be32(lower_32_bits(*addr));
>                  res_array[2] = cpu_to_be32(upper_32_bits(*size));
>                  res_array[3] = cpu_to_be32(lower_32_bits(*size));
>                  prop->length = sizeof(__be32) * 4;
>                  prop->name = devm_kstrdup(dev, "reg", GFP_KERNEL);
> -               if (!prop->name)
> -                       return -ENOMEM;
> +               if (!prop->name) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  err = of_add_property(mem_node, prop);
>                  if (err)
> -                       return err;
> +                       goto out_put;
>          }
> 
> -       return 0;
> +out_put:
> +       of_node_put(mem_node);
> +       return err;
>   }
> 
> 

