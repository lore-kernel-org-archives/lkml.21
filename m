Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=XCZ9R9pOEBNjwr3LTJUWJSkPyvB5R6M1oWdK7OGCWmQa6ZYxqmA+trnW3MZWBXOHL+3Y
	 xvsCwtTrlJT3MrlRpy2SMJm0s1hcqrKIaNWx7ZOYCs89hVYsvEjbnkaT4CczY2Pi79z/U
	 lOOU8o2N9A0IupmVwTUMqg+0kU4Do2jPdlDUAwJ/If+Ugx98Pj44oBsJSTTITlyOFNaXB
	 Mw3LqvBZlyy1isXbRdYs91hmUDmIGbSipT7KqTDnVMizy9q8cYvAljKWYsq99ikarAc4m
	 Or6UsPPUiZxdrHCpaB/fBb4fmOOHIMo02YShFVlEfNEKGJpTRyLy+TbC9+WfZYbf6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
	b=IDrYsRDVuGYeYStPwVFzaDLDNycl3aa9PHgInUs14/3jP63lK84VvlKAwMlib246e67X
	 6d5MEvth4pQ7a1cXqfTi6vRyYTrJ/xPOXWAmjHd9nxS51PZI0v4lHq4ztgyNlHO5vd1Pv
	 VyAP80hLZAe03f8phwwD2SfKab3fkWUBuhUHwXlfMmQ04QBd0nOoOhBn/db6S4Oe9qItn
	 df80mgNKxTHRZC1FO50W7bdtzTJafeoQDmgeBzHMxgFP4Y79syQ5EkgAJjv/D3vFhliUH
	 r5lpui15hFfZlXW25vfcxJzncclmxJg3pFWfMnXddjH8SpWBr2e+1+mfRH1Bug7CqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB8360A3801
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB8360A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so9956835ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827986; x=1797432786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=kha8bZ6HP1LjBAxjOVfCRSklMfE/w5Gda5oQ76k/So48MtSpBtudZgRm4GC68VCN36
         +GSZDlLSadTa3XFp1teQUnWOgVJ6jAJgvx/SbqSW6d97Otv9QKD/YvlIxv26+XcCG0Gz
         NvRrrGtyvTtK3bszQhN3Mo/ml0hhF0s3cSKRPDVzykj/rtSnO67cPJZr29Qttk8IdP20
         mP3Lz5D/lwWgaFRSpIgAu3cqVswd3sx9gjqPNg7flmpHNClj6fVgLGNc2JHDNA8FXjyB
         GWso1WFt1TpRrmn+Jf88msQpfexpWa5y+Eo7R/C+ZseY6vV9Qw2NifWQYuf8T8sBCkxY
         t4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827986; x=1797432786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=LtpLKoB20zN7wTX0oiIWq0D6GEm8SpCMGPELpNUgMz6cqS+zJ37B4ByhNejKNWU6nQ
         Q2q6MbFDZB5CNK6Z50GXOm90OfHmnXJ5FO42IcMU6hGW6w+RxMuQN++/kGbGrF3mxRbQ
         EtiZy11UW+yb8uY1y1ttBxAwIy7ExejIGB9LvGqFEtOtW1tvpR6TwRRzY7WtD+2Jcgva
         h8fT1gG4nhM/WZ/mx7xUmbjNnfdYxy+8KfrnC/PF3YlcFathiCWs0nzRyae5oenFGpBb
         Y8xKa8kWEW/7BRSRGzYfCieuPIbFM0U/r6Io44y1cBg4UBGY9p78IDOusd0LE0oyuNUQ
         /AAA==
X-Forwarded-Encrypted: i=1; AL+hErH4Ha39xeKOeDAr6Rc4kc8FwTAzIHAPTVTIVyIwjiWTmIJC3YmhEDoziUG0ScAvNPQjtZmi7PTDR3UAm3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPTVZWaS2WalIi/rjDVRj+zIMIlCa664fytM0GF26oXGxzNnsV
	qFkowHcOqmRKFuwmt/wqLnXqRBEhNxQnukdqUlefK9YG6YB9WPsm0KwT
X-Gm-Gg: AZFdTZclmeSNPFKRX75Azglg8q+/TPohhJ+PETgF/3xWSjQqdcIAHnTMGKbgayPGURV
	AxylNV59Cx/AUu6w+mIvz9HPQsZz9lZOtnf/MkEDifrovB9Hhg9qe1nAK+Iz6OMe046BPglWSmi
	APkjFFkn2nLMYwfCyQ1fMIpLClA07tdVLLbOAX2GcOFb271Sjom0rDP2PfTosHnwsxiWb+uowEV
	bx2pfWWy1KLEPHTBp2ijlB17vDXKJzNoZ9SJvkuuhcv/SW2H8Ev9dpGHgCETGph/MZ3YRp8EOvO
	A4T+rN5QHXmtOza97PNI5Cj6xW5NZoHM08y8S+pyOE+B4b4YQHi5GK7B4hTC6vzpUXNfiKYTqHn
	eZhghb3EG8rAKJ7qE1hYKpUZZM0skJkUAF8QSNv7hamqj5oRDde5jdDkVOY1TNa2cr07e0TEBvo
	ryMyYuYEpGwZg5GxKNSRx79JdRu9Sf3G7htDqK90GOCtgYAvfU+oqH/1K4dmY92OEsqKu/nIHi4
	2GFWr0C4gmAhfP8iKcKaVqh78V37YNFarevvqBR6Hcz7nDOreKVN8quFmIHqU8hyQivYCl0ufx+
	HktNpZXTR2FRLJGsZf98xQBhad22
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr32900565ad.18.1796827985666;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 2/3] vsock: factor out connected socket matching
Date: Wed,  9 Dec 2026 14:52:48 +0000
Message-ID: <20261209145249.143330-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

Extract the connected socket lookup predicate into vsock_connected_match()
so the virtio RX batching path can reuse the same matching rules.

Keep the peer address, local port and network namespace checks unchanged.

Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 include/net/af_vsock.h   | 10 ++++++++++
 net/vmw_vsock/af_vsock.c |  9 ++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 5549298c1ec6b..e2fe5c0390dae 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
 	 */
 	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
 }
+
+static inline bool vsock_connected_match(struct vsock_sock *vsk,
+					 const struct sockaddr_vm *src,
+					 const struct sockaddr_vm *dst,
+					 struct net *net)
+{
+	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
+	       dst->svm_port == vsk->local_addr.svm_port &&
+	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
+}
 #endif /* __AF_VSOCK_H__ */
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 44cee74519555..52640f7e15565 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
 
 	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
 			    connected_table) {
-		struct sock *sk = sk_vsock(vsk);
-
-		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
-		    dst->svm_port == vsk->local_addr.svm_port &&
-		    vsock_net_check_mode(sock_net(sk), net)) {
-			return sk;
-		}
+		if (vsock_connected_match(vsk, src, dst, net))
+			return sk_vsock(vsk);
 	}
 
 	return NULL;
-- 
2.53.0

