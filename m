Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067951;
	b=gHtOaZhw2mMZcVWTcKtdefvDAN9fnRmUNSaVNUW6V4tpT/nScfhkS2671wEm8uzvWzDK
	 UULMlS0hblKqZtcyluhtutOcGVzkYz9ij+FAPnIVeVsjvaSPQBhX7WkpkSvdKhOB646mY
	 1s32h3vtXbJUVAAwQ5//LlAJTG4VV+GsQdg83vkLxt37tcoUJMehBQ8rxSSYqcuMJJZwk
	 lMFxR9XsG3ZNncHGAenL2Qp2Jr7YIhC8F1L9iW/jS6mFsdAmJ8EfHLA7WAwN0XM4WU6WX
	 qGTR5gdCcsCaovR7vnBUoV0YK3zi3a8fBtb5/UBnqTOSk9fyy6BnQ4ZaTEQhIa1ihXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067951;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o43kUMxy1CkpbhhtAM3xDX2v6GxSAB4egBkQe1/3iq0=;
	b=FRkKfyU7eMQc4uY5AoaHPske614TyxBQDc74a2vJeEx2ki64QiCWQ28X2zJOY1G0wwO7
	 ZlY38oia0pCVm0kRq0CpnY8bdN3QyQiOGPpFayjjTrXsVjrrQD5znoXMZclt8lAETTH/f
	 LJYh2s+r/dWlz28UTTWSAT3kvh5IqoPvOxDBkwv5e3dNU/ia03mEugITCXqcSZ0N/pIVB
	 e41qOWzdYPyaxO3KN93LrjJ0yEbKkAZQ2WaUINXRIuJJXBHf3i3f16sWWNZ6nEII9n27b
	 daUFFh3TGAEZpF8p0AXEz0I0hVV3IG8RkZt1Tlq81N5k3CuHw2bAG10MzUqQVZL3NgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOgSyID4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450B3606A33E;
	Sat, 12 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOgSyID4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067950;
	b=1NPe6VYp+E4rwtHMMCa3xdKBm2L4WHXtKwmHfhcgz0paKyeaZIB+w2zOM+bI+yEiQrU7
	 16Uf7ZhOcEJAzzHJzEMDKOJurOfvpSJ9qxRFJXIgcGKNReQsYQseHgVo3Tu6PQ323jaRy
	 3azIBnvm9gE/z9+apXS0JiZjEjvIclYrp9VK21v3ldttW+KYOijEPQgWIHRwJUn0BK3wm
	 kkZh8jXagGdrBsRrzPCxy4dT5J28p6o1n4l+J2WVDVaWxUyFOZe7Ha21opNRq11wiP511
	 Jstr7eIGjPgt1ixcpEAot+66yv+ADYtXcv+HEVZEnSNb1n+VmwGBZWGjrQjv8f+h5Pw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067950;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o43kUMxy1CkpbhhtAM3xDX2v6GxSAB4egBkQe1/3iq0=;
	b=VrS8I4Rez3FmweyKNK1eg9y4Xj7taIarrZfjAfxWGCm6syyRJDnEhftd7bf5GGqbZtEl
	 PuUYVTrrpBPnD0k2i34JOxrlVQIYj/dvqS7KHChr86MDdFyz+fNOpJ0ffZ2picOG8Usst
	 JXe9+TO2uNuXQR9otpUV94PaqSDu5Ff0jIyQxF4Rj6FBtvbA7AtNWNuFAUFJcldTcNMq3
	 6sDnbmeglNqQLEqbQ1I4bbg55g1DWawXMQNtt8vwr7OJgGvGLuzy9F5xBeuThRh2BMt7R
	 xRx4uLp0+MoZICo6oW5SR4OS2ZzvNzCQuwzhJoj/Ah6EP+9eQFhyk6Gj1zA1xAbP5Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEEBF1F01565;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067950;
	bh=o43kUMxy1CkpbhhtAM3xDX2v6GxSAB4egBkQe1/3iq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dOgSyID41lWhppLlneyvgYJeMhk8DGLF0JefvOpVOVNu7Uny2abZhptThXc52ODQl
	 AGOED5eBPICkH3citN5I87MtrmwhSzX2ET2L+aG4ZSfC3niED9y315MdKQ4nZpye9w
	 o9YRseoriIjtUTInXZOFxPRm+lBZbfbEaLmNBrwTFLdjDSZEgDFnA8ctF+FYkDqwzb
	 vw8BXBYK37tQa9Rs5EiT//eiIb35EzZ9wInqLgUuxike82BjwswaCSIutcvikvwGno
	 6afSki+ZoUowzb3tm3tSWrmYQy84xlvozEQrzrrCcA7UOaiLWyG7mkWXujLCk/EWJG
	 D44ty3dhCPk/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3751252D81;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:27 +0100
