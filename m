Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991700;
	b=g2WQtgf5yRfL/egKYlhuxA5rJvvs6Pdo0KTVSL5bdR0xLY/U/wXVkWXlBVyOLTsC5Hbv
	 rAWDqzZjAi1Das9lmrGw9BAL0hNONrVrc5kMCxxWv71lm+OjokSlKPL+jmr0fU1b6687N
	 WXSj2z/lFTtGYTOA0LQkQm+VhAmGztdT23zw/skzgFDT3FeYawvTvhqhWTuhP6A3/uoW6
	 7rWKZhaC0eeINNWfy5S142Uo0rOeDl2cEeHTRHaHXwTCfiBuyQUqDAJJ0LGxcNqmaZkdW
	 ekgZSXonjOuhU3oz5aoPySyXFuSk61SXrnK1/gaROn7sdYLgx+YkfkW0khFMNkvzaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991700;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=TgerrMwnd7TWQrqukNZKznonB/Ng5CZ7JJqbO1A7b4M=;
	b=FQ0ooEsYBkGWW6ae1XG3B8ObcPKNRwTjNC7ADGGYwNM7PVHfxYV+aahEl0k7DBvaGaig
	 2UuCjrNiV6zdWXUMDQ/FU3WaP3UdSZBcA15Vvg09KIVREEe10A9tYWHo0UMQONfl0PIJg
	 etAr2r1OyVfNBwv1Dibh1Tfg97KWMP1/s9v+N3vEQIFjOnZnEN2DY5D8gIP4qGSaatN1z
	 eXjRO+z5MFOOkXRDUVCuIcUd0lDGr7OOPtbzpKC6+KUC/1FGM461ry3pTZluxo8jqN3gf
	 xUggkjLPKMQ1KRaUioW+SseZPGC43TxO0xRi4I0gQ85K/X3yVCxtfXg/zJaXPUFsH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihe4zbkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE057606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihe4zbkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05361F000D9;
	Wed, 23 Dec 2026 02:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991700;
	bh=TgerrMwnd7TWQrqukNZKznonB/Ng5CZ7JJqbO1A7b4M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ihe4zbkbNihBgWNo/0TrrpMJLJl7P9gzZZx6Wheu0dsGHaw4hLSSvBGHexqnV9Taz
	 ZspYOwy4MH7M/KALWE2LKGRoDp75Fn0XnBhuHSeZuxfsWCR1V5R1K1SQnj95Wfwptg
	 Oz4cyM7dxt8hQreTfZz9O972J+kBbWRB2HGxPD0pNrhd769jpgn6+iODhYiCvA4VrN
	 hB9hobU+A75Hdr6SofS8T9aX8nIUwY8SzCM+3cO90JMEzGvTNIpvtfPYOL2iRNIOI3
	 eWagmbbYeKL3WeYsHVuh7WnDvPUaIK4fq50D4/HRCLv/0sLpR9G3Yn2A58nWkn+zoy
	 fe2w6iSqWzvxw==
Date: Tue, 22 Dec 2026 18:08:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pvcalls: don't trust data grant refs and ring order
 from the backend
In-Reply-To: <20261212155943.905304-2-oss.patchbox@gmail.com>
Message-ID: <f121b34d-73bb-46fb-e8d1-7b1068a7883d@kernel.org>
References: <20261212155943.905304-2-oss.patchbox@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 12 Dec 2026, Yuho Choi wrote:
> The data interface page of an active socket is granted to the backend
> writable, and the frontend keeps the data grant refs and the ring order
> only in that page. On release and remove it reads them back to end the
> data grants and to free the data ring. A malicious backend can rewrite
> them, so the frontend ends other grants, frees the still-granted data
> pages for reuse, or frees a wrongly sized range. Keep a private copy of
> the data grant refs, and free the ring with the order the frontend
> allocated it with.
> 
> Fixes: 235a71c53903 ("xen/pvcalls: implement release command")
> Fixes: 9f51c05dc41a ("pvcalls-front: Avoid get_free_pages(GFP_KERNEL) under spinlock")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
