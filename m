Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232266;
	b=sRhk6FFcp/YAuxBSCpCdGZvOrTgjKOCCjyqlkKRh8XkIhb9RSnbtIq0TQA+9SgwGGjkf
	 nMwmwcNqInn6PHHx6DIXXaJrcXyTDxOo2Tc0iLdUc8J7C0Jj6t9LE/kGHHgVoqvm/TfSx
	 k2BLAZZ7d4zDQy2P8I2XsEjxAjRwE8zljHNcbrIjx0FgXgN2UZZVZrkuVNuBM1ST2LRtw
	 aNi0pKXh5wGmsE8ZQjK1q/jJXcL6rcTA83fWkn6zKCRdP92Jn+rwzfJZkeBSq4a0RIlPA
	 7FrAcwUpt6bs91NzTYR+pYzK8Hvjy5NTBvsYA6i2lXBF+fdWRLOQk/zGFIjUypkEVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232266;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O5AmuksPHY8ZB5Yfog6K2I8SvWDylqZGky6oZSBEdlE=;
	b=TYy/lKUkzk9aeNOej6g++kujIXNihkGaltLeU6WaiaHx9VOquxhf0isJIBnSMU++coFn
	 8Keb/9+QZkXVIoQCQzbDdRH8WOhrw4LtLVP1IvzG1txcMJ+ViS9i0hBlcmv5iEi0jyUBb
	 nJDBpdrN7Mve8D9Y5FsNJSWGNegk4EXxFWQf9YI8lpoE6tGXBw7zsgoLcOjSny6s78vBD
	 ScxT5m0bwTq6LjO3/tGf7V1TF44VS5bU/bF69Va1nj7Jtr0QZlaT02/EGSvpm2ljnFkUo
	 g+ou5GwEpWyKwtaiG0l6vZQdWO02fqrbzK3ay79FJmSh12Aid0/E65yJYYbSUwyerlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="sN/PPwpW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80087606A31A;
	Wed,  2 Dec 2026 17:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sN/PPwpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10381F00896;
	Wed,  2 Dec 2026 17:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796232266;
	bh=O5AmuksPHY8ZB5Yfog6K2I8SvWDylqZGky6oZSBEdlE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sN/PPwpWsEYXyZXGX1orFda5erzU3G4iNyVchBViLWFPrIhKIFllxenbAD+SKGv4o
	 ztIvmokXEw/upBBCDF7Q8k1dyw3WnPxhrk7G2S+P7c51T4gS1ZGzkmPkXKbUPTBiL4
	 w0YW86KktjBddbTZS9Bq5ODUv30uUtBxfbL1d6DA=
Date: Wed, 2 Dec 2026 09:24:25 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, David Hildenbrand
 <david@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, Linux Next Mailing List
 <linux-next@vger.kernel.org>, Mike Rapoport <rppt@kernel.org>, Tejun Heo
 <tj@kernel.org>, Vlastimil Babka <vbabka@kernel.org>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Message-Id: <20261202092425.af283511f3c3734c1acd218d@linux-foundation.org>
In-Reply-To: <axAWVwYB_NkDYXFa@sirena.org.uk>
References: <axAWVwYB_NkDYXFa@sirena.org.uk>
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

On Wed, 2 Dec 2026 13:00:07 +0000 Mark Brown <broonie@kernel.org> wrote:

> Hi all,
> 
> Today's linux-next merge of the fs-next tree got a conflict in:
> 
>   fs/super.c
> 
> between commit:
> 
>   7dae269d04637 ("mm/vmscan: fix legacy memcg reclaim deadlock against filesystem freeze")
> 
> from the mm tree and commit:
> 
>   e4344c5966aec ("quota: really wait for the thaw in quotactl_block()")
> 
> from the fs-next tree.

OK, thanks.

I'll keep "mm/vmscan: fix legacy memcg reclaim deadlock against
filesystem freeze" in my second-week-of-merge-window batch.  So if
Christian merges in the first week (please!) I'll make this problem go
away.

> I fixed it up (see below) and can carry the fix as necessary.

Please do.