Subject: [PATCH net 2/4] net: mctp: test: add KUnit test for dying bound
 socket lookup
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-net-mctp-core-v1-2-3c9878fbb4fd@microsoft.com>
References: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
In-Reply-To: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067948; l=5790;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=cFN8S11iSMbwVRl1/GbrRa+7eKoj9f/NfiJNvENW9CY=;
 b=RY4WiG/4YHSk6t0djCpiu21v/xDyG2mBrSXh1G+lqk9nj//tNw16KQtNYnOGIQ7aKndnKN0Wc
 6jB+AJDOhSzAnwXidV9Ys6CcvBQ4yM8h4ogQ7TIzvuVwVsl4tBz6EyC
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

Add mctp_test_bind_lookup_dying_sk to exercise mctp_lookup_bind() when a
bound SOCK_RCU_FREE socket has reached sk_refcnt == 0 prior to RCU
grace-period teardown:

1. Single-packet input skips a more specific zero-refcount peer bind and
   delivers to a live wildcard bind.
2. Multi-fragment SOM + EOM input allocates the reassembly key on the
   live wildcard bind without triggering refcount_t addition-on-zero on
   the dying peer bind.
3. Input matching only a zero-refcount bind returns -ENOENT cleanly.

Drafted with assistance from GitHub Copilot (Claude Opus 5.5) and
verified on net/main under ARCH=um (CONFIG_KASAN=y) and ARCH=arm
(CONFIG_PROVE_LOCKING=y), with revert-falsifiability verified under
ARCH=um (CONFIG_KASAN=y).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 112 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index f05f75bf93e0..c81726d8afa1 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -1606,6 +1606,117 @@ static void mctp_test_bind_lookup(struct kunit *test)
 	__mctp_route_test_fini(test, dev, &dst, sock_ty0);
 }
 
