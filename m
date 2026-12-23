Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014071;
	b=VSxRWzMBYhxgATifDBKMDMTBl2c4dgMC6yylp5HUIpKH3608t4bm0IMaVjAJA7zIk6pK
	 +zuI6Emuk82UGO9sDLvhd/4uWfGrLpCLgzk7GIofwRAgPCawKgjU4719mfsYSV6vIeeN9
	 TexEjKTXs0VAyXwLDBMITiWEjJT3KttuO2Tfp51JLSwnzYtMNB52vUZM0r3/O4O64Ul4j
	 iVhR2w4L3WQ0PmACDfEAma+Gj4qyIotBI5vWb4ZT1E9z4wop+ynL8hVzCWCQmikqWMqeO
	 OwYZfs+cpojTyJOindpPGUL1nNb7hkAWfv0HFoDyuDtLG0ijvVCBuPl5RHr2G1umruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014071;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/u7zIjcyNn+U+P3C5UOcc2n33P2q9oBz3kTiQngRL0Y=;
	b=CcrZ8A7D0Xd/ouxEv8Pea+mEV557fw6BzwU58W1mXxMoaTulefDiX9A5/xzDD6WJZOY5
	 XbDKnDEOOkJ7x68teIwnkLJUGYg8ai35X5cwac2OifKk5O+QGEFlzXaqSiTyM3v8lD1nw
	 YLjK6H5cok62nnI6M868SofzbqBw1EkI/i3Rp2n9snc1aKhtObGidFUQw98OZJ5ZJMf2E
	 ZtPvoFaBrz1N569QCzRjp1t5haG2v9H91N/PmK0KBNSF7w3DAE8jCiVh6zn60lG1s0UIE
	 Ok9bhc9OWM9gDCLgA0f8gUup+DthDmX/PEa+sxRS3zj9rK43Do4/J+Vk2j+S05NRzXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd2oqJlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A1606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd2oqJlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47101F000D9;
	Wed, 23 Dec 2026 08:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014071;
	bh=/u7zIjcyNn+U+P3C5UOcc2n33P2q9oBz3kTiQngRL0Y=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Xd2oqJlvpxte4FscYv0fC8ilhH8Ye8BcqNRDOA1ZWQV5zuaj4N9o7OAApAowDCPfH
	 fMQXZEzcC/S2TKeGKcBdIqRPfUUZmWvBlj94BKpfyRakFHr6yOM9tr7SSbMYYCLXy+
	 bwRHtIxU3Mgf5aChJ8mxICo2FWudMGc5kIWgRwiNxWlZdnwqQN4J8STr04IOVL6fjt
	 ZZx2Yw7WqPq1VGVPoiNp9hnWQS3TO91RGjLIENXR2DwhU7dNAK9auBW5dYAYsS1kXX
	 xlWtCV5tb3n6ptnm2cvCNqKrl5R/b2blipBNlVxQVYvUw7diEKMTRO60LM7ss9gFrA
	 cnc+ghQOiLW6A==
Message-ID: <112f51a3-7a38-4abd-88b8-6f9311a5de91@kernel.org>
Date: Wed, 23 Dec 2026 16:21:07 +0800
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
 linux-kernel@vger.kernel.org, pdaejun@gmail.com
Subject: Re: [PATCH] f2fs: fix overflow in the background GC limits
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:06, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> limit_invalid_user_blocks() and limit_free_user_blocks() take 40% of a
> block count. The product is computed in block_t, which is u32, and only
> the result is cast to long. With 4 KiB blocks it wraps above about
> 410 GiB.
> 
> On a 1 TiB volume the first limit drops from 40% to about 8%, and the GC
> thread can wake up too often. When the second limit wraps, the thread
> can sleep too long even though there is a lot to reclaim.
> 
> Do the multiplication in 64 bits.
> 

Cc: stable@vger.kernel.org

> Fixes: a9841c4dbbdd ("f2fs: align data types between on-disk and in-memory block addresses")
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
