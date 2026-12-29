Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557912;
	b=sSDwVhmOPlKJdsZn3Yudgt+gZ+n0XK/LbqMnb0FUcbgBu6OnNvmNYrEI972GtM5yi7RZ
	 VVlh7cpaFRq7wmzpJWboRCcvdIvL/8TyseeAudvK6l9hXP/1fOcp/hMFigkyRICD45vbc
	 1v+ltYo/dPsA7C+tIFoJr+FkRbWVmXqQtEvAzu6VH9nlwICw0sItpblXAHHFs32irFae2
	 +sogWOcixEUUXyGMCqS27TlP/oCEthc3ZHCgxSqK7eOgHDlN3F6gswBunNTtTuNNAUrdb
	 /WS4V17is1PwdlnBe7wJ4qhSGQW2KZAHrAmWwNjHAVF/GEnJ/ACW3EkaLSWtlpkJc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Wta7VqOUcHLCwrRIZGrHR2MbiI5P9YKOiNQeoIi0R0=;
	b=aeLErr97KawGJEA0E+EdyDEDXv3nCFhIfFxz6D2l5/yAGUYtV00FSN20b4kn5ehR9uG6
	 fIm76KmH6pNmZ29oOxLHqI15eCC6MYP67fTB52CUNlZb9q/3TwB/uBqMWGkSUuzQ51qay
	 wYWab9Xs+rEN6iBtcQt5ZBfsFWmW1kzAi6NCAC02l4uqR47UVW7NmC78/TyNUewmFcanm
	 bWtY5jXGLxKdKSXaz9p6s2L0YS8o+E7FjhQTy/rSqx3mgWrWBbZPT49lzsisOU2BXkYAR
	 wpxLxx7YlbfOolpggn256dtCim9rPISpTcjNYD9oFDyoFLKbe/o98Lh9U1WoAK7OZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NflTEKuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6BB606A31F;
	Tue, 29 Dec 2026 15:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NflTEKuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C6F1F000D9;
	Tue, 29 Dec 2026 15:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557911;
	bh=8Wta7VqOUcHLCwrRIZGrHR2MbiI5P9YKOiNQeoIi0R0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NflTEKuKdCPihoAfOyXrmAe232xrPE69Da+xy9Ir5rgEF6HPs7uJ/uk2gcwhIqOIv
	 fjbBWro2Y1/TI5FD6TLE2iwbGz6Y4MbdvW6UYiVuKkqnhYqXoabccwHmB1gIDajczx
	 UU4L0tShHzAsOsZ/2N4FfKZNWwmOmLglPK8unOmEAs4mAUqOhTYtt02dB9SvMp1hu+
	 zFdw/4MYoRz4Wg/7Qp1iNRShjQCaVCQJlCO6hs0MdOm0K/xzEYEYKgp0+YKwW2TdEt
	 9LgjF6CWa7pKjdniSlJSo3jVuaGU/ChG3auWPBHxjY2dq0KS8VKNclF7r9VpfwIsTj
	 VDgIlcU1W/Wuw==
Date: Tue, 29 Dec 2026 09:25:09 -0600
From: Rob Herring <robh@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: Saravana Kannan <saravanak@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 1/6] of: Fix use after free in
 __of_update_property_sysfs()
Message-ID: <20261229152509.GA2223172-robh@kernel.org>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
 <20261227145155.70808-2-zhangfeionline@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227145155.70808-2-zhangfeionline@gmail.com>

On Sun, Dec 27, 2026 at 09:51:50AM -0500, Pengfei Zhang wrote:
> __of_update_property_sysfs() removes the sysfs file of the old property
> and adds one for the new property without checking that the node is
> attached, unlike __of_add_property_sysfs() and
> __of_remove_property_sysfs().
> 
> When the node was detached, __of_detach_node_sysfs() has removed the
> files and freed their names, but the pointers to the names are still
> set. Updating a property then passes a freed name to kernfs, which
> prints it in a warning because the directory is gone, and the name is
> freed a second time:
> 
>   BUG: KASAN: slab-use-after-free in string+0x370/0x3d0
>   Read of size 1 at addr ffff0000c0d8f3e0 by task bash/361
>   ...
>    __warn_printk+0x244/0x338
>    kernfs_remove_by_name_ns+0xd4/0xe0
>    sysfs_remove_bin_file+0x54/0x88
>    __of_update_property_sysfs+0x58/0xb8
>    __of_update_property+0x1c8/0x308
>    of_update_property+0xb4/0x128
>   ...
>   Freed by task 361:
>   ...
>    kfree+0x270/0x564
>    __of_detach_node_sysfs+0xc4/0x13c
>    __of_detach_node+0x164/0x214
>    of_detach_node+0xa8/0x108
> 
> This was seen on v7.4 on arm64 with a test module that calls
> of_detach_node() and then of_update_property() on a node. No in-tree
> caller does that: the overlay and changeset code attach a node before
> they change its properties.
> 
> Return early if the node is not attached, like the other two functions
> do.
> 
> Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
> Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
> Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
> ---
>  drivers/of/kobj.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
> index 9f17305f1..0eec394e0 100644
> --- a/drivers/of/kobj.c
> +++ b/drivers/of/kobj.c
> @@ -107,7 +107,7 @@ void __of_update_property_sysfs(struct device_node *np, struct property *newprop
>  		const struct property *oldprop)
>  {
>  	/* At early boot, bail out and defer setup to of_init() */
> -	if (!of_kset)
> +	if (!of_kset || !of_node_is_attached(np))
>  		return;
>  
>  	if (oldprop)

I think this function should just be reimplemented as:

{
	if (oldprop)
		__of_remove_property_sysfs(np, oldprop);
	__of_add_property_sysfs(np, newprop);
}

Rob
