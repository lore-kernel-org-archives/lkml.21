Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397122;
	b=zWZE1Hobggx6/87DfBeW/7IGUZDvryZeQ5DWyivsHBfiwAa8S3r9CnEW08Iy60edokrR
	 wa/SnIt6qs2eKQ0k0RxJ7gPU3nqoafkbC5UWBOylZ09j645lxeZlbaUV9EuT7kCXd1hc8
	 bzg6Nqj6wDMsalwwQ1rBaLoCFwoRvP3smjEtlqNF38c3T2kYonUMQDlRlWRGXThiSQzfD
	 44GyOS0SNjE3hqxdCOD4CZ8VkJrSFpqkWHZHF1XwFP2DO6R8NATtgFQOxBOjCTqTTRZ+g
	 oKSR7oqpiYtorMVTpTlTmrDHoLN1mqWukcbLhP3IbBjhwJPH4m0YeiFdDQ0vnwp/QQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
	b=v1N74g8QZe6P0pabfBoSnG8jLfZY4ksbvV/pe/OqYCXVe4OxC5GKcH9Xh2d6LFw60UpD
	 uqPdWyNCiJKJCh8kLVhkg3NA4o/b8fHpdGJspafA1wjYdoJk0r9BjY+3w9qgbMYarEJCk
	 WipUEqntqQ3SQQF7ODV0JkwvcKPi7YqMyvdKDQoqIBYjyYVjxCaaj0Pa6zFl4AWdDxTXt
	 yDnzuAiO1WA3WCLi8iKGEj9a4IrCQdvya6yOOQWhJ/Ju3TstaD92UGHWVFjKbx4wkbz28
	 qV51gn/kbwdDciBMfKcsbtptkKhirU3q+JTzZyM7zOV4CSuhqOzXBBsViq/VUSand/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xox28cCp;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664DE606A684
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664DE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xox28cCp
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f06ff94acfso7477205ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397122; x=1797001922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=xox28cCpfNDjfjEsxNjqi8DFRqcbgHCY6WpnVj2qqZhlQACB15Xf/wKOJLXuCwGkuq
         Ab6LUV5TgOt0xJh6wlbkisY7FS2m+J21XZX+IDFSKcTnJdrvVAnPw10RgN3f8I2TKVJw
         YDA1oGH9SGguI85turzyY5f2RKPFUybKXEYunULMnPMC0cI5F0fM8369XTUfTrsVfZRW
         PPzH8JamydY7OJqH/noczrgeg+ta9fONBdP6A5Rs/VKIaNPXBR5VCNIBHHSbsGDbJFPW
         K8+xNqvxI7fro0FW0dEvwCxhBozKK9OAK77EUb2idpOfmDihJkBXULvvNF2sgDIBo87N
         ZROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397122; x=1797001922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=OrukoEAEEIut9Yk1xB7UvIuHeQs69foaNg+W5lT2UIChiv5+pptilk8ImfBU1PkxX1
         PNSmHReD3iWgZ0hU65Pbna8DOg+E3FZtLxfHu03P72CfcO3dGQBJonaSt0TYirB/OkJy
         uqVb2WaZTgtjmGio+CiqdCn9RxwNA2Hvwe+8jzLVvCMdppHTemtm+drt7/c6AUD1DMiN
         uSjiRkMGwF1fYHZRcCUZ+Ik9ABe7pR4l+etnh9MLOzMicbmp5Flbq2yJn0V5jfMfBdQP
         7+mzIqnDjH2Fml4HSVBdu2uU7xkY2wcgT6xvV4vmaSwBpWWPm9DwK9UeCjElv0N91p64
         7KXw==
X-Forwarded-Encrypted: i=1; AL+hErHhQMIw8VuvLA+YYTFsp9BxxIwCBC/2AvOnZW9C7+jYOat6qJwph3tZ2xTmgeEMZAy63W8QyslWrn32/k4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHIamwd1fh1AVRPWLm+y54nv75QFvLveEtmsrkACBkHavSe9oc
	W9l0c3BEGwTzFf6JAvVcmZ/4TK0EG11/nP6l++y7suKDit90LM1LtRLd
X-Gm-Gg: AZFdTZfeG8mkeJPipMgwOIeQiUbLKUlOQRsuykYblkyqiND7Q6RGG4O7wtj3GAMPcsG
	c4DXVeD8h/VVHX9tC6uAdOmk7U7Um/o2lkrgqmF16/GHgQY5jHs/vI8bcLnTpf12VxcvA63Hc4B
	Tw5IXN/dmRbfoJNUrhvl04YyyyWt0yOjJjaf2rR+9LupyW7KYHuffu6WMyVgZ/euq+6+nTit2lH
	BS+0hTEVIWwvEy1UodURNz5Ut5nga7IYeNlrjWa7TxCvyRgCQV8dmb+43abqU0C8fMOd6HK/p1H
	EHwSY5s4AJl+NuuEecH100a6nVgicp5RfPMX4q14aUC7SuA342RysVYMfXcZx5pfpSwuNSeVGHP
	G/X5g2541XX5A5ZRP1ARU2558oZfw04mjIrUhL9vEIdLIn+vpx0FDH8Z3aXm85+0GGh65mxNhJ/
	C8B0cJZ+VQ+cOSpIC4zk5hNzWhaxrrMXC3JYGqr17X1pjOKU9gyTOl5cdZgOC+jRjRvmLH6aRy6
	/VElbUoU6Kzn7RpYb28hXp/spRvhrvXOdvRqukWLhEJIkPK3QZN8IZaUxF1UqYcPgj3GvLMj0OZ
	WEoK21mn64Gz9RZb6DIT0jJLPlZ5nMrN8tXoNoNKiHHSFFea9A==
