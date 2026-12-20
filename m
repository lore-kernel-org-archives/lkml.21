Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779932;
	b=OdrS3SgCjwAUR63kyTtNd2IXNbR1LUfJlAmCnFPFpg365F1W5A8Dn5tAAugXSUTm0oGh
	 +WXTdXnzJJpuL09XzYLzy8LOcTPWQu0jEeRO0UMKj6xb9xdY7Q8+/vBydpfV9FkRJKBbX
	 aLD/SRrU+P+yD/hCoPPZzyaASeqFVy8XaIc5e9x3oekrY/4vVWFpsF3jVgWb4/WDHWR0Q
	 tmVXTBQeYNFH9/Hzded5tyIFcY8UxiD5pqDgHiaasG3+oD1cVu26MPi0gIg6QY9GbClx+
	 XOGErCx+nqQYDAeirqKx7+UNZkDe5VWdznGU2U8ok/UJCpPoyPaesQnkkUytU7d9KVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779932;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZih47UGS1DTTRTjMVZO7qREZoaTUqSSGTwbQOEOXFE=;
	b=5S+tVtARC+1gHs3Tfb3waG6xzVLnKLlrmvBcKZisAtHE6WFVJzSBuVBsOM5RlgqyWnhi
	 A8qRTZ/agTpQLYy2ow/EaLVATr+1PVhluaY8p1Ie30n33qNrOtQ8t4uxngosb97oN9Xgr
	 8ByHRhNhCdq8nYI26SQbXE/ueqS2es0jWekPHNG2zGQkYvLUske8YbtfVf8l6niKBkO3J
	 L4sdvQeFMMh98MOH8/+s1oXiO0Gfyab+UbyRvmBL/ipGKD1+Er5UB9ATwhu8IhzWWDP3a
	 0kgm/X2f9h1CQIkH8any+NRu7FlJ2kT3Hv9QV9JLVruNWOZYswqKjm+SfS0/CMXK1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClNHTJZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA0D606A31A;
	Sun, 20 Dec 2026 15:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClNHTJZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186111F000D9;
	Sun, 20 Dec 2026 15:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779932;
	bh=YZih47UGS1DTTRTjMVZO7qREZoaTUqSSGTwbQOEOXFE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ClNHTJZfu9MfAqgWODN32t3SCOwO7KsFLNqX1FqDxertg+aDqaQwXnCbAe9kdKm8o
	 cY4CpI/U+nSP296pTf1IWiAYH3UerBBygHIo77pUY9nNYn3UmDanYdhQ2iVSOt4JJz
	 zhyT3ntIzMlgau6guymyehkx7PTWiQNUxMOJQpvE63gaZ7dd41hJr5sVtT7HRXt2no
	 WUsprebwM+nS6vajKbyI5av0foZQnGjOO0niYh3qJ4TeYEOCdFlYIWyLSGKg6DKE2x
	 PHVUAhFyg0X8hDbowmSfrQPtkfWjs+tr5/EvWk78EK6MzzWm7FoSBYx2PrueFSDPQP
	 lZ0VNzkJzx2BQ==
Date: Sun, 20 Dec 2026 07:18:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Ido Schimmel
 <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>,
 Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next 0/4] ipv6: follow-ups to the superseded pcpu
 dst series
Message-ID: <20261220071851.5e9e5fe9@kernel.org>
In-Reply-To: <cover.1797513940.git.ralf@mandelbit.com>
References: <cover.1797513940.git.ralf@mandelbit.com>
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

On Thu, 17 Dec 2026 14:47:22 +0100 Ralf Lici wrote:
> These are the follow-ups promised during the review of "ipv6: move
> superseded pcpu dsts to the uncached list" [1].

This needs Ido's ack and we're closing the release.
Let's revisit/repost for 7.6 after the merge window
-- 
pw-bot: defer
