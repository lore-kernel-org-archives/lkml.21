Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559286;
	b=v+yJdP51X7J57WTc0JDDK7tF8ZgwOpoGcF6PKReNhcDqtnP0/YMzmIgG2RhyODXTDaFJ
	 8/C8tlN4xtYLf/QS/WdZEiKheqqA3w8B0HQ2lWunjy5SBrbqRBrST27D5dR6X8Uh98EE1
	 bPjwgZPnbskYzJaDIDLo9EE5RC/cgevv4i+LOIFo3j3deC1rNfzZNYMz6nUpcW5eFyrf9
	 a9TgBzl9KYWFH6gTBS9IQamjHO7ONpJwVDjIvc4PpQkrnYx1Vp5Tes1Dyoxu6EZksaUyH
	 B/SPw7tb7SvURxUhRfA4N6qMZxGz68hs222SmTSASSEZwowA7+LF3DSwtTKWcWECfGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KLl4KPSvb//nSRrbKs9UkUXu9aOkCEOjRyxh8WvqQt4=;
	b=eiTkAyWcYRfW/S5gr3rc5SkPH2HMblVQJ0RMyIxcEpV/dOPcS85jimwFo30QxeoeRkDN
	 HK2eksomhiilozQseSHMVzK1Y0+CDa75ApZNh8jjG8d+sQxfJfVV6Fesc2TkzmJOISsn/
	 Cp1rSabIbhIB0dlSza59bcP938SSn5tocZRiaQkbtXWSI40PZhOp5UMoMcaEDPtoBbgUR
	 tzs/U0ECueSqgYuFg9Ku+dez6wuAoqmNrEVuEqdolpwlYGaNssO6vUgb+tUOftoAiiaGG
	 4WIf+J+lBIk23BrPzdwoETJVaiFwfP0MvfIDEYg8mw5YB4uJIbMo0bfrWx+WqPQoKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GP9lDuPG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FCE606A68E;
	Tue, 29 Dec 2026 15:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GP9lDuPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2001F000DD;
	Tue, 29 Dec 2026 15:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559285;
	bh=KLl4KPSvb//nSRrbKs9UkUXu9aOkCEOjRyxh8WvqQt4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GP9lDuPGTGSxb+v54HS3yurNwZYtl07f+sAM3GlkpdanvK3trZn+Jizi2rDBCuC41
	 h0h5XM7a1A3eH0xsh8He3RH0yUQg8Z9QNVLoLXIcRY6VhnWzfdfBJ/3uE5KsdfGXyd
	 BfhOIxIHvgLUPIN760mmbHkcIjaRSv16kLAUPbWxwtB+GDtiPYKPP+lEMFYLdMgV5c
	 BkHIvyfg+bC4LcL6fN5uXim6cVdKL9BwxKDyVKeWlLsQHRQOi4Q4aAN7eFsfvZ3kLd
	 VERumMSM9qT7Fx5WOjDi3mHZ3aj68HL5PAxOV0aZVjPMWuNbNn1ioRUxgCp2aMSuN8
	 u2OUNU0yuFRDw==
Date: Tue, 29 Dec 2026 09:48:04 -0600
From: Rob Herring <robh@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: Saravana Kannan <saravanak@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 0/6] of: Fixes for the sysfs side of the devicetree
Message-ID: <20261229154804.GA2295822-robh@kernel.org>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>

On Sun, Dec 27, 2026 at 09:51:49AM -0500, Pengfei Zhang wrote:
> Four fixes for the sysfs side of the devicetree, drivers/of/kobj.c, and
> two changes to the unittest. They were found while testing other
> changes to that file, which are posted separately on top of this.
> 
> Patch 1: updating a property of a node that is detached removes and
> adds a sysfs file in a directory that is gone. kernfs warns, and the
> name of the file is freed twice.
> 
> Patch 2: when safe_name() cannot allocate, a NULL name gets to kernfs,
> at once or when the property is updated or removed later.
> 
> Patch 3: when a node could not be added to sysfs, detaching it drops a
> reference that was never taken, and the node is freed under its owner.
> 
> Patch 4: when a node could not be added to sysfs, attaching a child to
> it dereferences a NULL pointer.
> 
> Patch 5: the unittest adds the sysfs files of the properties of
> __symbols__ twice, which leaks the names of the first ones.
> 
> Patch 6: a unittest that updates a property of a detached node. With
> KASAN or slub_debug it shows the bug of patch 1.
> 
> Patch 1 needs no failure to trigger, but no in-tree caller updates a
> property of a detached node today. Patches 2 to 4 need an allocation to
> fail and were seen with failslab. The traces are in the patches.
> 
> Tested on arm64 under QEMU:
> - each patch builds without warnings (W=1) for arm64, also without
>   CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
>   (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
> - the OF unittest: 466 tests pass before, 471 after
> - KASAN, lockdep and kmemleak, with a test module (not part of this)
>   that adds, updates and removes properties and attaches and detaches
>   nodes while readers list and read them: 4.8 million changes in 5
>   minutes, no reports, and kmemleak finds nothing after the unittest
>   and the test. Without the series the same test triggers the bug of
>   patch 1 within seconds.
> - failslab: every allocation in turn failed (fail-nth) while a property
>   is added, updated and removed, while a child node is attached and
>   detached, also with the name taken so that safe_name() has to rename,
>   and while a node is attached that gets a child afterwards: no oops
>   and no KASAN report. Without the series this oopses as described in
>   patches 2 and 4. What remains is the WARN in
>   __of_add_property_sysfs() when sysfs_create_bin_file() fails, which
>   is there on purpose.
> 
> Pengfei Zhang (6):
>   of: Fix use after free in __of_update_property_sysfs()
>   of: Fix NULL pointer dereference after a failed safe_name()
>   of: Fix refcount underflow in __of_detach_node_sysfs()
>   of: Fix NULL pointer dereference when the parent of a node is not in
>     sysfs
>   of: unittest: Do not add the files of __symbols__ properties twice
>   of: unittest: Test of_update_property() on detached node

Applied patches 2-6.

Rob
