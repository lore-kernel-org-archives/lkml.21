Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333502;
	b=mquawGhjYbWMeRHmbFrasauCrmZKSwWjzCFhlAUix0EXvzkogpNEHCgSrUUt4MRKNb4m
	 wFJDHVoRk7q3OS0ptY7ToN2Fb885aTLZsOsG1dKqfX31UE1pGKHksI/T1h+6AA71j3ZJY
	 dLj9LB2T8J0fp+67kcH+Z1t2sfhIfF44SDN5hICkm2sbor9YkosVQXs8Pa4louXuFUnV7
	 6ZuFNwmOVbvJOr+g0gXQ6q0DGsqInzUVXbh42e2jOMRYT9PqxU18FiXdCwrjljsCGstNg
	 dW+ePBbaQb4P+qeylSLYTYw1Vqvb6Jkxfd6ToiG+oqB/8iebBjmsIPCmeAzf4xYYp/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333502;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=4UJ8R3ErUzkJdXJtSkGen7xX1+kiuECaGryBhhVl/Oc=;
	b=4Za0+eG2VcmLqybzzgbnrehbyKFsY1RWspc1niRM4jzFyLkM41H6MVfztugQSBQdR6Ms
	 j11j5C69PIwmaDYNYqGZsp19MNyKrgneiCDa5UaOP7FVjU0Y4zjgm6NBhzxXZF/uznFuS
	 qQodo69yT09IsOpwWA/jzInsoBeB2yPZPLzSycGO+PgRIsDXcsMpUVlUKha3TUD6pjGO+
	 J1hgy8Hx66W2MMlpr48ujfzXLin9hZd5KBhQijRPII2rECedFJOSfy+j5wfSLrudC7TxU
	 ksE7ewKwlxmUlj8NjNESVtvy5sXObwIy25fn7kLkPOFR3pXk8X8m4X+699IKIssFo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=d9AHht9Z;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5074606A31D;
	Tue, 15 Dec 2026 11:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=d9AHht9Z
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jpZKc1kD1z5x1y;
	Tue, 15 Dec 2026 12:18:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797333492;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4UJ8R3ErUzkJdXJtSkGen7xX1+kiuECaGryBhhVl/Oc=;
	b=d9AHht9Zq6x0j6RPCgeXJNd3OxLBBvH1CV8Ly53osT+f4+7XoPZQtkSYkEwpuvTgmNQBtN
	XLKeGr4HnUD8VNhjpQGAmyXfJwWgidaI8toexN5SW6zblhBE+7IHUcnNozdwLPV0Ly/taU
	9jyOxqfiT6gBWEMadZI8dU1T28vxi/4eyxLutL426mp8cuikGqcYyVx86e9+hKQuVNEAMj
	3IQXGZmRgETsZBqFN0RwPlWQ0QCvMMdkq8ZKp1svMEeoVkiv/BBE+p1UmuonR22qkGO/g4
	lbQOUhSIldxsxszJ+WcPXOx9MYTnGsOtE/uB1119aQ1/FFgu/jsFWzeOLEyWxw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v3 0/4] ipv6: move superseded pcpu dsts to the uncached list
Date: Tue, 15 Dec 2026 12:18:01 +0100
Message-ID: <20261215111801.521144-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214121908.GB1131791@shredder>
References: <cover.1796977900.git.ralf@mandelbit.com> <20261214121908.GB1131791@shredder>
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
X-Rspamd-Queue-Id: 4jpZKc1kD1z5x1y

On Mon, 14 Dec 2026 14:19:08 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Thanks for the review!

I started working on the main series and have a question on the ordered
comparison for the respin. fn_sernum wraps from INT_MAX to 1, so
comparing serials by age only works within a window of 2^30 advances.
Besides a dst left unchecked for that long, a node that nobody touches,
such as the default route's, keeps its serial while the rest of the
netns advances the counter. After 2^30 advances, its serial compares as
newer than every sample, so every lookup through it returns an uncached
dst and every check fails, until another 2^30 advances pass. If my math
is correct, at 1k changes per second that is about 12 days.

A 64-bit fn_sernum would avoid it, but with CONFIG_IPV6_SUBTREES
fib6_node is exactly 64 bytes and its cache uses SLAB_HWCACHE_ALIGN, so
nodes would double in size. What I have in mind instead:

- net->ipv6.fib6_sernum becomes an atomic64_t. Its low 31 bits are the
  serial that nodes keep in fn_sernum, the upper bits count laps.
- When the low bits wrap, a work item gives every node a fresh serial,
  as fib6_flush_trees does, so node serials always come from the
  current lap. Until it reaches a node, lookups through that node
  return uncached dsts.
- dsts store the full sample. A dst is valid if it was stamped in the
  current lap and its serial is not older than its node's, so the
  comparison is a plain one, and a dst left unchecked cannot validate
  again. Nexthop-object dsts compare the full value for equality.

The cost is an atomic64_read per check and a full invalidation every
2^31 changes. Does that sound reasonable, or would you rather go another
way?

Also, so that a dst found in a table before a rule change cannot
validate, I'd take the sample before the rules are evaluated and pass
it to the table lookups, which adds an argument to pol_lookup_t. Any
objection to that?

-- 
Ralf Lici
Mandelbit Srl
