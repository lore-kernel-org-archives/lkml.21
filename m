Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817563;
	b=nYgtSP4IEwceeUOl1ToXeU+4QRFrWE9XJ9edEq+pTMRdC5tH+aQiiWhhyi9xzw+jXPbz
	 KuXWKcHV03DM3lNr3+3VgC80vmA0Yr7mqtuv5k9D0HjzzAJQlvVvb8dnFjbldqqA94+A3
	 i8eTfeGCbR8YOTV0xDwq2esZHB/Mg3YmS/MH+kh5YM38kqHQC5kgP6mYXsGiJUr2hINeu
	 0TLfd4TRyzrAptF6OKDJ1/dJxCRg936SKY4gBl7ad7rgPOfVRlZJ1MozjWBePRRIp+onG
	 tvLL7lB4aLiQjlodcavV7qI8ltRi5W6SPCS6FDOmc/YVfqdO8JcGsMvdRvEwSD8MLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817563;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/BfnppCVUOYUfHs61sV4oMlDolQsEWjh8f1HpMsZ6aY=;
	b=P9pXUbqU+qW0dxC/qP1zB8ZyJiQ/ItOWGSDxGF0nz2F23K/br+NsS0g0eJJchviSo86M
	 1+XN6dkwOVf74FERIF3xWF++X6fgDJ0kx3bAumMQtEkAnsDVYF/c5Ubbnp+tJjXzstdf8
	 OJG3Yc+rpqpRY3SahD3d+q/Q9mHv6h3hT6lgobxCMrWO4JQjlm0oWhdDKhKj7fhcgBOky
	 zm89I/XI1N8YNHnaxO5jpTF53Fe/UsVE2GGfoZCyqysVJPkxnvqSGt6Nhf1QdgcEwTl8M
	 AkqUqboPAfXKvnVF3EnN0nqOSuRtbGCvkyY9fliIDiGrj5bTfSt3FWD+kzXGTJUYAmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NHrn/ylC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74C1606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHrn/ylC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53961F0092B;
	Wed,  9 Dec 2026 11:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817562;
	bh=/BfnppCVUOYUfHs61sV4oMlDolQsEWjh8f1HpMsZ6aY=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=NHrn/ylCXS3u9NEJePtY8DPsE+ptcqz9Bee4EWitHXUPveOs73l8qiHmIno1zuLlA
	 l07ymtMboD+JJLmHhx0TEYUzhrpSdLDsrg8AlMnwrZtmjVn7Up3ZJvj9PYYa+N/QWL
	 i4OCR+2k+aoYXq5hM4Fx7XDHnhzs3xwQD1Wm08hCUxx5klasp6bB2FS9AZ6/rceDrd
	 lWaggww5INVLLW9/znu95xSWxcWv+7o7pDqBtSr+YcFAZvolYg8ATcfyw13jyat5nU
	 Iw7fN5OdYNjkW0vs3WPMZ21xyY8NfYWCahh2Eg83/fnpu+4K+HKfSb9TKU2O+WRJ+U
	 OqcljQoz3QYIQ==
Message-ID: <cdef5e85-634c-4891-86cf-b60d0d1f26f9@kernel.org>
Date: Wed, 9 Dec 2026 19:59:20 +0800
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
Cc: chao@kernel.org, Daeho Jeong <daehojeong@google.com>
Subject: Re: [PATCH] f2fs: let f2fs_write_cache_pages() flush a partially
 written folio
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261119204229.3895622-1-daeho43@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261119204229.3895622-1-daeho43@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 04:42, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_write_single_data_page() writes a multi-block folio block by block,
> so it can fail after it put some of the blocks into the merged bio. It
> does not report them on an error, and f2fs_write_raw_pages() does not
> count a folio that failed, so f2fs_write_cache_pages() may not flush the
> bio at the end and the folio stays under writeback. For that reason
> f2fs_write_single_data_page() flushes the bio by itself on an error.
> 
> Report the submitted blocks on an error as well, and count them in
> f2fs_write_raw_pages() before its error handling. Then
> f2fs_write_cache_pages() flushes the bio as it does after a successful
> write, which is also what f2fs_write_cache_folios() does, and the flush
> in f2fs_write_single_data_page() can go.
> 
> Suggested-by: Chao Yu <chao@kernel.org>
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
