Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786945;
	b=FD/NuwmWc+QbuVlCbJEn80JNeJ83ytJf100/t44ypHG37RFKqV/2yLCYbmGD1vuhxNEx
	 29y9s4g4aAldFFoVjHKjEZQ0XqSvReLTVVYduHKAC2RFDGml4jdMO01/4yHbiKFxKFiXg
	 KaDE2Brci5rQsGPl0ezrk+GR7cAESgPfGV304gvgMTU6Qk6A019T2mXXEi6pOgiN8LH8j
	 edZ83q9enuEyJGLj70WGhy1/DAEpqKVk/brsW35rehN1+Z5ZFS/iIB0uDGBkOcS5UII0N
	 JAc4RYkX8P96ISGJMCLJHj+Rh48yvuqSjSM76q6wX1U96EFyRRXVzr6Uwmq0krX+s/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786945;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xt48yk4eLyxG1rTIGzDxmsM+4onjnSTUefOe4b309wY=;
	b=a3PtOsiUv8oTRic91NlU8iBbd7Jy6IKUvO9CpE+GLEYad6BZRNpXqm+N4MzKMGXQYrmU
	 Wm3Omt41MM5+s2ICcBJ7SfHGNkSzxlmXe0G9tiRv5T7IwNpSomnwRcuZic1GPlDdJXta5
	 TFJJt0LNpcJ1XOQRzDJxNWKPFcDCBpBTCsl66CsGuL4hpFVJ6lh7xCyUdBkKYXKQ5UPkJ
	 1tVqZo0EMUExLmh6l6geSJgJS8/R8lrGuuYjtKMIzqDUJPgn/DECdjb+EQFvVeRgAeREN
	 MpOJf8pFyG3Pw/PBISv5bS0jNEwWAA7vHkTNo+VU4yAT2JbrUtdrnNAcWo9sXWSm4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9HQvaUY;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962F1606A31D;
	Wed,  9 Dec 2026 03:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9HQvaUY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xt
	48yk4eLyxG1rTIGzDxmsM+4onjnSTUefOe4b309wY=; b=D9HQvaUYFWIF0h+02C
	fJdKo6zOm8zSyFox9ZQuG1IbllLr6dhv1mE1phBfnhY7l8Stk6mJcUdwbHz7kv4m
	fFbr/leuXLtIk4AcF1gYIjj+2nMUQfEkMwzqydqm58Vq/r9UOAJr4jeiG4qqW7KS
	tG44DAou4MVJ2Sicx5FCbUN/8=
Received: from colol4bi5.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDX94bXyhhrAeSFJg--.8477S2;
	Wed, 09 Dec 2026 11:28:24 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net-next v3] igmp: use copy-on-write RCU updates in ip_mc_source()
Date: Wed,  9 Dec 2026 11:28:22 +0800
Message-ID: <20261209032822.457660-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgDX94bXyhhrAeSFJg--.8477S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ww43Jry8Kw1xKw18AF4xWFg_yoW7ZFyrpF
	13Xrn8AryrXr4UJa9Yyw4kCrn3uryUAF1YkwsxGw1Ikrs8Kw15K3WayFy3Z3Z0vF48ua1a
	qr1Sgw1UCFZ5C3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pREoGPUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC4BjJrWsYyti5CgAA3O

ip_mc_sf_allow() reads pmc->sflist under rcu_read_lock() when filtering
incoming multicast packets. However, ip_mc_source() modifies the source
addresses and count in place while holding RTNL and the socket lock,
neither of which excludes these readers. When growing the list, it also
publishes the replacement before adding the new source.

A reader can therefore observe a partially updated source list and accept
or drop a packet contrary to the configured filter. This can happen when
source membership updates run concurrently with multicast reception.

Allocate and fully populate a replacement list for each addition or
removal, publish it with rcu_assign_pointer(), and release the old list
with kfree_rcu(). Size each replacement for the actual number of sources,
as ip6_mc_source() does, and remove the now-unused IP_SFBLOCK definition.

The issue was found during a Coccinelle-assisted audit and identified by
code inspection. It has not been reproduced on a running kernel.

Signed-off-by: Binbin Deng <18983559317@163.com>
---
Changes in v3:
- Target net-next and remove the Fixes tag, as requested by Ido.
- Allocate the add-path list for exactly sl_count + 1 entries; remove
  the extra count variable and the unused IP_SFBLOCK definition.
- Correct continuation-line alignment and use present tense when
  describing the existing code.

 include/linux/igmp.h |  2 -
 net/ipv4/igmp.c      | 99 ++++++++++++++++++++++++++------------------
 2 files changed, 59 insertions(+), 42 deletions(-)

diff --git a/include/linux/igmp.h b/include/linux/igmp.h
index 0a1abf3552d2..1628eeaadd65 100644
--- a/include/linux/igmp.h
+++ b/include/linux/igmp.h
@@ -43,8 +43,6 @@ struct ip_sf_socklist {
 	__be32			sl_addr[] __counted_by(sl_max);
 };
 
