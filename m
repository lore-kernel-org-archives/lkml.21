Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745819;
	b=KdsEAWqvkQtbxGy85LVIekOfN0Fagd8PC2ebjl/ZkjMe+tc9Bod/RcaKEoEC8cvvEex+
	 YQcqOTva7a6iEk3sESKehg9oc/X2zUTZjUylI49xmpvWP8XEokIMfhl9c4rPPdzuC7EXt
	 qnEyqdHQR3vxB8IZ1PdEpz3yZvmCl0/qUXk24qipqKqLPK+htLCNP7K6LEIwXLLVTQvV7
	 d+4EQuGmOfoslQ4nzbAnSVzkqdJccZ0vUpfg7vEFAdGq5sD4fab0GxCxBdm5qdC/A31DD
	 DZ2YgCBGrqTPsy2fpkmTRYZ3zHgj2Wde4RfbrLX3P1wbAjcIPU0DnCY/lcxXklTimkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ro4pyVWnMcq+9YFrEXlJE61xbTwr6+yKAz12s4MAF34=;
	b=CuPJJHHpb8JXTn1W6xqAaSFB1qhpxmu2Y1tWuYPBSCUiLwkaxc3hNF9ENZOc+IM2e4JF
	 4IDuVWqz1goJWVDN9BubeyCscFxr87OVw1WdkCwOBMlHOnF5JBaKSMpucZmnIjqSbDYJK
	 fkBO4BdnSwjG2x/di63h+9WGM56n8CSEuJkE2mEGiidCccvPeeN79KIHacynbsUrvyyEN
	 FTaXaJ/1xNEXHySILPQ7URQmr4fxmhiNs4rV7TUx6/uxF3l+/Z87dVnwskbYtYgCp6nRw
	 +daI6iN48K7gR+PugQSOPVFo+K+RyYrQmgO/sBNsG0Y2l22wXSAelvjLZrZkspSWNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J9PWUyEn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8926F606B423
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8926F606B423
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J9PWUyEn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso4517f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796745817; x=1797350617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ro4pyVWnMcq+9YFrEXlJE61xbTwr6+yKAz12s4MAF34=;
        b=J9PWUyEnRvUgSM9KDpLE/qKJpztJgRZH3PfBMCW/w3nvcENhlryk6hYsCOkGeDnF/n
         jqe4v4ZVps6BTALYRiduHKhaDwnFLDsyZTaPOJ1zD2Z8NogdHBJyO6cgT3eOj0m8Uv3c
         PijmpLmwYrujsWAzC5u26gpce3rh+L0LfSRphBtJr0sukMQCGRB2ZGFFkexOXS0zmqIR
         02OB5CO0ahM2BXz5tUEDwThzK/dzfi4vwIfIK6nXIa3M8+QYaEJznTeRz2uv/FjwGdAI
         QdO7dqyScHZsohXhtgts/vJZ8LqUCixnv7jZGSLviP8yTaK4y5/XcKmzMIpMicN2svcD
         GYSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745817; x=1797350617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro4pyVWnMcq+9YFrEXlJE61xbTwr6+yKAz12s4MAF34=;
        b=F72p0d5JszRkxzK/EtBZwXd549bzdjAeMlJZtB01qGP4i1ph0cF7IrD9fkE5QmAD0a
         jNnAZANeDEg+A2waq4VYJtjXeK6HA99VJ8e0aHV4ykQ/Mx5csEeGYlF3bBSPP9VDX70k
         iqSpSr3uqBuYsUTbQ91TivddRUeYggkeQztTOmM9VwKKn1QTW7p4KEQwpi9PKZ1q+7+Q
         Ry1OYIsjZZ737Ac4NizLEnnA4g+YqB5gbbI3HfDkv0WajX1F64pwCKYXnlBoQ7qu3EXc
         1nhh7ue5XQSqHQIfeB351fm5gOCR+IUfzEyVSDTEbk1DEbh6KciSnewnPVXsIacTqzn3
         zFHw==
X-Forwarded-Encrypted: i=1; AL+hErGIt/roVKewdQnoV544xuot73x37HczPAchvLTsYaDXBI0tupvretgYtGdTj9xOkTFprwGq6llQOgjvlMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMIsYUmZGgXMpEL3GLUg0FzQwSznEcys7XLQwPgiqtquyAIGlT
	i4vJHtXB+sqB95ttvKy9fjZlqiIMO3FAl6kajLeUufstO4W7ENlRtK8cwwn9YAmrmDoSw+NV/Tz
	x+ZoLy/g=
