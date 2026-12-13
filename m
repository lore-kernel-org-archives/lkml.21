Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180573;
	b=Pfr9Z1yYtVO9jRO1Rb+G7QpKjeG2bYlpqccmrJ6cVTHCMuqO5OkT6JASlomr0JqbzoM7
	 Axp22+pPUkPzm4+d+ASR3xG5waRmAovo9c+IkjVMMQCUMezNXN4kLLAViH4Y+hlEUFR4r
	 wImwdfG6vvQZGhmDd7zu4Be7o9cU/ttk2DpoZ/0nfpUQa60/L5jQw9g5l1kKtifr7UIFX
	 fR4Zx5e1Z/gVnTEq4SRnKMUVZESL3/5+FdlzRKjnHadO/FF7iH/anKHkYR/fmw6jc/Uf2
	 pzCf9P6+AGYpDpuKbWYhZGqU2FKvY21XFq9lijDhJupGRLtyzM6hr8mMNfC9xou9Dyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180573;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=XSySGcDphTszgGRxJ1DjhmOyF5jfgQGFnCF6g513d+w=;
	b=rY/gJWj1sNI9QsvOLM191vcFOGpeObR4Up4tpvE4nDBKnQjCtCSAouxXNWPcVPtVNBGr
	 JbJCrjQjr6k4wnzhGN19qJPtL/0VI2/mY2E/qMMAjQtuOFstthOJX3FVWRNvPEwidBxVz
	 TXLdk/r/sV4ACieHoNgFogf/8yS1+PVskD5b/VfCfgwhZXfOuhUe1+MNswx+w2UJ6Lbug
	 nvZWB3WNpQ2CtvR1mGJq6Zzsm1Vxj5mq2xEXlQmZPac5X5nXfvx9O9bmr4vdv3y37cEIm
	 Hg6BFoh5wL9qi8lV6ETtTYMayc6XKCi4K2cWodAYd1u0sOQjGJ81oXcF/KSZv+SczmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWOQK0YO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3FC606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWOQK0YO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2245B1F01562;
	Sun, 13 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180573;
	bh=XSySGcDphTszgGRxJ1DjhmOyF5jfgQGFnCF6g513d+w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LWOQK0YOyduPPydWfprMAL2TiHJzaC7BUCSo6PRrg/id6hOuVbO31dND/XIX0KukJ
	 Jkd1oSR1u+EmAkWM7JzGdB0ZERIO8D5uGQ/GpAZg/Odf7w2hDc5QbryoMH8Swx+7ae
	 3eFZlZCJCH3Z39QPHsMiyuwlY0cDcNqxWKmSkigGhK8FkyPWL+jn2xh+LGBMKCqVqK
	 3y1jbn2FvCQ/REixlRkzWlL5tOxZrOVKAkMneQAPNraGMKs2RCg1+ChdoHQKU+VvGU
	 M8XDVlqKq7dAA/qVW2ofNxQjexuo+1kwP9I4cOpVLq5sPiV5BfhCetjIHJuGKrDja0
	 ojNS1ZgR7rdqg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6A73CF40066;
	Sun, 13 Dec 2026 11:49:32 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sun, 13 Dec 2026 11:49:32 -0500
X-ME-Sender: <xms:nMweawibghZk5OkhrfiSiJZj9MeVItdFA8xLt7wLMqUE_7GLVdxCBA>
    <xme:nMweaz0G1KN7FFH5kX4SRoTdUJfoFyzhy6c39qJBoK9AJTRdj3d6FgF_K0Ghoau-6
    PojXZIfGSSERvrEQhCDge6kqr7x9sCVP1O_smUswOmMp9pgb8ut_S_u>
