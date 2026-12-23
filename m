Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025944;
	b=VOH51sHSGVpCnAMtoS+QREAu5Pez/4fSqB+YH6Rsok9jZSkiPbgpDTnSkcZdGnU8TFqS
	 e28eUgiGzJbiDWPk7nrdPquhcdb3ZdrUjWxYOWv509FJi5KZ+QoENPJ6PMQVP0YSP5jSI
	 5iFIFhcUmhk7VoZ9vBo2Ke6vAgHIypxbIAQ6Y7A9ikcIEUd4R5iC3KI0VDjQU9fa2VDfv
	 yJIuIP9fpgCtWHpNXG2pfgLATtjpF9Fq0PxltQ5X6ge2VIJ6PL0s3t4qEO7S7H8Six3Cr
	 XimBnyOoOEWVKhY0HbbaO+7rjaVGGQMIywYQZutQIcUkInYLL3Bu5N89kSmBK2j+kZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Hg+tX6P7qX1NW0V3xKlgsvgY4rpokuMqYTBSWrP+8U=;
	b=yAngPNfFs2aqqqicQVAFPaIpYltifi2nePDTbb3jB1wqwyDnxtkNH5i1qLgF2D/vqWxP
	 sJMo4sP4sIlmG1WZ05h2tlKkeS1uwM27WGt5a8fotbLnyPH70L8SOFaDZLWgF4SCxRHmM
	 qTh45jolNwKT4TTrs44aiXezNmfHu37tnvqPOQBC5mjetkLMiApVVIasBAOVN7dILxMpg
	 RTlHou/xXLjnk4UdkbCA4boyGeykYvHX3lj9dmJELZqzp1zdFd4hrAcLvYkz3gqPhzcnK
	 ONnVt4DDVoLfP6xiI4ml0ic6J7Kx5LBR+Hu/cFiwbz3TyBkSqJdb2viCpdGIDqGiHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=x3VtP7Ik;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=ME4zvjrR;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC47606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC47606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=x3VtP7Ik;
	dkim=pass (2048-bit key, unprotected) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=ME4zvjrR
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025928; bh=3Hg+tX6P7qX1NW0V3xKlgsv
	gY4rpokuMqYTBSWrP+8U=; b=x3VtP7Ik1HOIhwDvZ6nfLX+7ai/BoVjae6ES5u7CdhdLLXlIBx
	GVSYHJoo+PwSydItQuOZK/Ok1NLbu0uFp1Ag==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025928; bh=3Hg+tX6P7qX1NW0V3xKlgsv
	gY4rpokuMqYTBSWrP+8U=; b=ME4zvjrRKRVrGq6Pb1APpCictTgU1ujSoNTzvHjoYPZvfqyUTQ
	Z0XXICfFKPfn2H4zuY/fBe5scB3baJSy1WrDRbWbtLomjC05dJw/vJE3WCsP88p5rfQFV1tVgAZ
	6evUySLqHvEg/BmsdoqijEnJ7p/bJ98w4gkuK3sa3xifWY9EvhnRsgMlRfxIyvvqR3h92jl46ij
	xZ4P3zQdAvYG+WjoqzehEDQNczrV1xP6siRDxZ09cNSIxu/WEuHhXPoDa22fYFYUyP/HPqhRqFE
	s7CVSW7CHyZeXP3nl5M00nG+p+OCWcgzes12e9xaJks63zvsWEGPotp9ISXuOO58kog==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH 1/3] w1: w1_therm: release the bus while an externally powered sensor converts
Date: Wed, 23 Dec 2026 12:38:45 +0100
Message-ID: <20261223113848.371527-2-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223113848.371527-1-manio@skyboo.net>
References: <20261223113848.371527-1-manio@skyboo.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading a sensor holds the bus mutex for the whole conversion, 750 ms at
12 bits, unless the strong pullup is used. All the other slaves of the bus
have to wait: on a bus with several sensors read in a row, the state of a
switch connected to a DS2413 can be read only about once per sensor.

A sensor in parasite power mode without the strong pullup draws the power
for the conversion from the idle bus, so nothing else may use the bus
meanwhile. That's what commit dca5480ab7b7 ("w1: w1_therm: fix locking
behavior in convert_t") was about. But it made the lock depend on the
strong pullup only, and an externally powered sensor doesn't use it
either.

Such a sensor doesn't need the bus until its scratchpad is read. Release
the bus while it converts, as it was before that commit. Keep holding it
if the power mode is not known.

On an emulated DS2482-800 with a DS18B20 and a DS2413 on one channel, the
longest read of the DS2413 while the DS18B20 was read over and over
dropped from 843 ms to 52 ms. With a DS18B20 in parasite power mode and
strong_pullup=0 the bus is still held and no conversion is disturbed.

Fixes: dca5480ab7b7 ("w1: w1_therm: fix locking behavior in convert_t")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Mariusz Białończyk <manio@skyboo.net>
---
 drivers/w1/slaves/w1_therm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
index d8751b29f420..f1611514c9dc 100644
--- a/drivers/w1/slaves/w1_therm.c
+++ b/drivers/w1/slaves/w1_therm.c
@@ -1168,14 +1168,18 @@ static int convert_t(struct w1_slave *sl, struct therm_info *info)
 					goto mt_unlock;
 				}
 				mutex_unlock(&dev_master->bus_mutex);
-			} else if (!strong_pullup) { /*no device need pullup */
+			} else if (!strong_pullup && SLAVE_POWERMODE(sl) != 1) {
+				/*
+				 * The sensor may be powered by the idle bus
+				 * alone: keep the others off it.
+				 */
 				sleep_rem = msleep_interruptible(t_conv);
 				if (sleep_rem != 0) {
 					ret = -EINTR;
 					goto mt_unlock;
 				}
 				mutex_unlock(&dev_master->bus_mutex);
-			} else { /*some device need pullup */
+			} else { /* externally powered or strong pullup */
 				mutex_unlock(&dev_master->bus_mutex);
 				sleep_rem = msleep_interruptible(t_conv);
 				if (sleep_rem != 0) {
-- 
2.47.3

