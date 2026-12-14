Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285386;
	b=LoLhFgqCYdZirMLzgseQYKBeZ2fcpZrVHbYYPxCjI4kpbXOEsvt1FKw9NwvrXMORZQJD
	 rvE/Qc0tHfRpOeahVepU6WV2g7tjOXP9arUkHG6HA06zpKwGht5aVnttKiYg+0Jn2GBX4
	 zPWgAH9AWbssclRb56g4RLP8uBLkm7ipiiGrYywcDYp+VcszfYr9MZfMIYdPewy2fC88i
	 J5nPAhSlh7e2p6XavBsGUnioHUDSJ6lv9soFbJTZQTp9eYHotM9FpVfso2Iv4zwXpTSix
	 2LdSIZ/ZovvUiMU2R6GtgVY5BtJA8e6ZHMHP620GoZYE+hySefdFhwwn67h7GnuaUYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285386;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PiwsbO6x65gStvkq+ENNaXsGmVwC+scGofGhL574q5E=;
	b=L+JOYtR2SbLaqs+i2frS6uGQmdTFIQCu0s6oKX8fW/QqUpn9GmprFsP8Q5D3ehr200WA
	 2qj7jSJETTvEViKhFWduzJ+6jxjs/1JsnErRcEM7XAvi23IhJ2n40hysCIoDNJU8QbjrQ
	 8oELdu0uhhjGpineRhC4sokyr9HWls3AQjzG2rDEzXWLVOgCbb3v+L+YgXuIIlRGrhnBo
	 7EsI1ufaGKWiC/mcVpuZKEN/xaXd89bwFIt0wH4qIiGTwYyD9x7P52KMvtIxbQpZrqRXI
	 99xDGgK1ardJmyQzY0FaUTs4x0SMEI1VzAzdEF+BsoQmSt/yoGywcKxcmi54x+FjN1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S795uNXU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B6B606A326;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S795uNXU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285385;
	b=PQlkjxy2nai5rIBl6JdlCqIsscic4cTLU1klPE1mzONCNVU8iCZ9XKg0FvvlRJNeHo17
	 zUCbVK686Ba1vaDV4ASut2tIng3LqWH/7PhZ2ZjacbmrEH6DbIcUXI6/6EsVkjqBKm5VA
	 7bsvhxc7UyOMAU79p2gq1CcCIVo9dNpj0clPlCxht+tIPm1T1msYROhkatoS5vqKr8s5z
	 DXQlp0nkVooS3TRcaFP6Kz4agHQi8GaZGkOkqjpVDfuwhFS+G383Mnjv++AlWWCx68oko
	 K1St0v63gzCBlKprmPC2Q5HBuN7IlZScg8uTC+8pqGaNW1/t2UVX5Y7my9DeQdlNwbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285385;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PiwsbO6x65gStvkq+ENNaXsGmVwC+scGofGhL574q5E=;
	b=to1sOf+rHA9OziXUcbOGj5ACWMjA9xMfyB5OxW932xpFkW6fQfjQ8GNxrq+Toh1nZm3Z
	 fHpgI0hAd/oKec1SU44iGpQGEkR99IrKOLzUg2KYmUvBJ+0ZfVIlhnBNN8jM5xSveOdeJ
	 PHL11+m29KdvY9VVhY7iVJW6u48t/dDJYkhq1WeSleY7R4QhwQ7JUh9O7EE9gVI5o3fis
	 QUapS4FNqa+hxbpeKNjCESa03nP00W1gE0dFM4PTT4rKKWnePHFVvLilzKWlJGl3KJPAv
	 HMiHr0GSwyJzqahV3s9ii5dk1/ob6SZtHhDddiGhl2Cu8nEB8vHhCd1uDpxlU2Xo3AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B9A51F01565;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285385;
	bh=PiwsbO6x65gStvkq+ENNaXsGmVwC+scGofGhL574q5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S795uNXUZ3vNlfCss5R6DhRIdqTom4b28UfB5ylwXKkEPFJs47xhWMc/F72Aj9ak+
	 5eugBGZ1ZRN8GEwXt5AOxFRa7cQ9WsiMcfiGGJu0KuJqG0Zw2UpE0EZEQwnhUyDfYR
	 apZOIA7YlHqsV2LTP6HSrtbx/LhFpgD2zYzx2dBHliB/FR4Chl2/MTg9DKhn9kqeDu
	 YJ51OpbgDaqE5qLskB9Do315utfTGdv7ewbgcpjTiE5VVzIlR9LTbvcPTGgCt/91H/
	 FY2crKSprVQO7mtfF+gF7uVLtk5R2YnB7BJM4VbSgm+DorLPU94XfKMJZWd1emoWis
	 MX3s28YjAQrKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C9F953D6B;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 22:56:21 +0100
Subject: [PATCH net-next v3 1/3] net: mctp: i3c: read drvdata under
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
Message-Id: <20261214-net-mctp-i3c-v3-1-1a2e037c7a35@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285383; l=2338;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=7jvEV3/aDd7Cn9AX3tHd1jsGfwnw961RwDB0e94v6yE=;
 b=4jK5t54IjRGK2XTVidygZQNhlEi5o88rP4QQ6Rxx5IJJHEZp1NDDUy/DB8bNGGLplcgIkQFEp
 OuVXW7PWtOcAwDHWeetyE+zw4X4vygA+gBTyVyZjIhLU7RdNdkX6EEN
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

A GitHub Copilot audit identified the race. The locking was checked by
inspection and the fix was compile-tested with W=1; the concurrent
unbind was not reproduced or tested on hardware.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Notes: the audit that found this was AI-assisted (GitHub Copilot),
and Copilot also drafted the fix. I checked the ordering by reading the
code and compile-tested the change with W=1 using GCC and Clang.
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