X-ME-Proxy-Cause: dmFkZTECvagBVUBrcg68lmwkckGJb5HJA3e5SI6wJcbO82PTdSIh3AbCUSledPczshojBh
    KLbI0PE+TYNBs21FEWRopz6/OykrIcsj1ySGgHu9s4ITReSFDfgTx1UzZFQaEop4Yp1us1
    Zox2Nt9RVbaiu0UsyucSQd2emXdnGlyFis2Prpf81NRe/q5BK9d1GM40pMJJN8PXSIEJdr
    8mYTgmAHMqLsatcsLxrV4GIfiz9jC2gPHExyfLn/tCmKJrBnJqbeRwfkb6W3d1LWDDfJfj
    KnDQQcVwED92LjOOjbgCpP1NUPph3t7JWQF9o56En1LLcfe37YQ+vZ7z53r7Iu6siM6akZ
    8ZBD0ey6ppwz2qAKk3pQwH9efqpTpxlMXVIsXC+bj+jk4x4QjvdaIJA3eQppVyOg4gImkT
    WI8/bngO2Yyzbky8AGy6XPVoMFH7+Ojc5BG5WGe48IouNcy8PKQjkzOxpJyct2bKlhcnNn
    BfVqzpRLMheAFHJauAmxZvilIE5NCGf4t1IZ5wNmp7EyK5yyezKOypNBVvNFDQzjmC1f52
    tQ6htuu5do8YD9gjNSyQjFkRUh1QwzXpOonvjJWoNbwotpJQWxPeDNvK8qunVLcPeYQkx9
    g/Ig0L3CTmfobAkhJFP9cnX83vIpOryiImCP+vno2bNm9DQIDEYoUg7TGEIg
X-ME-Proxy: <xmx:nMwea6Ol_gcr1FVc9FfNy30u68KzlcGaJklRPjyyMGAgDoQmOEsHiA>
    <xmx:nMwea-9vgxXlSlFMlFSkIjlO5ZPKBoAkvEJcMjp9yeCgsJWj8wZbVA>
    <xmx:nMwea8HLm0WDZ4r46i6Rdq-qe__ZpVnuOqXCy1AWK_laM1WAkkKjsg>
    <xmx:nMwea9g3w5JpFgRtyJY7Fg2RpHoJWQZzkd6wLfO386ACk1K3lBqXvg>
    <xmx:nMweaxuZ5TVZ9D0UW6jwxmj8GrIZeZTBwG1cwdu1kMqE5nMfzuxPLUs5>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4B9E6780070; Sun, 13 Dec 2026 11:49:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AREctHaunoS3
Date: Sun, 13 Dec 2026 11:49:11 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Andrew Stellman" <bugs@stellman-greene.com>,
 "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Message-Id: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
In-Reply-To: <20261213063056.29646-1-bugs@stellman-greene.com>
References: <20261213063056.29646-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, Dec 13, 2026, at 1:30 AM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> When cache_request() returns -E2BIG for an oversized RPCSEC_GSS INIT
> token, cache_read() returns the error without advancing rp->next_seqno.
> Subsequent reads keep returning the same error even if there are other
> upcalls waiting on the channel. Advance rp->next_seqno before returning
> -E2BIG, as cache_read() already does for -EAGAIN.
>
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
>
> Fixes: 0c217d5066c8 ("SUNRPC: improve error response to over-size gss 
> credential")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: after a
> 2300-byte token, the next read returned E2BIG before the fix and the
> queued upcall after it.
>
> A reproducer is available on request.
>
>  net/sunrpc/cache.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
> index 871ba9562684..f51eb8485045 100644
> --- a/net/sunrpc/cache.c
> +++ b/net/sunrpc/cache.c
> @@ -867,8 +867,10 @@ static ssize_t cache_read(struct file *filp, char 
> __user *buf, size_t count,
> 
>  	if (rq->len == 0) {
>  		err = cache_request(cd, rq);
> -		if (err < 0)
> +		if (err < 0) {
> +			rp->next_seqno = rq->seqno + 1;
>  			goto out;
> +		}
>  		rq->len = err;
>  	}
> 
> -- 
> 2.53.0

We recently decided to begin the deprecation of rpc.svcgssd support in the
kernel, since most everyone has converted to gssproxy. I'm inclined to not
apply this change for that reason.


-- 
Chuck Lever
