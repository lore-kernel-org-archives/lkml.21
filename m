Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797164489;
	b=tDVHtc0N4TddSIMczpkfp6VyFSs4ZjyEkm1jmH7uCH/ZFlnEZiCxAJ4pnoO5hIgPhBQA
	 Fr61E3KcZP47bacpS833lyQXU9Ju3GcDkksO6mFl0D4gnnD5L33zZ5jsYaUEMwQy1lPCc
	 JbYDuzc8CjpuT4UyK2/80GjC665srghJCEZJ4kZ3iWUoAW1i/GfANdl1ULrYwOXUtzwZD
	 h5wFAage/aLdfg7pH073tJiP+8VSr/hEJD+jldmT/ZvQOFGHaDWLQRBO16peE/QYHRzhG
	 jZYAe1TRnz5fkf0idelfnHxqm55U9ynveqeFHGq/yln+0bZbcSkXkuuR5R76DnLB/ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5dMW/0+zVEsXHFpmlWZ1B95eDVjK/Nd5SumYYlY3Zhw=;
	b=1HSPh3+HZkJhqIMHrUjaKhW9hxHAWOFYaxHwQ0UVHZugx/tURt3YnXLJWzBA3IRI+yRn
	 5GqdozfOQSE1/7m8H3g9QeQwccyYiEJlLT+YS5jFeIUxgfHoV93OZri/QvZGDjPQVyOTc
	 ViflVekOdBHiaKrRH8WFlrfuH3o/11VpnDF1p0fUH0PuY5PysMnnespSnWTPwpkTFDDdx
	 d+xdlcCEQLtBK6Z5G+Vr0BA59dIXbdT0UWqMgSmlNnzNstiihoV1ogPUKA7eyYVMilhu6
	 2JqCFE0XynIcsnGjd2PaE3/ljpT9gFDZ+bBmNS/cG34TwHOtEBhJEZS8fvEwy5KlvRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrm5HCK7;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C98606A32F;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrm5HCK7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164488;
	b=LpYNjkFQ6FwFU/PAB2gzdmsMJYKYqNOzWjBYKvW0fLBNrI3Ih7fa7SFybj8yKwhnzmp1
	 5wNUgD/fT8ONtl3zVm3oo0ZPhp//1jhxX1zsQfHX+xKdQ6ZCZOpkaF+LKOHX0j0WmnpCE
	 79P/ZeakHKQtJGVmWHKgaxbJq/aBLdNNb8YtaPaSlwNXQGvzgn+ZKB3KTTHEcsfOxs/1e
	 LjQXaaBj2B9yq2HKA5fqpxcaVXh3P6KifAUdESWAFwBSHY4RRh5AuLF1l5OTt3Z09oYUc
	 viaMhBmcAALUH4+F6+zkpAEIwHvNBVjDPqpleJ4KrJ4dm0LxYdsjCla/0yv8eiUPFBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5dMW/0+zVEsXHFpmlWZ1B95eDVjK/Nd5SumYYlY3Zhw=;
	b=Mcvm1Gr37RKdBabPc1KsFExeFIvNv17g+m2BY8euFwHuQ19FrqAJD/+yDu2nV9dGj2PI
	 qSK3AQ9FPNpLh8nBggFJUrwUHqS9oqazSfkIlbDr7GbjYE37jPw0HYchjBZcLEcQbAJJO
	 WKxBtISgYOp6Sy2J7BN1ZbPwWJfKr62rDpqAEUFPONf/HViNS2u+rp/PmMlMUy3XygM+f
	 mqtaS2K9zQgE3WLGFTumTXV6G5KTn43RfIo28dEqeRkoSdJ2JXHkJEcXDykb1dOzh6Id9
	 a9PacRE3ax41v+4RRScoM3u2PiMgF7bxa9Jh27wYRaUn33uRhdQ4iBP2E7/nfDJTTcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14BCA1F01562;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164488;
	bh=5dMW/0+zVEsXHFpmlWZ1B95eDVjK/Nd5SumYYlY3Zhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yrm5HCK7zYkUUrPuI2Dx70BkYWHIaY2kddB9CEN79eJfDbavFtsGfghvlQDal94rK
	 VDuHhxL1ygK7t3FuWBX5ErHRgBZtebQk8MwYIfoLASTgtgRB7FX4M+k6FcPRjJdzgy
	 lPiN1/+E8XD4QaPimYdDBmqqprNzKaWHKPbKReCLNkMgxQ2bSAgK8lzFmxDVzKZG9+
	 /30nofBhBCIuQml31/7+LdDqxLxBPLReoaRjoc1sO++4naP8yywTrI7dm2b3C55SRH
	 CaUgFISsAnmjSv9EsMyPD14a/GKCZGHMhlLX7pvCL0HUKb9JvtmBZrcUff732SzQvv
	 ZYK29l7OoRPkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CFA053497;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:25 +0100
Subject: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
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
Message-Id: <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=2123;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=6q7ANlPfYHjHrZRl9cqUmJ9IKtnBOT/sSRZlmIcg03M=;
 b=R7mEyewdWfhtCGYzYfnNvdQk7vjTaYLRUKmwZ/UMO123kE1iiWZK80JkeacoIMf160ZfMKRG/
 +EqSJUiFCt+AXsXG4FmHjnfgiY+2RM3SPc2VkjH/Ua1WWECQS4bMgCr
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
the freed mi.

The I3C core sends the bus remove notify before it unregisters the
devices, from the same thread, so the two only overlap when the driver
is unbound from the device at the same time. One example is unloading
mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
notifier is still registered, so the controller can be removed
concurrently.

Read the drvdata after taking busdevs_lock. The notify path clears it
under the same lock, so it is either still valid or already NULL.

Found during an AI-assisted code audit (GitHub Copilot), which also
drafted the fix. I checked the ordering by inspection and compile-tested
the change with W=1. I have not reproduced the concurrent unbind and
have not tested on hardware.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 978238434c0d..f21ef8d82c30 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
 {
-	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
+	struct mctp_i3c_device *mi;
 
-	/* We my have received a Bus Remove notify prior to device remove,
-	 * so mi will already be removed.
+	/* A Bus Remove notify may have already removed and freed mi. Read
+	 * drvdata under busdevs_lock so that cannot happen after the check.
 	 */
-	if (!mi)
-		return;
-
 	mutex_lock(&busdevs_lock);
-	mctp_i3c_remove_device(mi);
+	mi = i3cdev_get_drvdata(i3c);
+	if (mi)
+		mctp_i3c_remove_device(mi);
 	mutex_unlock(&busdevs_lock);
 }
 

-- 
Git-157)


