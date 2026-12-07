Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643661;
	b=fQNOYXMEmQqmZMT8goL0DmNIiaCAmEmj7NbRf68oEwJAhIGJTtKZuueZwEKVJQXvtqey
	 oGtIT1KzmeS95Y4IwUrZCI6+3LT8xD1nL3WQpaNCbHwBfr8GR8MMMIWy9P4mzO3XV851M
	 SsYblUW59TI7XjBlOAokGej4VIVxINR56Ah4GUtGYlvwuEusy5qyLLl6PaJ2DiIZ30PkA
	 ZmxbkClVgAhK584krIx2LxQQWlRJMIG46kZw/sYxWdrFMM6MjVVbSCzxDZ+xm4OV1thEo
	 8mtAz9kscRM9a/0sTdCMIwjDMdeATWUR7RvOpCR0d7NMkI2CVkKuPqSwcXgCRWYl6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
	b=uc7VRm/FC+O59DVwnxa1x3e+NTXvFP4Lrc7OWQvuLZ9X/gIt5zVMXKNRvKVk8dU3Gata
	 /MczZFxOpBXyLz50kn5bCH1CQF6CjpLieLvA90BkJPI+d8V6lMNUdgN0x9kX1hSDXv3uc
	 tSoDdUVkM+OwFiT39lIa0ognzMrMYF3md4tPxES9tNe0ZEkMCSw8j2fwW3OQhXb1XxQwf
	 RVeuZfJcShuyOni53y1M97FMfr+OqIu73kMUprasgCA8hfbnUK8gwfCuEguYtHRWmVlIF
	 sfFKpbRBRdZnptohUquF4c5EfPg6TZ2YamzGxFFZ8FE/NWfup6E1EXOSsTLgQbvaN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbrWuZDo;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22AA606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbrWuZDo
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2121438b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643660; x=1797248460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
        b=MbrWuZDodsmY7SlL0rwKanKwEE0Hqi2LWW0vEzjGgTwioL21dRzyji9R8QI4BT/9CA
         nGLUZUk6hfpIDtXmSMFFc1iXOcXVAGBToga6oJgY8jUNbbilRRG6P3uQcaO5MzpJnFNo
         ckDjjs5bWhd/f+i/y1clFoLcKEzo6TB4MsqFpi6XMgSAmrhW6wYQEGM59QXisWZc6sSp
         P2/2+tjQdM7PfCZVk0+rpjF0q+yI3HX0rAsznn2j4JWCr4kTssqaixik8m978Zgoco9Z
         76hRbTS11EbA2OWCcCJ0wN/xkQh4GH8lz2xSHIdhGbRpTGsD4zMglDDRJMgrjUq/NgXv
         tCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643660; x=1797248460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
        b=Q7yty5Ev8WeK9cMKLZz6jBy6ucFAiT3fgy1PpOF4Usk3HxhWZxOn9hQCRwMprBllF4
         RPqefOGuvIjrdX5g9u7r6anAsPmGDf0VowcP5OoRqY36+Oa7rzQeIq/FmaSmaubO9zKM
         yfyhLP8MAGGi98sdRCxIC4HEuKuKozLQrBrU3hHoT19ZFj9YTF0i4VP5/8O3rNPS/Iyf
         +QnvXEaKc13ggbg1hp6GdzrStKJCBS+UL9yPMJPa5iO1ZQTzDzUiT6MUfwcR1gQFqwJu
         8qVyl0sfOJbeqcgBVr2TMBlLz1jPMFsSSc420MWknDcYR8xG4hRdhfhQsDkj4qSaATX5
         U1dw==
X-Forwarded-Encrypted: i=1; AL+hErFeejIRFsPXG/3cSIQLc9RzA0UEk1vWZ23MgN4w1OF0wdyzw1GCFM5RN9Nrd+IrygNbIddC9dub8Qh7B+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5hWImJCaOJwit0IqM5/eK32zg+s7wUj39g9GH7hA3RguSg7Xv
	Ex+OtgXca7jUUnhX8HLVwVpbxzP+6xyBs+phL6KLMI+OIhC5NkMX+QKQ
X-Gm-Gg: AZFdTZfu7Ll6nN0tHIT27AT1Dev+Za/+lf0L8P1de7Qd1ypO4bAf8z4P9eUqyUpWFQ1
	8Xwp1ZwOtIuUzUOMk6C4R+u+21w3r1QptmK3KmlJZhvlVGNFVuwVGwEE6Wkwghj9MPDPtohX9kP
	IOe96C9D40bLZPEwC4zexyzsK8FJLbLStIZkD+gCJYbo2AZ/g7SiJsW7x//tAi6iGZdGXkBeB5m
	wVmhSuWvEEpThaln97RQa3jlxDMdkuBiSDK3bh5BUo5YGnuCvRKn+s+XckKT1hqVkYFcFeEa1DJ
	mTkgTKZD6ikjEB4/frLIdQbrTrV77O6QfYcdiwHPi0Q2ZhNU/VKEfm9ejY0A3EMPjGXoFWYIG0N
	T2hskGiHG1G2Ra8PNiqX9ZPiWwIepoj45HgqTsULwAsI3GgaXjX4H3BLFnEH0Gobz/z2Aum9aMF
	tEMoTkZlKwOhpDlPAFKvy7L2uznVZroC07rmBF3CtFi6MIuvwodYiWhLseJgUC8YwnK248PwNyp
	Zzebm7CD3JLc32id0RZz3MvagZneW6W+sJ0VjncelBtlFkro5fG3XeNBqXk4i9wMt1CAGFAU84S
	LarLVJJ2vKQBye6hLPY5WwXtszwrHD7rID1WodWuxl9WW619EGcMeZOPoP0k5h6sEFFb+ZeaYEj
	8lxRSUebgS7p5GfEG720kAGOSyI/ASaN0idgc8YmoCjggJ4g13HStKnD8LKs1Lhv4qQ==
X-Received: by 2002:a17:90b:528d:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b5e0619995mr6039557a91.12.1796643660118;
        Mon, 07 Dec 2026 03:41:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:59 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/9] ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:31 +0700
Message-ID: <20261207114039.491528-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/max98373-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/max98373-sdw.c b/sound/soc/codecs/max98373-sdw.c
index 331bbaf8d12e..a1b8820849c3 100644
--- a/sound/soc/codecs/max98373-sdw.c
+++ b/sound/soc/codecs/max98373-sdw.c
@@ -768,15 +768,13 @@ static int max98373_init(struct sdw_slave *slave, struct regmap *regmap)
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int max98373_update_status(struct sdw_slave *slave,
@@ -832,11 +830,6 @@ static int max98373_sdw_probe(struct sdw_slave *slave,
 	return max98373_init(slave, regmap);
 }
 
-static void max98373_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 #if defined(CONFIG_OF)
 static const struct of_device_id max98373_of_match[] = {
 	{ .compatible = "maxim,max98373", },
@@ -867,7 +860,6 @@ static struct sdw_driver max98373_sdw_driver = {
 		.pm = pm_ptr(&max98373_pm),
 	},
 	.probe = max98373_sdw_probe,
-	.remove = max98373_sdw_remove,
 	.ops = &max98373_slave_ops,
 	.id_table = max98373_id,
 };
-- 
2.43.0

