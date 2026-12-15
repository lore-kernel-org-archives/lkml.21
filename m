Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332722;
	b=g/fBQIFrsQBA46pO26yw58o+3r96sHidz7E4UlkvpGbEOXygMFQjHgBEzhr8RReJzxs0
	 MTUGu5pyeqN5owuGfQc0cDM/47QzNs6Xx0maxXy/EBwCl7GESCgsnjcVJzvoyZ6ADc6vo
	 WoLaU8gpw0/NQlmM8ar3XlHIlP5+xoYOGizgPywMpB/2+YUXn9Rt615henW65sEOl92rF
	 uWXqddoDbiWeMsYZKDgdEWe1gqAP91sVce4r23GLieZEAFMpDg/poPtj6tlt9pNbUqX63
	 WiABSOz/XElcFg8TOZyBtHfZSaP947/60w8MFxGo3GPHrQ2qoHk6CkLcDYD1tk0I6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332722;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=fsTuyHSZUs7VdYjp5f/zUi7p/ZjCFo2E9PwhgpWWrPw=;
	b=v8H/j+5XHuEENz49HEiQpwXi5WCVhuJb/fCmg+5fDYHw51N+PuWcOss8tq69JLx49hB9
	 hZKD6nEIsGaR17g46vtwZZzEhagyUB59CJwoBCWDVda6qDFjVS+d4CnkG+E0ybETi1Qs9
	 a1VbuWxXgteCW7uXrGaf5xxR2huP7uYlzMzQvawbwHqJeMZwGbXJnkFi2WN8k9fNAXj5X
	 /CJsTKdFGP7Wzqj7FqYWKjPpz9iMeUncP4BWLqI2CFir1GTfCy6YIV85zZn19ujbLhz4y
	 dIaSU14t6jRvzZJ7HVL7+98CX++Y7RiACEDe8cWAAf8JczKWLFIywULnvM1mt5WrWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wQcjfiYK;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C6606A336;
	Tue, 15 Dec 2026 11:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wQcjfiYK
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jpZ2c64JDz3wrL;
	Tue, 15 Dec 2026 12:05:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797332712;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fsTuyHSZUs7VdYjp5f/zUi7p/ZjCFo2E9PwhgpWWrPw=;
	b=wQcjfiYKNl3/ZdlXpGPHwEB0cVmEJwqSGojm0EzsqBsVRutt9aJcYlhHf9IPqp8n6wfM+A
	FquaUnsHKFSfS3grQza0qWWunxze2vhYMSPtW0tFpYBab2iq/HTiYEDYk/EQwviFSV9U3/
	myZZ0hCQSDsy6i4oRewU1bGf/DznIsKx7+lE7ASusKCEMjxP4DmPTkXN5Koe4huZG6lw+E
	Qk8drYk5QKAyvHyUGWJRn+lz1cR+OGLkBNruKv1mIIwvL3jba8zAJhnZQ0y+kYMoB0eKtw
	ZN5qsnj+C2KKOhC44PeW7p8jl6/buItk2S+XDEEU7JzEkdjoNRz79KZ3RDGflA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
	antonio@mandelbit.com,
	dahern@nvidia.com,
	andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next v3 3/4] net: dst: release a bundle's route child after a grace period
Date: Tue, 15 Dec 2026 12:05:02 +0100
Message-ID: <20261215110503.492354-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179732190138.3136.8969776405552445206@kernel.org>
References: <05b3dfa92fc5e81e8754161b6de9376e3e42b941.1796977900.git.ralf@mandelbit.com> <179732190138.3136.8969776405552445206@kernel.org>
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
X-Rspamd-Queue-Id: 4jpZ2c64JDz3wrL

On Tue, 15 Dec 2026 08:05:01 +0000, netdev-bot+sashiko@kernel.org wrote:
> This seems to fix a use-after-free that can already happen before this
> series. Should it carry a Fixes: tag and Cc: stable?

As for the rest of the series, the cover letter explains why it carries
no Fixes tags.

> Is dst_xfrm(child) a reliable way to tell the bundle's own xfrm_dst
> entries apart from the final route?

Not entirely because a partly built xfrm_dst left by a failed
xfrm_bundle_create also has a NULL xfrm, so it is released after a grace
period as well, which only delays its free.

The series has Ido's review and net-next closes soon, so rather than
respinning for the wording, I'll fix it in a follow-up.

-- 
Ralf Lici
Mandelbit Srl
