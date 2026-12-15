Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357559;
	b=KPhy0uG28JfEZxftJScGUVQ0oplkZN76x8lDf62juLrkeolywcA+eoKY0SuSu4QRdsgJ
	 kKMrkzoJacxfr1nszVwr5Ji2FM6DQmLqX8ZVZS2sc3gF9iMnm/WpadF2+JLBtFPiBxUkT
	 k6dhcwiu9jf29S2pRGEwxGv2F9JQnTB01kBXSleVLmjKqASvtuyUlvWNmQndjmTe/g8fo
	 K4Y6J6XFa+t2crun8Kq3XuzP+Wqbi8H4mosF5wFj0ckmn7T6ph1h3sEfX+FfyfVvYZ6z/
	 THaWJQuCKIjo+7HuNoDXZuY7v43qNCQdLcVqlw3PqRRQDDsH/pNaYUonnNvJSP4mzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357559;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Cqh14tpfp1+yF94bCy+gQlIcwAd8DYM9jL2qPAMlcGE=;
	b=NQq34IXOAnFAvPxlTWVeFoPeI94wI/VCXLKOiM1eVsoboxHOERv1OfuLAHT+NLcEoGWn
	 nZf7LEX70NEO4M26bQxsJXDzocMlACmiRYLPEV9av7KewE08U09PIjx+6WxldBL/rD82n
	 WMBXO1l97RY+tQk16lIwvBXYWjPcWy+D1gCQVCpa2dJfMFViDzEa+w6WES6oLlx1iHjJ0
	 lEZvJWRziLEB+3RSPUxkFCQgsPZ2ebKYDibvMG1dl3tlm3Mb/Nqd9/Qjic8owUG86kd87
	 bv0bAZHxksnPTTbUB9i8lRg8Cz4tNwpEug3lUHpSzUa99Xqpg3EDoTWp7zNUd8H8HpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BD1+nbYD;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7383E606A31F;
	Tue, 15 Dec 2026 17:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7383E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BD1+nbYD
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jplDK5kQmzLmCm;
	Tue, 15 Dec 2026 18:59:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797357553;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cqh14tpfp1+yF94bCy+gQlIcwAd8DYM9jL2qPAMlcGE=;
	b=BD1+nbYDO1s28e3lFe1R0kO79qhNSM0T2sMt9tGKvrcSdyiym3npZBbzvxlm5/Eoy4aDe7
	hx6Kme4G0U7M0xYEiRjsD4nDWZZMPLaNl//RJQmlz0vVmlkv+dvMTluIujfkZvLqiJF267
	7MQUGEBXqDcDsHrGpGwfpy3z3ipC1h0ECZCDMcisDSPAvE4bLd3b4VF8+wrbxpDt/FiBAR
	l+TKNpVdXd2Gb0FZP+e8xp/Vk5VYoY7m5vxvr/xSwaV+rXZTsOQBrFPXT/s0PGqwJ5hGoY
	SbUaI9HeuIybrAkpsITriJKF/inbmSS8mvzyd7IOxyw/proo2pinOckwHS53kg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Date: Tue, 15 Dec 2026 18:59:02 +0100
Message-ID: <20261215175903.1255542-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215165036.GA1727776@shredder>
References: <cover.1796977900.git.ralf@mandelbit.com> <20261214121908.GB1131791@shredder> <20261215111801.521144-1-ralf@mandelbit.com> <20261215165036.GA1727776@shredder>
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
X-Rspamd-Queue-Id: 4jplDK5kQmzLmCm

