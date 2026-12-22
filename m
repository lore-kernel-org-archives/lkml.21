Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944466;
	b=lrampIpruVGejFI0rvqMRfuZ0NHOtlH0ED8mQp9eiodIMsEDWxY7zKQw+EGINop9CmyA
	 ztWiIO7DUncqwHkkqfJXO9GySJCIphh2ZpRpqgQT8y51G2m0IBJgvagOBKPaV3VffrsK2
	 g9AXAxG0CcpMpS00jT/rfn8swmm1sz7MR8ZDV9bcg6+G063sWiRLw1bvo4Lx2D6uMcFjT
	 JMO/btsmxzcbNa3TMK9xDuhOyQCYFl+p43Yfw6465kDByQHkHQ+3eu4mA/ETV7BQpooGV
	 MoOptGmcd8daECNfYPLczUN1Qemh5BUVwwKtk0ilXK+JFzw8oEm1tzsW1uhYalsN3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
	b=bbZSWyXE8PsKxV5gLJC4B4cnnRngLHR/6lSX9EZotxcCIg/EaX/fNR9I87I23ekvf7+T
	 T8yJ4wbdM44Jo0HCs8B8+Gl4K3PQPEkrVVPiUIBGoPGPzv+utFIWHESq7CO6IZLQ4FXpl
	 FPY4gL4Rgnnp01iTdMxdIcuQ7aUAuwfzuKNe06XDvRnw0ahgVligNANS7NRA+iXktuamg
	 6j7YjpR5EahRObBOHplAtFyIO7IuSR9jmIGWwwG41nE2v//XIUcKTr0KOrvf3djVxZOzM
	 45Lk1PcR65MXxxIWXHvLFigIpU1Efdvd3vJShq3Z6iwEjD9hUveGmoZ7gRGxtTECjPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B884606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B884606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1870836eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944465; x=1798549265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=dhEnExLMmV1S+dQNweapLBUtjJlU87aSWNWDGkBltaWS8ePegW13IyCe+WM/7U7KN1
         hILd3ZyYvZVY0pZozZClTIZt8pYPgzaUIybvrZSO1RY7SG3d6NzO50cCgSvD6naYCi5Q
         +GOCmsm/PGLqvInZ/VD/NxgPGQeE3hslNbZZhso9Ipb29SdRdiKruz/f1XC8n+NYKxDj
         OOf8CuohfQKY0zeYZBfxNADtP6bp/gAQAeFYDQlhEZ7W7DTSe5PjvQGAulG4IA2dKL13
         OxuKRdV7JlGZ9WansXujjH0q9SBeQsHMW9B5pw/NXwjvCpsyiX4cOvBenZC8jTeS8yNj
         HYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944465; x=1798549265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=Ec3l8Nd+7X9VwPjafwnFqwciPs8tRDs1AtwIp2fWHNTbte0vkYPIsWbPFXvb3yi+qC
         v1QMr+wVghXaz+gXImT6qnDvPgiTE7DyQNB1ZdiFqX2y1gWDNW4DjHF5JtVDUhiLj8JB
         yo6O1VuqOZBhSDw9a/84yJ3edPmB+TFPvtkCwtQtm0/2CNvZoKRbYU/J1wXfLzBtcptm
         EsEMd0Zomb8eng8i1rjUhXtPg9vWRanWpxf0vIysj3KkZAlzwgu1Cc1b6Cw1l1dvYokI
         CPKkHH8VK9XpeOKI6Bf5WdcALgDHAuUyFyLkPIQfQOrMXvi3x241CFJR0+QkgaUj9133
         lUcw==
X-Forwarded-Encrypted: i=1; AL+hErHRPbP0zyRXSr5Hj8B7BoTmruqM82j+UkUY3GdRxCoedQ0n2ZmYhUrxAcjr4JorFupl1DW7dYInLq/YehM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+cy7lgL6Yx8O1nLLjhYWgAeyEkEmMpmuj+bZMLYB/uzo2C/MJ
	XGmWFSVzEGJGb3uEQh+4SupaVzv++PLbDyxsW8QFBUCdOCrMg3LSlbw=
