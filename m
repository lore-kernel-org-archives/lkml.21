Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435860;
	b=ZSjAvG/H3wj6QNgBvFEyQVBSDYm7x2jxt3/jNE/0ipL4GPrzBT9ZrRGi5GKXHr+e6WE/
	 rs1ES+jOZRzJ50zGBV1Xn/PaWdvKqMmCLXMwMiY4pt0CNU09A+ESP6kqqyKJm5tK4L9BI
	 xOVhoqeKw2eKkZhKekeBZDWh83brKV02m8BVnbpplVfMa5s1a2bl6hcluuAZse3Jqnsz4
	 hc/MgtWBUpJs22nkVNGmO+nemKK6Xc1nI27jdt0yLSMv81zoeoAY2iZUm9DH9UAyHFVvx
	 CDwSKLwkVwQ9zw42AehfqfnRzz9kIG0/L5cOwwzMsuANtgCBgXSNGh4GUVbO5zmpNnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=meuQ4ETLOcsbiGpGN9gqDmh/TGaFbonf18yYwNyNSBo=;
	b=1d6dVXp3ZUCWalruidOc/dAiITzL1x05icKOs96Wmb2Rdvmrm8o2E1n7EvrrNbcNrvqB
	 6QATffyr+SmENVVFwTxxLfXNx3AOZKZ3LBuLNaQp+BAY2EEfU0I0tFQjp1xxREUaSg8VJ
	 2pTOOHscknH1FSXjMEm79S+yjuBqJm+nzMySSdJPh2oAF5lDo6kFdFh5eLSVIhWVZMuIS
	 1OJGJmIm84FwG/ZDhodCizxy9po6X3ysdbHk5mCdwuf8iwXSKzRK0rOzPPNujXF2XvBCd
	 F2NNHCE7DsEpwXb+XNN8LT/xqQelyyIEtHfRFKiloaQnngvFXJykVquOPLI4UIeQlPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR1F5pFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2743E606A320;
	Wed, 16 Dec 2026 15:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR1F5pFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FE31F01568;
	Wed, 16 Dec 2026 15:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435859;
	bh=meuQ4ETLOcsbiGpGN9gqDmh/TGaFbonf18yYwNyNSBo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MR1F5pFpP3YFhMXD+IC3rs7SntHuesUBGV7U3uKim4xHL1ah6T6+Ym6U+Ynvub8B2
	 n6ZZ1XllK4SYRHT2Hahf8OrITeMHWSvLm0r/ooJ4INbvL2WE1sfP+CvkmLFt9AaTZw
	 iXhbksNm+jFfFjPxOYCk9Ve+mEUVWG03vEZDRrt0ONo3E2gEjqKlKgwYMZFnWVx6Ui
	 t+Xd+tWEN+y9xKnD+z75qQOMWESxrgr/56cCFq81oyMl9boAVDOoNywkghbhNlf1DH
	 7GdOXbcrCbVV1/yRYFC8zd/ruNdTrX2qnsGC1eF1R8Q+fImwup7aR1gq/64rZ+Tb+V
	 72tMBSbLvhmKA==
Date: Wed, 16 Dec 2026 07:44:18 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell
 <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, "David S.
 Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] tcp_metrics: hash the destination address with
 SipHash
Message-ID: <20261216074418.4c0054b3@kernel.org>
In-Reply-To: <20261120211711.75786-1-juanagusnicco@gmail.com>
References: <20261120211711.75786-1-juanagusnicco@gmail.com>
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
Content-Transfer-Encoding: 7bit

On Fri, 20 Nov 2026 16:17:11 -0500 Juan Agustin Niccolini wrote:
> Subject: [PATCH net v3] tcp_metrics: hash the destination address with SipHash

AFAICT this patch got lost due to various maintainers being AFK.
Please repost to get it back into the review queue (unless there's
a reason it's no longer relevant).
