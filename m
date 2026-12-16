Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413245;
	b=xaPhqqC1rp+nfa5q9vujexM/f9B6mpRnT5I5t2pjmnRmwKBhlw1oxB7vtVEFtDy57qOX
	 P2pAK1JNg+OPUmWJ3z8d0vz0RjwoDLXRR6wrX7YGF4FV0s7oj2F+6mw6l1cvipq9/Etm2
	 YVG5vpWoxdAfYTH0KN0ydy2Ed7v6sUftsInyuHiSKyb4wCHb+xjl2nxhoxdLVRVVvk5Zs
	 nRl4KBgQgdo1rUCteNvLXdAT953Sd1A4SChBirppBdTeZGD23ZgnAtmJr5s1jv5me/OS+
	 /nvSCyHvOOHpNPRnCRP8Rg74ITR/G4Il1i3vo/l4TqK27cL8B6R7ENf7E3+azEdK1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
	b=G1hGVGIIpdDVl0O5rxrvCkWB2y0R6Ul+rrnMefLVcEOzbBMNZkvQJxt47RlGTbFcl/7K
	 uf3+aanmIFci+E3+5sjUIhs1pVG1VFiqFUBVEi9uE24YQql/J9cU/acCUnfAOCtoeLpx0
	 hMVSl+CatbotHjK6AQFnO9dvA34BcXuiU9ED9ZoLaLBC+cNKj2kg50kMN+5NnvXhdgUWE
	 nzosziZtnRIIo888A96wtMjAKYhGPb3gSEgDb7VQBuo5YbfJCyXoBgVsHfha1Twe/MDqe
	 kryYll5Fa+zHSIMH/HnWYNQFqM4x4xpR1i+kQe0LckzGU+ciEOwQOFop1qX6m5RD9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPnVcBol;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AD1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPnVcBol
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so807446a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413245; x=1798018045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=YPnVcBol+JiXTOVSN5nDztwd+5bjRCdId8zQoxQxEEYviD50a26XIOhukux7gs36Vd
         64GfckNKN3wZyo1fa1bxNflwQLSVPZV3bD4/Ip6TgdYMAfEQJ2inIb8VQR/FxcakA7Kw
         EXiuDwCJldDO0VuepyTn5yzQx7Gv8NNW6Y30vfbcfTncYBoUBS3UUivueuBl7Jg0zvxz
         yNx6ykMEqeNXbmbFnKZ/QZ+8GK02Tk08kJ+LYTuI1+bXm8EqHyMooV9Kla02G85APykw
         NsyNvCApjQ/HustW7jKJnAs3OabSXsxA/y7fWJx3W7sHpzhfTKZow7woSQ1JuIfJxD7p
         KEAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413245; x=1798018045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=blHdFkBR42W3V6L+ma75RvsB9XKl2SKuUS//8pTvPYZYiWsuqAvOyXRVJlxPuzx783
         mhl4jt8g69bNCS0fHrOsco+vG1ItUj6jWwDCjXXNxxVdx1c0dHPtBegQlg2Rl3EaEVd2
         ljVx51ETS/DB8ztlVGSytSOyWY8Z/6AvR/2xV/gX31ZSqpavSLg0iE8yUicoavQEd60u
         Jhar14HCBPlCFDALNvNkt8ANASINl2GTK/MqggW1ngm+GofERvzPJAZfUS/rJcoKOujM
         MA25v4fNbdVyQv5Cwwb4mWLu+dZI/43xvb4zaxmsrDlCyHVvlHltt0KaO+xmE6P3FboU
         N6AQ==
X-Forwarded-Encrypted: i=1; AL+hErEwPdoxZ+ShS1nUfvk5f3UEBqwa+PqA2AtHg8aKKAheaMZuy/wXGlM6358vFe2blPZzgyYfa8gXWhMJJak=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1VvmFRVK14EtDGv8f3k5Y91+Nfy67rht0iem5LVCpxchzL3Or
	9l7w4gcrkU4ktv633miSDQF4/xi6bRa9nOXojruyDQq8P3QnjR9k/heM
X-Gm-Gg: AZFdTZfaYfaKlMofqCWIX/J2OFzoj4r5OwLCz4VAF6jfBrbUQWNKIG4ZzauVoQusRAx
	Ha10ihPhSyLyy0JDCCt9uf2I6wo0w6owKiCgTmYDbcObcOKZZPeuSf2HDjr0EhcBoxRhazEbuIV
	AKZXF67D50jKFFVsjPIfuESp3lQHVHDnKgd9SYzLBQMdCxZkhk7pmdOXP13Xcfjf8MlIenKJvtI
	V7XQT9K8lEJ0pe49o4WJR/jpwYlpd1GIJckXQMEL0fM2LMXaW+2aLJTRaWZ/RwkUoQpIcIaaPNS
	4g2Peo1cC75Obx8FsmYXAEmtqCYk3MpnUJqK9Z/c8tlSlolPQ6WIQSFwpEmaX0Fd0B12F0Ev+3+
	9vXgZCA/FLWwZaQMh0VH63qiaMst+LapzBPLnUBTLt2OChhsJRcEPFr6r5+Dt9O6zt4oSnUa1Pt
	AVGgrFuVOSV4HIZp3KUDYvjRS5ysSRuSdcShxSH7PfAnpu0gfi/w+7N/LkMxWes/8QJrivEXlY9
	uRHpWo5hdwBq7NRxK5gCmakKni+/FK3vK4T1K1jvldYaiQ9258/hWX6s2+K+SkqaTxoycECWf6U
	DPCWgNqTL00tnLORyABDMRFF+BZffoCBdrimdaC5VuWuEj7GPpunjS7Hv5Rt
X-Received: by 2002:a05:6a21:8201:b0:41d:5a39:ec09 with SMTP id adf61e73a8af0-42831cd2de6mr2063361637.89.1797413244758;
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7d1c1sm1823133a12.22.2026.12.16.01.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:27:05 +0800
Message-ID: <20261216092706.126264-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayACBAA_RyujMvu7@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <axnG1S3C390grrCm@monoceros> <20261211051729.542007-1-shanshanzhang711@gmail.com> <ayACBAA_RyujMvu7@monoceros>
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

Hi Uwe,

You are right, and the tag was my mistake: your v1 review only asked
to drop <linux/mod_devicetable.h>; the provider design was not your
suggestion. The tag is removed in v4, posted here:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

Sorry for the confusion, and thanks for catching it.

Best regards,
ShanShanZhang
