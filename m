Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652539;
	b=DV+f3hk443EvHo8KFI2U2F7cBVTpd3LeKGmX+bbjASEl7gOd2tmb8LALWnQnWhVLNjPF
	 zDITB4a8eQkFyfYRzr6nk3/cx441+MXZZsLoMP7gGdOYJaEpiS3Q9m82OVdhJ1zqLupzp
	 uJM5Q0KOZpNt4sApYirlaNaxgOBqSVfT6Lc0CriizhGe1VwgAC+nTAh18DNsp+8KfJZ6g
	 xJvwAxoGwEvfjWss/XrybzeB5rDgJKhBMn/G7Hag+GPQxrKNzLlLig/JW9jLMTlCkyq5X
	 agqzYn5pkqNBK8shqkL8tYNnf0A42XDWsD6p2yGcIc4HNu2PVxJHKO9phskkC6VMRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652539;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PawYk/AHpNCt4lfMukVvWSkD30mENHK0Gthuxzr7tIU=;
	b=xdmnF/WhCuzdBocQP+9UxTc37FAjT/5lAF1gUizE6PIh3FLUFpvBr33qh8vEvlxigaN+
	 fuUPmyKwiUqjdbrd/T/Vf+h5I4D+vVU2g7KqTusjxLadSO78RLYXGMdCDgXu19eogGjuV
	 81GyRNmwX1LBn0/X8ZLgVg3tDF2s9n4ofqbwbWiURUnGT1calt1GIJg0f0jIZXwnjRUWH
	 C5r3ixIihZCISGMMCq4jwrP8P8NBMOyLBU/xYNi+jy79WxEQDpUaCVjfSFsE5ikQs9H61
	 A6l6MuJ2AZPRyTWKNy9tKuathlRibNlQ0XRmIdh09aj13t9CLHv2M069heeQXjHCxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItiOQ9SY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163C5606A31F;
	Wed, 30 Dec 2026 17:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItiOQ9SY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B871F000C2;
	Wed, 30 Dec 2026 17:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652538;
	bh=PawYk/AHpNCt4lfMukVvWSkD30mENHK0Gthuxzr7tIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ItiOQ9SYMOPzOwXLjGw7gKPzIEMYnwMrCbJfie4Oy2SXm2lEZmnQv3kTmh1iVFtGM
	 LcG6gmcQX7fFP1SsnRj6HOlJqJP23+FLLef5TiVccGO7nW3R2uUTRPUB09Y80X2iZK
	 5rgb07uaSBiJNrIPh9oPwZ6Ki0Z6Qz68gtwaQmpDDgBHrJP7NSm/1htRFgm439Clc0
	 TCBab+NH3hzujUJHKiadKofyEl1DY9PRTQnlV/y53DRD5CdFH3N7KZ/5N0c/tOdATG
	 VU+502DLSTt+fTSmhpwvZkYY+40x/cvhbQf5g8SJ/g9UqnEg+xSuuMXrLmsEUxsUrQ
	 L6Jo/RB8StJaA==
Date: Wed, 30 Dec 2026 11:42:17 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: zhangpengfei16@xiaomi.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Saravana Kannan <saravanak@kernel.org>
Subject: Re: [PATCH v2] of: Fix use after free in __of_update_property_sysfs()
Message-ID: <179865253522.5571.2767960465796947499.robh@kernel.org>
References: <20261229152509.GA2223172-robh@kernel.org>
 <20261229165648.82167-1-zhangfeionline@gmail.com>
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
In-Reply-To: <20261229165648.82167-1-zhangfeionline@gmail.com>


On Tue, 29 Dec 2026 11:56:48 -0500, Pengfei Zhang wrote:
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
> Remove the file with __of_remove_property_sysfs(), which checks that
> the node is attached like __of_add_property_sysfs() does. The two also
> check of_kset, so that __of_update_property_sysfs() does not have to.
> 
> Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
> Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
> Suggested-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
> ---
> v2: reimplemented as Rob suggested [1]. On top of dt/linus, which has
> patches 2 to 6 of v1.
> 
> Until this is applied, of_unittest_update_detached() from "of:
> unittest: Test of_update_property() on detached node" in dt/linus
> runs into the bug: kernfs warns, and KASAN or slub_debug report the
> name that is freed twice.
> 
> v1: https://lore.kernel.org/r/20261227145155.70808-2-zhangfeionline@gmail.com
> [1] https://lore.kernel.org/r/20261229152509.GA2223172-robh@kernel.org
>  drivers/of/kobj.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
> 

Applied, thanks!

