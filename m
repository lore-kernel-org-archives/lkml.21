Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818227;
	b=2Ex3lEkh3qPADavfI+uA/akdPpkr7HOupQgvmnuylAJZmgswgp5syJUgLVsrzgS1ceA5
	 cwAO/znlPvI2TtK9f6IvEqaGFZlLRO41nyLfg1eeGqvBhUtR6MGtityrFYtYM+pvSg6lC
	 mBH441OUNUtbKLyBTJmKVkTPTTQl2xYDz/OhBnWjzlhQ+2R1ePc2CGO4cL1QkDr9GlJpn
	 Zn0Ch7Kd4r0UdynSjN/k5jUcXD35xny51Oz32LBfP/f+fd8c/9a6uetg/FwkSOyUOYDCk
	 zSaOBVeMtgIi8Ci0tJwyCb4KQljmZuKVAIXWXeRHG2/BDuydyUiRLSo7QDiCYLCEJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818227;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=946LqVPs/xf+VzOg3gXhkSUh+XzEzaxKhMgOYaRWHyE=;
	b=j1jZBqcWl/kPy/kfen85GoFVZnnGC96PAAH1bMcWx5P3nUipcp2GccmpEQMC/hMmVRvZ
	 I1gtx86LH50lGFZs5kSmktdoIWsU5oak2zm6Ytb/MTn4EMcu95xShq2lt1BiuS+xDVcD1
	 zMR/EfUKXasZg2/KubOA9s130Fu4yfcRq7kHCo5PeM7QtUlNBMdDqVVO4IdzMkap31tU5
	 xawY/OYocaPoaVkrp/+0r59UkbwMhJWOmlpY7iNkqKlT8DPOLcY8Tj0wyAppZ2WOcuCBB
	 QPh0FxaA1EW8io9B3a8HIne/PIB1dQARffvN4A3eFiZHSiqDMMvc+30uCx0ekbYIM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATOWlga5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71BB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATOWlga5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CF31F0092B;
	Wed,  9 Dec 2026 12:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818227;
	bh=946LqVPs/xf+VzOg3gXhkSUh+XzEzaxKhMgOYaRWHyE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=ATOWlga55mq0GYtWGo8Rrq2+nXJe6qDaKZERPY5ctDeV3lUbIfziTIrDwnYit1GHY
	 ffzYd/Czp1OwBRtYMafVuzwBJaIbC81taA+6jjJhf98GrED+lRlk9MIOjXs2x0C3fc
	 zHdUW5UKLDBMI5dt+4CTFVBJEQ5VqP5eaOfihEdmQLyHLjXQ0bwTiADB6UJxJ+ehxE
	 whsNmZk6jv0T79C6PAv93/qxdmVs4ZYXT/UzmDkoZXnY1AWt7Q5bkPNSompE89/mXg
	 9iT7Ft3elG42ASLiZlgx70PQdcgZ/KTv7HrXm67s/PJG+CC7tqg6CFX1W9opRb4FZl
	 UiYN+6Xn+TFWw==
Message-ID: <6a46fdfd-fa46-4cbd-9376-3e3fe9f54dbd@kernel.org>
Date: Wed, 9 Dec 2026 20:10:25 +0800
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
 linux-kernel@vger.kernel.org, huangzheng1@xiaomi.com
Subject: Re: [PATCH v3] f2fs: add checkpoint step timing statistics to debugfs
To: huang zheng <huangzheng9869@gmail.com>, jaegeuk@kernel.org
References: <20261117070016.3457670-1-huangzheng9869@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261117070016.3457670-1-huangzheng9869@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/17/26 15:00, huang zheng wrote:
> From: Huang Zheng <huangzheng9869@gmail.com>
> 
> This patch adds detailed timing statistics for each checkpoint step
> to the debugfs stat_show interface. It displays the time taken by
> each phase of the checkpoint process, including:
> 
> - lock acquisition
> - block operations
> - flushing data/node/meta pages
> - flushing NAT/SIT
> - syncing metadata
> - waiting for dirty meta/checkpoint data
> - device flushing
> - waiting for last checkpoint
> 
> This information is valuable for debugging checkpoint performance
> issues and identifying which steps are taking the most time during
> the checkpoint process.
> 
> The statistics show the longest recorded time for each step, helping
> developers and users understand where checkpoint bottlenecks occur.
> 
> Signed-off-by: Huang Zheng <huangzheng1@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
