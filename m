Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903306;
	b=lEadrLiLPPwUXYfJpNIRXtybMYj8ecy21LE6I0rDW4QUo7h8E8+2oycvKL/pVYb9MJHP
	 l1CBsiPc813MhkrsQ55/xtlzruuShn/BkWqUQd72Stihhd9prMXJj2JqlOfbWUwGwImF+
	 g04kOCSIdH5k6sWO3CvD3bvP+kBYeB0cyj/zrxXgXLzdw/jez9lqC+dDyJ8KOxgOVTDi/
	 ioZN9plsnGvo63DJRfDXLebkLvCpptfmAcQLtcmUjnuYWyammSGeL4lOnq7k0p8Q3Z2it
	 9HvTbZJ8HhJhbXcGzGLWwatnwdKjnYkJ7DoxBk4Gg8kycmudtxdjcx+Y5eRaRq5jlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
	b=E7DhFpugaHQl2++tGD1NQblEPxF8FvPLaauRnsyj184TNcK9YkZxrHb4QnvvVGDoa5dy
	 Gzv/UwPFeFts8rGZLbaU2Pg0Xm+brMlbpOZAm1uE0+M7D32Sqg++CE8fwFIrZKUgx6a4c
	 4b2tdflDHGg3v0mtII2mGtLf68omkVOlwR1eeNjAPPCc6mYlLxddwb9Ksw2MqN1m8aZt0
	 cW3bUwYeaufGr7fUOpoCrrTwa5gAp/Iv73gaThM8zBMoMvDeIkekAvRtPxnYlmEUcyA2f
	 9KqDbDzsQSC2h/lztHTM+l54DyepuimMGLVBPuF726Jx83hG0faubtM+VWGNTjK0twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7NIYQpC;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23975606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23975606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7NIYQpC
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04bea9a93so5335565ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903305; x=1797508105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
        b=B7NIYQpCLbrx/HIB/3yul/pDZQo37trPrlICuqSZjGH3NsVO2+v+dgdWTd+b+LJ5At
         rrv+dsY1Avm2LR983j+NYRcSSIimrUnmT3PpWKq4hY3HkDWHMh8qsD9BdnjzTO7GH4xd
         511r8i6FpfAUHcv8O5SyAnPsChMgSOxa27MoU582GppCv9UwRvmgynU2J8Ipne0xRpVh
         U7Nu/KZFy74tGgJT7jF21Ehn9I0jji6BGttecz/bM0Ds5ISNEdDCiSRrXCPTlJGet4MC
         lflxbv31z/4fQZ1SSrzD2LkYdtZTGIuAM5pEffgWWGXjtYwYjWrfGNuk9ZkkRiFCA+34
         I1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903305; x=1797508105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
        b=cQu7uspPkb/l9uYMmrQuZKyNciF/s+mXSmscdNr38IVarl79Y9zlIAr33TuJSvedsl
         xqODI1y6OxZ77pYEUMbHhTJtwcW9jPYAdBoxGNHVHi3TUR3o+t+BfpIi4Fa1QWipcVdb
         xXBRKn1mR3o51usoTXBfgwVzBiZZPTgMQJoew8BYlrXCToN0GX9xN6pTMYJL2ffXwf0b
         aIz4cJFDMbf6HDg3IFXqu6sOk2JBFVAL7OxZRavjiCKPoQj9AbDkXgB0y1AIZhY1errn
         gL007JJQi+JD4GRTJQoHEIjHJCUpee07Ssum4WAEN2EpdjKN5tMj3tSPwgSSazjac2Jm
         f08g==
X-Forwarded-Encrypted: i=1; AL+hErHulS0rSAS4YjF+K48GeegsOhhGzBeLoiUO20BkglbYy0fDw2L6BNe8dp4rDhe+ri7XZkUjMsw4+xH74Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRWD2lJgH1LNhfNDrwLOVKpzHhxJjKfxWfBTT7CA7pmOF7gmcR
	qr+VRiz9OlqCSKu9AQQ8hqgO4M3t/R+q9ZjqTuBdlNYRMylVpW7E0FTv
X-Gm-Gg: AZFdTZfanozctXVoIabkwl5DElmhJJd+oJyPCseY2CWdWlnnzkEivCdxw9qxDBDbfiI
	yL90S5nN4GNJOPaV2rVIPT9k4jb9JVhUYX98lsV05B7HZ8dmE0GYE5M5jj7OValSF7SY2a7zATc
	Ri6jP4VQoqhbN1LLqlyKRvrGv92Mx0uzCyJKCE7QdNSMbNLXXVPlnwAuMnATMb7U0BGcBXOyT3p
	IxzPDFH1ofMJKRtT+67w7QpGl9qR2i27GxkPZu3+QIVFkC+LDfxCNXUtPf4FDuSuxRwnqkZalWm
	EtLkKPPNICU4CJnW94RSeWtdQ4RYP6qD+MpwrDqdKiN95HiCjJLmhfym+Poe1t8g4lBIpWSega9
	ArWapQu0MkKxOk+8B4dyjFeb/WG+yHKBtgbUjKIfv7peVuk2QfDj7lij6Eqs6ALvXGdmfjZOGYi
	mW1TOFOjv8vbrfYBdgfik7TpGzfzXPGZ1doqeOzVF5D5MIvDAutiQvFD799LXUPow8WVjghkCba
	BumKgFP9HpQcdsXHb0EnBjryplq7RPj7dKXzhAcQ/mpV8z1HQJ3n+onKAKvKCE2mym+TZpWLtBk
	Y7tx1YF8VEPRPepOXqrADGIAOXlX4riAVYq7gbEwMCAPEJd/hjpmfR9d+mCCor+H0ybrV5lCG0g
	OHSxEpMs9HQ78yGWaPD7BNX2xmgBlnAeCLm3zS442X9RRzpOBZHC4us8lLil6CdytfA==
X-Received: by 2002:a17:902:ea0d:b0:2ef:eb06:387 with SMTP id d9443c01a7336-2f42c5457ffmr62120675ad.47.1796903305486;
        Thu, 10 Dec 2026 03:48:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:55 +0700
Message-ID: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v4:
https://lore.kernel.org/all/20261209133619.1215-1-phucduc.bui@gmail.com/
Changes since v4:
 - Remove the register write function following 
   Vijendar Mukunda's review.
 - Add Vijendar Mukunda's Reviewed-by tag.
 
Link v3: 
https://lore.kernel.org/all/20261208111409.59054-1-phucduc.bui@gmail.com/
Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Link v2:
https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
Changes since v2:
 - Move devm_request_irq() back after component registration.
 - Add a patch to remove redundant error messages.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (10):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Remove redundant error messages
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++-----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++-----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 33 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++----------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 30 +++++++++++-------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++-----------
 6 files changed, 57 insertions(+), 98 deletions(-)

-- 
2.43.0

