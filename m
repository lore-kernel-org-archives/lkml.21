Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587495;
	b=ektQ6D9aInZO3EU09EGcrIYtmXcRHcleTM56UjfuxLN95UWh6DheifsEB+xuUcamEx3J
	 FF7X2gW3iwTRqrbhL6jF35E9FCzFS/WVu07IDW15uIZ06/abIlw/x0L22bNDCE3SBcXoK
	 WBr1pWs3QBkH9CE/eMdzY8T5HF1E9foTs2jO4KJmN/4SumPlZHwZ44QsHXyMiLrYApQDP
	 G9L9Z7Szb0pB4/bh6DXm6f8FfglJNS86Xfg37lhjoo+LkWD83oCpmhDMKIndTExO61JQ8
	 l0KDOwqXgYMrazq48Shx4zu+mBiJ3cxKkpxSvL4Mm3rMRQKnKJPhRSQNaWDrgr2yLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sungAdTJCPzMyBgTY8J7aHyZoKjr9BBmTSDOnLPerYg=;
	b=IZJ2h4I0iyUKN1aShWMNcVTJsTrH/ksI9QshYZcSxEZBdA376j/QEr3PPa+IPfReJPX2
	 6ZGczzlUUDHHmwJN74VTQIPQQFJHoZdR9JWrY6xIuXNCNaG+mSPpjt62YxJqRlmPbLm+7
	 u2ANP9pWv5BPn+OeziLkUHXLJ+K/HjybCpLXK6uoHJG+Cjchvw1Z6HoAwgndPPRpAdKmw
	 HbWhkoDrYBbbDZ3rNGt9mMlQWbnJooA4Kn0TRuRuDnwda6xjJnVL7wr8M4ef2zi9l9Bqc
	 p92YOldm593Ey8LaFzxsH8940DXZkcnIaaDGqm65J9LZCUwL32woe47dZIx1ycLu48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHp9lM17;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5179F606A68E;
	Tue, 29 Dec 2026 23:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHp9lM17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4861F00ACA;
	Tue, 29 Dec 2026 23:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798587494;
	bh=sungAdTJCPzMyBgTY8J7aHyZoKjr9BBmTSDOnLPerYg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SHp9lM179J3aoMRjYmZolNkeHuGLZp1+lPznGTNgRZle3ecSv9XsVaXuCZwf7g9xK
	 4v7o3NXaeHBLXCzGiV7PJJgPTg5VLNazgi7D/XSw6TGCW8lIedHUZa4D0/p0/ep/F2
	 3ogrm0x5tI+Nk0MrUs+Jj/pJ+rhRYKEpy4TG6vp56L2uxKkgMwHLBE0MU118tV+Doi
	 28oLt0FEY4LuwIiuIlyPtds9VMSwW6yf9NVKKBWajBksSVZ9I+1z3tYNJmRXExXC7H
	 tKRmcikLaH4M+qbtYj3d9d/Qshv6F/73BEleKUGuWkhT+wgwPNoRKSDBuniGDQIHI2
	 0O4tXh36rAnJw==
Date: Tue, 29 Dec 2026 15:38:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: defer mini_Qdisc_pair publication until
 attach
Message-ID: <20261229153814.1e67ba58@kernel.org>
In-Reply-To: <20261219191608.130920-1-xy@heapracer.io>
References: <20261219191608.130920-1-xy@heapracer.io>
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

On Sat, 19 Dec 2026 19:16:08 +0000 Xin Yi Hsu wrote:
> When replacing an attached ingress or clsact qdisc A with a new qdisc B,
> qdisc_create() runs B's ->init() before qdisc_graft() destroys A.  Both
> ingress_init() and clsact_init() currently initialize B's mini_Qdisc_pair
> with p_miniq pointing directly at the device's live tcx_entry->miniq slot
> and then call tcf_block_get_ext().  When B binds to an already-populated
> shared block, tcf_chain0_head_change_cb_add() immediately invokes
> mini_qdisc_pair_swap() on B (and subsequent concurrent lockless filter
> updates arrive via tcf_chain0_head_change()), publishing B's embedded
> mini_Qdisc into tcx_entry->miniq while A is still attached.

Please try to find more people responsible for the lockless flower,
shared blocks and mini qdiscs and repost CCing them.

The fix doesn't look clean as is.
-- 
pw-bot: cr
