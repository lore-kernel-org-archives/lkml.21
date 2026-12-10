Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909001;
	b=MrGYeaR19f9kiunMDMQ1YZCPDwHh1EULz/smX2+3kP5JZFS14chJConKJnNuM7Ee4/+q
	 D9RE1GG45CW3fLH6sA74qRiVu8VIRCvTG+qjkc/VV8OMdLlT/JVibCns+nRPDAuqPIvrP
	 Mkb8cJ/XgL0G458HcYEhW05ITpYGMLBdE/AGQ7xHiiF/dNt2in47lKFejHMae7/9E6iig
	 w3dsOEFRhbXV6KlbNAsVyeCG8ED7ql3XzJO6jlhnNFpIT1qJZ8QTgxDProvylVJQh3lJZ
	 BI35di7+aSyWz8SbJwnyiARxENoSPU/vWe/9WBP5MJapV2/TO6r+7FLiigcl0iYLUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
	b=vpM8qdvuKp2whacZYHreUqLNAhJeRGGqsMEJ/i9iy2hroiVhJgj8GqPtlEBgq4JkMAtL
	 9+/QdwOifILkSUPo86og985zZXqhxaf9qRukGuWiCyUSILSQFwWnux7gSN2mdaummJKk7
	 VB0cLA680FoaKkJ/VHQU92vizX/6Bu39IShrCjVTnlDfjWY9qEiKYwnndEEJNeENX4m0z
	 gZfr4+tyA8ixy58WevJ1B9V0AswEuUQfEXgtDBs4jN2rP0HP/gD6vZQKPM3A5uHwaj4Lf
	 40wc2fGW1UF1wFf+Uxaq44PvhRyZ/YC5Mu47n/kZB1tj4b9zOx6l0n1AxZ8em5Ew5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EAD606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18105375e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908999; x=1797513799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=xniq8Jh+kn3iAjcM+afGBrdILMPk/4lEHiJJklJX6IVRE6ZKgZIVvRP/lmej8CY9BK
         4eSicKnvy5xrlsjSxCHjUX09zP/BbhbLZiLMx956PDLLW8gXqN0uaxs6keJaIwWlxuVm
         AIobcc73uEte7DbqlJz4IcpZTHeFwHE5tg8QWxJOehQ8rEkoQZzYP2n9rFWykubHlWbR
         +vv4EqWYiXubOHdDfR2L3L+IKDOK/5ZGbztpojDvZswsYJ1oTPUuhypGrqeRb+9GWDRk
         vkZxFRzYXKRIkC36X4qJLfz45Bl9CXe0d/p/tq0INmLZhcOeGR6e5i6lZ/iV9DQMwVG3
         woLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908999; x=1797513799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=bTU06Cu8MQ4TaIJdrL4PAfCm/VK4Vr55AQMYs2U9WfFnNDvs3BAz+F0BYCnmO6U6Wf
         lWbFRcxkyNWSVF9VlENSW75VlXpt/ko9jOxEtJt6YNYgD1L1H/R+7qtraShKWBvHSzoI
         k+rOySuqwMv2eCcYuboTcbr+D3YFYw1nWY9Ur0jONVBFYn3ej8JIA6IcYCHat1CBmHIv
         Xf00F1M1kmTwBoqy9IS4qR/mh4wHJl+eR/GG5NZOcFbvXkXh+TI9eC0j0R0ZIqOy+dZE
         VXb950hLb407fHQlJ4NPxGooierWpKpekhZ2G6ORtElU1eFPqbWbZD6AdGwjRw/oVmNo
         PNUQ==
X-Forwarded-Encrypted: i=1; AL+hErEjmd6PcxlC+vxoLuevU1T90aSpDYaoYcdr4WgRqynabNFzVW2PJxxkpj5Ddsl1Ruvn4XtJCDE2NmHwttU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n+ww5Lxoeu8MUKZUqEKPDq1fYd7svKepu91+Cas/cqsFFqe76
	0hzq4yQjspS1069COiBFwepMCBaWCybjU2j3P0nluQFAFdF67hHdWrmU
X-Gm-Gg: AZFdTZcho4iA5lu8NQQgriZki6wLRRwwIrmrfsp6KL5d77iNr729NMB7oknvCgqbrrJ
	A5Rb4mn/KpBEI/arpuuUdZCDm9VF8m5CaZoaHJSubKiRU5fEh/a8+Isl2WItxSm42TsR73fzTSv
	RLHxCU7NxDOrZMs+hDIc6up0Y2gJLdTNmyXKjfMVzDFQdkLq4tAzMskyuWmMunnjF9lF+R/MS0S
	Kn3vvx7/ipWatv25Gl3i7JBgKF+24xWFzBoOYAv1g4xiAu75xWNcXOdgMLbhZIPSaC1RUy5W3+G
	SEYu8uCLTbe9QctslbZqafXNdO1xwTimdFRA4s4GR5dJNX1cWI9jrT9d6+VnVb2D90ah9gJHE56
	MoUV1r4epu8bUO8vVw2toeJvvXvCxaG24wgrcxW3d/abHNKtHl7K1qyJBcjaC8rUBfqeEWJho/I
	htmmCLSvIod+fxAc5QjzOJ9l1UrARYETu5LvnRVozZ12TBJ6lfBIni8EfRYtmkx6lowupCUQXQZ
	f6gsFDG0kZLOhWEkRx5ve9exoQA4COsOGIoZ1PGY8dXDUJuAtcIUAFS87N+qhBYJz21j2G2BV/F
	pb5Q9Mfr0yWgHR79JUM3nmSG7CrCe1qM9FHT
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc0ed2277cmr116843505e9.13.1796908998992;
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/3] ASoC: nau8810: PLL fixes on top of the MCLK series
Date: Thu, 10 Dec 2026 14:23:14 +0100
Message-ID: <20261210132317.3605139-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

I did not send v2 of the MCLK series in time, so v1 is now in for-7.5
[1]. These patches bring the v2 changes on top of it. The PLL is now
turned on when it is programmed and off when the system clock goes to
zero, as in nau8822. This fixes the MCLK-to-PLL switch that Sashiko
found in 7/7 [2]. The binding example gets the usual property order.

Tested on an AM62 board with the same code on 6.12: MCLK to PLL and PLL
to MCLK within pmdown_time, same-rate streams, playback and capture.

[1] https://lore.kernel.org/linux-sound/179685795975.65207.16241233831612629975.b4-ty@b4/
[2] https://lore.kernel.org/linux-sound/sashiko-outbox-247848@kernel.org/

Mehmet Fide (3):
  ASoC: nau8810: Turn the PLL on when it is programmed
  ASoC: nau8810: Turn the PLL off when freq_out is zero
  ASoC: dt-bindings: nau8810: List compatible and reg first in the
    example

 .../devicetree/bindings/sound/nuvoton,nau8810.yaml          | 2 +-
 sound/soc/codecs/nau8810.c                                  | 6 ++++++
 sound/soc/codecs/nau8810.h                                  | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)


base-commit: d0bf481efb6c67452f89f0cf9db9f2c011aa269d
-- 
2.56.0