X-Gm-Gg: AZFdTZfMemmQ9u3n9bmEgyhQzusuV4vI/wvdWA4ln1SKZYtATpejJWKGfSUJS4HHbDv
	FxBBIWzP5w9irHWvPzm1Go3/MeAnSObVHSjUVXSTZrSUmAWxEeoqr/lO7+qGhbujkaR+QNFfJRT
	4fWfidNHoYaAgUN5UDWpd9YIRXz2QJtj1RYMft6oWUkaAoXFFA8FbLOEFutLka/hHGLm5ESL4xW
	jVfsw3umV2HNHwAYOS9C9ZR9a3tUlOIsJE+H9lTvill1BDaAxX5/Ed4i3pufLX1rBQFuYng8USl
	nbm74WHmqAFbCpVukdgePQ4s4fU8z9hm1JdLh/A/Ozsne6liVprrBb6QXhdnyoF+0g1f8Gx3FT+
	JBtwLOTea3S3Ti/jcVZO2vzsGUOKTGwu/TQBR4mwVKJ1oXK/pjmV2vM4r3291AoaJLhAkBAcKbl
	ux7FDiEN7StrQdNFpeklIpjb1LdnZfif2Y4OausxNrxy1/z3MnlwMp04IU8Yc6Zog46lv8PT0lp
	KTh4Y9TNBrp9RsVo58FspZKkyk+O0XGiADjojX5yoi/MDDyFGX/YOeC1JZ6dMjOEg5S6zCoWFbt
	yw0mIa71stEIvG9gIZw5tQb+35OQbioxpGrTgY22OzQtbF3d4QbtUSl2kl5lebYwRsC2Kn93bhw
	sFSAYL366Yw1nyw==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr2802279eec.27.1797944464941;
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm33193012eec.27.2026.12.22.05.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: rt5670: Clear the jack GPIO descriptor after freeing it
Date: Tue, 22 Dec 2026 21:00:59 +0800
Message-ID: <rc-900-20261201-vc-375-a6da6f765537@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rt5670_remove() frees the headset GPIO with snd_soc_jack_free_gpios()
but leaves rt5670->hp_gpio.desc set, and the private data lives as long
as the codec's I2C device. After a card unbind/bind,
snd_soc_jack_add_gpios() therefore takes the stale pointer as a
caller-supplied descriptor and does not request the GPIO, while every
later card unbind puts it again. When the card is unregistered through
devres (unbinding the cht-bsw-rt5672 device or unloading its module),
the jack's devres entry, which snd_soc_jack_free_gpios() cannot remove
at that point, also runs after rt5670_remove() and puts the same
descriptor once more. Each extra put drops a gpio_device and provider
module reference that this driver does not hold.

Clear hp_gpio.desc after freeing it, so that the next card bind requests
the GPIO again and the later devres pass has nothing to put, as
simple_util_remove_jack() does for the generic cards.

Fixes: e616d2eba6d1 ("ASoC: jack - add_gpiods accepts filled descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_ALL_CODECS=m CONFIG_SND_SOC_RT5670=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding the cht-bsw-rt5672 device (a single unbind already puts the GPIO twice), or unbinding/rebinding the card twice through a component while snd-soc-rt5670 stays bound; Cherry Trail/Braswell/Bay Trail CR devices with an RT5672 codec; only root controls it.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/codecs/rt5670.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..17484b4f0fdf 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -2761,6 +2761,7 @@ static void rt5670_remove(struct snd_soc_component *component)
 
 	regmap_write(rt5670->regmap, RT5670_RESET, 0);
 	snd_soc_jack_free_gpios(rt5670->jack, 1, &rt5670->hp_gpio);
+	rt5670->hp_gpio.desc = NULL;
 }
 
 #ifdef CONFIG_PM

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
