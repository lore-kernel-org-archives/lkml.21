Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891517;
	b=UPvxYE6B9pCJFotFulWapOvynGoz9XuFz4bVEeT+gaGEyQOMWCVN1EyB+fPR2yjOJa/r
	 0TkQU7vFXYZh1H191nXwQ41Ume50BmBg1Uk4G01VEvRJGx98zvplBg/V4T6yuYmlc3R7l
	 Q0Z5LwHhIO0LLD8G+JRSkcMxlEAfs7rpPQrbSGq+9frqoQwJryI4JkuPYLeNcHypGqGC3
	 YmhOYrzMYilS3FBiaJhFTz+1EaGUi/5PLbBnOKWNyBz3WiqYCw7JiBuPBY+IOdW3d8IVz
	 Prfu6CEmMzRnU6poco0UaGPOYRNhNZKgX2D+vi1hAXZriFdWUDu9R3VxWtjrmfREjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891517;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=tkSqe8FBnvHp2FOyYV1rAWyBQ97git3Pr8ZiyHqnJaY=;
	b=bv6U9/CYOUKBh+XzZq8p6jQRx8XTZIQdrea24C5YacBM2qJlxQti2G1e0L6sPRv/yEyQ
	 6wbrBxVxDsjKdESnXUFL0OPhmhl4FlR+IzTvLeae6PX7iV2HRQzBFmXK1/ri2p9VcY4OO
	 vcotNGj8fruE8XgzyW9v/1ZntFhPa3z6X/kcc97zRxkuD8jYmGAKiK33royJOu3DSGXaN
	 lIgF9Sus5FOcA2evKdxlVAWmF+arrv9+e3icgswbpO50C19laZhCFCja7cS4qz94yhN0s
	 gszq1CZ54ga/hx6rdUjJ7slh1bb0sVF5D0LvLde60k1+9QcqQlErjwrOdB5G6ZWMkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="ufGJHD/I";
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD3D606A31A;
	Thu, 10 Dec 2026 08:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ufGJHD/I
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jlQsz5fCQzKnyh;
	Thu, 10 Dec 2026 09:31:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796891511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tkSqe8FBnvHp2FOyYV1rAWyBQ97git3Pr8ZiyHqnJaY=;
	b=ufGJHD/Ixyw0RhGdAHBDUrhTwZVhn3qmAA7WAoLLpzUQJIq+tsY+RHWN33tdGI95jmvFFj
	TOxz9c40RRlEdxhuU404rvcyJJ1XhmF9Jkb3JuRallPdod7UpS6WOL0fwt2i0hemEUbcub
	5Z2nkVzVNY9xOXHFBg4ngBesgLkjlPUMQHro0m9/HXJShJDixNXyvrXAJ0dfwYGlytTFls
	X/eS3rmtwWSCFTpXSk+0wVMWEexEnxctKWlB4kH0Bi3u1Zoldl4S1sVL48KwLxQ86bszz9
	LwyYWHwSerRcEXsvEvEKzLABOFVYqKI5Y9nOWi7ttWWbWjqpuzt1vo/NvsYyHg==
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
	antonio@mandelbit.com
Subject: Re: [PATCH net-next v2 1/2] ipv6: stamp the default route node with a fresh serial on link failure
Date: Thu, 10 Dec 2026 09:31:43 +0100
Message-ID: <20261210083143.85872-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687483346.3148.17680599486416040956@kernel.org>
References: <6b9d3777898764fe065d87be4aeb42e89dcd4b32.1796737684.git.ralf@mandelbit.com> <179687483346.3148.17680599486416040956@kernel.org>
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
X-Rspamd-Queue-Id: 4jlQsz5fCQzKnyh

On Thu, 10 Dec 2026 03:53:53 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does taking tb6_lock and allocating a new serial on every call turn
> these error paths into a contention point?
>

As on v1 [1]: the section under tb6_lock is a single node update, and
netlink routes do not carry RTF_DEFAULT (in practice only RA default
routes do), so this takes an RA default route over a tunnel and a peer
keeping its error count up. Skipping the update for a dst that is
already older than its node's serial needs the per-dst serials of the
follow-up series, where I'll add it.

[1] https://lore.kernel.org/netdev/20261206102204.190695-1-ralf@mandelbit.com/

-- 
Ralf Lici
Mandelbit Srl
