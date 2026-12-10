Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892996;
	b=K5DsJPmHZbjiX2Bz4PdxN51XAkesaq3/cvbwzeZL7i4qE9MM/E72SFfq2XUxA3NDrA8I
	 KEmcLCxNZc7+jBoQKQkVMS5Dbc6V3Q2s0e5vCKIuUagryc20xp1Iec7GIMq9+0Q7SpL2C
	 jLpHr829BBvbiVU71QoU+X4I1T+KjlKGdNDqPeFCEa8Vgx/rnpIZ/tHMUU83qwj4ks6WP
	 v8KcjAfnR6zJmJ6F0r01Gqi5nt9bsH1ay9M9hY4fLnChE9yF1rUcowbmqDBji55xabbIp
	 VCOCLyLrSJajW5I1Vvc6VCksVK2/cZglLgnEG1k9sbLETYuGtTloCY30Q0+Dcjpjjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892996;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KZxhLLo8OqTWl1Hpfm93qFXejjAV1c3tscoeg+N+C4c=;
	b=KVOgGhUGDVziAOEXB0hB7Ti1TjzL4ppIkoPk4v8pM8Zi35iC07guCvw6pyynlyvMxuj6
	 0S4fQwwFF5xqPH0AIW3MIkLf+by5EEdvYDFWUMl6Gh5P7qF8kwrxBlrY9XxkauwM+NsuL
	 ylt6j5ywWL/WYQJMqZ4uyVAFvlFq0phjlUFVucEC6QhXMMI35jdz2CZIVfRLPforIG3Qn
	 UYzZK0ULwS+qkYvCWNQ2Ds7f5kv1bUU6LqITEXw+ceS77a4D3IrH/sDwcmOq4YiWOLk7r
	 4M0ysfblf2CJLBrNN/+gotJX0FtzPDMXCiSkddYRxU3DtAF6Z/6pbmYvX6dQMydUSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv2qFs3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC927606A31A;
	Thu, 10 Dec 2026 08:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv2qFs3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D601F0092B;
	Thu, 10 Dec 2026 08:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892996;
	bh=KZxhLLo8OqTWl1Hpfm93qFXejjAV1c3tscoeg+N+C4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mv2qFs3a0ac1WzRomxBBWXsXUoZXPQrtNDmWLGUxzyjxXu86GCo3cz8FB93wAwNNk
	 2TE/cRoEN7iEYXKJA3omGoZB6RP3UKdLK5vQ45N9F0rSYQZ6H6ccfXHeJ0kGxzIFFn
	 m1QvTvgGWwCjUA2fULF4lJNfTRarhPrzkfqUzKwkUW6YzsFtWPevZcsTXCvEb7a/Ga
	 wWpZvWkmMZAqi6dtyOx7vv3HAScTQvo7aOHzeXGLPLYlyXxwyt2Q+1Tpk9PFscyBjI
	 zx9xK6fRGqsJoL281/4WZclA0+Xv/vDPMHJlXsqxcsP49roQwW0db3k6czi7n229Ki
	 rQrB+tq4ngsNw==
Date: Thu, 10 Dec 2026 09:56:32 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Mark Brown <broonie@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Tejun Heo <tj@kernel.org>, Vlastimil Babka <vbabka@kernel.org>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <20261210-weltfremd-innehalten-besagen-82f47e1f3c57@brauner>
References: <axAWVwYB_NkDYXFa@sirena.org.uk>
 <20261202092425.af283511f3c3734c1acd218d@linux-foundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202092425.af283511f3c3734c1acd218d@linux-foundation.org>

On Wed, Dec 02, 2026 at 09:24:25AM -0800, Andrew Morton wrote:
> I'll keep "mm/vmscan: fix legacy memcg reclaim deadlock against
> filesystem freeze" in my second-week-of-merge-window batch.  So if
> Christian merges in the first week (please!) I'll make this problem go
> away.

I always send early so this fits well. Thanks!
