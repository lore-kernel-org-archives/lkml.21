Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108821;
	b=rzJtPQPXjIbpNF71RYp8AfE+LaEEN+pcDQ+aygP/wVJLNMPiBde1ctGV10eOOHgmqMW4
	 cPi4VE3JLFbzNXhwose9KemDQaIPQmvAwLHgP62fj/nGOx3IiQgPNj213JAOebpdikKR+
	 mo0u7jXdJKQMpU8HOg9m0RpQaSXB4hx3rO2eu8wv5mFPVk2JSpUGuePr8Oi5j5MJNsWV4
	 O0cAhG4ywBpCik10oCYkdrB7RT5bftWetfEUPoFV5AUepK8Z3A8UlbhXq8FnzKubpOlab
	 4RJbWdhrkRuLhjqJf04+SQM8Fj6Gnrb9SD+U0iC85rGX/I+GMB+GfB+q2Q059v5cerQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+AYVZqzQTTtJT8ScpxJ07fpgXSs2Z8/8HlRo+UWqJ7I=;
	b=rTpE2O0cV9LOSNZR2LoXu9pGmgASfwwspFCSFbV3t9tLNh+6vS7Fc385XNu7kTuPmNv5
	 rGOhDchEUyfGSqEH+o9IpwrOuNMkIagU2Wnl+/W0MDfoA8xxOOWxjlWINkrlbxlPd+u2o
	 xIjlvmkUVtVYa+6F4jjpRdVxBxp4b9ZxzpUVrQaU4GxR4glelQHuFd7Ph3jJYdO8TsrAa
	 75fyRV8nfTkVKYUWpo5hTLZ9LnDRw27BQx9lRA61ZxpU0iJ2fTAkNNFRwvypY8Xnv0C8z
	 7gAuNozVlAEYi3wpGlzptNkBVriiTxYQNzOXO4qyH0PDZ9eUkVqSqUzaXZg1XY0BUgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFAdWGMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE65E606A31A;
	Thu, 24 Dec 2026 10:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFAdWGMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE151F000D9;
	Thu, 24 Dec 2026 10:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108821;
	bh=+AYVZqzQTTtJT8ScpxJ07fpgXSs2Z8/8HlRo+UWqJ7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nFAdWGMgCzn8VVAwyk8M3qm1PX7d53+aH5hn52GhYrAdwVGLsPo3Mjt0qr2mVbyVV
	 0sd9kPEKZBN0W9XJaUywv41Hs/MV4KBg7jAefXpBpJDCfI+3UZt0vhJUhOrcKQB4Eo
	 SYn4vCi65B00MOAvvzjAQj8gSWyoSLLKApJooUQJ1hsS/jIeIyufuCFyg/U+eCg0YZ
	 xL4ziiWxjCtaLjXjR7hYlV8pD8z/eaHN47K4PKhbOCs9uz1K9uvGf6a0ydPJqb37ui
	 mV7/wnF9fodO7x88pUE8Gph1pzxHPeDw0jNKkao73PYzte68Bqwclw4E6Ejogbu6fk
	 viIuMK+AJ4JNw==
Date: Thu, 24 Dec 2026 12:40:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: corbet@lwn.net, linux-kernel@vger.kernel.org,
	liveupdate@lists.linux.dev, pratyush@kernel.org,
	linux-doc@vger.kernel.org, rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH] docs: ioctl: update the liveupdate ioctl range and
 contact
Message-ID: <ayz2kKwLSr2wAsoQ@kernel.org>
References: <20261223154857.2321076-1-tatashin@kernel.org>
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
In-Reply-To: <20261223154857.2321076-1-tatashin@kernel.org>

On Wed, Dec 23, 2026 at 10:48:57AM -0500, Pasha Tatashin wrote:
> The ioctl registry lists only 0x00-0x0f for liveupdate, but session
> file descriptors use the same type (0xba) with commands starting at
> 0x40. Extend the existing range through 0x4f to cover both interfaces.
> 
> List the Live Update Group and its mailing list as the contact instead
> of an individual maintainer.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

I queued it for 7.6.

> ---
>  Documentation/userspace-api/ioctl/ioctl-number.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

-- 
Sincerely yours,
Mike.
