Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041383;
	b=cbFVuNxk+phXUY5TvBfQ2SD19QFQ9f/MYdiV0NIPW8p14CGVnnsrtrhRGStuXG6py/jM
	 YDq1A7Imy9gZBbzKPyzVINOnorYzgzbgzKn6SpnfFJ+wyytXKRbnqpypppojbXekqbVy/
	 BoMJv2TS0fwY8ueo6Aay/CNZghPj+cU2yiMaBOYtz0DnHMuyW5mAAaKz1lGP3qheFZApL
	 nn29AIJWP+ANY6MUizIHWn04Z1BwA2Q53lspatl90r4dS9JmcWyUxG+6pQ+jgCOaQS4Rm
	 gqrX6cOfmSQDPIHLyYmsLDGRQdxpK2tPIH6HZR7qEU95pm9JiLLR7yaxB2L+QaXZqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041383;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AFWLlYNiai/4r86bsoU7PPy9nvPysfDlppm3NnQMb9A=;
	b=0seB0f9zArkHu4r6AgoS7BwiioOotZIt7RK/DggiC0zG37rY+ZvsL2cH90iNznlXKABa
	 d9/wHem1ZeoVLVOZqSLYjDGb8DGhbRWgKgkDQcZLHpm52Gl0oIt1jmJx2vxyOmF3QMeWt
	 gA+eCPk/ViCGeOLOt6jb4gY9qjsbVjin/KZLWLZ5sj3/MEuM9o8uipufrSUDQdFj/Ucct
	 iX8LLMAjHSZdgs/gCMmZxMqrhgSCSAHsV7eHhRtwklPh7hxbqnI8CDrqEyii8MriAKC3z
	 owpWJXN7y87YJYmo37aPPFYVXNPZENxc/ab4B4WLIAUj0sZ/LLt4Syy6/lYDjKPmCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=rvQh+VHf;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=f+hdpaUT;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0DD606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=rvQh+VHf;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=f+hdpaUT
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=AFWLlYNiai/4r86bsoU7PPy
	9nvPysfDlppm3NnQMb9A=; b=rvQh+VHfqEJ0ycjaRRPgJt0H55jp+3Kk3oGIvvNcH98kWN8HyS
	Q240/ozlxNGkkLJZh17KroNcJS1iuQZ/vBDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=AFWLlYNiai/4r86bsoU7PPy
	9nvPysfDlppm3NnQMb9A=; b=f+hdpaUTPQIVez5QaaRRKiBdoAMl2/Znmn+BRTZEYLbnJzT8Xs
	72WBpOUxOYVBrWmSQ25SOd9Ls/uGtSFIdYcf2mPA5tXz8LJxfMljhx/J7veK2i71LLYauviTU65
	5O+7gf/tNxgLAU71uZAQMuYsyI9/Uz6491xz8xzDrnvIXBqEOCwOQTS02E7dnLSS+d/VJmc3p2R
	7jHmoXKMnBlQ4sLGsqq7r1Zvxm+vqa5yJmlzHa1iyHAC76O0MT8CuejzvOevPjZL9621uh6q+ul
	ShymVOcs6eCa4QyCGT8ZdgvvV7x0eQGkXoyUkjXk+pFEsNa6fUcsnx24ipGQPwqADzQ==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH v2 1/3] w1: w1_therm: release the bus while an externally powered sensor converts
Date: Wed, 23 Dec 2026 16:56:15 +0100
Message-ID: <20261223155619.577569-2-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223155619.577569-1-manio@skyboo.net>
References: <20261223155619.577569-1-manio@skyboo.net>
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
12 bits, unless the strong pullup is used. Nothing else can use the bus
meanwhile: the sensors of a bus can only be converted one after another,
and the other slaves wait, e.g. the inputs of a DS2413 can be read only
once per conversion, so short changes of them are missed.

A sensor in parasite power mode without the strong pullup draws the power
for the conversion from the idle bus, so nothing else may use the bus
meanwhile. That's what commit dca5480ab7b7 ("w1: w1_therm: fix locking
behavior in convert_t") was about. But it made the lock depend on the
strong pullup only, and an externally powered sensor doesn't use it
either.

Such a sensor doesn't need the bus until its scratchpad is read. Release
the bus while it converts, as the driver had done since 2011 until that
commit, see commit 377195c438fc ("W1: w1_therm: release the bus during
conversion on externally powered devices"). Keep holding it if the power
mode is not known.

On an emulated DS2482-800, with a DS18B20 and a DS2413 on one channel,
the longest read of the DS2413 while the DS18B20 was read over and over
dropped from 843 ms to 52 ms. Reading 3 DS18B20 of one channel in
parallel took 1.04 s instead of 2.60 s. With a DS18B20 in parasite power
mode and strong_pullup=0 the bus is still held and no conversion is
disturbed.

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

