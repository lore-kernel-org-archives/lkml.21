Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279688;
	b=wdAOvUpZaVk1NQNtbdY/CMViGI9yqqFToCNSjPjk7D2kRJeOsX1y9SeAQW3SKUDB3+1x
	 yIOb5dVo4JlEplesYxPbHWzz8vVJxPZL3YZsZfql69JSKP5VpyTQdBtgl4HmA35zCRnX0
	 PMeMK8v9iMd7l6QtxzsnONVSYCWO8bsX9FHDu06T2mDacpoyxf+Gd+KXGPM/r5WhrVEXu
	 5AhLZ1LZvFU7KlwnDKqEPXZTm3ID21NCeDVLdY6mHp12dAy8dJoBV2epmU0wg3W61d1Id
	 BjUJkLn11vNhUmWLTonbnT5D/inAP7R4VgJQumWIT3OHhw6ZEuX9VhW7BHw6FLcMYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
	b=Mhl7EjBmGGDTznHtMJSusc7aOrx622f342rksKVrFfkpOipvTCkFdueTZ4ZR3sEX/rfH
	 BzI0YGajhRyddWbls1quuXcrF5pBKAjDANxJC6l3V+7zwfZTWTXy6ZvsEKOa+T6FCO7j8
	 CZpCCBUaG7hxDMEF6PYbjRhXmBDoQY4Wg9D9uSVYywjjbUQywqTz9iJrVXB2wRAXQrnAK
	 RfyCbwdb/lWDdZPC45bHUfEP2ptCDIB3l8JejJDstzWIS2+7OiomRdjhk28kTP7YVfKLD
	 TdI0ZPJkMhInkbvl75V/ytIYTgbzFr8NojXlmMce8hly6l6+twGiTNowmJ4n40q/rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gj/6OOqi";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD8C606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD8C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj/6OOqi
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a070781f63so6680750b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279687; x=1796884487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=Gj/6OOqieorq7AbahD+ZOQn76id9Kx/ccc8izbnQ8xE12ql51a8t0Vr/+VItd+Wp8C
         SZPlYIWgNHjewlSYCMOv7UWzZ5jcbsZZIi3ZLA6a0Gj2UIcNJwn+o/VjAj6d0JsJq6VV
         6hfSeyjDmcJKuzXEdq1K76MlvYQ0LBMjeuvCFbieIJ9H1dCIJbQQa+0ujrlAxnc1pv60
         +LNJPKhXImvmIrYUaIGoks/hfgPEtmyEx6/bdtnJHpbSKY5D1s0VwsaPnh5CNU33LwW0
         lMC2/nCSLDsNJ4w/XDEC69Tb1EPBM+SYRRopDOg3WqYDSsmhlgxz0C7vdPfKQoXZZdCP
         ENFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279687; x=1796884487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=QJqVM3FUT/ONXK2yYzIOdXECRhKgGj6hUc3v4DpvV/me7qJhRzifN7pcxc2VqvQzNS
         N9X4dQIo/Z9KxY5V1zlGmXaF0sC3nnmMFVVzhuRPtZD8uF2Sg7ilt8dNQ9VOvN9wJNyf
         hg0TGBoD3AhGVL+kXUUxC6boffpP8WGct3vwMR+oPMmZH8JeKunNz1EjfBIV1gbjuGV5
         hsvqFWYNcxvxmqNcidcA/pZsI/jiDlpd4QGUGSAlS253T5wuJNGmPGCmgib3uYtiE0Sm
         F+MKw0Qh+C1YyYcrdrIUE+0hHQWesEXQeuep/MLmNPcOEwlMb/PgAinDlKQ6mAMPGNUO
         ORdQ==
X-Forwarded-Encrypted: i=1; AL+hErGJMbfoBZxxkLWp8FXTXjj17o3vVc67MhEY3dt43QwYPyC1GRmAVkzjWbpMSCmcEDlqa1qVEYHXICYe7K8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Kk7V10QfcaIrOsG/UfaGZkbfeNC4gvCCuL8mlRhakygCod+Uk
	RqwhhUCZ7fOwb7iSiABAXjNH3oTLNPpN9ZEPWyPvuZ0LBVYrxQPEm+/g
X-Gm-Gg: AZFdTZcTQs7xCaBiqJ7wbxChP1zv92ypcCoUBIpDpyt/ZGvnnijIfLadHpIi/VSQXjs
	tKLzEy4KD1Um6HltDorxasTUkhsFgNDvn2lPYcSa5k8XPDWddTw36XBmYihPYQcwS1fHjw2uaAz
	ogoZWyDR67ZhORp9OEriuBBgQKl92PSozO044Sbg+toKPzVyAMpH93Xxqjfuq/7sn6VePAX+I5R
	SkEhpuLGTS8e94vMzRc3WW9icHN3zVr1TgFS2RP9IqOeBC5iCexNrM1VJ2B0WXAyScSP6FrRDuV
	18yU0IUNvMbOPGraUal69OHq3Cc636Gu0m80PsdIOB3pumJjlZr1ORxslbA2dtG8mqKO8x4C6UB
	pzfn1QqUmJ7PAVIaRHKON6WzpwJWZX38wLPtwDXsLe0ifea/RaxRdZkcMRKM9/B95vG0/SMsCwx
	rZIiomcW03bMQ1xgV4v6kSFBvu39qVZN5LixQbUhRSuNpUHqxSwPWMi+yqFunMEvlmW69jZcLa4
	JEPTiVdxplh2yxNIdLuT/96Pxspf06bQadlsBpgmidRYGScIGE3WiVzrgf5M+yXdtynI/tJKhmG
	3P+4YVBenrsY8l2bZAGpnXDvQeRQ6GW6imVgqtgfFCGOoa5tOqfxJ5WCkWbRKlsyWMu/3vmEJ5S
	E5FJrJgzUq0Xma19wRzHrFN9Sa0Lj89tPfoPkSboQSGAoFw==
X-Received: by 2002:a05:6a20:c791:b0:3fa:162b:d209 with SMTP id adf61e73a8af0-4014ae820a3mr47831830637.15.1796279686729;
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Thu,  3 Dec 2026 13:34:32 +0700
Message-ID: <20261203063435.13517-1-phucduc.bui@gmail.com>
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

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 41 ++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 19 deletions(-)

-- 
2.43.0

