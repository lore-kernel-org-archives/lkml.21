Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595926;
	b=YMr5FS84gAXKEwGSbXk/3nFHlektdqDkqwIwabHtzdwLky0ZeVCa6bM9mFnLxyviFOuz
	 RwPXKcdOgBR7BM7wriqOASLUbhipgm67LrD5ZygUEPQsLGOSP6MftiKLKXYCVZODi+a6y
	 IvkbxMfRmGKFZwShZzCoFxLcaue4VlSDpRZxs40lM5pAZameX47VUGJs0WQZ07IovX0z8
	 mR6+WCFeBnMETXFmY8vO17pIFT0eWk6eVVMMny0BkJH8ZZp1QDgZAcBmq1wV4HN2K7tiD
	 sQba89F5NQlBXGBBFkqbDz/0BTrWFcmSi0v8j9K7e98uMrrsBCzJqfmI3xqFFWwpIFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5i8+mQX9NsoJqLVsesq79zKaxXP1DAC44/y3WOKFHic=;
	b=Fv7+0Qhh+7k8RMdBDylEJxijBGRclUGVVgP84HLa504spXTdvc8ZA9/yGHAUxYgAn0Cz
	 9sH225j3t2ELdc3t7gHrwYE3CJbNdJ4LFHMeNHgSLmR8lCwCglc3VRRx1MGYFb9Vr4mrZ
	 zV0H9qhcNxKibJCA6cmkgFxgIc/srTJXpukSdxsBrvwMBSHrhmbDsfIZAcqNUFCn5Fcbe
	 tB8GLNPxgXqyXKW0ElwWbLknJ1P4FWkECUJ0yhqABD6hONGVt09HE2qzY/mOyYm+opJ9p
	 dDEE668npOU6f1gTk/vtaLBndnKb+4YStRiIrthfAfz/C/2N77+LVXbo7AXRVx2/ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/vG28Tk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5017606A31F;
	Wed, 30 Dec 2026 01:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/vG28Tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4CA1F000D9;
	Wed, 30 Dec 2026 01:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595926;
	bh=5i8+mQX9NsoJqLVsesq79zKaxXP1DAC44/y3WOKFHic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/vG28TkravRF2JPZ3BAo4gYrl9c6J2+ACFKgDoQGhSRyXD+En0B2u7p93mndaZQh
	 w7Z38jiMNSDO+cUntmUHRMjLDm+WoY7roS/j9wCLhrXF5hiMju7yjllYKwo1EvKCuI
	 gru7gl/m++St54VH3Y4Pzfwr2e7uK4UnXlbOH0UPrktfHx89NL3KqFTlhwWeHQbqq5
	 cOLTkMFA00f9Fl8h61hJM0gTCnQeJmFQfaeXhsmpnoIzznvjg9mSe9CeR0sgDA8ftH
	 2nbQSayqaRXB6jpaw0UrpU4ZCqOvo6QiHLOhseVpCXYbJY0+3IJvLuVjGSYRiYMWFg
	 ba+gJVY+tR2Gg==
From: Jakub Kicinski <kuba@kernel.org>
To: wangyang25@otcaix.iscas.ac.cn
Cc: Jakub Kicinski <kuba@kernel.org>,
	jmaloy@redhat.com,
	tung.quang.nguyen@est.tech,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] tipc: order bearer initialization before b->up publication
Date: Tue, 29 Dec 2026 17:58:44 -0800
Message-ID: <20261230015845.2600827-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179790806013.1290947.9229574274759559325@otcaix.iscas.ac.cn>
References: <179790806013.1290947.9229574274759559325@otcaix.iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
tipc: order bearer initialization before b->up publication

This patch adds smp_mb__before_atomic() before test_and_set_bit_lock()
in tipc_enable_bearer(). It also switches the b->up checks in
tipc_l2_rcv_msg() and tipc_udp_recv() to test_bit_acquire(). The goal is
that a reader which sees b->up set also sees the initialized bearer
fields on weakly ordered architectures.

> tipc_enable_bearer() initializes the bearer fields and publishes b->up
> with test_and_set_bit_lock(), which provides acquire ordering rather
> than release ordering. On weakly ordered architectures, a concurrent
> reader checking b->up can observe the bit set before seeing the
> initialized bearer fields.

[Severity: Low]

Could the changelog explain how a reader gets to the bearer before its
fields are initialized?

In tipc_enable_bearer(), the b->up set is followed by:

	rcu_assign_pointer(tn->bearer_list[bearer_id], b);

That is a release store, and it comes after all the fields are written.

Readers that go through tn->bearer_list via bearer_get() are already
ordered by it. This covers tipc_bearer_xmit_skb(), tipc_bearer_xmit()
and tipc_bearer_bc_xmit(), which still use plain test_bit().

The window seems to come from m->enable_media() publishing the bearer
earlier:

net/tipc/bearer.c:tipc_enable_l2_media() {
    ...
	rcu_assign_pointer(dev->tipc_ptr, b);
	return 0;
}

net/tipc/udp_media.c:tipc_udp_enable() {
    ...
	rcu_assign_pointer(ub->bearer, b);
    ...
}

Both of these run before tipc_enable_bearer() sets b->identity,
tolerance, min_win, max_win, domain, priority and refcnt. They also run
before the discoverer and monitor are created.

tipc_l2_rcv_msg() and tipc_udp_recv() load b through those early
pointers and pass it to tipc_rcv(), which reads b->identity.

Would it make sense to mention this early publication in the commit
message? Without it, the new barrier looks redundant next to the
rcu_assign_pointer().

It's also not clear why only these two readers were switched to
test_bit_acquire(). The other test_bit() users in bearer.c and crypto.c
were left as they are.

> diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
> index bad8a513d91ce..cc6a8e9352388 100644
> --- a/net/tipc/bearer.c
> +++ b/net/tipc/bearer.c
> @@ -395,6 +395,7 @@ static int tipc_enable_bearer(struct net *net, const char *name,
>  		return -ENOMEM;
>  	}
>  
> +	smp_mb__before_atomic();
>  	test_and_set_bit_lock(0, &b->up);

[Severity: Low]

This isn't a bug, but could this barrier get a comment that names its
pair? It pairs with the test_bit_acquire() calls in tipc_l2_rcv_msg()
and tipc_udp_recv().

It is also combined with test_and_set_bit_lock(), which is a
lock-acquire bitop, to get release-style publication. That pattern is
unusual.

The MEMORY_BARRIER check in checkpatch.pl covers smp_mb__before_atomic()
and will warn about a memory barrier without a comment.

>  	rcu_assign_pointer(tn->bearer_list[bearer_id], b);
>  	if (skb)

[ ... ]
-- 
pw-bot: cr
