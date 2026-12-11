Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957872;
	b=AnmK/0ssruyrh3Ya1DwPb1wSU3gbsGO8yt8XrI3TB6VhX/uEGjliIQVyr10M3DkesADA
	 AdkZku3CoKtgoMF1TF/SYv/YzEQ8dytisRe8EpzpmE+HDSS6xcB+61JxHJwRbB9Jyes1T
	 xVM5ADqbroVpSqWqKnXQxsfrEK1uPX2SM2X5AxO+MaoLdx13lHiH2qVXhJ2WU47K9gwZn
	 eDJxmkEaZIy/b1WoSE+0m8geu6evGkscCw7AjpOAUvpkYew8fiCwifF7RWLJjA/O4vLU+
	 miqCDWi+QxcLdRfwKopS9I1vLY0eTFSykUaQBsCUq5HWs7iLjn7BJSs9vURYhXdrEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
	b=BlvqlodgIkFC4inGjUXQU6YWMuAJ3+VIaI2Zk3ARDxPw3J+aUwWgw+rm0tzC6H3q9LH0
	 ZMm83eYnySKapoN/56x88Tv7oTzSMvVjSzzx3TirOrFJacIBusU88YtMzQiXS8tEE4jfb
	 yynxZyxuYwyj8QeA9xIuaNmSJRVHB5XKcu8gF1lwb6cdO2UJd0dcz/N/s4tcv5wlQoEpx
	 2EileScn2ZoFk8wi83CwshcB0vip6cSQ8Np1zgU4f7EVsL3BhMfGWN1wq0cF7UWVIaS6+
	 5niD/wLNf79g94ot2+GGH8LJ+CSzvKAXhYF+zWZ1HETb9c4ohd4qGwpZswEebyMRFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E052606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso533515eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957872; x=1797562672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=zermyrE+CPxZ4TFz++LtUARmKnDIJU35bJemyp1mbkcCL4Z5b6JUGEOVbWkW820yB9
         Fnymdno2V+M5zH4Et/8CH12cFfYRPKb0kHPE6nRlQEBEHddZLlqHYLO2kzegElNLbErQ
         6ihk6cJr4wvsdm6zGet1ycaXdMopgew1qHzlzeJx3YJHkwyDw6lA55A1U5A4EBKMkLqg
         2fCD/hbqX7RN+i0oamBhfMiW59wl4s8gmrzzYmkZknpQk8T5C3DmA3HjZ0tC1XCjejhW
         tg/mkJAJnPgv0Hqt3hZ7qmF5DfBW8dyOsWUXAdKUqazOCPAyPnnKHqtPo2oXoM6KAvuf
         UsjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957872; x=1797562672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=BiK1kSrsop2H1W9JqfjPdywbT6X5leCWK2gmgOkwMeJ9MU5qRpa5rKTyB2xzgUytK0
         Joa1LCMp6xCYkOAoMXDIuVzZB13vpObmUqIU26aQVf/MUOmM4Tw+GfX2DxNBx85tj/T2
         qZjUpmP17RrccwIfbjnRwrS79FsSk4+sTgKkuBKi60vfoko0C4mzMZz1bBL2Ym7zE8Le
         vWudrQUzQBN4392hGSQc/qnhD+WYBHcnATm7/uCN4o3VUc9oEHeckjB/bRCEgbTD9w84
         AkN3tG1oXxMioLk+EtsCov3e51uyPSe06irkEwh/hXkiXJ4FWo+iMQ0Bk8XbIKkGJO20
         vubA==
X-Forwarded-Encrypted: i=1; AL+hErEB7BOj17ZiP2oqXHJ5Rv5R+hNk2Xu+D3hNbjIOqUCzgcdaoLQw8LQyaM9fhXy2sU1E7CleBFtwUWzKtxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEacn8f04KAAMKpXa93849gOqv+qF+OU5IdKiHOqGX2SIdUNvn0
	34St+pgQPBYNzwtgbxc+gzQfOcXobnKoQ9dHJvClWpnD4VYn2SCogZ+1
X-Gm-Gg: AZFdTZepmgy7+zfln3pYk6mTbFOo/Oz0hyCa5V0yCp3hb7Phwr+a9Fuoz6qXRyzGpFV
	Plf/ZYW/yCbKc2t96M4LX4xQp4yyLr6HtbUuEm048XD88Vspz2r0u8goHSoty2LBv3RvHlys/74
	zQt65klrwf0G+iEtguT2Ly3JIL2Ov6mqnEj52ngTVWqmVyAP4QLRzVn2s2hGvDDrsMaNjakuX8P
	ZNhpQAhft5rEt4Pc0n2TTZr54bf7KSBDZ5yFBmEdsRfzMkPGvjfK8PDc9vLKB6WixdKZtRwXtDY
	8HVGnWEot5ZZsM9nXnkUSJF05S1xvMHI2vdQfu0VhfYekc13K/t/3BZbKcSCTl6wqgWNk3hfbwo
	ud7hkyi2r37J9acJMz/qKyC9ufqkL345vuDMxdnacxj7VKl68a3GrjIwlmsD7itX5aENasLRbhg
	UdNmnlwPAiA252gTXjf7rgNY3LB0EstQu2jiJi/7LqFHvOuKZvSUeRhO9z9VHhI7/p4jrvKwmZq
	vd4TJBDg6mRvS3fUSrJbmg4AVOYp981GvgobxPZ9ya/fp8Y9Va419H3xkHZXvsUVatCSjdsuFTU
	2aGgB6c23wCfN1fqqLG+XVNUpMS9
X-Received: by 2002:a05:7300:ed0a:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389e36af9c5mr1328664eec.40.1796957871175;
        Thu, 10 Dec 2026 18:57:51 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:50 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 2/3] vsock: factor out connected socket matching
Date: Fri, 11 Dec 2026 02:56:54 +0000
Message-ID: <20261211025655.17892-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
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

