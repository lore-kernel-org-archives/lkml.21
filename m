Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016129;
	b=pwvV1ou+Jm5va/zVSDEtSMu/i/lxWJaqYGC3FO0CnzS8j3jrDK0bqFaOOqI/82d4U9Ep
	 0/fPmpMdfqJKz1XiwWBDNPeb2ElVRHXEYUQw8GU02Gaa+WF6Epg52KRBofjM0kqz65wwa
	 xS76/z0tcOPa7ZGsTYvwANsWLyailSgU/odcdD5IpDzX8cqLJhfVxyaZHhLaD4rkZYo9M
	 a477GmZjkLRRJo1r3fMKGK51/tjjI6pIGZyRJa76gCNjPQtCK3rrc3zkim7/2q35pDXeS
	 lNaPksVItO6n9biAVtILGn/WDQ4fob6wsHgHK7I5Wjy4+znigRAu3B70YtrXuJ6ze7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=MSq9tAIub567RKsXEvjHj8J68e3z+bXCwAMng+RaIzr3lkYpQKnBjatsklr9ebWag7+4
	 stso8udjthSnzJoQmNaU+IPaadCmPPI0cwHUWPJnWZrmDnGlJt/v6dDRepRSLLtVizFIC
	 6WI5oheSmAdLBkxXo3teCPU9W9xSyijw09y4P+5MEd0C63CQNI4U3LrSlhYJU1Z1HO/bU
	 aPG4PUoQY9zS7tUc5yYq3UnzJLqUQ5yGMhLXqxyD5aKoxyy4nWDQoOW3hE7N65VWvaxaf
	 WwQ3dg1dXU/Y3iaAaJTsD4evM4iYKjqeiMLnG12IHUn3eqVxenTFvQMgQYtABfYkhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFW0Mldl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52971606A333;
	Wed, 23 Dec 2026 08:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFW0Mldl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FDD1F000DA;
	Wed, 23 Dec 2026 08:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016129;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IFW0MldlQS/2z+mo1Y5zqUerH3NjNZszz4whL2+U7lcghYy/16DFj4oACauT9ARkf
	 3LcsJv7TqorkldSUWmo+wuzCM/YnAWQVXJeM9ZoxytiXQnLzDNtQ3R4XP8NExX1613
	 kwKOg9iuU14Y14cjc9G3R2L/T8VKKMrx+7tc78cg6ynf5J+Stbr1bnjfOwTvz3lqaA
	 OdoHNIvGdrxbfeQPRe4L3A5BSOfTREytI5M8uUa08AbMAkyRjfPtonN5UZFLXkv85J
	 u+0R0HNdghwr8FwEc5cEbIfyEe5UY6J4vzA9tKzRhw77NzXLBKpBfz3u+cenyXn6pa
	 xrDNkjNQC9KLg==
From: netdev-bot+sinfo@kernel.org
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>,
 netdev@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource
 lifetimes
Date: Wed, 23 Dec 2026 08:55:27 +0000
Message-ID: <179801612757.3287.5526043399293969789@kernel.org>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
