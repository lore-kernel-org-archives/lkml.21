Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385212;
	b=M8CyxDa+iKXVuFCnUXG4Fa9GHYqpfquMzfn6XI5y5PzOsREMl+t+0fwPfpVF9LxRhF70
	 8Myh2EEB+n+OA3LjQ5SI4caojJ18bFiSIudNM8ML7/EVllGOHQFae2NJymUXwBOaAhNrB
	 riOqnqrbUbyQwgOmpW1Ll915cbsS/7bYtBMtOXXZT58m1vIXAyo0J1k4eaB8WYcZC1tnA
	 8mG7bo9dK6QBgRYoj8RJ8jOh+WtBpF8fiw6zsqytK6sQ6Q5uTiGKOE9a7/Hte1gEylcl+
	 5421n9kNBRemGP2e94L6Sl+FOQzfSpNuGHxe33U8ZOysSEc7u2PRPuDazq1vyc07XXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
	b=TqlusoRW7ACfwHi0kN+jUk2VAX+UR+orQvCOoo6jnFGNb57WCMm+oBoJ+N+Ch7aHDW/p
	 2xjVME0J+1BpH6lDqvT0/B4mBPPdnqebgcPeznpUIh96S1G4Xx9Fyrz+c65lVL2gPwlgb
	 cOawJIl/K5apGkTjhusJjMMksXFwA4UvV9pl5vr8JR8mOAano6Nu9Pe7NaCfvF1tjBxrx
	 c3MCbbDseuBDhXU3uiNN/w2IYXJpzHWoMJfHWTmqXAny2PJEiXsoK9RtvGcB8MRcGnSDu
	 VyQOEe3TKvX1UDyjk+4QsIV5ndSUQUB42h5Tbk+zy1xOIOWihj3If/BS4pmX/KZ1+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WW00a2t/";
	arc=none smtp.remote-ip=74.125.225.135
Received: from mail-wm2-f7.google.com (mail-wm2-f7.google.com [74.125.225.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31056606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31056606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW00a2t/
Received: by mail-wm2-f7.google.com with SMTP id 5b1f17b1804b1-4bd91959a4fso16392175e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385210; x=1798990010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
        b=WW00a2t/ewhgvLPDmDw04zylfeKI39YgJpnB54EK65KBevx4hk24B/GnEDkD4BgT98
         DTryUO1F9Och/I9a8u7t93XmISYigbUTNW/c1YyFD8iPNXdkGuFP0LEqw/xKTCvB3sZm
         pkGfalEty0JdxdU6EcfTcyWLFwEh5qbMJavJ0mCPD/MQSBst+beUIThnj2iuXVKCMFr/
         IpflZZQ5x7seGmU5KYggoz4CN8S8bW5o1lbQj6krezrLKxX5VDUKHWSQkn3hxqYsDQ+d
         t788q8XIXjr+S2sZ9Lp10926tihCrumm+cm/wFkqI8EceTTHV/iJLKUtYTsS7VD8dVdE
         mA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385210; x=1798990010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
        b=q7H48IBCbPYFTtiQUvBPw/v8M3/oC8BUE0vFMIWo4tHihnoaW5wBon6ZiWaDF4eN+5
         Jt/JdeIc0Rog60TYidfKpbI9pp7MSF6aJyJszZsVDXEqeV6F/zDYKF97dhRI5MbQQ8dA
         qiWNG1oqtj2qvmG6kwf2JG3JtrCAwj35ZnYvaCgqpuX6E/0CuZCCxXc3+PW88LG3rZLu
         DQtFW7ZjZnWrOY7O+53J70fezxzmMj4QKyycbLsseDCvTjitz1WLraOGXNixuwwHY1Kw
         G45Oz+lkZUeOL0OPsH+/zRv7y7VcrmSyzIfepoTZ6GC0sVdbd1WnMkdPY51lutwWrYyY
         9BUg==
X-Forwarded-Encrypted: i=1; AL+hErGG+vmiK98MdLONOdjUvoXal0vC88q+W72GEEMHyy6WFLg30cS+Kqd2Qir1dIBxOHH2CZGrOsuqMzaW2zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLWtChbYJrxfsYBYwz3Lg+erV2ad/y5vLuzeIvLvhBiLpr0F4z
	HrHOg05ZdSmX5zCDN8FLudmxT8AtqqLGo6NKIPQlbyZTnCXMS5mTZnRo
X-Gm-Gg: AZFdTZeZkNuFh1Gu4mL/AKCY0PUB6XAwSu19tRW4P0MD1bLv05/8jqqM461CK7Rv12a
	MyDJraPHnxVK6Fuv9Lp3llk7jjjAnH1bqINT2E9k+K7/741d2VmTyC4ZgcL8goDTJ95Pwuu0jLo
	Ftc4yjS7/ZGHs3ImapRXvUSjZPkFuZ/CV5y26yWR/jHk2Pb9r+Nvymmz0+TMOOGSGKosl9kZbLW
	phP/Q6q0HXqa1FSJogna9gdmPvSmzIfEyKtG+4QnSAIjVPGQ0rbLOrr80yksFiFtIJ+SDK56ROE
	BnlJRX0MFhMnPu8+b4oW5NCq3F6/N4rEymb4w4D3+Jud3ZBOpk5eAOKE2Vl0C0q3vha+ImwzEAb
	r1vcIkT8yJ6x8uaET2MHSGgA5wXa+tz8NppdQvopIekF+N9/ppemlyWGrpYZE1exte+K1d6jhxN
	ntVkrR6AGp7EXWur8mbrAqgmtFqGR8OPiyhquvvqj5FWQK4KgKnJRHU8TaV6B5BM+mO10NAJqa1
	n5xGRZFS9oee2PPpBPR9kxGZQn72EQbD16ZEBJPgFAc47FvZSKFLtFScMESrW8bLutwsyuNLSsn
	PpaU6x45DOFc0nWZwD/1Je+lZ5h3m7NO4s5ENfOUcWoek2S20XWKDOJvCveCUYMWARIwzc98RHU
	QfVF+1KbGqGlekMPJ764+yFpgWy0+sYWSGA==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:c227:dead with SMTP id 5b1f17b1804b1-4bdcf8c6e60mr300671905e9.15.1798385210451;
        Sun, 27 Dec 2026 07:26:50 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:50 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Sun, 27 Dec 2026 17:26:28 +0200
Message-ID: <20261227152631.2812750-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Three fixes for bugs seen on an Orange Pi 4 Pro (Allwinner A733):

  1. The codec stops answering at its I2C address after the sound card is
     removed, until power is cut.
  2. The core supplies are left enabled after each removal.
  3. Resume from suspend fails with -ENXIO.

The board needs A733 support that is not upstream yet, so they were tested
on a 7.4 kernel with that support added. That kernel also had a separate
fix for unbalanced MCLK disables in this driver, which is not part of this
series. On the sound tree's for-next they are build tested only, each patch
with W=1.

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the pin pulls on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

