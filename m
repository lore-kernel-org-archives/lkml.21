Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598648;
	b=QkbVlqv8T8NXoC3bVGZn0g5YjdRnF2zNBJLvf1DAv5Az/YS2UkMENNsJwZ7W1Jizd8pW
	 Eud3bJoxS2cqQ6+mqm85YG6XK/4RmDMmo8q+QamMT3FjgRofxyrdeBgi3zAeA7OyjEfA9
	 BBS0p/utgL++vdCuNzwdv5F7Vnm3acozn+L/hg6hPA15RfxwLwMnwgyKedJ2tCCSLVzIx
	 4IIxySdwRr58ilL+dn1F0CltXyzrFgEmS+Ez5mNY00SOnkCR8BZhCuuJhQfDWdpG5ne/o
	 4jmwvDhs+nhegEcv4OZWrZ9bQ/u2aAFtKkmNBYoJ7a++9QAKtUC4SoY+v+7pwo9f6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598648;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Uu8JyE5giv53ryggavKoOEoCeyKSfPg5JVtlU1ByuqM=;
	b=qRpBsGghUBRdq7tpxXQCzdaoaFbrxjlF49E+7SsDIAPATkeerLGgXgkoFZvWTFY38fXk
	 hE1AW2/M0r1mTTIiq5WxWMYpauyh9MDpfkSgD3ziwV023hgAWmVQniAJNONf7zyvN1ij8
	 dJcm7B/F+jlMkb4hLG7ofVOnJCUGIlNkqT1akhrPLa7ItUlU1qqGws+lBKVPu4QWgL9q8
	 HiIU+kXVFYIHQ23e9LdjMv4bWa98+8yc5PwA5mKuxtB7r5j3iniBMuUSpvo78QL10pi6B
	 NcIihL9jp6PK0b6K6DrVd8bjx44R8a+fE26a2suHtatZUthfLlHhz5XBswXyr6/bl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVJwrkf3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060A3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVJwrkf3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4311D1F00A07;
	Sun,  6 Dec 2026 23:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796598647;
	bh=Uu8JyE5giv53ryggavKoOEoCeyKSfPg5JVtlU1ByuqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bVJwrkf3yG/b8SAL8CbiGT/8JydLeyDEjxozi8XRbCj4YWK6WRRZ8UdauaVVhuN04
	 ZR+mZ7IXy7HOyC1SfJwi3vbgrHaQx9oyUMpv8WRhp/cHLf+F2Xsnc6EW7i1aiTQ3pc
	 l8J8DMcpnXI6zb33UnclEwhCt/rJj4KCS2W/IYQU=
Date: Mon, 7 Dec 2026 08:10:42 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on
 fini
Message-ID: <2026120735-outskirts-caloric-4743@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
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
In-Reply-To: <20261206172242.3911853-2-irogers@google.com>

On Sun, Dec 06, 2026 at 09:22:41AM -0800, Ian Rogers wrote:
> struct amdgpu_xcp_res_details (embedded in struct amdgpu_xcp_cfg) and
> struct amdgpu_xcp (embedded in adev->xcp_mgr) each embed a struct
> kobject whose kobj_types lacked .release callbacks. On teardown or
> kobject_init_and_add() error unwind, the enclosing structures can be
> freed before final kobject cleanup completes (for example under
> CONFIG_DEBUG_KOBJECT_RELEASE=y).
> 
> In addition, amdgpu_xcp_sysfs_entries_init() adds xcp->kobj for every
> slot with xcp->ddev set (regardless of xcp->valid, which dynamically
> controls attribute visibility via amdgpu_xcp_attrs_is_visible()), while
> amdgpu_xcp_sysfs_entries_fini() previously skipped !xcp->valid slots and
> amdgpu_xcp_sysfs_entries_init()'s error path did not unwind earlier
> slots.
> 
> Add completion-based release callbacks to xcp_cfg_res_sysfs_ktype and
> xcp_sysfs_ktype, remove/put/wait on teardown and error unwind, and key
> amdgpu_xcp_sysfs_entries_fini() / amdgpu_xcp_sysfs_entries_update() off
> xcp->kobj.state_in_sysfs.

Ick, can you rewrite all of this in your own words?  It's a lot of
function names that are pointless in a changelog, right?

Just describe why you are doing this.  And of course, please test as
again, using a completion for a kobject is usually not a good idea...

thanks,

greg k-h
