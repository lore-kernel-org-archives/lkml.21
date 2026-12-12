Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067951;
	b=seuH9hYghXpTTLSLtR+tMdsrK9+rhMRRdlvi24iUqxdQLM8E1VLYz1yLp97tQbtnLJi+
	 IHDt9fsF705i+klJk6xebaYCuZRJ75hLGtYECeEW5IA7F71ECNEKkKq5aTmUW+IXM83cF
	 anXhQFgVO55IdI9sLC1k9y0SThsVHFtu1/DWXhvAOCRMNRxU0+OyI1Jo9f+plloPOXIEE
	 X5e2IWFoq1FI6xzDdIHeE0inmFMqG9gNA5dO6E6bhU/oZbLHYpsaoNjuJOsguik5IV1x3
	 zgjxiAsOxeY7m+vXdYcn4OBFp5oDO9N//6e/ZwqY7OQhDCKK80jEsIU9lusABEVU75g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067951;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CPkNLeGI3fRIdeCA0Oj7n84UbAoYOYqhufKrHZKSeiU=;
	b=NMnLwENSrF0o+1RZqYJd+eBY5f+fRY9gtYvu54oEiLtS0NQq/UM+h9++Rqj9Kp40zrQX
	 pHueFav3NvrdlMDFE9Ga+CTgyc6JeHMfr3KqIfxIWBLM5nF8nqPpeLbI/ytpG99IBq82C
	 U9BsIuVuO+RO33GO5ZXPVFwLGpFoBul/EGdloDEJZxSbyhIljY4B07ms4uJpx+aMYBr48
	 Jgqd2CbbfKn3XKgPsBjvTAIzMhaTtI5flQCfE6Tmy3GSavgHZCilAXk8TxdnooO/Kvs/N
	 mE+4QOl1zYzCExpB+0aE61sKmxcfRfBmMYoJH5O9PyhEpTBB7ORVJOYhN5Dmlge+waA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGtFMcfM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BC5606A690;
	Sat, 12 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGtFMcfM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067951;
	b=lHqOIQK+/zAHUQnrmuF7xsJVVNZbVpereawb7W9Lval46I0L7cv437NDZbh3bwEoGvVO
	 LUXSJ9YofsVHeTuzeFIxLszxa9NnojnkuKUH8rJLAvoAwHTcWjw6UzbEKWa9wCgvsXESe
	 ToIWFuDX4bdsjHJciS1fK3tmlRlLwXoXWSbDWL6wXaWtuqlre2EJYRtTMuIjhgk/pOqb1
	 RjAiHzatMC/M0/XJUFbK3+0zyA70nbkOuQ71AUhlblgwqMtxOtEslsDnDPIZOZ1YFqTQ8
	 2DVDbKA6hGZc/S+FTby1GRhJ/zdaBKnwVuC55tWwTx5F5Cn4PqfE1uQqc6tUtLTiDZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067951;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CPkNLeGI3fRIdeCA0Oj7n84UbAoYOYqhufKrHZKSeiU=;
	b=MWGxsYcxwjg+2DsiW96BRARMfEyIdGiN4iNVIyY/b/wV6u6Q9ygrsOJNhEv4eu0jgxec
	 Oc9sTNogbbKrFDMnJ/GBx0rUbips0Rs5WfSXgF1sqOrpPM2ZzTFYQxsi1AMswLsBE6Toi
	 44BOdswW8ti63RS4CWNfCJjmnFMa8FaK7qVmPCwcvTWTtBRwGKY9wfVlLqbDUViGy1apS
	 CCAIcF9LQ4pc1FnaoYAEBZOEaBXdyUB8cD0xHgFipb9n88Zlw8kaYIbLb/04e+rowl4fe
	 1juwfdm6E+HfWVnLy2fB/TYK+/lChzl9nmpn6du67jGq2y8eAB4iFKCQKyHWlsZsVPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17F831F0156A;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067951;
	bh=CPkNLeGI3fRIdeCA0Oj7n84UbAoYOYqhufKrHZKSeiU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bGtFMcfM57ZyEJnKBWpt8ilGG89fwJU2ppzeHGD8YfwTtdM9TdB+Qm7xI4FEoDMX8
	 2wFH8zPN+BTcSvVaISrdg7Bbh2Zbti7eeQ+3zJO7DZ65kuw0QCO8eXT0aSgY6b9WqF
	 IZgQDVTWW6Qv6Zdclgb70DB42A0f2cY3Z3EEjWs7jKuRjgNvdyh0wCUbGWwWS7W9yy
	 4bGbQ+BcgUDvGlnnf06TZObpOKF7ZVQ4+mn7f9DP9Yy6G0RUaw5KdPZKjRtg9wYzho
	 lPlo1OaDabhbpJ6MGO+SITFdqplwbz33d2uLi+ERNMACWvzDzwIF0TS7maSHRZGZyr
	 xTN1RdwksCqwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 974B952D93;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:29 +0100
