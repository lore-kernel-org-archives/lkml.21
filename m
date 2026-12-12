Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061829;
	b=fJUEM+S6v9LaPkBcLhwJzQH3BFbSe/+K/1qRRWIfJ5LBndhQy3JpCapESsWjP3dlFCvw
	 PelNhjde9inSzC3RrvYzNg4BtsQaTm3ssEg7+cUIYtd6QZxZLBg+G0/PBByMA02SrmqIR
	 bHdtTOIUPxax4oqPHcs3x1VTRpFa8ksSX/qeOGOvlEvB2jRa1+7pkpLwtvXw+reHeVIY6
	 4sp+btTEfJM5q8VhHGz1s1WNXjrRJOBGEtGHYTAeNDn0qcSCjZLDdB+YWQpxD/dQn24Oi
	 lS6QoATq/hYrejqJ9yjni9cwhHgZ9MjRz9+Gww3tu55XlA5TB0bU5h2N4+Nlc5Qx9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061829;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zn9dsK2Ry/8p+um//33qKkBSbmF2XIG6edXxX5nH9o0=;
	b=3J2+JdZExc7ewpEQkzCq6964cR4T/xPv17Fc1KI21AtkxfGEJuvxWHCSJcMnpVh1f48q
	 fus6HA8LUwMuwbjlnw10mnSyDEqn4VJxQokXpIztkBCx3BoeG2KTkg3QICH53AovZwc4j
	 enGoAkH1XpNS4IjyC3ND9FMxyTxz14Q8DRiYzfCCmWCV+xSQ53NwQSase61yj2gDvPhzt
	 uiF9n+EntByD50/y3cXaYqQ1HYXFYwE+wMOQzRgZZR2IS0tHf60vYbgg1WTMz8bdNWEAd
	 u0F9oboDUjcNFwOudNv3sbjs+gq2dAuxDQm+jl91nxYkBNFtU24YNQNr4/CrehmDCNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkqAJSeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E54A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkqAJSeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1EB1F01562;
	Sat, 12 Dec 2026 07:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061829;
	bh=Zn9dsK2Ry/8p+um//33qKkBSbmF2XIG6edXxX5nH9o0=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=JkqAJSeECBNCHtzAoZNIpqClLUvvH2yRjw8aL5z+3fVLFeoWcu99n8HC2VwZFelHc
	 dxh52hc5i9QBLm9+f2DWJ4PFx0cwLuX1KZ5nrGHZJsmiyOSSgZFs+y16KZNsvjFyj8
	 jAkF25kzqGw37Fo/x/PmoTW66SOAoP7CL9k//QOTvqmZQ+QRWfLBHqSUTQ1giziUGy
	 gcl7yEIpkH3T4ZC9GOOG89JPWCvqJLghhMcmFbmo8tYBvrrT+JoyM7s0kD4Pl1zWDB
	 ZieW9GG1UqBQPqeJTPjqiXQSMxmURFW2AcUugJZnSWTSzzzHkstkrlDLQJZCQwSA4c
	 12Y8g8tztxENQ==
Message-ID: <81c7f82d-4398-4550-8e66-1254594a39ae@kernel.org>
Date: Sat, 12 Dec 2026 15:50:26 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, niuzhiguo84@gmail.com, ke.wang@unisoc.com
Subject: Re: [PATCH v2 1/3] f2fs: remove unused codes left by cache conversion
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:51, Zhiguo Niu wrote:
> The cache conversion left three pieces of unused codes:
> 
> - The extern declaration of f2fs_compress_aops was added for the
>    compress cache, but its only user was removed when the compressed
>    inode switched to the cache implementation. No definition exists
>    in the tree and nothing references the declaration.
> 
> - folio_get_f2fs_data() and folio_set_f2fs_data() are leftovers from
>    the old page-private mechanism and are not referenced anywhere.
> 
> - iostat_set_post_read_ctx() is never called because the post-read
>    context is assigned directly at both call sites.
> 
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
