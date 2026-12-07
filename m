Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643669;
	b=oEr/0KQZ5O8Xvtz2LVZ11+cVCBB2ZM8OoVM1ZgkHUaCrarvvEw+ZsIcpFDirOz/bD5pI
	 SZBmt3q67aH+2S9QXLLQprg5d2G5kbDiip3J2SIt+R9lf7O6YYaknqLSitbToaYi2Veaw
	 yupzPDSr8tZJh4rtBMKga6TDKZYTXa6vazZgzMkrvp56WvfCAKJXumpOeRaPznLu9P/xE
	 Qeu3Xb9z3INi/nZejukHfhlYSoN9aMTo9FSE5OiKYcTHl3rKOyJJBRYfd+tWprCcXTruI
	 LY8YSSaVKGd2+4BsM0tgJk9itOqOTqWxUdrYH8YgwgkA0R8NoVGfX19lBHT2DBIw65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
	b=XaBzeONhSJFcGzMxl2g5/tpETDmL4dxY4JboDW/jKi2Ba2lmq/g7s6svB5rV7AOpww6G
	 W+DADFByo2WK+FHd/j9dkTlF9iIKSZqtEQKxOPA8HGZ7/NLqVBl+Q9ADO/kFe2sAycm9S
	 AueFs3D6RwvTBFwHr8xArcfKJf8EVc4LvGUgKOCcHm1OYp8NtI3xcbkNDRfeTvEdyM7lf
	 rU7Twhmchs5IlgeipNYomsAq/wPmxoRdtUpztauOY/P9GYP/SFA6DYUFaypPAHLq7ujzl
	 nwEiq44aUnQFIJ+RTYw1+mjYDoKEGdQpxsIZT/GZwox/ftXCrUowV7edzAM6C25SQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nvcwy/fy";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F31606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvcwy/fy
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1812989a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643668; x=1797248468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
        b=nvcwy/fyglBYEgAHJfguv3n1f74XGqXgDSjl+PfrcjEUgU2J3UT95h1PQIL8oh1D/H
         phr6Gw9FPKA/ij34Urco9PnneCpHOYApuQwTQbUblR8i0DK4TOZ2Jhh7vXBJ2Q9+6OU3
         CiuJ7cB+a2wkCkBGdHaeJ0loHbiht8UOUncBj7xeZw4M3z3h2AH7V7FXUastJBFEUK6V
         ra0gXTJ1tVbuLZI7hhuLAMD0CDBzH/eeLuTsYs4UcgWRw10ORsPv5b3pK7IN3zVQpPfh
         1FtbsR7QbF7xMDtWs8qNEtYVqfX6PFsJQcICSvX8y9TKwhk4KSD2UIcVOVBFD/s/QROU
         3Orw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643668; x=1797248468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
        b=24dC4KLxL+04WAvOBlRWEjI0TFzB1eGwz55SRtOAATD5lvd0svOk5uzQKGAUajZ5D9
         7ysMLDB9yF24bRovs+oyZpgcu2uL5slVSXRg5BfdvpPAeqDLnMceEA3hzGvd+cu0o0LH
         5Sa8u2+o4kxsVmAZpl5Fx1XglxkbLlk7Enc1xiRnIAYNen9cf3BVd5YUMYTWInmJCowa
         zNXIWUVEPIibn8DR44v6KIbKE8oDT72dHaZNHYPyf6Av8N2Fr3YtfOrclvSaRFDAqcbB
         oPp71+JqAHMqvoeLLwIuYujCFmH3DSIg3Yrfckx+u6q78PAE9DPPALHkOV+W8UKjFyEy
         I93Q==
X-Forwarded-Encrypted: i=1; AL+hErEZFkLzpF2Ch8fqajM+Dpi4Z6A2h2fj3e2KroGlTPmKUKhV4fSKPVlql7vsq0QcQeIl8oEr6zJezivXvHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYfoHtYuM4XEal9Qw8RS7K8GXv6X5MHSUNo+Vt5NuJLsS5uvgB
	i8ytYahETNcgOSyQa5Tdk1nniJ7n1a/8X0njlx9LAfuH0NFc+rLihKC2
X-Gm-Gg: AZFdTZciJxSqRgeMwUeAFsxE9CfzUW2vXd2NJMGIBgRvyV84Fh32vM16oaMM7iwolhp
	uikHCJrfoNSE0athaG6kXtGokz1Q6yAMhyCa7M8JaEg+hW5OeqdGGo+oz6UpTADDvSrBpM9DIx/
	v6pa1LGdLMHRAXMdAMELuIbdKTwr9/ZHKqtFevCY//ufQUDjnPZPI9J/uoE8gdJrZmkGHvN/1b3
	EuSG4LrI4Fnqx1DU19wObjZYo81pIEBD4sxA5qK0YV563B4wq4JjlAKE31xc+9XUZl28sWvQPDo
	Fc4OJRgiaG1ewoTcM55lwKHzxDRxv209vThxn0Mj6Dr8od/0lh3P6fZBJOvRNTSA+XWw00tveWG
	YA//OXBKw2WVvjsTiTj+nHwz5huqIt8dEIswO/ANCGXxA9/NcPaXkEG3O4P9dEfn4dTVx0+l3hE
	fe4cCEajrW98Po8ymXOvA/IE8VUZeFjBs+dVbmeQCA4dvbpkPjL1hynYgV1RN3q02vuXt1sX4T0
	JJLzZhuCefnzmBbygzYg9ZIjcAUo2Mex1DY6JcC71RWZfWgfoVVxp7WEYNb7BGZwms1qWIoKKIy
	x9KlMJop6w6KKg8Aclp+C+PSS/ay9Btercjbf4ISy+wPWSlAsw2XehuBSAVX88sc0npIivLLZMW
	Z/b5u6KPrb3m4aOQI3wi11i5P7EGje/G/Y2pcuwIXV+6c
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr9948914a91.62.1796643668145;
        Mon, 07 Dec 2026 03:41:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:07 -0800 (PST)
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
Subject: [PATCH 3/9] ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:33 +0700
Message-ID: <20261207114039.491528-4-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt1316-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1316-sdw.c b/sound/soc/codecs/rt1316-sdw.c
index 1e33b6d38226..50736ef6938e 100644
--- a/sound/soc/codecs/rt1316-sdw.c
+++ b/sound/soc/codecs/rt1316-sdw.c
@@ -689,17 +689,15 @@ static int rt1316_sdw_init(struct device *dev, struct regmap *regmap,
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
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1316_sdw_probe(struct sdw_slave *slave,
@@ -715,11 +713,6 @@ static int rt1316_sdw_probe(struct sdw_slave *slave,
 	return rt1316_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1316_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1316_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1316, 0x3, 0x1, 0),
 	{},
@@ -777,7 +770,6 @@ static struct sdw_driver rt1316_sdw_driver = {
 		.pm = pm_ptr(&rt1316_pm),
 	},
 	.probe = rt1316_sdw_probe,
-	.remove = rt1316_sdw_remove,
 	.ops = &rt1316_slave_ops,
 	.id_table = rt1316_id,
 };
-- 
2.43.0