On Tue, 15 Dec 2026 18:50:36 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> On Tue, Dec 15, 2026 at 12:18:01PM +0100, Ralf Lici wrote:
> > On Mon, 14 Dec 2026 14:19:08 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> > > Reviewed-by: Ido Schimmel <idosch@nvidia.com>
> > 
> > Thanks for the review!
>
> Sure. Please pay it forward and help with the review load. The time
> consuming reviews are those of complex changes generated from LLM
> reports, but most of the help goes to easy reviews, such as trivial
> changes or patches from established contributors. IOW, people are gaming
> the review score (Goodhart's law).

Absolutely! I've been meaning to do more reviews anyway, I just didn't
feel confident enough outside ovpn, but lately I've found some
interesting series that I'd like to look at.

> > I started working on the main series and have a question on the ordered
> > comparison for the respin. fn_sernum wraps from INT_MAX to 1, so
> > comparing serials by age only works within a window of 2^30 advances.
> > Besides a dst left unchecked for that long, a node that nobody touches,
> > such as the default route's, keeps its serial while the rest of the
> > netns advances the counter. After 2^30 advances, its serial compares as
> > newer than every sample, so every lookup through it returns an uncached
> > dst and every check fails, until another 2^30 advances pass. If my math
> > is correct, at 1k changes per second that is about 12 days.
> > 
> > A 64-bit fn_sernum would avoid it, but with CONFIG_IPV6_SUBTREES
> > fib6_node is exactly 64 bytes and its cache uses SLAB_HWCACHE_ALIGN, so
> > nodes would double in size. What I have in mind instead:
> > 
> > - net->ipv6.fib6_sernum becomes an atomic64_t. Its low 31 bits are the
> >   serial that nodes keep in fn_sernum, the upper bits count laps.
> > - When the low bits wrap, a work item gives every node a fresh serial,
> >   as fib6_flush_trees does, so node serials always come from the
> >   current lap. Until it reaches a node, lookups through that node
> >   return uncached dsts.
> > - dsts store the full sample. A dst is valid if it was stamped in the
> >   current lap and its serial is not older than its node's, so the
> >   comparison is a plain one, and a dst left unchecked cannot validate
> >   again. Nexthop-object dsts compare the full value for equality.
> > 
> > The cost is an atomic64_read per check and a full invalidation every
> > 2^31 changes. Does that sound reasonable, or would you rather go another
> > way?
>
> I think it's too complex and I don't like the work item that needs to
> bump the serial number of each node in every table. Let's go back to v5
> [1] with some changes.
>
> My main objection to v5 was the stamping part. A dst entry gets a stamp
> of 0 whenever a FIB change (possibly unrelated) races with the lookup.
> It is too coarse considering that this stamp forces a re-lookup later on
> and invalidates an existing per-CPU dst entry which might still be
> valid.
>
> We should take advantage of the per-node serial number instead of
> stamping with 0 whenever the two global samples don't match.
>
> Let's assume we take the following samples (as in v5):
>
> G1 - Global serial number before the lookup
> S - Chosen FIB node's serial number
> G2 - Global serial number after reading S
>
> We should stamp with 0 only when the lookup raced with a FIB change that
> affected it. IOW, when S is in (G1, G2]. The wraparound case can be
> handled with:
>
> if (g1 <= g2)
> 	return s > g1 && s <= g2
>
> return s > g1 || (s > 0 && s <= g2)
>
> It's possible that we will unnecessarily stamp with 0 (which isn't a
> bug) when S wasn't updated in a long time while the global serial number
> wrapped around so that now S falls between G1 and G2, but it's rare and
> won't happen again in the next lookup.

You're right, I overcomplicated it. This is much simpler and keeping the
equality check avoids the wraparound problem altogether. I just checked
that it also holds because writers only allocate the serial and stamp
the nodes after the route is in the tree (bbd63f06d114, e87b5052271e).

> Also, we should never cache a dst entry that we stamped with 0 since it
> can never be re-used. Simply return an uncached one and don't touch the
> per-CPU slot.

Of course.

> The validation and re-use parts can remain as in v5. A dst entry is
> considered valid if its serial number is equal to that of its node. A
> dst entry can be reused if its serial number is S.

> > Also, so that a dst found in a table before a rule change cannot
> > validate, I'd take the sample before the rules are evaluated and pass
> > it to the table lookups, which adds an argument to pol_lookup_t. Any
> > objection to that?
>
> Yes. I'm holding off on sending my patches because they conflict with
> yours and this change will make it worse.
>
> I have a patchset that aligns the IPv6 route lookup APIs with IPv4 and
> returns the matched FIB entry via a result argument instead of deriving
> it from the dst entry. I explained the motivation in [2].
>
> As part of this work I'm adding a FIB result argument to pol_lookup_t,
> which you could later extend to carry the sample.
>
> [1] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/
> [2] https://lore.kernel.org/netdev/20261203090236.GA2961542@shredder

Works for me. I'll keep sampling per table lookup as in v5 and leave the
rules for later, on top of your result argument.

-- 
Ralf Lici
Mandelbit Srl
