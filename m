Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028787;
	b=Dq2htKa40Y7EJbmXcBAdlQaskCDmJ97Z8NpeuKYK8qOOxELhjrJnk860dsmcvQyqzHha
	 RWNFFRbLp6MvG6IRXX319vyPpwU/79lmq3a8S2bgrtU281bQQFzQyabhxT+fUjiQsnD7r
	 Dx94hxG3ywwmazmn4m0WgquXM4EKexyOo1Oub310G3/8STbYLNntdRJD0UbIJQr+j/u/O
	 EwQjdZUe3hDVmH6COGSGb3QyczwKaRle8YdRMYnpQlT3Mh1Dm3noq49wP8RFlD+MSkATX
	 gAwXM4yeG4Zqe6r2434d8OnwgF0MVpOZRmyucm23OZCuEzAvOpP1AgMm1WHszXaZAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028787;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=y2tZQa8wEI+5SZMD8/ckpmwNNP3zJBmFl+8io7Nihzo=;
	b=W4mn0zdCJ7VrOu3D8bdkkHmGtXeoOcrdAajmcnzLKR+ERNsq/YsnTwPV0X0/X734scMn
	 6yF/4+R/JsvqBZAPaE9HkWSbc8IOSD66YnlhaEQ63fcoa8oea7fatpE8gQe/yzbVRGlLL
	 4ZpLfKu4wVW53cBBB/+xLtysHifnmBYc9jZk6Fq+lW8IiMrDK07qqd317DyDNyFnYIwsQ
	 EYl6yCskVZsnFeHgALsiTh36hZmMwu3O3M60bICgB6Dw7qRYIuLU1U/yon3ePY2HrkUDB
	 YF3feuphqRx88iMJTY3lJ7ApBud2aPxvfEBZVLSbEZm+xTppNgw+Kuodqt6eJHsxjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=oiguMoo+;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7948A606A31C;
	Mon, 30 Nov 2026 08:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7948A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=oiguMoo+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=y2tZQa8wEI+5SZMD8/ckpmwNNP3zJBmFl+8io7Nihzo=;
	b=oiguMoo+CzbieZgsECVur8XnMDm32/WeTiIqhIG20VC2WXPGZ8aLDM9AU3urTl
	BwGMJv2QcruyPk6cg7yC43Rd9UucylMxJy/094I9ywPupCUK3DWb0yKts5M/xAkQ
	nQ1wBkQVXX1OtChNTyggDVgh6J0aLGF9XL6dVV4ONKRwE=
From: Bilal Hashim <AeeSec@126.com>
To: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH net] net: team: wait for RCU grace period before rehashing tx ports
Date: Mon, 30 Nov 2026 16:52:19 +0800
Message-ID: <179602873965.13688.342290887566008585@126.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDXnyBEOQ1r0PljEA--.32732S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWfCrWfCF48tFWxAr1kKrg_yoW5Gr4UpF
	95t3sYqFZrAFn09rZ7JF47Cr45Gwn7uFy7XrWUG347Cry3Xr4jgry7Kr90yF9xKrWxCa4Y
	yFs8tryDCw4jvFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UiqXLUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrAZ9GGsNOUbizAAA34

In __reconstruct_port_hlist(), when a TX-enabled team port is disabled
or removed, every subsequent TX-enabled port is unlinked from
team->tx_en_port_hlist with hlist_del_rcu(&port->tx_hlist) and
immediately re-inserted into another hash bucket with
hlist_add_head_rcu(&port->tx_hlist, ...) without waiting for an RCU
grace period.

Reusing port->tx_hlist immediately after hlist_del_rcu() overwrites
its next pointer while concurrent TX softirq readers in
team_get_port_by_tx_index_rcu() may still be traversing the previous
bucket under rcu_read_lock(). This can cause RCU readers to jump to
another bucket, miss active ports, or loop indefinitely in TX softirq.

All callers of __reconstruct_port_hlist() run in sleepable process
context under team->lock. Unlink all affected ports first, wait for a
single RCU grace period with synchronize_rcu() if any ports are being
rehashed, and then update their tx_index and re-insert them into the
hash table.

Found by manual code inspection.

Fixes: 3d249d4ca7d0 ("net: introduce ethernet teaming device")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/net/team/team_core.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index 65ac25e..44deeb1 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -1017,15 +1017,27 @@ static void __reconstruct_port_hlist(struct team *team, int rm_index)
 {
 	struct hlist_head *tx_port_index_hash;
 	struct team_port *port;
-	int i;
+	bool moved = false;
+
+	list_for_each_entry(port, &team->port_list, list) {
+		if (port->tx_index > rm_index) {
+			hlist_del_rcu(&port->tx_hlist);
+			moved = true;
+		}
+	}
 
-	for (i = rm_index + 1; i < team->tx_en_port_count; i++) {
-		port = team_get_port_by_tx_index(team, i);
-		hlist_del_rcu(&port->tx_hlist);
-		WRITE_ONCE(port->tx_index, port->tx_index - 1);
-		tx_port_index_hash = team_tx_port_index_hash(team,
-							     port->tx_index);
-		hlist_add_head_rcu(&port->tx_hlist, tx_port_index_hash);
+	if (!moved)
+		return;
+
+	synchronize_rcu();
+
+	list_for_each_entry(port, &team->port_list, list) {
+		if (port->tx_index > rm_index) {
+			WRITE_ONCE(port->tx_index, port->tx_index - 1);
+			tx_port_index_hash = team_tx_port_index_hash(team,
+								     port->tx_index);
+			hlist_add_head_rcu(&port->tx_hlist, tx_port_index_hash);
+		}
 	}
 }
 

