Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819125;
	b=16sTNZ9tOlkR6l2m0r8jeR9EB69TYsipp7rB8BIr5TsC/FOs+PX74ERqeWmxkBQjm4XO
	 QepeVUMFbP7xYiqGlNbPTqfMDX4ihuVGem6s1R5LE5w2iE+izUklx3fiiuoGrhWGdhotQ
	 tFirLqAZzaxuhltEDK+zkK+7ZQjlyPZaYLpJ+2zL5dpwepGQXkKHbbREipoJjpLZCN59o
	 G5ldLhfxopQ5butfffORDXXELg0HHrPqGiu6U1xOmJ6pRxyze/J65dRIqOlFRqRsovQmb
	 2ACEHwQc164pXFsFAIFRXCavxwD7iEnXtmV8/9dZBEmUQmL1cPIOyOYseYGfBcIeN/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819125;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hhpuBKDKvmjEW06T3GCsftLlAbCpgX6rGn8DZLavxrQ=;
	b=1Vl6OE2wAWNxUBZh1OW4MqKvpJDhQLPsnsjwO6vsALbktm5OQ10a52okjR3+Efl66SoZ
	 8XkUgOQ9whBaW5WvDdoWpFE6ndUzDPhsj1M4A7xhxnT2F7hdnNrLH6G0wv9KyK0VJn26G
	 QJDB5WMLFLKnDP98tCsTj12bb28DXFKjUgPGmcip+rYsVAgxnztbLfTr3G1ZhezUwkWQT
	 hfP0njGVyelfpaTAIG4lnO3v7Aqg8Pqgx/oJKFLFM9Vmz/KPewjKX8L7pYxqTWkZsAJc/
	 E8KVqkZUolYJHEkrPP51ljV9iIJ3CTAG6ndkyv5pYUYdIVfVNh/gfsOyva5l3JDR3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmXOrWrr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E13606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmXOrWrr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499691F00A10;
	Wed,  9 Dec 2026 12:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819125;
	bh=hhpuBKDKvmjEW06T3GCsftLlAbCpgX6rGn8DZLavxrQ=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=ZmXOrWrrSnhAyYHwyW8Hn6Mfr6QfN/bjzKnoZEE5TIuUNqpZZ7IkDGN2cPMiU9Gle
	 Q+s8j+jGvyjv/BQdgzspVSEFlY/hv8n1U7H5+eKYnFVNjQcABQs+8ZAO9FcfQnP/Lc
	 LX9H++n01o7Q1tPFwx9iqdqk7oZKX4kl71/7qe4sljQQzWiRezSNy5nsXS0jTGfwad
	 vYO/hsDGyxd4BRsj05uwCeD6M/BOuFcWk08ucUwBXmu7SOcKlzYp7qHCgdspI7Vbkv
	 5Jeim2a8iinfJEQ+qYbPzrq/VWRXiprZ0gSSmlfZjncehxrRS/L1cAzhDBXgu6sELc
	 MLqHePb4IInoA==
Message-ID: <82075873-8d2c-43ca-829e-c11a43937127@kernel.org>
Date: Wed, 9 Dec 2026 20:25:22 +0800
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
Cc: chao@kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] f2fs: require write permission for
 F2FS_IOC_RESERVE_COMPRESS_BLOCKS
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-4-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261207235233.26615-4-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS does not check who the caller is, so
> any user who can open a file whose compressed blocks were released,
> even read-only, can reserve the blocks again, which consumes free
> space.
> 
> Require write permission on the inode. inode_permission() does not
> depend on how the file was opened, so a caller with write permission
> can still reserve the blocks through a read-only file descriptor, as
> f2fs_io does.
> 
> Fixes: c75488fb4d82 ("f2fs: introduce F2FS_IOC_RESERVE_COMPRESS_BLOCKS")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