+static void mctp_test_bind_lookup_dying_sk(struct kunit *test)
+{
+	static const struct mctp_test_bind_setup bind_peer20 = {
+		.name = "peer20", .bind_addr = MCTP_ADDR_ANY,
+		.bind_net = MCTP_NET_ANY, .bind_type = 1,
+		.have_peer = true, .peer_addr = 20, .peer_net = MCTP_NET_ANY,
+	};
+	static const struct mctp_test_bind_setup bind_any = {
+		.name = "any", .bind_addr = MCTP_ADDR_ANY,
+		.bind_net = MCTP_NET_ANY, .bind_type = 1,
+	};
+	static const struct mctp_test_bind_setup bind_ty2 = {
+		.name = "ty2", .bind_addr = MCTP_ADDR_ANY,
+		.bind_net = MCTP_NET_ANY, .bind_type = 2,
+	};
+	static const struct mctp_hdr hdr_frag1 =
+		RX_HDR(1, 20, 8, FL_E | FL_TO | (1 << MCTP_HDR_SEQ_SHIFT) | 2);
+	static const struct mctp_hdr hdr_frag0 =
+		RX_HDR(1, 20, 8, FL_S | FL_TO | 2);
+	static const struct mctp_hdr hdr_single = LK(20, 8);
+	struct socket *sock_ty0, *sock_any = NULL, *sock_peer = NULL;
+	struct sk_buff *skb1, *skb2, *skb3, *skb4, *skb_rx;
+	unsigned int saved_peer, saved_ty2;
+	struct socket *sock_ty2 = NULL;
+	struct mctp_test_dev *dev;
+	struct mctp_dst dst;
+	u8 ty1 = 1, ty2 = 2;
+	u8 payload = 0x5a;
+	int rc;
+
+	__mctp_route_test_init(test, &dev, &dst, &sock_ty0, 1);
+
+	mctp_test_bind_run(test, &bind_any, &rc, &sock_any);
+	if (rc)
+		goto err_cleanup_socks;
+	mctp_test_bind_run(test, &bind_peer20, &rc, &sock_peer);
+	if (rc)
+		goto err_cleanup_socks;
+	mctp_test_bind_run(test, &bind_ty2, &rc, &sock_ty2);
+	if (rc)
+		goto err_cleanup_socks;
+
+	skb1 = mctp_test_create_skb_data(&hdr_single, &ty1);
+	skb2 = mctp_test_create_skb_data(&hdr_frag0, &ty1);
+	skb3 = mctp_test_create_skb_data(&hdr_frag1, &payload);
+	skb4 = mctp_test_create_skb_data(&hdr_frag0, &ty2);
+	if (!skb1 || !skb2 || !skb3 || !skb4) {
+		kfree_skb(skb1);
+		kfree_skb(skb2);
+		kfree_skb(skb3);
+		kfree_skb(skb4);
+		rc = -ENOMEM;
+		goto err_cleanup_socks;
+	}
+
+	/* Directly set sk_refcnt to 0 on the hashed sockets to deterministically
+	 * model the SOCK_RCU_FREE window after sk_common_release() drops the
+	 * final reference before RCU unhash/destruction completes.
+	 */
+	saved_peer = refcount_read(&sock_peer->sk->sk_refcnt);
+	saved_ty2 = refcount_read(&sock_ty2->sk->sk_refcnt);
+	refcount_set(&sock_peer->sk->sk_refcnt, 0);
+	refcount_set(&sock_ty2->sk->sk_refcnt, 0);
+
+	/* 1. Single-packet message skips dying peer20 bind and delivers to any */
+	mctp_test_skb_set_dev(skb1, dev);
+	rc = mctp_dst_input(&dst, skb1);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, refcount_read(&sock_peer->sk->sk_refcnt), 0);
+
+	skb_rx = skb_recv_datagram(sock_any->sk, MSG_DONTWAIT, &rc);
+	KUNIT_EXPECT_NOT_NULL(test, skb_rx);
+	kfree_skb(skb_rx);
+
+	/* 2. Multi-fragment message allocates key on fallback socket without
+	 *    resurrecting dying peer20 socket via sock_hold() on refcnt 0.
+	 */
+	mctp_test_skb_set_dev(skb2, dev);
+	rc = mctp_dst_input(&dst, skb2);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, refcount_read(&sock_peer->sk->sk_refcnt), 0);
+
+	mctp_test_skb_set_dev(skb3, dev);
+	rc = mctp_dst_input(&dst, skb3);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+
+	skb_rx = skb_recv_datagram(sock_any->sk, MSG_DONTWAIT, &rc);
+	KUNIT_EXPECT_NOT_NULL(test, skb_rx);
+	kfree_skb(skb_rx);
+
+	/* 3. Dying bind with no wildcard fallback returns -ENOENT cleanly */
+	mctp_test_skb_set_dev(skb4, dev);
+	rc = mctp_dst_input(&dst, skb4);
+	KUNIT_EXPECT_EQ(test, rc, -ENOENT);
+	KUNIT_EXPECT_EQ(test, refcount_read(&sock_ty2->sk->sk_refcnt), 0);
+
+	refcount_set(&sock_peer->sk->sk_refcnt, saved_peer);
+	refcount_set(&sock_ty2->sk->sk_refcnt, saved_ty2);
+	rc = 0;
+
+err_cleanup_socks:
+	if (sock_ty2)
+		sock_release(sock_ty2);
+	if (sock_peer)
+		sock_release(sock_peer);
+	if (sock_any)
+		sock_release(sock_any);
+	__mctp_route_test_fini(test, dev, &dst, sock_ty0);
+	KUNIT_ASSERT_EQ(test, rc, 0);
+}
+
 static void mctp_test_route_output_direct_no_eids(struct kunit *test)
 {
 	struct mctp_dst dst = { 0 };
@@ -1740,6 +1851,7 @@ static struct kunit_case mctp_test_cases[] = {
 	KUNIT_CASE_PARAM(mctp_test_route_gw_mtu, mctp_route_gw_mtu_gen_params),
 	KUNIT_CASE(mctp_test_route_gw_output),
 	KUNIT_CASE_PARAM(mctp_test_bind_lookup, mctp_bind_lookup_gen_params),
+	KUNIT_CASE(mctp_test_bind_lookup_dying_sk),
 	KUNIT_CASE(mctp_test_route_output_direct_no_eids),
 	KUNIT_CASE(mctp_test_route_output_gw_no_eids),
 	KUNIT_CASE(mctp_test_route_output_extaddr_no_eids),

-- 
Git-157)


