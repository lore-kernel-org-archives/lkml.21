Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819108;
	b=VlL4h6pbf7JQtZNH1oHAd36vT6ssvSCvDhDCPo+Fn8J1pRXoGJT/xn+dMIPMC6zYfoox
	 bCJxN5yNXzW6/sJvJqVe2DiBaPltgQ8AogLp5SOi5hy+T53RoofS0uvYz+ETuAN4LLEHI
	 4Q4UK5HFqDnoLruMo+Z1ic1Jm1nXipC0VCXqNSCJoUiPfUKqi6Y5/lZpS3rm6s5+qXaVQ
	 VIwJCWdaluS5msZ2RN+abHqv5ZZKfVZabeWXV3jxRNHEZ8DYyBfO2RO4Y2Gz1G6/VQbwB
	 gWVkA/4JouXr+yeOHH6ZrDZyEnovvMbtqaPmguDmKwuaKRiSRmvVrn51Ud0iDkRvZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819108;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uEZuhG0t80bm/yPSyqjPe4ujUEShHnC4lF2Io7AJs0Q=;
	b=lrUX/QRIWKnxVSuOcLr5rL/hzc/NQNmbd4RGJdRYDZ+Ddr7SUHkvJhnEIKuFpsHP/qdb
	 Sk+0hJfvKltW2ly4J4RH3wLAOXRXI7lQ/m+bLElFr25PrlbR7ysbH2oI+2d5j+V9NRZCz
	 +6/hlDZZTAPut3knw+mMyA7dCKSV48573XnrbagJo0r2Lf8nMe1U9zLzF3K1tiaV2isJ3
	 47TVeJutS6mOmSsuqpfyUYvbDDYQg5aMTgrhqJyFuEP4M3ZN1UdeB8WPGjZ9jDiYgku8Y
	 OPmU1dDOPpcYDd5fTy2Gz0deedONrCu9LWXT7lMDgaUyd+6cPo1YGHHAYdwecGmJ+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/FxG72v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDF7606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/FxG72v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF511F0092B;
	Wed,  9 Dec 2026 12:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819108;
	bh=uEZuhG0t80bm/yPSyqjPe4ujUEShHnC4lF2Io7AJs0Q=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=N/FxG72vfbYeeNBBRt5bViRUSM1CP1wKa0Wh3Oh/iaCbr+TKiKbUzwtBVYUDoMc5+
	 J+CtLzlX7EJFLjkJWMTpwu9xsKjHlPaVnLeHA8fFStQ0aVWC1gADJ1S14zogtYoXnQ
	 W6FlJIwgtghZuoc3ilhWM9f5EPyKOxrXnRdmRApPQbk9YW7BTDRSiNvIMAP+bkX77q
	 /K2sk0BaJiVgfVZ8TSdsQB8/LlKUBaKQ/EvRIpTUbD4XOnIAxeV5fo4Asn9BNXSGe6
	 Q5EAXZHEuyCU21+bGaAGHyM/JVopfwTVBXE5/xWzBEPZZvBFbjwzsZ8Tb4XO42Jcwg
	 7/XA41AA/nLTQ==
Message-ID: <37eadc85-badf-463b-853a-4dd18ddf89a6@kernel.org>
Date: Wed, 9 Dec 2026 20:25:05 +0800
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
Subject: Re: [PATCH v3 2/3] f2fs: require write permission for
 F2FS_IOC_RELEASE_COMPRESS_BLOCKS
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-3-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261207235233.26615-3-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_RELEASE_COMPRESS_BLOCKS does not check who the caller is, so
> any user who can open a compressed file, even read-only, can release
> its compressed blocks. After that, writes to the file fail with -EPERM
> until the blocks are reserved again or the file is truncated to zero.
> 
> Require write permission on the inode. inode_permission() does not
> depend on how the file was opened, so a caller with write permission
> can still release the blocks through a read-only file descriptor, as
> f2fs_io and Android do.
> 
> Fixes: ef8d563f184e ("f2fs: introduce F2FS_IOC_RELEASE_COMPRESS_BLOCKS")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