X-Received: by 2002:a17:902:cece:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f1ba1a1933mr23493385ad.26.1796397121196;
        Fri, 04 Dec 2026 07:12:01 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14078995ad.67.2026.12.04.07.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:12:00 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v7 1/2] vsock/virtio: split socket lookup from locked RX processing
Date: Fri,  4 Dec 2026 15:11:02 +0000
Message-ID: <20261204151103.113676-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204151103.113676-1-physicalmtea@gmail.com>
References: <20261204151103.113676-1-physicalmtea@gmail.com>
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

Split virtio_transport_recv_pkt() so socket lookup is separate from
processing that occurs while holding the socket lock. This prepares the
receive path to retain a looked-up socket across multiple packets in a
later change.

Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
Pass the caller-provided network namespace to the locked helper so reset
handling retains its existing semantics. Preserve source validation and
failure handling.

Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
---
 net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
 1 file changed, 78 insertions(+), 54 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index f225f53ed4bab..bebf63115b263 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
 	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
 }
 
+static struct sock *
+virtio_transport_find_socket(struct sockaddr_vm *src,
+			     struct sockaddr_vm *dst, struct net *net)
+{
+	struct sock *sk;
+
+	sk = vsock_find_connected_socket_net(src, dst, net);
+	if (!sk)
+		sk = vsock_find_bound_socket_net(dst, net);
+
+	return sk;
+}
+
+/*
+ * The caller holds sk's socket lock.
+ */
+static void
+virtio_transport_recv_pkt_locked(struct virtio_transport *t,
+				 struct sk_buff *skb, struct sock *sk,
+				 struct net *net)
+{
+	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
+	struct vsock_sock *vsk = vsock_sk(sk);
+	struct sockaddr_vm src;
+	bool space_available;
+
+	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
+			le32_to_cpu(hdr->src_port));
+
+	/*
+	 * The socket may have been closed or reassigned after lookup but before
+	 * its socket lock was acquired. Listener sockets have no assigned
+	 * transport.
+	 */
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (sk->sk_state != TCP_LISTEN &&
+	     !vsock_check_source(vsk, &t->transport, &src))) {
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		return;
+	}
+
+	space_available = virtio_transport_space_update(sk, skb);
+
+	/* Update CID in case it has changed after a transport reset event */
+	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
+		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
+
+	if (space_available)
+		sk->sk_write_space(sk);
+
+	switch (sk->sk_state) {
+	case TCP_LISTEN:
+		virtio_transport_recv_listen(sk, skb, t);
+		kfree_skb(skb);
+		break;
+	case TCP_SYN_SENT:
+		virtio_transport_recv_connecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	case TCP_ESTABLISHED:
+		virtio_transport_recv_connected(sk, skb);
+		break;
+	case TCP_CLOSING:
+		virtio_transport_recv_disconnecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	default:
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		break;
+	}
+}
+
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
  * lock.
  */
@@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
 	struct sockaddr_vm src, dst;
-	struct vsock_sock *vsk;
 	struct sock *sk;
-	bool space_available;
 
 	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
 			le32_to_cpu(hdr->src_port));
@@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 	/* The socket must be in connected or bound table
 	 * otherwise send reset back
 	 */
-	sk = vsock_find_connected_socket_net(&src, &dst, net);
+	sk = virtio_transport_find_socket(&src, &dst, net);
 	if (!sk) {
-		sk = vsock_find_bound_socket_net(&dst, net);
-		if (!sk) {
-			(void)virtio_transport_reset_no_sock(t, skb, net);
-			goto free_pkt;
-		}
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		goto free_pkt;
 	}
 
 	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
@@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 		goto free_pkt;
 	}
 
-	vsk = vsock_sk(sk);
-
 	lock_sock(sk);
-
-	/* Check if sk has been closed or assigned to another transport before
-	 * lock_sock (note: listener sockets are not assigned to any transport)
-	 */
-	if (sock_flag(sk, SOCK_DONE) ||
-	    (sk->sk_state != TCP_LISTEN &&
-	     !vsock_check_source(vsk, &t->transport, &src))) {
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		release_sock(sk);
-		sock_put(sk);
-		goto free_pkt;
-	}
-
-	space_available = virtio_transport_space_update(sk, skb);
-
-	/* Update CID in case it has changed after a transport reset event */
-	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
-		vsk->local_addr.svm_cid = dst.svm_cid;
-
-	if (space_available)
-		sk->sk_write_space(sk);
-
-	switch (sk->sk_state) {
-	case TCP_LISTEN:
-		virtio_transport_recv_listen(sk, skb, t);
-		kfree_skb(skb);
-		break;
-	case TCP_SYN_SENT:
-		virtio_transport_recv_connecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	case TCP_ESTABLISHED:
-		virtio_transport_recv_connected(sk, skb);
-		break;
-	case TCP_CLOSING:
-		virtio_transport_recv_disconnecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	default:
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		kfree_skb(skb);
-		break;
-	}
-
+	virtio_transport_recv_pkt_locked(t, skb, sk, net);
 	release_sock(sk);
 
 	/* Release refcnt obtained when we fetched this socket out of the
-- 
2.53.0

