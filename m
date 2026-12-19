Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699624;
	b=VC3hWutJwe8gpfYqnKRStfdeU0Nj6/ClPcM51Sx38Y/3SQiKmpRDy5OhbFdWK3rSPnyN
	 zMYNXgvjiQSZFxvK8RaMccFqC+o7SLN+nVEDplhhW702oQcTLnizZfLECP2ynlUxB+tfx
	 kloShhQ6B6JXVpJLVqUhhtr31VGyk6xR4SRbaH6pdwLHbOaTn9axgYmUZmOvzCb8Uw1dA
	 2jrDI9SuX/MXN0g6wub1zaOMxQpQuXn4Y5VCZ5gIhr8zRtCBHEawkMBsfDbRy3H7wF3Ja
	 kCplcpPJG7dofnoWpyo5hSVUH18tFZ+VKTW9gdjy6o1LGgW4enmeOd2qWT+KJp5FFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699624;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hHQW/t/nvGb6jgD5G11gYxIao+o+yz/CjGB/N2a45Uk=;
	b=RnSLZNyczmlvuAfRAiFvj0dy8Obwg67JAgSQ6VFBdcazQoz1+OuJDFayhWyFQP3Q7Kdk
	 pePBYYvq17fdf0YMYbf/AjotahxnnGE77Z1wn9n+XkDraZMN55zkO7Fy45V9WHkR+7eQc
	 tyABCCRdHpEzh6/8UTxbqi6OafSCoPZ7Muffusl/4zKx9k82mS8k/v4JD5pcPrkAw565H
	 EW4lax0WA23Voco2lagcBDXUG3+hSCxTxEQnt2sqBpQW3XcPRZJhDKa9p6iLBznA+flr8
	 JmKo3bpnRceMZtYGCQI2OubHsKQt1KAB7PlxVLdXHt5pJuya/I+2Bu15C3F6W+bz3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=pglH5FCK;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D3D606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D3D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=pglH5FCK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797699621; bh=hHQW/t/nvGb6jgD5G11gYxIao+o+yz/CjGB/N2a45Uk=;
	h=From:Message-ID:From;
	b=pglH5FCK/rDmqbwaJ1wxIcuGI83mc+HrNYRyKt7pIFEDJiE1ee0p0St8Rt0y6P5uP
	 9Sfj29/qaRPKRUg/l5+OUK6rawKdUDWnjMrdQWkS3GT+2VIi54LSmqyyNiTtNk284W
	 0oR3Ex5dbgmfoJVLSk7nC9xHWG0zPfcC7BXZBvsw=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 545FAC06AB;
	Sat, 19 Dec 2026 18:00:21 +0100 (CET)
Date: Sat, 19 Dec 2026 18:00:20 +0100
From: Willy Tarreau <w@1wt.eu>
To: Daniel Palmer <daniel@0x0f.com>
Cc: linux@weissschuh.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Add fallocate()
Message-ID: <aya4JNBi9Wj68UJU@1wt.eu>
References: <20261217121555.4185061-1-daniel@0x0f.com>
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
In-Reply-To: <20261217121555.4185061-1-daniel@0x0f.com>

On Thu, Dec 17, 2026 at 09:15:53PM +0900, Daniel Palmer wrote:
> Add fallocate().
> 
> Changes since v4:
> 
> - Originally I was using statfs() and that is a whole can-o-worms
>   on its own so this version doesn't use statfs(). The test should
>   be safe even if the filesystem is not tmpfs because we don't attempt
>   to allocate when checking the argument passing.
> 
> - The syscall wrapper uses __NOLIBC_BITS_PER_SYSCALL_ARG to work
>   out if the argument split is needed.

Looks good to me:

Reviewed-by: Willy Tarreau <w@1wt.eu>

Thanks Daniel!
Willy
