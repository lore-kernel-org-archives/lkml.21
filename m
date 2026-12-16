Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429930;
	b=HLiswQHVQLW+ccbik+zjVQlqUm1pmfPkV6Ih6JiI3gWxh9uQhpjzALo0J0Qo4+QO/DVy
	 UeHIDo3BesJCcRsrVhxSZ9G4Hz5fAAM9QekeXM7FA2U0qIJfqh3gSyUPCkCVKzuio+A6g
	 iHW/6FwkYxtj0f+XPf46tyhEOmcenYzBvuKHDANogAaju5rRD87arei3kpysDgqF/jja2
	 XdkvtmwUYzDoxyXT443ufu6v53x4phDcMT2v5ak9bm5Iznua+wEXQFZ3EGog8WKQy0kKw
	 sqYdhe9Iksxjy31+i8lxZ8iqkFxYxPe3ewWGVwL6iwz6VjQCSoKxanJSN/Zk7HWB/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
	b=nS2Gm1SiEayKsg8Ib1osGb/oZAxH3GEk00gZw5SHZPWxxFTR+rMtNMbXmDkMOXjC199G
	 AbmjFvL1LkngTzWS7ZhH1AMV2rhzRaudjUa7ibQdtDa1ER9g5oci80kOyG+FU/NPXTICl
	 3VNR3qjbp0zL81XjqX/5g4n9cEFP/OjNAE3BH6ufAr1HBO1kyPj/Rol4udsOTWQXX0CiR
	 B1nGkNgkojMCsiIw6flf0TMfCbZVjq4LaSQakgg5rTYGnQCmpfTCZdKKvAhLddHMRdCJa
	 UYWKloZ0UU6KXjFjZrh3avpKgw/Rqu3uqoaz6sysaDkg+L432MjI0pNM2iYF+EMax8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHSKrtDn;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F726606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F726606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHSKrtDn
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86288992de5so36486a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429929; x=1798034729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=aHSKrtDnB4d7Mz/+WohW7VbvQUBO74obRs4ZISAWtchAv0xjZwGevHtvrnZE65OM1a
         uAf2kp2z4ZLO+iExbsvT0O0x7wpSnlsiF9IMxKUorwFldG+hr8BKMWLGwJFUC7vMCPE3
         h3UE/ADXRwJoNxiYdEXo1la5+UjN9TooV6zX44iLDrKfloGejrsqMivCipaxwOMgrxsg
         VLj456xBfMM8NRphzi0MaTxnnnEnn4GzT6dWeOohdSt3nWIdJKFSv6bMuqzEomYyL/1U
         mKwVPNR/VM7ceonuDZ1eQrEoV028ojXQn1A5RKllJFmJTagfah7uepv6dleTqqHrwT4x
         dUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429929; x=1798034729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=YynQSUFf/zJ9JacxjzBLA/l76XYGp/WNpbNozhUbrvcCmAFZ0pROA+oN96VFuTbxUP
         ano7NZF+L+rlHtF2Go2mJqN5e9UpJwhEn3p0IIyOk4S+PviUh9qXPEGk1H7MJlpjohai
         tv8dvoMAWkqvUCeY4vTJ4uEZyK9co1r2Vv2JFnaJro/+7dLjeShcUeSPzD2PlQArLsnH
         4b8nrUlXhwVGG3aTTT/shPVws3CeRSCVjW+POUHaXN2YBwg6AFZqHhcLpF2wbcrrLnvy
         fgp1DJOyhtzVTV5m9dXl7zROmDrfVw0a9W/ksMA3L/QoRsZWZQDyDmj0voGOHFI6gHSB
         uvMQ==
X-Forwarded-Encrypted: i=1; AL+hErE7huS5uGfcg+YWJyTOEMyPdgupCm0L3BRXUC/9w9t2+tknpwdofAyPFfE/ZMIE68DudQf2YCnWXbiC0UE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoHyKKCMnuvvm3fXqv/FqstjMUuZGJdmzKdJgN9T6JDj/P9WlG
	lOQKJXBqsYAzJkzuW4onVzPG6o7e6bhlHXqrE2qNHs1cjdIbZBca7xGX
X-Gm-Gg: AZFdTZdlANqzazjGWj4SuubvyWA4TOZN2hy4GItQX5fBK1amtcQNYhWvQS+xlRVQPGi
	oHbVFTfJ2M0C1MNO0mnu6T/ZojJxoZPP2LqYLvqaeQjg1j5SVpxGAroD9FjIgAo9VkPUcJhiKCk
	U3PP8GN9LLchw2RqW3OSKZVSTfNrbv8MIMSCl0Y9fjPIQatq1l3BGtK6S6y9rIsqiNpJjsUCywT
	MGl7YkjqWYg1kdaOTHEnO1k2jrjCYfD786yrZiSsyQgg3t+pfY4zCN0S77KrR8OA/cEJgcXLBvQ
	pYalOr0MygQRI7btyDi61AawSAUrAQn+t3vja9wsL1p7yRkVKpiStGWhK7dkqVX+eWfWMt5RV7k
	BI68L+836j21Wp2kmp43pz9DcaoN10hXY32676OWZsQw0weztlEWj1usalCTEN7fV1XAdGNWBJE
	iTzvgOk/STZUHSUO1eIbKtRSB9DzfVHlOMt8fzeNTTn3P7xY1uEurVK5LfSkyBQ5vTTyJEfaqro
	+BA59xIMb5AduGsXJnwWJKJ9A88BZd+BLeFlKXK/JGyXU9xPziv4p8tTLThNydhFYaZBZI8JdSm
	KMzUyD8tZ6arozLiJOp/BCJYn7ZpfpTyeH1Mt79IAuGGAU9lSAeLgct9XB2ozVPIPHY=
X-Received: by 2002:a05:6830:6ea2:b0:861:5d56:bd27 with SMTP id 46e09a7af769-86627fe9942mr63403a34.7.1797429928902;
        Wed, 16 Dec 2026 06:05:28 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:28 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 02/22] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Wed, 16 Dec 2026 08:04:49 -0600
Message-ID: <20261216140510.908450-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

