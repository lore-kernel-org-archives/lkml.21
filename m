Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594828;
	b=y4LDh19h/UpvV0iQutiKMnP47pZpwadV2wF9nTJVkQOEUbEHSmOZvPCNYBaN16yk5gtj
	 S/GY+PzAVy1ocxI80hVN9zSX3NUf4F/4vgwy1AwY1G26oo4fDpVmDqrLaE+oAxQBzDASR
	 abNKL2PMnLQhq2Mr0CvOvIrA/xy96QZDemjSEK4ajrrJqMDR2gN9Y5YPKQW6LkG+OLjvT
	 VRRWckSlxHaJ8Vyz/GmdP3+tZGAW+uVr2MMbU6UyvLElMxgr2e2hdxnE0EU+Kslg/Ufyz
	 NmI0L6X2VnxcpaSWYgAcTFsSZ+PjfE6EFwT9W6P/dOuwIwgzYPMM+THAIxVhsx4AuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N78430IzSlXsUF5ZFQNZ6o+8byXiNIxnv3R9x9mnR68=;
	b=vl4rG1diZz3EVDEy02PawJyDp0LHgwHRqBingB4l3LMCV5R1xoV2F9ZzXg+VE+C0zmrT
	 FqOebHQdUW1X2x7EAoIm1AKw7UGdRB8vlTyhu7xg95rqtEUGTzxsNjzrcCbpfCO1ueU4j
	 htHebsrugAxVCQavgZl+M6XKtTN6noJCnU1zSZB2SikIg6zEc1Irao3OLgMNK0NBuByI5
	 Xba8sce8vuYXxIFwf66b3aoNNsjLtVg1Ga5O2VZJpqOTJUimlsGrWQ6MY7oJDxEqHdgPC
	 IsntA7MfTbidomX0D5Kkc+gh0abYmlU7S9XHD9BIeXVj8HfPZ8Gq1Wx2l+idZXg02ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yMT5M9dN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68A7606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yMT5M9dN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090D61F0092B;
	Sun,  6 Dec 2026 22:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796594828;
	bh=N78430IzSlXsUF5ZFQNZ6o+8byXiNIxnv3R9x9mnR68=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=yMT5M9dNuIuoy2KDtG4nUmAmbT97CFdMvpAWul9isPWz4JaN6obmvjIS+kGINn0XP
	 GkDhPJ1OaY7j4r0yz/FQ8FdRSRcAF/eS/OEjednwduNY08HrrSuTxxB5mQMCL3I6D0
	 CCHWUGss1Tr7+9WNqWGn1Qw3R/XZFak0zH83tgy0=
Date: Sun, 6 Dec 2026 14:07:07 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] btree: improve performance of merge function
Message-Id: <20261206140707.b0348f47258c40eae2203614@linux-foundation.org>
In-Reply-To: <20261206131852.57945-1-himanshu.bakshi478@gmail.com>
References: <20261206131852.57945-1-himanshu.bakshi478@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun,  6 Dec 2026 18:48:52 +0530 himanshu bakshi <himanshu.bakshi478@gmail.com> wrote:

> From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Add a remove leaf helper function that doesn't balance the tree and
> address the TODO.
> 

btree_merge() has no callers.  Nothing in the tree uses btree_merge(),
btree_merge32(), btree_merge64() or btree_merge128(), and the one user
of lib/btree.c (qla2xxx) never merges trees.  So this makes no kernel
faster, and with "compile tested only" and the lack of a selftest the
new code has never been executed by anyone.

I'd prefer to get qla2xxx using something else so we can remove btree
altogether.