-#define IP_SFBLOCK	10	/* allocate this many at once */
-
 /* ip_mc_socklist is real list now. Speed is not argument;
    this list never used in fast path code
  */
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index 7c69bdaaedd5..1af7d6dc5271 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -2498,7 +2498,7 @@ int ip_mc_source(int add, int omode, struct sock *sk, struct
 	struct ip_mc_socklist *pmc;
 	struct in_device *in_dev = NULL;
 	struct inet_sock *inet = inet_sk(sk);
-	struct ip_sf_socklist *psl;
+	struct ip_sf_socklist *newpsl, *psl;
 	struct net *net = sock_net(sk);
 	int leavegroup = 0;
 	int i, j, rv;
@@ -2564,13 +2564,35 @@ int ip_mc_source(int add, int omode, struct sock *sk, struct
 			goto done;
 		}
 
+		atomic_sub(struct_size(psl, sl_addr, psl->sl_max),
+			   &sk->sk_omem_alloc);
+
+		if (psl->sl_count == 1) {
+			newpsl = NULL;
+		} else {
+			newpsl = sock_kmalloc(sk, struct_size(newpsl, sl_addr,
+							      psl->sl_count - 1),
+					      GFP_KERNEL);
+			if (!newpsl) {
+				atomic_add(struct_size(psl, sl_addr, psl->sl_max),
+					   &sk->sk_omem_alloc);
+				err = -ENOBUFS;
+				goto done;
+			}
+			newpsl->sl_max = psl->sl_count - 1;
+			newpsl->sl_count = psl->sl_count - 1;
+			for (j = 0; j < i; j++)
+				newpsl->sl_addr[j] = psl->sl_addr[j];
+			for (j = i + 1; j < psl->sl_count; j++)
+				newpsl->sl_addr[j - 1] = psl->sl_addr[j];
+		}
+
 		/* update the interface filter */
 		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
 			&mreqs->imr_sourceaddr, 1);
 
-		for (j = i+1; j < psl->sl_count; j++)
-			psl->sl_addr[j-1] = psl->sl_addr[j];
-		psl->sl_count--;
+		rcu_assign_pointer(pmc->sflist, newpsl);
+		kfree_rcu(psl, rcu);
 		err = 0;
 		goto done;
 	}
@@ -2580,49 +2602,46 @@ int ip_mc_source(int add, int omode, struct sock *sk, struct
 		err = -ENOBUFS;
 		goto done;
 	}
-	if (!psl || psl->sl_count == psl->sl_max) {
-		struct ip_sf_socklist *newpsl;
-		int count = IP_SFBLOCK;
-
-		if (psl)
-			count += psl->sl_max;
-		newpsl = sock_kmalloc(sk, struct_size(newpsl, sl_addr, count),
-				      GFP_KERNEL);
-		if (!newpsl) {
-			err = -ENOBUFS;
-			goto done;
-		}
-		newpsl->sl_max = count;
-		newpsl->sl_count = count - IP_SFBLOCK;
-		if (psl) {
-			for (i = 0; i < psl->sl_count; i++)
-				newpsl->sl_addr[i] = psl->sl_addr[i];
-			/* decrease mem now to avoid the memleak warning */
-			atomic_sub(struct_size(psl, sl_addr, psl->sl_max),
-				   &sk->sk_omem_alloc);
+	rv = 1;
+	if (psl) {
+		for (i = 0; i < psl->sl_count; i++) {
+			rv = memcmp(&psl->sl_addr[i], &mreqs->imr_sourceaddr,
+				    sizeof(__be32));
+			if (rv == 0)
+				break;
 		}
-		rcu_assign_pointer(pmc->sflist, newpsl);
-		if (psl)
-			kfree_rcu(psl, rcu);
-		psl = newpsl;
-	}
-	rv = 1;	/* > 0 for insert logic below if sl_count is 0 */
-	for (i = 0; i < psl->sl_count; i++) {
-		rv = memcmp(&psl->sl_addr[i], &mreqs->imr_sourceaddr,
-			sizeof(__be32));
-		if (rv == 0)
-			break;
 	}
 	if (rv == 0)		/* address already there is an error */
 		goto done;
-	for (j = psl->sl_count-1; j >= i; j--)
-		psl->sl_addr[j+1] = psl->sl_addr[j];
-	psl->sl_addr[i] = mreqs->imr_sourceaddr;
-	psl->sl_count++;
-	err = 0;
+
+	i = psl ? psl->sl_count + 1 : 1;
+	newpsl = sock_kmalloc(sk, struct_size(newpsl, sl_addr, i),
+			      GFP_KERNEL);
+	if (!newpsl) {
+		err = -ENOBUFS;
+		goto done;
+	}
+	newpsl->sl_max = i;
+	newpsl->sl_count = i;
+	if (psl) {
+		for (j = 0; j < psl->sl_count; j++)
+			newpsl->sl_addr[j] = psl->sl_addr[j];
+	}
+	newpsl->sl_addr[i - 1] = mreqs->imr_sourceaddr;
+
 	/* update the interface list */
 	ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
 		&mreqs->imr_sourceaddr, 1);
+
+	if (psl) {
+		/* decrease mem now to avoid the memleak warning */
+		atomic_sub(struct_size(psl, sl_addr, psl->sl_max),
+			   &sk->sk_omem_alloc);
+	}
+	rcu_assign_pointer(pmc->sflist, newpsl);
+	if (psl)
+		kfree_rcu(psl, rcu);
+	err = 0;
 done:
 	if (leavegroup)
 		err = ip_mc_leave_group(sk, &imr);

base-commit: 05827910a89999b962ed9ac21026b881b3f11c24

