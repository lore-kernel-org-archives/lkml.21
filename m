Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035439;
	b=Tcki31PLYqiyVqrZo9CVEKLLFr9LGlA1Blj9Xr22VCoNT1Cqz3hl0OrHraK1E1ZBcZ0Y
	 Yzynwg6yx0EGVBRK+xOiEqNda80EHbUM+KkgXKrHqQ+oCDYZETsZD9/XD67/xhMIVyQZN
	 tWBicb8qqlWwnuJxln+Sl0zwzxCRo+6Q601KmoXnpcI1uxvtRX3ohQjlyUbFe5NRwLVSg
	 BsVrHR7Eu5aNrhnU9I9cXicA0o5NO6JmA6qv83CxygAGAG4FvY5QG+OsXypvH6z2rGuwB
	 vuZIT9BR48ySePt5gWl04r39ynkgJvL70vSDpkMA83exdUAQR/L3tKiCFJ+8Xn0wVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035439;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cMPU4gOjSkEIjXbgOgpvm356GIez3nnS+M9QG6AdfLo=;
	b=FJ8GOxrUKenH+wEPMoiMLRLQ7n85kJlixC5yiv0+qS4EXXtFa+q5VxagmEDMtceGXp27
	 SshnU1h6Gs3KNHxlT123EWd9xmCBENol7e5g9zWyiLpu5UmhhVnXURzxPw5Qe+RF+5Vk1
	 TT8quPmFWHRsObxSDxGnhxSAufX6F/OYyCYUTsYcpq2PFChOZlUNUBxW3uBBi5QM3ic0k
	 A67kJSk4/J8UOGuE9QCDe0EbGjbAI2mWHH2la0RY5AjJBLu8yJqm+uu2Vl2itmwuzqQWB
	 n6K04GykbIifwIgbR/DU/Ah5mJS0rHzc4kuO46yUKX5FmVsYGoV5a6Srt+2mZ2JxlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=LxnSTnTP;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=FpH7jDpl;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3227B606A687
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3227B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=LxnSTnTP;
	dkim=pass (2048-bit key, unprotected) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=FpH7jDpl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798035425; bh=cMPU4gOjSkEIjXbgOgpvm35
	6GIez3nnS+M9QG6AdfLo=; b=LxnSTnTPPnsvsf8mKgodma2I9gpK0FoKQoEvwllrJguLM9Xx8z
	yHn1KfLnI4SzwblFnDHwQZk0CouD6MCYbnBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798035425; bh=cMPU4gOjSkEIjXbgOgpvm35
	6GIez3nnS+M9QG6AdfLo=; b=FpH7jDplqxGOin+FF//snNpYy4+g7rbLmz4ECaIeQLlYUm4WJG
	EJyIepReES+BJobTqmQ/IFPYXoNBhr/zJHys6SmgGltt4C5CAMO3dWvDlKQ96rI9gJDnDnKnm8D
	/GLA8u4aA80xfdSh1yy8otokd69asUJHHWkPt0UkH+0CCBcZkZHpqMYgmxoa83Ai599wtqpefka
	6XJ33KshurksnWIERVi2tntL43CwXxA2+uDVlfagcUAdV17Lv5pRXJFf35TcfZOQ9EQHTFHwAX2
	tgKjwIivfFK1Q4eEM2h3u6F8NLVnDE5R4ReGIKCApANsjuRJJWbb5kmJB1ykvlrMJaQ==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Mark Brown <broonie@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: max20086: Fix double put of the enable GPIO
Date: Wed, 23 Dec 2026 23:16:50 +0900
Message-ID: <20261223141650.801-1-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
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

The driver gets its enable GPIO with devm_gpiod_get_optional() and hands
it to the regulator core in config.ena_gpiod. The core takes over the
descriptor and puts it when the last output is unregistered, and devres
then puts it a second time. Each unbind drops one reference too many on
the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after a
few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279

Get the GPIO without devm, as fixed.c and gpio-regulator.c do. The
outputs are registered right after it, so there is no path that would
leak it.

Found by code review. Reproduced and tested on User Mode Linux with an
emulated MAX20087, not on hardware.

Fixes: bfff546aae50 ("regulator: Add MAX20086-MAX20089 driver")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/max20086-regulator.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/max20086-regulator.c b/drivers/regulator/max20086-regulator.c
index 8c3ba372d..6399dddb6 100644
--- a/drivers/regulator/max20086-regulator.c
+++ b/drivers/regulator/max20086-regulator.c
@@ -262,9 +262,12 @@ static int max20086_i2c_probe(struct i2c_client *i2c)
 	 * avoid disabling outputs that may have been turned on by the boot
 	 * loader. Otherwise, request it with a low state to enter lower-power
 	 * shutdown.
+	 *
+	 * Do not use devm_* here: the regulator core takes over the lifecycle
+	 * management of the GPIO descriptor.
 	 */
 	flags = boot_on ? GPIOD_OUT_HIGH : GPIOD_OUT_LOW;
-	chip->ena_gpiod = devm_gpiod_get_optional(chip->dev, "enable", flags);
+	chip->ena_gpiod = gpiod_get_optional(chip->dev, "enable", flags);
 	if (IS_ERR(chip->ena_gpiod)) {
 		ret = PTR_ERR(chip->ena_gpiod);
 		dev_err(chip->dev, "Failed to get enable GPIO: %d\n", ret);
-- 
2.43.0

