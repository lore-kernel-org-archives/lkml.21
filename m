Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164459;
	b=PMMIb4/8U4Bs2X2f9kGwEGQux7M4At4Guo/teg1gaFloPbNLQ2oxQe6RdKaWAn4AuRj4
	 P0USzxrzhtaaZ1CU7i4MentRmoT4N0WZt2YA1M0YEd/luB7wBp2TDR6xM8DRNWrocinBX
	 s3X4WiQf9Y/Zz133cwlyECgLth/4y82kJT9FhbEJPrIXX8ePftyRgu7jHHQTznyKTO96T
	 3NfvbI625GU0CkEMu6iGVZk6Iee99ra9mUleuHFTkKPk9CMbN2fHWQC9esIhaxc6ZrpUI
	 fOSFmlSnb3K2JrIDt6x+jz4PzR5EbbQMLZjksnvVNlUWxxEDSuoz8p5RiP3FSDJD7tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164459;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23CElD1zC414rTpuGgVZrYIKHanplG7gH3BwGtkoxrs=;
	b=DHgReB1Sk07rQMajpC7VL9ioG/sRSP0p6wDWqqC6jXhaw7BaS+d4hs3gzJN8rTcwpYOq
	 A26cCfrRczXu2YhfxhIlEn72FkohOXBL7x1bsDf3B62tb8Uto2DTA/al4m2UhZvFI4zLZ
	 tXuc0BleYJVZQr1wX+KpWYqwpmSetB98V5FYPNJvTaEF9byY9TuwtUR+wYBqgQIaAAi8B
	 UIwuBj9qU6V2kZl9Lw5t3xcKLv12/TbtyKLDQtyOCXsmx7xqoQlu4w9m/opMKFi9UUJJO
	 gY9fomTr7e5ZZxrYeR1l6jnSz+lsH0xhUNA2h6+p9rUc+MC80joU2KeGE/Q3KNmvZcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xe6+L6Y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C92E606A339;
	Sun, 13 Dec 2026 12:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xe6+L6Y4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164459;
	b=CN2D3h3UHnpS2DgfXP8rMyUMxDPr2siE4SB08Zj9kwr66JeF13Fj/+bYQo8ykvxAwEz1
	 8QS2l51z4u6tZlIQZI9Lv6Ly2dmM9gAfnxJxiPOe1cKtU49JH9zkQEWYIunzMR/6/fZPk
	 jr27/ulLsdRiZjmKnMZ7wlHNlJkcOkGyZtQHArdS4E5QE0Ph+kteG3lyuIJAvzT+Vh6DF
	 9NG5eYBxffmTvRVPSTMb5ytMZt0mU9Q3R4h5auxWgX/Lx592keSAMHeObEse84UDqvj1K
	 MXkE6VoHtTR+btRvp4dm/D6ckbTSdlddV8XQd39Rd5Srfg1TAcWi1DbKXHzX35hV6dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164459;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23CElD1zC414rTpuGgVZrYIKHanplG7gH3BwGtkoxrs=;
	b=kWDy5Gc14TXXcgNPD2ELSr52OIXVISR0aLEsGZMumecTXOyD/jWiKN3gqgOfd4gWxWUT
	 ySUGqvjUclX6cfI11LvR5YvBXe/DrF9TtWLwJOSTUvMWk7+Cn4v9TycSqkKgpVRGVuNTx
	 HYH0MNsj6xExoqWRLRUGHKstc+vyH2yfpH1+8FoP2AuhorfeL1yeDwnm0FPYyc8rxDrFJ
	 DcFF5mDiAbPz25OwDBuAbzXHiY7+jsJmtDq4PqadD8U56XvmKXhqqmLA0LNKMM3C+eBSt
	 uOGt9MLlUR87ca2iSenSUAVw0D37CFU0yA0hpV1aByvNKSc3s54MiKtadHV3toKiOBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 566241F01563;
	Sun, 13 Dec 2026 12:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164459;
	bh=23CElD1zC414rTpuGgVZrYIKHanplG7gH3BwGtkoxrs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xe6+L6Y46cS9KAIhqx71ah/8mVnxCAvLbDesZXyfiGCqI/0+H4KKnDLZqT2Dg2nzA
	 RToYeUf6MPHiBT0mM44rgqEZxUtkJRRZVJxBZ6tygNKP+XyqUufKrOvXiorIzBnTCX
	 LvANJ61yg5GuzNuGwsJ/0k3Ue0lfdQAhriponKY6lmKAs+eIXzZQxWblKrLPccxgC3
	 eQOYpto7rWL1uDM9XNbqtx2eOvbrl8A3uwG9z+EDZJ2AUGebq3nAklSx1PV91LW0Sh
	 lLxOA8aOW80tnrD4/yQ+8rk8BxA26XIGAtXYx4gqu9pzR3PLpxoeh6GA1E97/HjcD4
	 /IXyFOfMe7PPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA15A5348F;
	Sun, 13 Dec 2026 12:20:57 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:20:56 +0100
Subject: [PATCH net-next v2 2/2] net: mctp: test: add KUnit test for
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
Message-Id: <20261213-net-mctp-core-v2-2-227981335444@microsoft.com>
References: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
In-Reply-To: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164456; l=3609;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=4YPfzkJO11MvAn750XW+RZNBJGpQBDpTLbJ98eKl9q4=;
 b=t5ahDf0JIfX2krgXaC97Gozem1gRBeGrDmpxoboTxcWb6J0Lnlha9k3k368g4e5S0Q1V021OC
 IVm9K5YzVIhB+9cFi5TWm1UjuFNAt9NQ+WKXh1OsiZVbwQV3RIge5kh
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
mctp_register_netdevice() and mctp_unregister() directly.

The test gives a new MCTP netdev the name of the init_net loopback
device. register_netdevice() then fails with -EEXIST before the
NETDEV_REGISTER notifiers run, and the test checks that dev->mctp_ptr
has been cleared and that the netdev reference taken by mctp_add_dev()
has been dropped. RTNL is held from copying the name through to
registration, so the name cannot change in between, and loopback
cannot move to another namespace.

After the checks the test calls mctp_unregister(). That does nothing if
the rollback worked; otherwise it releases the leftover state so that
free_netdev() is safe. If registration unexpectedly succeeds, the test
unregisters the device before freeing it.

The test was drafted with GitHub Copilot and reviewed by me.

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/device.c           |  4 +++
 net/mctp/test/device-test.c | 67 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)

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
index 000000000000..48d5b50afe56
--- /dev/null
+++ b/net/mctp/test/device-test.c
@@ -0,0 +1,67 @@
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
+		/* Releases anything left behind if the rollback is missing */
+		mctp_unregister(dup);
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


