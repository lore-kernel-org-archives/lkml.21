Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981886;
	b=DcZUJA4RnPZMZsRhsNFumJHELqBgA1A6F6Xmu5m23iVnVA3GHO3lF3Qte/UQNFopHvUG
	 /HDtyxx3ijqb1Cc2xcLrtTRGN8f6+1tQGsDgssCUV2X89f2RCLYmtqRnw8OgQ89NlcDxH
	 6KHzmupBJdQwrwZBXOs0NFS6gsK8ZVdO26L4GiUjrqw9JrzV+ChcSiO1o8lFwOU/KZzRR
	 14Oy9dsKiibD8GlOEvem8n8yvQNJCcGtXxhxxOH5y6QPCS3dooUk3FVFtSwHruwpOuDRB
	 o68BBuhvJcPGY934t/3RVw+h/y8JYCbzw/FJPfYwwUuqW5Oy2jjWI1CefutcSIzuD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=1TbNXMBsDZ8XUwhGKcswbUYYTszih3xQIq54akzCFx4=;
	b=4kwP7pmj0Rn8Tf9Kk4g092rnJKc7GR3m7l4Umd4inrlDInzYdzubk1PvhIPBpItZ4MkX
	 h+h+7UB5AhEncBHY6rmdYgD6kgjbpf0uD7urT38ibkDZJh4w0aYO5kKSNrzKHmKdYBaGV
	 Rci5WA6R9IIFQXbdpCA/4mjNLUcTfDPJuGGzTwD4CgMie1JCHWItdWVmk914BVM2QvSr/
	 YTmPl2hdZ/POey3cs0TrWEVhAVnCPcE3nu1iScuCaTHznYP7PpwvPUA2QZ1QbLmMT0JV/
	 dvQD6bWX/ohE+V1aKXdPZI5bQAcvDEJtGLM3xuccntBdeBUiFhkdcYJuhbY6Womxx0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Trh3x7Ao;
	arc=none smtp.remote-ip=195.10.208.46
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F354606A691;
	Fri, 11 Dec 2026 09:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F354606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Trh3x7Ao
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jm4Hs3h9BzNkSP;
	Fri, 11 Dec 2026 10:38:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981881;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1TbNXMBsDZ8XUwhGKcswbUYYTszih3xQIq54akzCFx4=;
	b=Trh3x7AogP8mhqj6yQJV3eRlywuG7gUk0jQ4OKddmQYEiDTodV7Q9csw3uS9nuNy7eTqU4
	DZryHGi3fpXNQm31bEmG5vQ3Auu6lBzQmHbMynO/1VnTX2hkemZrpDsA2sH6B6Akm7Qlhx
	uM2WWZdLz4H/mihpg+vxZbaAG5hNAtNb5xSYeL+wdQ0g8lUo+AcyHsTfpQKOKNBo0o0jdo
	upFL+VfWVGlD3yPr5DKRVm00X5qQYMu1kfjRPFGcHK52VDUaRtgZQI10oytsPrfGUU5ib3
	hE+llZhqvYQqxzjFp2eQQS53CfYhfjHcF6ph8Dx1k66jo2tGOYHQu4tKo0TAGw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next v3 3/4] net: dst: release a bundle's route child after a grace period
Date: Fri, 11 Dec 2026 10:37:43 +0100
Message-ID: <05b3dfa92fc5e81e8754161b6de9376e3e42b941.1796977900.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796977900.git.ralf@mandelbit.com>
References: <cover.1796977900.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm4Hs3h9BzNkSP

dst_destroy releases the child of an xfrm_dst with
dst_release_immediate, which frees it right away when the bundle held
its last reference. The last child of a bundle is a route that is not
private to it: IPv6 lookups with RT6_LOOKUP_F_DST_NOREF and IPv4 lookups
under RCU take routes from per-CPU slots and exception tables without a
reference, relying on RCU to keep them alive until they take one or are
done. If the table drops its reference first, and the bundle's own grace
period started before such a lookup, dst_destroy frees the route under
it.

Release a child that is not an xfrm_dst with dst_release instead, so
that it is freed after a grace period like any other dst, as
xfrm_dst_destroy already does for the route of each transform. The
bundle's own xfrm_dst children are still released immediately.

This covers every table that drops the reference of a route right away,
such as the per-CPU slots of IPv6 nexthops and IPv6 exceptions, and lets
the next patch keep doing so for a replaced per-CPU dst.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
New in v3, replacing v2 3/4 https://lore.kernel.org/netdev/148608961b8496c7aff84b873a3f6018b95d6d16.1796746099.git.ralf@mandelbit.com/
(Sashiko)

 net/core/dst.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index 092861133023..a1b58850d56f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -121,9 +121,15 @@ static void dst_destroy(struct dst_entry *dst)
 	else
 		kmem_cache_free(dst->ops->kmem_cachep, dst);
 
-	dst = child;
-	if (dst)
-		dst_release_immediate(dst);
+	if (child) {
+		/* The last child of a bundle is a route that lookups may still
+		 * use without a reference so release it after a grace period.
+		 */
+		if (dst_xfrm(child))
+			dst_release_immediate(child);
+		else
+			dst_release(child);
+	}
 }
 
 static void dst_destroy_rcu(struct rcu_head *head)
-- 
2.56.1

