Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552543;
	b=egOpOMBJeZaDZOH3909hkl2piA3wN3llPmZJgnOLH84buTduIZgzVDslVxfWqt/vZ+j3
	 mUTKtDNaxkDFh23kbmBvy+s2iksQN8X80zIUuHZcUT5KxlTul8cAKqY+q0cRPrkRukqTF
	 7BCOVbR7IRisUlwdwexidkGVNqem2YpXXPWcXhSEQLSwtl7MyMWrkQmats9TX1TaAmr4c
	 rSQvAVeM0vuasyLL7RGs+BSl4VBhzuamRzl8+SouJoGhLFMZnpBPj2FWwcDoFU9afWcfk
	 IC+ZgMitZnFG4WECxX6gNUffY8qC4ySCKKnzdB9vEFYgnurjrZ1xt6YOyPeJpMqb+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552543;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=bWusd+g56cUSjFn83TdGjNBCDYfbQ/WiJVLb1ryJ0WA=;
	b=wS4aF77cqTvbvCND5VqE3E35tb2ZAJx310AWU1fOspc/ukx+rHLV9yQtNjNZ/vt9nY4J
	 23wSiFo7TSGE+HhXiMMhhTxQqoypR72QCW3ILKLl3vwWetQqahBerDA5kcVDvCtoA7woE
	 7fYmoAFQv7wax7hGl0Uczdt7lRbQkrAJ3WASa5K2/mC8ClN0LbeDze/a5Q2XWMBKLYefc
	 yfQv5Fckk+ik4JdQvVLuxyLGMAURCgwxkogGrn0esuen64Saw0vQ+CUuV4xzr59X3WOw8
	 OepdTb77WbcZ93YY227SzORdpKd5GbtUSh32+Srq742AJYHGpTV8gmuDDwDHZGQH9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="ugI/dLAi";
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF3B606A684;
	Sun,  6 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF3B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ugI/dLAi
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jj1W80q4xzFptX;
	Sun, 06 Dec 2026 11:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796552532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bWusd+g56cUSjFn83TdGjNBCDYfbQ/WiJVLb1ryJ0WA=;
	b=ugI/dLAiA7NHrxvaBdUPkMXBKNsozK+f3TNOixH/DsA60FzvHB8lArV8dzYd6S+qsvY3bF
	QlsWiP6x1l/pQmoBtUwK0SMyUhB4PTQtPgyZ1xOQspraoWfDWgngBoWg4D8sga1wd8egkj
	jEgM070SAt7kKyol0IqRbzEp6mtfv0Bm7B+cYYbjKbO2bY2Y2Y0fwCO5rghowBDqtDFIj+
	+WjfhynOtyXHTWaIDFKY9GW6rNTqWdHbq2I9Oij0onXenJktgJ8VPqFFYB3jhetZZU7oQ2
	h63biRtXIc+wqu8TxH5OnGiI0hIMGnVc0T7efuleHMR9dh3Ut6TSuRPqMHisfg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
	antonio@mandelbit.com
Subject: Re: [PATCH net-next 1/2] ipv6: stamp the default route node with a fresh serial on link failure
Date: Sun,  6 Dec 2026 11:22:03 +0100
Message-ID: <20261206102204.190695-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179647124270.3146.16244935232186723099@kernel.org>
References: <9b0213020e4e2965acea95513181eba738a54a38.1796382778.git.ralf@mandelbit.com> <179647124270.3146.16244935232186723099@kernel.org>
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
X-Rspamd-Queue-Id: 4jj1W80q4xzFptX

On Sat, 05 Dec 2026 11:47:22 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should this carry a Fixes: tag? If not, should the message say that no
> stable backport is intended, given the new netns-wide invalidation cost?
>

As Ido suggested, I'm not adding Fixes: tags to these day-1 bugs.

> [Severity: Medium]
> Can a remote host drive this path at packet rate?
>

Each call takes tb6_lock for a single node update, not a walk, and
advances the generation once. Remote traffic can already advance
serials, through PMTU exceptions for example. Additionally, once dsts
carry the serial their lookup sampled, ip6_link_failure can skip the
update when the failing dst is already older than its node's serial,
which bounds it to once per cached dst. I'll do that in the series that
introduces those serials.

> Suppose a sustained run of link failures hits a default route, for
> example through the tunnel error path above. Could each dump batch or
> proc read then rewind, so that dumping a large table costs roughly
> O(n^2/batch)? The output itself stays correct.
>

Same trigger as above, so the same bound will apply.

As these only concern the commit message, I'd avoid a respin for them,
but I'm happy to send a v2 if the maintainers prefer.

-- 
Ralf Lici
Mandelbit Srl
