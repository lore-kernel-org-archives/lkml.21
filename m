Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248826;
	b=5rUui1Q9FLrBUedFaV25ogiwZURhKcU84UpGPXQkA7cfn6dUyn/NHOHrtKiPInv2Y1uk
	 6IFUFxKAc0pPgdO5Mwfe+BDehH7ooQxV+R58xN0V6mhzifChEgjoi4Ejir40Nb8Q+dyLh
	 PBQFuiuPADayiJJ0h17NNBXm7SWlxZMH7LUHwigmVx1VHtIxz/4hcY2pSiBEbbgnTzMjI
	 WIzdK01LxDnPlsv0z66mOsFdEzrn2bFK6RcNOaYF5sRHH1JrEhr6z5TdQQ21V3ENRv9op
	 6Dsj8xIK8WGK0zyJpP++YnPuYHfEv6ykUxabJTuQhE0X0e33oQRgNOWDBH3l7SMURcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248826;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tPCKh1f1BB2fovxJYBF1RgaphgDkrZz5HsEjIXhkOOg=;
	b=ck1DGiLKr/UqBgJuZPp+DA0X6HLjxKogWknLQObXwkF/9F+nbFnG536dmrN2pURkRAWb
	 imjvc5vEinfgyF+b92+Oc0gDCyvlmKqv7+AdqkA5JdPFNKe7PrsmZ43ZIl/3+PrSPkudj
	 9xUr0eCO5fGs0nQN1dOivP4Xoo+updLTycEJuZ+UpqxHCgbqYvWPmsRPLhAnRTbam+oA+
	 uJt7m2RLi1qLxVK3YZouzhNx/7MCrS9E+mHyeQZDyPxjDva/Lldw8ASNZtRoyVZ6viBIp
	 ucHE0V+S5GhAF37K2qNb0dPQPGpI43y/5dbViZBuyrXPXdo5BRMBAREDYA9CWeBqRGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mckr1opk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FAE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mckr1opk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2701F00936;
	Mon, 14 Dec 2026 11:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248826;
	bh=tPCKh1f1BB2fovxJYBF1RgaphgDkrZz5HsEjIXhkOOg=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Mckr1opkgDVxuYykjxVDYdyOARzRDfSXFVe65lGvi9MeSy+tt3zx0NTHFfpdoePHs
	 qruwBghA/juXGvPlKyvucG8q50WH3JBe5o+9WSTDn4vFW8QlEUVD2F58Ls8FyJT4L9
	 pMJjBdcXb2QUZcfTbEqGQOMH15qVIh/SsGaLilT+WETloj+Nghz0nLmuodXQG64yCJ
	 MthEpvIaykS3TB75UjrKDyHt4p1T4Fo3njDHJxsB9PfcMPWeKQRSHdGZ15L+AiqbPN
	 GxAx/IFUUgWOislNVAlNCe3ResZYR6stdjCA+f82f2LbHkVMmiM/KOzVnqVmSgioNs
	 j4WtkaxbT2WtQ==
Message-ID: <d873d66f-702d-4f3a-bc46-db3cacb6bfe5@kernel.org>
Date: Mon, 14 Dec 2026 19:47:03 +0800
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
Cc: chao@kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] erofs: update module description and authorship
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org
References: <20261213152030.11475-1-xiang.gao@docker.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261213152030.11475-1-xiang.gao@docker.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 23:20, Gao Xiang wrote:
> Use the formal filesystem name in the module description. Credit
> the EROFS Development Team to reflect that the global open source
> community now leads EROFS development.
> 
> Cc: Chao Yu <chao@kernel.org>
> Signed-off-by: Gao Xiang <xiang.gao@docker.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
