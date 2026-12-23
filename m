Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013009;
	b=e2VW0+vFADQe0SLSy0LwUNjiiTlviIJtQB1BC4/Wm6uWGbEB55CVoW2xbUPWtUB+SwTW
	 DdaupywB8e5LwamE4auT/M8swCw6Ttn8EcfS/lJGZaEeLOkXMf/368GgJeRebH4D+TVSj
	 8CotRWf+qCtmeyIQhlPkq0YCcPsKfZ5ebN0UhMwTF6tK0SuWzcPsBM2fRwSHily4fq5Mq
	 YhEXNqCdVOHBNRTnMJmB1M+EWbcvf85qw1pc3L0Mv7UR5d4Qj2OX58MYEVPsHqklY1JvK
	 cMoY142YR9t9cYRYslENxBBDPcHV24Ml+9dDSE0JDy0ZwZ4xMY5RrExNdOPpoKxDIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
	b=dgHIzwbc0zSf1pPEKWSqTNjGhCRFe+zosAt8fsDzMxm8m1SakvW+2UInAI6jl8r/RGC0
	 yrNp3neyWYH52362dLo4g0RFU2wU8yV9hFLlJr3M9CfRs0OvPDHs+9cVDTZdtF8lDLISs
	 cVy2ZadE9fv1g0cD8N73pbmBsRiwugeecZpHlDoLb+VbHBDEMovKxohBtq7lsI9af06vC
	 QvJtyWhUsDUWCscDcBJp22rbUqnREH3/daOegKzv9+LD6eH5sgHZs3wwMgX+oYskSBpFY
	 vkiCDtrcHfp73io2xi8W1UK27rUl6jsUrzoES1T4YpwVrRcq5ve9Zy6d+uWdWftHNFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VABiuSUS;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D840606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D840606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VABiuSUS
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso981238a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013009; x=1798617809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
        b=VABiuSUSSAmqtB03xIUhN7Wsu7d5QU37S29zRSScY1Wyk4HQUhpAK+jXL/AO5wxIM6
         2OECHTyZbaFGYcQyu7eExshqDy5n6yvCmJOBPoukjBHpTJ2RmG+w/TIESfJRmTbe2GJV
         WHd5tEaVcLDvTuEla+NOXPIlyNEqBSYydt5VGAS2XIDsr/sNzTcHOBHOnKyWuEmevUIf
         J/h1yWkbe/Cb1ARYV5afEW26WkptNuRwp5ZQ9EDf0ioPdqcbWqzCHpaIin4dNuF+XsPY
         c035c9pAg5ZiL8STXGaA+3cbiuW+aIWAC2Oe2BRcvruzEKNF38sDEHWkAxEkZog/DwYM
         MLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013009; x=1798617809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
        b=APXMKbR7C4CNzHj/NF8Ay2wHfgr/cz+x2o89n6QGzP1+xgthttX9QD3E3t15g5McRs
         EnKCoPsKf2zybnXAp0ihhzEoyF4tkz2CZ3D8YlrWnyVmVunlH0S3NnDWE2d7GzcU5vva
         PFFnNroTpsdXRW4EcGp7aucKRdBEYtpLZW70CeN9fFJCT5iIS8YCjl+PxGVmtybkjy84
         bTVod8Cqa8yMVrfZ44pufPJ0lQCtp52VtrfrXeySKsvhXKTSYufbfJSCDyPKukOtY19z
         oFqW4I4kd17sZL0V0kxJIK3k4r3m/M6zLN74ftBjnmVB5fqlRdxStTSxj7cZbeJqvwKh
         jMcw==
X-Forwarded-Encrypted: i=1; AL+hErEz5feVP1dq12os3R4aGvuZ2U5k6zEgbUAJYCoImczxPChXdzw012AVef7sghj1wcEpz17ydq52OdfoLWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPCTlRtyOavvv3ZspbWNlL55xSJ1xWcRxAU9ScecPLxRTdhw+c
	GyMy+JsfQdbSNuxgkJHd7GzpxkVxMIsdrzQzc9BX47YH1RrzpwDZQyHR
X-Gm-Gg: AZFdTZezN4Q+XAfY/1Na5Jqg07CYKpU3/vd4btRxz1Obr0TUdDGAMuHN1xZsFxIjTO3
	hF9KK5wiUKrjJ+KAT2ye5qup0UmKhz0In7DAOgB5DyPabINd50qBMgBDkuW142BPk55oyFLZsCD
	jtK9nSZGBtd5SZ9I/j0syYcAF/2dWHveihV26oJeZ6eYw573g9k+LeOPIj7vvb03FsArpS5Ppj2
	ZDN/fsURmsxwSjjUE879H+y/8bbNFlV4iicN6H9vFGBEW/P1kgkKG1Xw664HbIN0CGtZijhYu2X
	sg1xUVF2DdrJonE3UPQnssWaODFaIOqoPuR/3SVJIMr1mEbs9YmDOq8sxCAABzdMF1Z0fgMvDd8
	j13enX9jjVZYQJglHZn1/XWiucmoGnOx5kUDRIEVfEOHADdiubQhc4tdY1vDGqKAEfJCLGabaf5
	gHB3xdyGSg494Zjf81zWl/ZXpk2OSsEu9SBvwXUDdLuMkpJzS5P06ZpuNDCCKBsL3tooKrq/2O4
	FlwAL0uR/gDt6RM8xwByyc6h4iCkHAlWOl7swMeGIpp+MD3LwPv9qfoxyXZjyxmHoqUIXrq1XHa
	SqtKMclFxQyUg/lSETolNs27hmyDPXSKpLO73lga+hPrN+ZaVmG7ZvxRhiWbMbh7KaBvW+QWXnH
	5BWdKutfpJYHgCAY=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4279868a91.30.1798013008501;
        Wed, 23 Dec 2026 00:03:28 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:28 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 0/3] remoteproc: core: Fix the error unwind paths
Date: Wed, 23 Dec 2026 16:03:16 +0800
Message-Id: <20261223080319.1633948-1-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Patches v2 1/4 and 2/4 have been applied by Mathieu Poirier. v3 1/3 and
2/3 correspond to v2 3/4 and 4/4, respectively. And v3 3/3 is a cleanup
patch by Arnaud Pouliquen that factors out rproc_release_resources() on
top of v3 2/3.

---
Changes in v3:
- 1/3 (was v2 3/4): Remove the dev_err() when stop() is missing
  (Mathieu), and rewrite the changelog.
- 2/3 (was v2 4/4): Move the dev_err() out of the checking of the
  remote processor state, correct the comment (Mathieu), add Tested-by
  from Arnaud, and rewrite the changelog.
- 3/3: Add Arnaud's patch to factor out rproc_release_resources(). It
  was tested on an Allwinner T153 (sun8iw22) with an E907 remote core,
  covering normal shutdown/detach and the failure paths of the boot and
  attach recovery.

v2: https://lore.kernel.org/all/20261124071409.972-1-hyz3367@gmail.com
v1: https://lore.kernel.org/all/20260929075453.2324597-1-hyz3367@gmail.com

Arnaud Pouliquen (1):
  remoteproc: core: Factor out rproc_release_resources()

Yonghao Zhang (2):
  remoteproc: core: Guard against a missing stop() in __rproc_attach()
  remoteproc: core: Clean up after a failed recovery

 drivers/remoteproc/remoteproc_core.c | 76 +++++++++++++++-------------
 1 file changed, 42 insertions(+), 34 deletions(-)


base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.34.1

