Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515272;
	b=P3KNLTZ+J5xRJ8FfopS9FprDzB36eNwYZw8Avh7aQiPwot9keiLh7aGFk2Ks16OqP/Fr
	 OKvVWeNHUy7pC2DEKEuzfCO90dp6O978/7AnEorGv1S8FTEkGYUSYXCLKbs0w3E5ctBlN
	 TMR6vYBgKW25QMFeMCD/8gO6OJCVJ9gH4JFCATp7+wT8I2tkcFVQNcjL+oFTmf8jAdx2I
	 6Gk7jwU/JIMcoDhOUyEJkLN+quKus8vMqMpn8YPOJAhJn665URIVeVz3bR2/mrWfOq+H4
	 VxBXO/kDeWT4CI2XuG5W5CD+kOEK49SneNRDJsB7Dpj4qVccR1E7SDLnzb2ObZQMerQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515272;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=pj3kLR6/6URv3dkD5oGV3DI2SOQOcr9u+3iqqbNykLU=;
	b=KuiFtkAeVxnFuYYM6S3Noiubs7IVi8/cJYL8L2B8AKaULenLsNN9lf77dkaLnIyH41HC
	 lmEsz83G0ntgxfklnxiFPAtwKyknsMttB2aU2asjBQ6JTCXbv5LlWy8dzCF1lV1MTIZew
	 cV5OQl/Lvjs0Pyt1sR0TgHCqo4vGUuBV2+xHd6qvV1sWd1QsDbq5kMvCY/ehXSlEpGby8
	 A5JrqtAUW6JTHJcja2NBc8CMyA8XoYY8WxL5D6A+0UEzF1/sl0SN/lzgK7MYhhkmQS8Ab
	 ODmwnn5U8VHcPmpb823ERQidRRxjgUtjAkTZpGq8X0RnO/fdXzAekrYnWFeWV2zFQsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bdmEzQuz;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED8B606A32D;
	Thu, 17 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bdmEzQuz
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jqsYG5W83zKmWY;
	Thu, 17 Dec 2026 14:47:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797515266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pj3kLR6/6URv3dkD5oGV3DI2SOQOcr9u+3iqqbNykLU=;
	b=bdmEzQuzo004yCGu3ifU5oPpJ8UPnKjZgLvZRNE69BYK2eLp6DXQUgk7YWxTsm6hqGX80O
	3jG7n+CocbOrNNAJaAp4sXk004La2wvKj5TSt5bLj0u/lLcHoZJ38/nkl0ueo8lQ+OLdlO
	ytwSLnTQRsykz0FRE30cowMaqyUZ8czih/6ZGPQtY4ImihWUWGWIlWxyteYitUZsewhgog
	vvtQ4ctf83yGUu9Eqxcal715UJGRtmHO3Y9zNzUOtHGayJPjgl0mtQ96qTGkX9kHNQ5s7U
	4Ohn0DrcL2efj0x6gkfwd5UufpZrSS/fm1ZNsUMRONee7S++J/W8KBzGCrNqLg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next 3/4] ipv6: update the comments in __fib6_drop_pcpu_from
Date: Thu, 17 Dec 2026 14:47:25 +0100
Message-ID: <6d8adcc7957baf4f91614cf731ecacfcd9e19cb5.1797513940.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797513940.git.ralf@mandelbit.com>
References: <cover.1797513940.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqsYG5W83zKmWY

Since commit cb691acd0e13 ("ipv6: keep a superseded pcpu dst working
until its holders notice"), rt6_get_pcpu_route clears the per-CPU slot
with try_cmpxchg instead of xchg, and also clears rt->from of the dst
it retires. The comments in __fib6_drop_pcpu_from still name xchg, and
list ip6_dst_destroy as the only place that clears rt->from, which was
already incomplete before that commit.

Name try_cmpxchg in the first comment. In the second, drop the list and
keep what the code relies on: rt->from is only ever cleared.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipv6/ip6_fib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 9215faf5f8c8..beeb53c7f831 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1030,13 +1030,13 @@ static void __fib6_drop_pcpu_from(struct fib6_nh *fib6_nh,
 
 		ppcpu_rt = per_cpu_ptr(fib6_nh->rt6i_pcpu, cpu);
 
-		/* Paired with xchg() in rt6_get_pcpu_route() */
+		/* Paired with try_cmpxchg() in rt6_get_pcpu_route() */
 		pcpu_rt = READ_ONCE(*ppcpu_rt);
 
 		/* only dropping the 'from' reference if the cached route
-		 * is using 'match'. The cached pcpu_rt->from only changes
-		 * from a fib6_info to NULL (ip6_dst_destroy); it can never
-		 * change from one fib6_info reference to another
+		 * is using 'match'. The cached pcpu_rt->from is only ever
+		 * cleared; it can never change from one fib6_info reference
+		 * to another
 		 */
 		if (pcpu_rt && rcu_access_pointer(pcpu_rt->from) == match) {
 			struct fib6_info *from;
-- 
2.56.1

