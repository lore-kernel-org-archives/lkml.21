Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267194;
	b=L6m87m9aXfDZ3p22eTyCDh/ctKXsEpOQtQYFKrW2m3CTcwxsmHLeJ1P6XiEXxXO+5EfY
	 j1E7DJ8KVqFVfRys9zGb6cgwaH/dg1o0Gj4BYi/wsPIyPonpM2tDA5VcvxuYfkAuyYXrg
	 vIhQGzfWWIxiIy6DMAX0KihccBvQS+8f+MI/Fb7J8CmBUvZARJT0SNIXGPINO/jsKsfrc
	 SzbRkGU5bAQaijhjyTi8ULfbUS3vMQimfmmM3m9Zhq+wJaceA9jqr+FRD/MMpMeuiy9Ab
	 VU9gm3XHVm0vVQXgTy6Sd1Yht+YpjeVEW7uBTRekYzxuqZcTnBJY6rJQS89PqbFrAIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N0vN1wygBJkXtqMn5PsLoLW+xxQpQ7jBxLl9khzzMEg=;
	b=ktn5bdqf1KSP6Joop4cUwqxsDqXbvNw0JkLrpibRB+aWz444FeTEFZtVcilf9iSB0uq4
	 4cZETQGKHxuvpVfJcjk1FS3xsQTUHcvEwdCX8GejayfB9g3ylNwPS9s5jEeQnVk/A06Xt
	 hGPbXJt1LSj8tHQeF/hUTvKN77uFT2NLQPKE/jc9oI5Z6JdV2xi5XryKtCv70BVnEtnNe
	 XWhs6uk4NQIYHW2xFweUVZMF45aou6JXdorgD2Q8GxgQzcpKEmZx0LnPxfJKqQDvnX9DH
	 jFIUguYx6xi5/iIkmZ+9XurXwtpZGbk5F/ws6YVh7YSkhrTCjxEStD2TJ3l3SkVqCng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En51Mtk8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7BB606A68F;
	Mon, 14 Dec 2026 16:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En51Mtk8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267194;
	b=fM8pQTm1MvZ1mU1PwggikW0y0mJon9CdCW5TTsJ+PPYVMehJw3k9bEWfIRirxh0cCw1B
	 z7VGH7GWCMxXWFFPAoBNUKcEuEYzFtPSOtSnA6yyyhvGXMXZXwximM6AgUvyCRq4Yfyy9
	 tASXXJ8KMSXUSD8me+PydpFJOSHNximTxWYqJo88UEtAECJaUM7X1Cf8bkgg87yPv+oRT
	 9gzhqOLWsTM4z7DLo8fTBs63xHhrvPgBM9N7rqwaw2iwCxoEBDT6fWtx8DzggOw7PbEhB
	 GUtNcsy8hPF/czbEf3AYyEMoH9gherSq6h1WFFrCl7u+rwY9cWvuZH0LVXt5T0g6vUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N0vN1wygBJkXtqMn5PsLoLW+xxQpQ7jBxLl9khzzMEg=;
	b=hmkwvNDDcJlnUosvbih5mz78FXBzbOV0dUJMg1iJlN/MBlJo0whAzzEAgOSXBpFgkE73
	 lCD83cxy2xkgk6o4aC5yBQzBLSbLAL6g5HWBr6WLYVUi4qCI7f6bI9dsWMWN41noXcWh5
	 WZSUbM+uyuy6okOzZUMiNPL5YL78IbXCWW5DNh++xgCcY1WcocvNtt5/ZzXXiujwPW8XW
	 9JvSZfgc2xjMBeufo8JJ8vgKiF0Jbhj9ARdfJbFKCrYpaAqp4+0hDN99kKr2e/DFrx2pJ
	 6rebxJMZ4vVcdT8PsdgnWrf9XJE6zlJnp+GuuEuM6zBuPEryHXvOvlla+JbUibFuONQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24F261F01570;
	Mon, 14 Dec 2026 16:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267193;
	bh=N0vN1wygBJkXtqMn5PsLoLW+xxQpQ7jBxLl9khzzMEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=En51Mtk87rt4l6TUCHfGpcKmI0XT8B5tSbqVwkWASYiaZsJoPhZdEkuod1/3F/VDZ
	 +qgKcdrkQkXmQelB2LLtmlsSIn+lFLnFGeR89NzJwzaehvTimLYUdUqgZpkXJShZDf
	 CiG9AeWkThh2QeINLlc+WobUVS4IMAKkC9t41SVj/ymoID7goeZinEUsDPBPMINFK/
	 6C1sScNVulNQkgBz03nMW9YGVtuictfFB+zxvA0COGx2Cm2GLhqHfOdlf10XxFz28G
	 I2XSuVfLvfpC4UgiF+k9T5gBtLZk1h1qSYg+rlHRI562BmYYoFfu0YuetYjfCsKMLk
	 Ie/UvgapY4xGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A97C053C52;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 17:53:11 +0100
