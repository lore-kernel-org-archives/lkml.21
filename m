Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747909;
	b=qurxvQeIS1vyY2UJeh87xlBvfuBHV0Xhy8PQCwI60tH2YNJ6MKUNpYslqtNlwMFOiH1M
	 ZftJmAhCqwLzfm/Q7qBgG18bsjC3+BTyFr9KeMUIGxIZTSaIEEkERcnTQ7U5Vfh+Olds2
	 jMN7V/o1WRaJaSG34njTEzL9LTWY2Yz1Qdh866pU7vz439MXWjmn8Zwu6Oiz8H4Vd9JsZ
	 PgQqnAm5miA4otVMimm2+JtTSoTEyrYK30HTh0jl8rNfeMx3qL40tqLoo2Z8uqQ6w24Yt
	 ivOUlbwrS6UWftqdqaFgdlFnt2x+uWDPoR5HJJ2QC+ZejhaV2K0DBAoPqhCrrCZ8kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747909;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Wa9Rzhf0nAmI/0icCBBj/qJgB+lCkbZRQyRAnlRwVA8=;
	b=bqhopNw9YiW85DM3Su2gpvyUTXbeKCfPR1uqJ96XYB7x2fQiE3CLepS709sZ4+ZFh6W4
	 hOzlhf1yLbiNB+lQ6oWYAgnvb7fMa4mgfa4JcodyaUd7NS7WCWYwdBLxGcu3S0xmsIEft
	 4aiYZSv1ZdzDw77bHp2NeCOosJB4YSjfTSkxqSgJIX5nkYms7WDP+Hdko9tPLNFY0E1q2
	 PsIkNs5maTwUqDdpfii1LUZN2AcYwYIh6DPZwJvNpfh9OOyoaCpnvvwT8KYT0nHBcmtKZ
	 T7YcXqLkPfUOZ7DMV50r56+OVU/RPsHnORZnBhmvc7xfpqNskFA3ls/N0xi3w35RMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dZOFvJo4;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA76F606A32D;
	Tue,  8 Dec 2026 16:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA76F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dZOFvJo4
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jkPmK3gstz3x7L;
	Tue, 08 Dec 2026 17:38:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796747905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wa9Rzhf0nAmI/0icCBBj/qJgB+lCkbZRQyRAnlRwVA8=;
	b=dZOFvJo4drJqQpFeM3PGCdMztYuOyGI6RLbnWjWi8cICFX+y/xCwUpjggwPl5C4/LkoT0Z
	DbbZi1s4CIoDFsIO/X/Fsaroyucr2Y+QoIZHlKZ7kcEBGKqp3RkpuZV44whfr/4sy0c3+v
	nikufL9TRjaBxrF2wgqod4OVbSX7WB9xEwd6vs8IMOCAAv17gbMLBsLvaHAD/4AzBY+k06
	ZXCf8wvYwZJ4Je0N/WTUHiiS2cx4EPzw+5s4avM90EQOktJDuVfYHlbVJl5XcjOOa3VBE5
	5w4PlZioi8h+CcX8yoxbqnM34KeAMDFXtzeIXX25MeDptl+2Z26N7jJ1LYyb3w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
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
Subject: Re: [PATCH net-next v2 0/4] ipv6: move superseded pcpu dsts to the uncached list
Date: Tue,  8 Dec 2026 17:38:15 +0100
Message-ID: <20261208163815.529962-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179674669036.3307.7698511211950159973@kernel.org>
References: <cover.1796746099.git.ralf@mandelbit.com> <179674669036.3307.7698511211950159973@kernel.org>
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
X-Rspamd-Queue-Id: 4jkPmK3gstz3x7L

On Tue, 08 Dec 2026 16:18:10 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>

It was discovered by code inspection while working on the dst validation
series, with LLM-assisted review (Sashiko on this series and on David's
series it comes from). The NOREF ownership race was pointed out by Ido
in review.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>

Patch 1 to 3 were not triggered at runtime.

For patch 4, the drops caused by dst_dev_put on a superseded per-CPU dst
were not reproduced for nexthop objects on mainline, but the same
behaviour was reproduced in a VM on the equivalent eviction path of an
earlier revision of the dst validation series (a corked UDP datagram was
lost). IPv4 hit the same problem in production, see 5018c59607a5 ("ipv4:
fix race condition between route lookup and invalidation").

-- 
Ralf Lici
Mandelbit Srl