X-Gm-Gg: AZFdTZeCFxjdNy1qT5nQKH9/DoiRO+GUfrRmwJRkTLqg0nUsLTY2dPp+cQ+RyqOLpRu
	UiwzysZi+1sggNVOlLcqZpumr3ptO6vnpbVK8vGzkNXd1Dvl9paSdYJ764tT0jOQlWolaPpzxxg
	eShnMdvCcvTR2253w4P5XYrJxmjOfNNVv0eBPJcxvu5ag1TnQeavlLm0KT8vE+49ZhY0x4D+ZMM
	ePFPfs6zAkNgEY9qdbapEpgqY3dpeyV8bRtfWaSYqMQ4Y7WKnL523SkdvMTYp1z6c8alIK4YrKF
	Sv0f2LyLqR1ng5nugLLq3AG42ysKi4x5RKKU28Y8hVXoYw5IW0Fc7oioOJ3tWNrX6KrF1y6kX1H
	F2O7hvW9qBOCphqm+98KNfDE5kV0Wp7wuyDM3QJCnk5mSJ8TfjMjTy9sBlVa1Z7ada/b46gDnbO
	Q4/DGGDgS7cY7/JSqC8oROq3SUVoNpy4VVhuRXrHB+gWVzVNVL3oPwkEmujm2UQ83nLpq0ii17b
	sUgIVFoRqrOOM/23ZcS09G6Vs/+jJVbMhZNwFWL141BM+Q2xvCM9AUzFmw4oDOr4yUQUjeYYLlh
	neWEpyOCAbkc/JhHMzSeFuqLYyghf99+Z/lY/mzz6MvWmkWcD+lSgbs66F/RRStfNXwA07p+nBc
	bcWeHAxc4gg2wzaTiimjj/Q==
X-Received: by 2002:a05:6000:298d:10b0:4ce:5dd8:589b with SMTP id ffacd0b85a97d-4d1e2b07873mr21123411f8f.2.1796745816927;
        Tue, 08 Dec 2026 08:03:36 -0800 (PST)
Received: from ?IPV6:2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183? ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm33321346f8f.10.2026.12.08.08.03.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:03:36 -0800 (PST)
Message-ID: <35364aa3-0e8b-4318-87dc-77e4251b0e39@baylibre.com>
Date: Tue, 8 Dec 2026 16:03:35 +0000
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
Subject: Re: [PATCH v2] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
To: Hu Xinyao <huxinyao@kylinsec.com.cn>, Tomeu Vizoso
 <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
Content-Language: en-US
From: Daniel Drake <ddrake@baylibre.com>
In-Reply-To: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/11/2026 06:09, Hu Xinyao wrote:
> When args->size is 0, rocket_ioctl_create_bo() passes it to
> drm_gem_shmem_create(), which allocates the GEM object and shmem
> backing file before failing in drm_gem_create_mmap_offset() ->
> drm_vma_offset_add() -> drm_mm_insert_node_in_range() with -ENOSPC
> and tearing the object back down.
> 
> Reject zero-sized buffer objects upfront with -EINVAL, matching other
> DRM and accel drivers such as panfrost and qaic, and avoiding
> unnecessary object allocation and cleanup.
> 
> Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
> ---
> v2:
>   - Fix commit message to describe the actual -ENOSPC failure path in
>     drm_gem_shmem_create() rather than drm_gem_shmem_get_pages_sgt(),
>     and drop Cc: stable as no kernel crash occurs. (Sashiko)
>   - Found during a GLM-5.4-assisted code audit, verified manually
>     against v7.3.6 and mainline, and compile-tested with -Werror.


Sending this kind of patch as a result of AI "audit" seems like a waste
of tokens and time. But I appreciate you were at least open about that.

Technically AI is correct that there does seem to be a pattern where
accel drivers reject size=0 with -EINVAL, not -ENOSPC, and that is
visible to userspace.

That would be the more appropriate way of justifying this patch, IMO,
rather than suggesting you're trying to avoid a teardown path which is
working just fine.

Daniel

