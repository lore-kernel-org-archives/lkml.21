Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164489;
	b=wv+iSKUumHm8Ax2YwW4KDseL2P6z+muP1uw98/Or9i2UbiAbFP6OGf9mVSO2IBRJo3lo
	 Zxr4ie51BqoMY0YZ96wqACo90aMCIUY/400gCQLpdpeHUwXUFD42sPVVFjSfD/hLa8Mb1
	 +O/PepMn6a0l5wMWpB4JLeBb5McgevV3lwAn93zjvyQ8fqNuqkoAfGvvkdStpz1ohw3mN
	 Pv0Am0n2o5ZOr1SgjMM2CryE8A/Q+IT/JYMJEzO1HIALHZXTjH7Bj6QeJnScrduZYAr/G
	 qIctvluoseq1ys/U0KDRDdJFz5Vjw8xOP0f+sBYbY92J5i2WyogoUeqw4AzGXmAKvCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V2letmWujW5l19gDeuQISQrm5ZTUMYoSTX5C+QXb1ow=;
	b=OyGJ6CpCfziQ7v3Oi1bP9lJWkZF1F4odwS3mO9Oc5WL/lD9JxW++S1DlIvov0NwxqQPq
	 Dd7j0PfRTTfptmHEOirbXEmyWKM2QC+FXvxBpVjG4vc6kYUynircYMiIefY3sA4wUoA+U
	 Yc7K+Nmer9/6QdrrBsjvybohGlY3BoMc7VFz7IZQX23N+aopmnMSVxNox0V0wQOPEKp5h
	 ycMyRiMKlD1rBV4qb0VLcFzEr0WIZAZx58iXrTC0OXqfuNzU1TACRqRHm2MNNG4bpvCUV
	 iD0R8zQqweH5wgucTMVtwSaAANb8VKEgpng8zeW9McLGRpFLUZfX15IZUimUhcJtkvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXqlOVsH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25283606A330;
	Sun, 13 Dec 2026 12:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXqlOVsH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164488;
	b=HtdN3kkZpW4dI0krhgnne95nd5Td19gVRSRFLEqDxmUHh/nGSuAYEJAsxY3aoBqFzAn1
	 8jAiI+jAnrSifZqKnZvZ4zV1o3GTf9crJrIbTlRPIHJY66UI+S840cOn4XUcREa5ZMA6i
	 h+TAcT5IM+xCVWLH22lMvsoq26EzxCutmReJCDJJdiZDXmN/sRX+BsjHnIdDN51zMDaGU
	 +B0omL70CFuqS75YNhraCpefNe5ItZezCLQXfjMPFcWBNJvW8uFey93NlWWVo9p/3iwOW
	 9Rdl34WFJ8P7M2zKDHEKS7QFoSlzNO0pBQw9FzNnRAu9WF7vwj0cLF3SQt14GA3Tkqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V2letmWujW5l19gDeuQISQrm5ZTUMYoSTX5C+QXb1ow=;
	b=fRpi8XXV6qudXx0pTQBq8Q816ahhS7gDH/JT4rq6Wap2rR70lDLvodE7lqeNAqxjtv1i
	 INcTwqZXcngqGQ0xJMvpNWFVk4Y0LP0sn13DYhWm/T1XeG77ZXRvG7LXggcF5p3e1jSXY
	 NwpWMMIp8bfnqILWHWUeNO4Wvjr8a3vx2HrTMN752Qg3e3WTn7yyglG171B/J89PBFmBu
	 unRqS1futMHugthEQvhBikpFbS+rwBOiXZL5LEpmZafrTR5GhtxGab87yH6Ua5rFYyICj
	 yW2+ayCLFbnf1WnD0cBNllAEf1GoncafFRYk+H/4kgcT04e47iH6EBrAry0PXTxTYdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4687C1F01563;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164488;
	bh=V2letmWujW5l19gDeuQISQrm5ZTUMYoSTX5C+QXb1ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cXqlOVsHjq7l92NV8GWS4ZPOQgj4ISlQ1zORRtwvLSv586sMc9lF9d4WCeQL32RSx
	 fQuqJvPjRbSv3yJH0q7j/IYLg+mjEmoDHKc+SckvyvVA1KAOXdel3W9P5kLwzUhOGl
	 H8cbcfYhPGjCVlXrZ7VYvAMVAdOojQ8o5fONhtYThyECzSY5GF3BSLtaJGtusZd5fQ
	 DICMADio/gbpCib2z9miiIIfJ67/YmkjTdGmfCeZg/F5N43je6GcwP1a5sox9zKUKG
	 ng+s2iMEVETKtMaqZs5FkyHKM8+hoeI0DRR722PY6XRuCNAuFPeS1PQmImUJlUIV1Q
	 Yv1S0DiG2MNPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEC3253498;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:26 +0100
Subject: [PATCH net-next v2 2/3] net: mctp: i3c: don't deadlock bus removal
 against a pending TX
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
Message-Id: <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
In-Reply-To: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, 
 Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 linux-i3c@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=2939;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=sUm3M/6S7hl7xTXF5T5A5eDATmKnRTk3tob/gI++DFQ=;
 b=mF9ZsKMThKJEHHmE1POREbFE3d+6BjHaLhC5BOpaDcbvtKE0IPmL59f7VIsD/KNctBSG2U3eh
 zLwGBzCxFHjCeJfn8GPMvJYZXU1TSa0rllwXYmrPL/XJh8hjCcXDR9Q
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

Bus removal holds busdevs_lock while it unregisters the netdev:

  mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
    mctp_i3c_bus_remove()
      mctp_unregister_netdev()
        mctp_i3c_ndo_uninit()
          mctp_i3c_bus_free()
            kthread_stop(mbus->tx_thread)

If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
which waits for busdevs_lock. kthread_stop() then waits for the TX
thread forever, and bus removal hangs. Module unload, which goes
through mctp_i3c_bus_remove_all(), has the same problem.

Since commit a7c01fa93aeb ("signal: break out of wait loops on
kthread_stop()"), kthread_stop() makes signal_pending() true for the
thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
mutex_lock_interruptible() and return NULL when interrupted. The caller
already drops the packet when the lookup fails, and the TX loop then
sees kthread_should_stop() and exits.

busdevs_lock is shared by all buses, so a TX thread can still wait
while another bus is being added or removed. Cross-bus serialization
and the locking around IBI draining are unchanged by this patch.

The hang was found during an AI-assisted code audit (GitHub Copilot),
which also drafted this fix and the test module used below. I
reproduced it in QEMU (ast2600-evb, PROVE_LOCKING) with an out-of-tree
module that registers a mock I3C controller. The module holds RTNL so
that bus removal waits with busdevs_lock held, queues a packet, and
then releases RTNL. Without this patch, the hung task dump shows the TX
thread waiting for busdevs_lock and the remover waiting in
kthread_stop() while holding that mutex and RTNL. With it, all 25
removals completed; the module did not count how many lookups were
interrupted.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index f21ef8d82c30..f2ba4217c877 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
 	mutex_unlock(&busdevs_lock);
 }
 
-/* Returns the device for an address, with mi->lock held */
+/* Returns the device for an address, with mi->lock held.
+ * Returns NULL if no device matches, or if kthread_stop() interrupts the
+ * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
+ * stops this thread.
+ */
 static struct mctp_i3c_device *
 mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 {
 	struct mctp_i3c_device *mi = NULL, *ret = NULL;
 
-	mutex_lock(&busdevs_lock);
+	if (mutex_lock_interruptible(&busdevs_lock))
+		return NULL;
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;

-- 
Git-157)


