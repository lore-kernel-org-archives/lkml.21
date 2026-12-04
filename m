Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383613;
	b=debpz8LuhZM0wnbVHkhirVlSu1I1jrVcIw7AaBpZeFhIQv9uZLBTO53H2ykApowCi8Q3
	 ODFKNJnlakFz1HLm7sO69wcvm3e8CFtA9pVko9a4wjJ8vMqo/cSDdIY/cbvpbSJAn9LBm
	 WcJtzyqoY4rt4KPfJxx3MDMKH1Wbr93YreQpzzflTsXfCvxBDJ+TqmHsJbrx5XjhA/W02
	 L748w60E3KEXETwIjd3BG3r1KeRutbX6u08yymcM7o90hbYX5w2LaBZJZjjcBv62ZBK7W
	 XMi+sFLMwj9WUU38YA7z8/TZo8pA3MfA+xVp2sM0MipeJpMIdZqFZs7CUi/UlsZqxNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
	b=UYPmUdcyQvy0P2C1dG4KZXvF2YAnbVv2mirRzpYPMkJ2+CWOCedjlgJwbhltvLX2wbr2
	 wPlETv4UF9/RKZmVMpKoVJpNgxCIszHl6ACJwedItDTfYg/JMkiPlihZSTzNO0+Mc6SsB
	 ln7ssGtAimpK3ma0QKcvAOpsikwhJK5H+FkCyW3ARaAo5Lu0vh744v1hrc/NnjhQDDHGq
	 f4IZoV8Q2hjlPOgebqBZuU8AoimjXXz9CapqyA5icGAeeJd/3/3gk+7byoooxNNMLOn1g
	 4oPSYaM8V7gg6DKOOtFjR3pXceLtukrrkLVnrsWrKiTzuP5DRFXAMIuwHU6jZiXad9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V27Sz4Yo;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7203606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7203606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V27Sz4Yo
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f05bc71e01so5812235ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383612; x=1796988412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
        b=V27Sz4Yo0+IMUGFSpUeue6QDM1pXkXdONAj/BKnnbD3bzLbEkzEQNCTBgxdak9yepO
         3OW49/iJQ6jYsTOpehPr2zuL2hnLatc5mnuQFSQ5yVasCqgEBE5E6pHTU2iK2nxTLW8u
         X06Js2i2vr8wugut9u/jY76VXoGXXtNZDZb4XBW/111irs1mtskyHjZIZrn5KrI7Uo6n
         4SL6wcg7600jBU9yx036DUkJpj8Ek+reCiDdfSj07pFJ7y1WCBpb0m2PVOrghmONJL+J
         kQQYZ1Pj+bUMB0jYV0UKNhqlFrg/3rS/sUGMG2CN/odG32CJqoKXa7gAe69WtikRVKsA
         UqYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383612; x=1796988412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
        b=lveMO5RXhFguoaSwCjkskSQjcMZ+05n4c+lKtH/T41jWZU5vQQT3WHy/gxoBTHswPx
         D5aocg3FNyjm3NicNdXCPqoNH8UgvHYILrIEWvdH5fldfyR0G7JeOSL49HAmiMdwOi8j
         qkhGwC6Ido/2wHADyJKH/XET82vsIW19E6MOWOErJ3N4A7YiJ+MtnTGzh4ooo09WDJ5L
         O5LrSue+F49pDbLy7fG6QW9BQbOH3/sAWMSo0XJusMZFPjJSM4ArbBjDRG6q2OBvGSnk
         D4PY9hJbTmXitMBux73whMX1Q5OTvbbN2O6ucqRM5PmD08cCfPKQr9PNv0MIIlKEIaAy
         bmmQ==
X-Forwarded-Encrypted: i=1; AL+hErEbjeoQZFbaN7OQZ1yRsvrTUF8yP8Rv16oGzU1C44rvsDY6q1T7G/0dEPwsHBTXhPohMpzarr6sbx0e7Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YAPmq/FVsSS4U2YTPTOEPJBInWiXToDxQ1ZLXTb68We2/CBsm
	/E6dRxMxJelTp8B+OxPHxcZ4XuycR1KtVuxzAfaPrGHs6NbMN7Bnu1g3
X-Gm-Gg: AZFdTZfbRuDWmrvKgUxu6rMhAJ8lhenduG2R3wAXlRYE2Ip/imLSVjXlze1GExQxlyY
	gdyWfV9P9FnWdE6mbTVq5+Uum5xMzYAucsEIRecQB1pjuK1BI1HGJxb9/0OBOwclYkGm7txbHMD
	8eplrDXudoVFIgK96KIWX9Yjs21GxqzzoloIVekMWWL3+Ks/8ovyp5MCJv7tT9j0UOfDnZrnXXe
	OoKoMZlb4slAhGkAEeHHwlpmcUw+QkjiFhzHHTtDBkTC038RRUget6V4fI5CSsATRaUvwr4Dn/s
	LoPA5NynnpPfv+y5yYszii35B8oX1rv7ut4FIYe6+wbWk56s8v8K/Rzby6NAH9OBQYgNBONe19G
	Ik7gmHmfJWmgGvFcMU7WCjVhQ24Atkv4vSuYDoKzzz4TMwwNyNooTdubJ7hfsdFVo1L0gETcWOq
	M6+lTKqUUwG+ud2JPpA+fnnGJFnR4pfefQoSJLK/vOgogBqM0GLg1iXul954fqE5igzPxHvN4py
	PdWFzk/uhuJzYBUVpVMdVfFVjh0Pv6sQuV1KFDeIYNqLaVPqHRZ1U+xvsNkbVycTusYawZodPrW
	cTggjJSIwngbo9ocu/icKy5irJCK7hRazfb8ElZccYUfL1Wo3XwVdvzlkhbRh5SLGryEESw7OQw
	P0NiCNc/k0IiMk+EB693wUOyiu/Ofg6kmIo6xZD8S/1p2
X-Received: by 2002:a17:903:3886:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f1ba13c21amr15860845ad.16.1796383611879;
        Fri, 04 Dec 2026 03:26:51 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:26:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: codecs: ak4xxx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:24 +0700
Message-ID: <20261204112626.63927-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series converts the AK4458 and AK5558 drivers to use
devm_pm_runtime_enable() and removes their redundant remove
callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
  ASoC: codecs: ak5558: Use devm_pm_runtime_enable()

 sound/soc/codecs/ak4458.c | 14 +++++---------
 sound/soc/codecs/ak5558.c | 14 +++++---------
 2 files changed, 10 insertions(+), 18 deletions(-)

-- 
2.43.0