Subject: [PATCH net-next v3 2/2] net: mctp: test: add KUnit test for
 mctp_register_netdevice() rollback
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
Message-Id: <20261214-net-mctp-core-v3-2-377c7b0b4c54@microsoft.com>
References: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
In-Reply-To: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267191; l=3324;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=xN+J+eQK6v81MSi/JHRtfhi5ZfpwGcACfX4xlbJUEbw=;
 b=nk0xtMg+8HjvFtbP30Ed6dV+DmwZM/l+j7UuV3NBJLEnpyVlBqlZE8p/KUSQOSCtva4H1nLNX
 8y/YPKSv4J3DL4lOrHdxaY5hqZcUzQsxtlK4EQFxlPqrtJxl/iKSmCJ
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

Add an mctp-device KUnit suite, built into device.c in the same way as
the route and socket tests, so that it can call
mctp_register_netdevice() directly.

The test gives a new MCTP netdev the name of the init_net loopback
device. register_netdevice() then fails with -EEXIST before the
NETDEV_REGISTER notifiers run, and the test checks that dev->mctp_ptr
has been cleared and that the netdev reference taken by mctp_add_dev()
has been dropped. RTNL is held from copying the name through to
registration, so the name cannot change in between, and loopback
cannot move to another namespace. If registration unexpectedly
succeeds, the test unregisters the device before freeing it.

The test was drafted with GitHub Copilot and reviewed by me.

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/device.c           |  4 +++
 net/mctp/test/device-test.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/net/mctp/device.c b/net/mctp/device.c
index 27067c490a56..9e45621e1a55 100644
--- a/net/mctp/device.c
+++ b/net/mctp/device.c
@@ -567,3 +567,7 @@ void __exit mctp_device_exit(void)
 	rtnl_af_unregister(&mctp_af_ops);
 	unregister_netdevice_notifier(&mctp_dev_nb);
 }
+
+#if IS_ENABLED(CONFIG_MCTP_TEST)
+#include "test/device-test.c"
+#endif
diff --git a/net/mctp/test/device-test.c b/net/mctp/test/device-test.c
new file mode 100644
index 000000000000..d085a15d3398
--- /dev/null
+++ b/net/mctp/test/device-test.c
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <kunit/test.h>
+
+#include "utils.h"
+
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
+/* Registering a duplicate name fails in register_netdevice() before the
+ * NETDEV_REGISTER notifiers run, so mctp_register_netdevice() has to undo
+ * mctp_add_dev() itself.
+ */
+static void mctp_test_register_dup_name(struct kunit *test)
+{
+	struct net_device *dup;
+	int init_refs, rc;
+
+	dup = alloc_netdev(0, "mctpdup", NET_NAME_PREDICTABLE,
+			   mctp_test_dup_setup);
+	KUNIT_ASSERT_NOT_NULL(test, dup);
+	init_refs = netdev_refcnt_read(dup);
+
+	/* RTNL stops a rename, and loopback cannot leave init_net */
+	rtnl_lock();
+	netdev_copy_name(init_net.loopback_dev, dup->name);
+	rc = mctp_register_netdevice(dup, NULL, MCTP_PHYS_BINDING_SMBUS);
+	KUNIT_EXPECT_EQ(test, rc, -EEXIST);
+	if (rc) {
+		KUNIT_EXPECT_NULL(test, rcu_access_pointer(dup->mctp_ptr));
+		KUNIT_EXPECT_EQ(test, netdev_refcnt_read(dup), init_refs);
+	} else {
+		unregister_netdevice(dup);
+	}
+	rtnl_unlock();
+
+	free_netdev(dup);
+}
+
+static struct kunit_case mctp_test_cases[] = {
+	KUNIT_CASE(mctp_test_register_dup_name),
+	{}
+};
+
+static struct kunit_suite mctp_test_suite = {
+	.name = "mctp-device",
+	.test_cases = mctp_test_cases,
+};
+
+kunit_test_suite(mctp_test_suite);

-- 
Git-157)


