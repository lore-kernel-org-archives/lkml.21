Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721816;
	b=rR2UC2SrWkav0iz/I1hkwIqE+CDYFrMJP3qVr6H7D4kl6ZmrGRBxADhXAlzZEzo5ENxA
	 QnVM5NiE9TbLUhq/s+SzSc4ftwT6tjZAP8l1NKedsoCdZfooY2a0to8SEWKQ32XF8pXSz
	 XZBi70nKb28aWgm9GsiSgTj+e+fmZrDJ4V+kNQZLyjpcnzOH62mdO9ceHQrUDPQHNA6Lx
	 jGVerP1r0WZ4xX7YfrE59csO56ytOJKR23p7t+FONuIvzB5h6DWok8WDYPrDgnOuvjITx
	 Swq/y6r++/90U5uGU7dHDZq+Y9/S/GFFFjmAk27YCjIwGb7TKgQVXR8167XjjKt7K0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721816;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=FvbHDHr+k2GwQ2NnT6iZrlCfB0ICxtPOeADdThnJ51M=;
	b=XI/Gfjw4as61XPkCbswUxMn9xZPEjTzXNeR5SYybve1K5r/XmtKSCok5bggkm8DpEcmm
	 xpsRega9Jo2cPq1zRwHLNhyE4F82rPpnQanVB7fRD89ekr777eMLZPETpIfQaknE2Cuan
	 J7Q1C/WVBh8MVJT0u62xm0/WVYPxtYs/LXzieATOnvCDuneOe9IcjRwSi7l+snfQfxXSi
	 U91ppErnYKnpcAO1clzbwnvcWZ+ruSQTDJtnJfMCRhNvWz+Wda4nrZSM7OFg4ja1L1gHJ
	 3D41yVNmgpka16+o056rOYQ0sRrYMsMndqeE1OBIjEoiFnNAmVPxnCuD9+ceeRs4Uuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="R4/9bgPS";
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46645606A31D;
	Tue,  8 Dec 2026 09:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=R4/9bgPS
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jkD6W3YCfzNlb8;
	Tue, 08 Dec 2026 10:23:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796721811;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FvbHDHr+k2GwQ2NnT6iZrlCfB0ICxtPOeADdThnJ51M=;
	b=R4/9bgPSR9HnS7EFDX+h3TiCSY3mHgUIgYtBm+/ZMgVS1vZVsjJLblr/GEThzpBk8W+DT4
	kLOKJUpii2245VX7cndipDikvR0ILTGSagkL4msBNNwqofXCyCQe5/nvCnIwOIwqG4EJ1e
	QArRxWxO0mefjBalUYd9NdcUU9ZlJnvnuy5pgQ4ulQ905xU4oJm+cXRi+P9d+FRS7TwwIm
	NV7bzOXieoel8bgoD1XE8AyfHLNapudKV619ewOrKlppB86GGtpwixtzeat5vWhoANAzHL
	LPjKqPmJdk3iJtZro97V4cw1LoM1SFj1QI+BjY+zez3em+HK5yUyXZBdKDoLsw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	dahern@nvidia.com,
	andrea.mayer@uniroma2.it,
	antonio@mandelbit.com
Subject: Re: [PATCH net-next 1/2] ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
Date: Tue,  8 Dec 2026 10:23:21 +0100
Message-ID: <20261208092324.20122-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179647386079.3146.11342277645201573853@kernel.org>
References: <4ce33518174bd6b736b3535b3e3ede02c6d23184.1796382820.git.ralf@mandelbit.com> <179647386079.3146.11342277645201573853@kernel.org>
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
X-Rspamd-Queue-Id: 4jkD6W3YCfzNlb8

On Sat, 05 Dec 2026 12:31:00 +0000, netdev-bot+sashiko@kernel.org wrote:
> > +/* Drop a reference after a grace period, so that RCU readers that found the
> > + * dst without one can still use it and take their own.
> > + */
> > +static void rt6_dst_release_deferred(struct rt6_info *rt)
> > +{
> > +	call_rcu(&rt->dst.rcu_head, rt6_dst_release_rcu);
>
> [Severity: Medium]
> Should this be call_rcu_hurry() rather than call_rcu()?
>

Yes, I'll switch to call_rcu_hurry in v2.

> Before this patch, these callers inherited the allocation reference. They
> paid one dst_release() and one hurried grace period per clone.
>
> They now pay an extra refcount increment and decrement here, plus one
> extra RCU callback per packet on top of the final dst_destroy_rcu.
>
> The commit message only says the reference "is dropped after a grace
> period instead". Could it also mention this extra per-packet cost for

Will add a sentence about the additional RCU callback cost payed by
ip6_route_output users that hit KNOWN_NH clones.

-- 
Ralf Lici
Mandelbit Srl
