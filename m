Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285386;
	b=E47vszpFeSDCzhp/d9sYq4nih6ZFsTDGy311dejcGFMNch0qu/7RjrgNNVx+an72Q3Lp
	 mPoi/u7K7k0gvc+CF8ttiRy6iPEzKR+aP+pNFoIqMHd9EHcq6O7Hmo6XZfGI8p0JGJwKf
	 MMgGEvpjLLqTNseLjjkqfeLcxHlvjTgdee7oxwpl9TJM6rTeFtlqMEotNrgDAdkjOErff
	 t+mnnklt/UxAq2TDuO4qeIaq0cNY9WipIumr2fs7/Wk88PSg/xQXHanxi7dm22UbcYIwZ
	 bsU8s46P1MbO31jRYvB7uBFhmMCK2IdRmmJ8pUud9EGEb3Byx24LPtPEFei4Iu85ecw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285386;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zRuoF4GZ2ShOSBPvi5J8OLBc+MYgr4QkjEGeM0rZjSw=;
	b=PzWzag6PQKeZI53wGzg7AZcm7Pp5jXaqfoGFfulEeeDgZMO8cyBDbQ6vC/3nmX4C6ncN
	 fHVeBZMHzNsWAKd1duJZSw1Pi3Evbbmgi/TXSmUaxZUFZHMZ6Uw84wnB7NRCXTMZkVZ8I
	 k6SAWmynNz3DvCXSx4uOOblpSxgCzO6Mx+k0/Ncd/1V6QcBno3qwq6PrrLJqgS8dwmbID
	 9sbiHs/4TwjY/HBDgpfaO8TSZqKiCqY3EOjWctzpQOp4yM01GOwWMGzkVTgiXttnECGBA
	 DJb0uJ9MX5fIk89PWwwJ3ZpaNQZ3uyLliQ7YikvDJ9xSq9BsFALfgOxqkZS5GjbRcuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fszVHmjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E35B606A337;
	Mon, 14 Dec 2026 21:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fszVHmjM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285386;
	b=KrwfT1u9J2risayjxGa8081vfIg3+3ObuqHTfDsLQ1nCx0vTScTgZBeBMNs+qtmKAYBi
	 MpxJWJxkdXgSjR9PZw1euHGp4bmokffOb6cW55naTsq04YALoFpuzX2oPcM71QLRT23vn
	 V/R2mTFsi5Ozpp4jQ0GsGChfEhXgzFcDP1lUr3cA7nhegBMH4lpkQeMeilepbrtpl0D3g
	 l8t40PMo3/PxKHGGgphR2bOPkQQpRQYardhKiU9tQeuYI4KKzgRISLQNyVhaP+ek9Q6mO
	 iF791LbokdQuSyhJWaBhcYOk9njXG6a20g+l67/O0iYCc2hKoWOxZCqRjmYbmi6TfTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zRuoF4GZ2ShOSBPvi5J8OLBc+MYgr4QkjEGeM0rZjSw=;
	b=XLuaj9EDdYikxHPbV4Ao4JPuPRRz4gqEukMMD48kepH3dC+tJCs9rW2piCuntMMUo57E
	 hqpO/K5GDfeFJRxZsNY676RSR5oMIeI/F0Fah/TVBWejCc+TbDpwrdnS2GtZ3POykqR2b
	 AxJ6TsEdAF1SpOPD36gHtEf5YOYyckOySyd3ekt6eqnSzH1cLm6DVhUkhhPmpuNQcmCDu
	 jXqut47WNKF+Wff9sMvuHYoHyQiHQhuW+1L7gaDdipWxkGlX2Cj8gcVcq8uxntZBVlC/j
	 FygPpPCfNPX8Z7rTYA7ICLKlKz4nzHJzDJfZB1YUCQVVMI7+sgtzyLkGcXpHT1nZzkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D2C71F01566;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285386;
	bh=zRuoF4GZ2ShOSBPvi5J8OLBc+MYgr4QkjEGeM0rZjSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fszVHmjMadtpcipQsxxF/oz1Az3MUwdH3u57ZLkptuncx59yWZddcvOsaIlwL7tR5
	 SC191MChygIkXr50XXbRhbnXZPhRcLq00c36f+XY6v4uTmMdt+tZ64xkylPTSEwmel
	 OPCSjczjcqxzMGEn58EX2OMctLTtQ9TEXLSwqZJtO6er1hbJoTGQlWSxt/3/VjLVvt
	 zSUU7Tg1dpcxzmmUysCe7KfEuUw2y/1Wm9Y6wyY3Lgq2NWGoAi0GrnaC5ZRzPscPbE
	 zdNEf9mKD57Zkbi7RljYeHr8ppDA59bIrdSoS1e1rbZqHLU5Jyyi+5JOa7JPP+HxkJ
	 xCljPE8/vyXjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE09A53D6D;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 22:56:22 +0100
Subject: [PATCH net-next v3 2/3] net: mctp: i3c: don't deadlock bus removal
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
Message-Id: <20261214-net-mctp-i3c-v3-2-1a2e037c7a35@microsoft.com>
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
In-Reply-To: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285383; l=3052;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=vvPEl4GJwokpcFVtkAoiVMl3RSCqPrCL0VMiZTjLahA=;
 b=WTRhHCnzlniOiBQJ0u0tEmHfRIZSYSN43gQZPf5O0zZs+qPX63dFBgdKJYkCcq9/CDQx/MNBv
 7JFE8sRqHepDPQHhkSZlX+QARUj9iDnL3/kk9eQFts/Ae1E2oRM3PGX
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

A GitHub Copilot audit identified the deadlock. Reproduce in QEMU
(ast2600-evb) with an out-of-tree module that registers a mock I3C
controller and one MCTP endpoint. The following is abridged C:

	rtnl_lock();
	/* i3c_master_unregister(): bus removal takes busdevs_lock,
	 * then waits for RTNL in mctp_unregister_netdev()
	 */
	kthread_run(remove_fn, mc, "mctp-i3c-rm");
	msleep(200);
	/* the TX thread takes the skb and waits for busdevs_lock */
	dev_queue_xmit(skb);
	msleep(200);
	rtnl_unlock();

Without this patch, the hung task detector reports the TX thread
waiting for busdevs_lock and the remover waiting in kthread_stop().
With it, the removal completes.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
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


