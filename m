Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739540;
	b=1B3yrFiJyomoVyv7hXG0LsWkku1oACVo50bFPcFrEcC9G4q7s+VaWNLvWnliiJJP3DO2
	 AhJOmtKiq+SHe2dvtMwadlr5K0wFZITdtG624Mfj9+XU/KRpsofw79ViDOPbVblDYL2gJ
	 YaVUtC0AOHioYjAyg0oiCUROaIeHpgnR4YqBX9DM0PUXsNDCpHiSVRLQXLrnBtYyiGRSZ
	 5wGejCWt5GLvvkUhEoyHjV9TQAgNAJdKRnp1AJ6FMWvs2TJqSSJNonIw7R35JvPxxpRm2
	 ej6QxKxRTLSyYQwACVccN4A9pD8LVb7sWkTf68sT0KZ6ST/FnIlfC9Ajhx2V9ymNMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739540;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=6HxURuEEmpeWAWOAXV4FZiiBm1/BOJj3576AdsqSIjA=;
	b=0B8HLKs45ReQKZZhp1EI90uRhjwBhkgx5Hn4kqVjBsv8gJ7e17M/bIpzLnTlKVRrIPRD
	 72jT12yNJn6CEH1m5Xmm4uh0qocSoIORSXpG+0I7EZEtS9ri0AQzqH0tURtzMvRnp6Q+d
	 0Uy4OfXJBNhhzMq6o5FA0d9iN+PfUEuUJg9BkORHHhlQLWnIPcybe/61BlK3nuho3dE+z
	 adwoyBKpkb9cdw54THGLVchortXqIhjzVx5zexou/CrQ06kJ7jub0lKKrM9Kpt1SWQ/qk
	 9Dvk9YZzyCIEi3oS+pLtjt5ul5bDqcA3C991FtUWrDUroRNVA1IRCVUYsSS35+eUyzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=U5vcM9Ox;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF29A606A31D;
	Tue,  8 Dec 2026 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF29A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=U5vcM9Ox
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jkLgG5tRhzLmJx;
	Tue, 08 Dec 2026 15:18:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796739530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6HxURuEEmpeWAWOAXV4FZiiBm1/BOJj3576AdsqSIjA=;
	b=U5vcM9OxQ6rpaKqdivYhVtpscAUjsO73pdLif4+gelm8PaO3eRtrzboHvq31r7grRizeNY
	5vY6HI/+ZmBUB5P9vVwqq8+EgwSWYjHVzK2WcUeBEGr3CnyN6Itgw0ikUeZhCOM8fr8CBL
	iwzmia91KPwxEwvod62ZMOs7CADqi5Dd62151UtZZ8wu+WZb2JaapI4joFqLevDdvMeVmV
	YZiio4q3FuM5BCFhDdSsEA5suCKtpFj1bmrEiAqhCzU/GOcUJ8qE73FP5QeGFDnkrEaZR6
	tnsMoaeeSVdLH4XettqPVFAuXEOaoiCvKZwS/wmzGbcYAag7ZbQBi7YgnUeQpQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: Re: [PATCH net-next 2/2] ipv6: keep a superseded pcpu dst working until its holders notice
Date: Tue,  8 Dec 2026 15:18:40 +0100
Message-ID: <20261208141841.384488-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179647386221.3146.9662783054271208111@kernel.org>
References: <f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com> <179647386221.3146.9662783054271208111@kernel.org>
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
X-Rspamd-Queue-Id: 4jkLgG5tRhzLmJx

On Sat, 05 Dec 2026 12:31:02 +0000, netdev-bot+sashiko@kernel.org wrote:
> A nexthop replace looks like the most direct way for a nexthop pcpu dst
> to be superseded. Should fib6_nh_release_dsts() also use the uncached
> list and the deferred release?
>

v2 defers the release there too. It keeps dst_dev_put though: on
teardown, fib6_nh_release_dsts may run after the uncached list was
flushed for an unregistered device, and a dst added then would pin the
device. Moving the group replace case to the uncached list needs a
separate path and can come later.

> The commit message says rt6_uncached_list_flush_dev() detaches the dst
> "like any other uncached dst", but other uncached dsts have a zero
> sernum. Does the flush path, or the move to the uncached list, need to
> clear rt->sernum or mark the dst DST_OBSOLETE_DEAD?
>

v2 makes ip6_dst_check reject a nexthop-object dst whose rt->from was
cleared, as it already does for other dsts, which covers both the flush
and a deleted route. It also does that check under RCU.

pw-bot: cr

-- 
Ralf Lici
Mandelbit Srl
