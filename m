Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515277;
	b=ZP0+hdG13XoJUcYhPrCBwzhQNZYkUR+bJYnk3LfHZ8x8NURK7qcNygYdvjwPeD5FfbbY
	 SaA91BCev3bw2prHo9DCvGxuK87hL+/nBoyuttVrHAzZW+VruKcDNFTR7M7whHYke29YO
	 LAYMeffEkscfo8lE4svMVzBAAx+9y+j3QEjp/cLnBUd6WCkQ/YeBgsWQgVjQ7gOSmDiiw
	 aE/jLBRz8/8oU2nSP1cEDxJp9zMbtRS/Dbwf8XB5xhJkGnz2J47jOrXpYZNQ9yEdRgTx9
	 k8gIP/vtcvlzRb2mWlGLgk+ZWHOQUKIgs4EliBAA48/SGJ0h9fDZaRDI/12NpH+KwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515277;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=mYT5lDeMHWOxazG0HKZSmVu/NzViylUd4DHtagPi8FY=;
	b=ZiShSwvc23SJKI5IyZ2MEHsbEmTm9zHLTacltzuR6u4qBEou1EPPpc7Ke/a2Eylk4GfN
	 l7IgZ94hwukuvQpreidf5OhgSYJWPlv9WyDPes96pfDg+spWkkcNsDgEPZ4cak7cR6blX
	 IEK5DDnCm9khadk4gn0BI2sdRXQIGtOL08gkUEhwvxLeBYRk9MP76RwxT3YE28kCs1M2G
	 8Qht19up/A5HVBdwjC+DlANRDa7+XwoTWyHQL60vXUHmyvDbyWLqw938gAjTWjMnIrAu8
	 Lo0bs4xlLbliV/ipqHjXob2lJ6VIF4VGQ+qyVXSC4jPgu2NGQpPVZhh9Ba20KUfe4xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=JgbBLfVp;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC08606A690;
	Thu, 17 Dec 2026 13:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC08606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=JgbBLfVp
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jqsYJ00cKzpJ;
	Thu, 17 Dec 2026 14:47:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797515268;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mYT5lDeMHWOxazG0HKZSmVu/NzViylUd4DHtagPi8FY=;
	b=JgbBLfVptwXumoQ0EwbHT6WFwdnKyRaqg3xu2VSFa50BRK2HPvXUSuwygph4tsnIoEKsn0
	TzXVbTwYXIVWHBnZDxGz9++PElP4MM0Bw1af1sDKJqZrcmkE+b7yD/1IxlnBIrofQqVVqN
	gdkZuovXb/EdaX81NUIcShNB5Qtqql+d2mz7BN86yGY6OgHEsaxtKY3ou4PPFCw6ULRttz
	rXf91zi95MeBtb1X6f8cBrfI0ca3wVlz67Ye9orIdESCJHiqLg2a7KIb73gk7cXS3EhH2Z
	8E0pMZ7JMHrq7DBp60yRwpj7BqzjEV5H8rkAJ3cgU+vVNY7wJiYHrrFJ1S/mhQ==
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
Subject: [PATCH net-next 4/4] net: dst: fix the comment on a bundle's route child
Date: Thu, 17 Dec 2026 14:47:26 +0100
Message-ID: <6d9ed2aabbb6998196a7696faf829ca71126ca2b.1797513940.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqsYJ00cKzpJ

Commit f74c11a5edc9 ("net: dst: release a bundle's route child after a
grace period") releases a child without a transformation after a grace
period, with a comment saying that such a child is the route at the end
of the bundle. xfrm_bundle_create links each new xfrm_dst as a child
before setting its transformation, though, so a bundle it fails to
finish can also end with a private, half-built xfrm_dst. Releasing that
one after a grace period is harmless and only delays its free.

Reword the comment so that it no longer says that such a child is
always the route.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/core/dst.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..fe37cc1c271a 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -122,8 +122,8 @@ static void dst_destroy(struct dst_entry *dst)
 		kmem_cache_free(dst->ops->kmem_cachep, dst);
 
 	if (child) {
-		/* The last child of a bundle is a route that lookups may still
-		 * use without a reference so release it after a grace period.
+		/* The route at the end of a bundle has no xfrm, and lookups may
+		 * still use it without a reference, so delay the release.
 		 */
 		if (dst_xfrm(child))
 			dst_release_immediate(child);
-- 
2.56.1