Subject: [PATCH net 4/4] net: mctp: test: add KUnit test for failed
 mctp_register_netdev() rollback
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
Message-Id: <20261212-net-mctp-core-v1-4-3c9878fbb4fd@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067948; l=2789;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=3ZN+fgSQTl1Vd+BvXGm01EZSTZn2FA2oq7SQJsZS+qg=;
 b=T37gVKeg66+Wtgc3gG7FAiMZYtP0f2rpxgTXktQ2OnXhNagC1i2YS3rcsi/gmiCMkNNtXs5Ko
 SEfpA7A/JfjCN9+jOQXFEpjETfFvcus2P9wn3Uyt5a0xixMmS+m70Fs
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

Add mctp_test_register_netdev_duplicate_name to verify that when
mctp_register_netdev() fails with -EEXIST on a colliding interface name
before NETDEV_REGISTER notifiers run, dev->mctp_ptr is cleared and the
netdev reference acquired by mctp_add_dev() is released back to its
post-alloc_netdev() baseline.

Drafted with assistance from GitHub Copilot (Claude Opus 5.5) and
verified on net/main under ARCH=um (CONFIG_KASAN=y) and ARCH=arm
(CONFIG_PROVE_LOCKING=y), with revert-falsifiability verified under
ARCH=um (CONFIG_KASAN=y).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index c81726d8afa1..b215613bf5a8 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -1828,6 +1828,50 @@ static void mctp_test_route_output_extaddr_no_eids(struct kunit *test)
 	mctp_test_destroy_dev(dev);
 }
 
+static netdev_tx_t mctp_test_dup_start_xmit(struct sk_buff *skb,
+					    struct net_device *ndev)
+{
+	kfree_skb(skb);
+	return NETDEV_TX_OK;
+}
+
+static const struct net_device_ops mctp_test_dup_netdev_ops = {
+	.ndo_start_xmit = mctp_test_dup_start_xmit,
+};
+
+static void mctp_test_dup_setup(struct net_device *ndev)
+{
+	ndev->type = ARPHRD_MCTP;
+	ndev->mtu = MCTP_DEV_TEST_MTU;
+	ndev->netdev_ops = &mctp_test_dup_netdev_ops;
+}
+
+static void mctp_test_register_netdev_duplicate_name(struct kunit *test)
+{
+	struct mctp_test_dev *existing;
+	struct net_device *dup;
+	int init_refs, rc;
+
+	existing = mctp_test_create_dev();
+	KUNIT_ASSERT_NOT_NULL(test, existing);
+
+	dup = alloc_netdev(0, existing->ndev->name, NET_NAME_PREDICTABLE,
+			   mctp_test_dup_setup);
+	if (!dup) {
+		mctp_test_destroy_dev(existing);
+		KUNIT_FAIL_AND_ABORT(test, "alloc_netdev failed");
+	}
+
+	init_refs = netdev_refcnt_read(dup);
+	rc = mctp_register_netdev(dup, NULL, MCTP_PHYS_BINDING_SMBUS);
+	KUNIT_EXPECT_EQ(test, rc, -EEXIST);
+	KUNIT_EXPECT_NULL(test, rcu_access_pointer(dup->mctp_ptr));
+	KUNIT_EXPECT_EQ(test, netdev_refcnt_read(dup), init_refs);
+
+	free_netdev(dup);
+	mctp_test_destroy_dev(existing);
+}
+
 static struct kunit_case mctp_test_cases[] = {
 	KUNIT_CASE_PARAM(mctp_test_fragment, mctp_frag_gen_params),
 	KUNIT_CASE_PARAM(mctp_test_rx_input, mctp_rx_input_gen_params),
@@ -1855,6 +1899,7 @@ static struct kunit_case mctp_test_cases[] = {
 	KUNIT_CASE(mctp_test_route_output_direct_no_eids),
 	KUNIT_CASE(mctp_test_route_output_gw_no_eids),
 	KUNIT_CASE(mctp_test_route_output_extaddr_no_eids),
+	KUNIT_CASE(mctp_test_register_netdev_duplicate_name),
 	{}
 };
 

-- 
Git-157)


