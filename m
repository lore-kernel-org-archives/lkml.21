Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411908;
	b=XF6Q8HzQYcLjdhUM6BTaNWF8oicCeBScu3XfpRzgKQ3obivu/FinqfFys6CSkLgR4A3F
	 UJULpULqdZTIpbHeNPzO8EW6NAyZgeGFRwnYKn+EW39whu71VoYVGigdyc89m/aLg9UCL
	 N8px+c/VY31GdVB+uo8f5tD8cKV3u89P4dIVOqjkBnmXtw7oA6hnEIdd2PHVNOOtYDLMb
	 acG6NSQ25EcYFgXn3edPaiD82NK3lZY5KLYmo+wsXcwAJDiFXqnP9eoJVSXtxLytOev1s
	 cFDlmMbgRAmlIPUnOrLJ1dT1ywmMrBZZck0eZM2AeARK8qjCPY4wsSQG3QLx09X7oWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
	b=h2d3C47lSqTnQtA0hIGpmhJ+jcZvH+kE5tUc7XelUbZUKNxidmy5Yign9AjjXujmZ0y4
	 acyPYFk5rISNHr+FT19iwwdNljhbHEg64HnQglKfKT4psZ6Dg0yMuCZg53i9biwcS1fm1
	 YCd1n+/gIh7y8DIcAVgEX+8BurZDDwjRaVQZTUe506LsP2jfV+Om1L7S7wA9cHlM2tIZd
	 sSYgKHfysfia+vt9xIScFzAEdAbpVpXGRvK24nS39q3ha1WLJInS0fQpQo3Jw53AkRCqF
	 48UJfHWvgJAnVDuFx6TDb8VGbeij2DP3BimknirFLFmlFUzbh24Yz+IA+Y/sk1EXvWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IixoFZtA;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC2A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IixoFZtA
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2346600a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411907; x=1798016707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=IixoFZtAn7NrF5g4o1i8lY18j4ufJTXdDKOsEa8zUT7oTjjCeEAtlDBZKDFQiW+AAS
         RoYZrntnpTfID5NHMunkoT/GU8olD58xyn2NsAWLmFr8I9ocE3nuu3wYiG4F/wveDTRU
         o789OVnsbyzzA894mX1TFCowa7HjuzCpbZyUlQmV9XT6XHVYAVVv9PbHd8FK8aDwGMxj
         l0QZKBehSHnm+o9/xOBmmSXs+uGbFBEvJAKhCuaM87CUbd1EomqAQlBIqsV9p6B969wl
         pcBgyYxB07Sha75Yp1qEiJz+op/6gCe4xz3nvy1qLBwQpC/YOKzZqI/CZ2b3BUPhTSF0
         8VyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411907; x=1798016707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=NJ69cSWdO/6EEsHhyWvSfxD+71WZ9y2UNvzeDXrW5ItuytooGJVcCmmLdvnNc1OOBJ
         R4wFxHxmQtoviYsWwiIPUvE3zSqUulhku58HwQa8ms3hy0Pfiq6tm/M0kzEpzhXok6UZ
         gTaEJG30b+IwLnktrvLKJFjrfyB91eGybRUYRMBWqRiqJ8MrYmBNSjXQ4qJS+9So87nV
         im2pE/hUJfW4Mdvm4HFYaciZP4j+lLWU+6EtKHfgfOtj+1LT6dyp+c9pZ5Dpt+KbMAeT
         WhRSFCqoH/MRMN2v1+5ImQU8m3SbJ7tMEWVk3pZ6A1TvEE4yuUT1wG5CKC4pBSOHyjQc
         CLYg==
X-Forwarded-Encrypted: i=1; AL+hErGkBQeylML5tygTfko+BXHAsxDk/ckgMdDGNC8p0kK1A5YzTObtP3LlZgOOgrwTLi6hQ19pFMl8OmV6ZtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWN8CYo0QSOsFksYVLxFT+N9D0CqS3pHLCKpA/EC254GhnYZkB
	NnF2JwQRfxqoSiFaw/KWYMG1DRojCsvYFqD9RhJrtAOCK5bYRmGAY1VC
X-Gm-Gg: AZFdTZerL6zQqe4/NANJ8q/OChyL+FOwgGVgdvR+Z2mDp4ASrWfOVa7rEpLjyoiZa8b
	2WksdIxQTh80B81sLxU5nwFRqRBC5YPl85n4VMsRS7Qa/zpU+p/YoB7+9HghWLOf7kOeqAYquk6
	6vvXvMF/vYWvM0fO+nq5QH5AWAe7o6VpI0WHVQjehvVVhmZf0VxqMRVtMVqZEqRsVRlRuhx3kz0
	4yw+LbMFxAhhprM2vLxc5xuiVkYTmVu7t+TRMOICPuTW0fb3DZm2FbMz7bBKcZvEE61JJQff4dO
	rd0U8OVM/g61qtuGZERan8hMviZedBg0acJHL43tfSwSrl0CTs2HQLTpNqJzrlb/igfkRI4KSkh
	zvYMirGZkWJiOXIQS4k0fzqBeba7YVecK2o0HGB4VVBiuboqyEceh0WfroooHqoG9mI5JCvxII+
	ZOiJT4MHZCPeb/laSNHrQsSi8Dyu7XLiTSLGR5qcrR6K5ANPGYi+fVmNCkdrfzG3QvpUwoeU77h
	RAkAWnadTADdXI5NJt4rw6pSctALjI2g6p+VdGIZLgqsZq3V4oAOZQ7qyzYtI0U/P9yVG3v8H20
	siIeqZPInKJFyhEN1ac5SUQTftG9CTTLSdyuyUmZPKmhffrznoBUdBAC0RXf3c5PHvzv4CW7dvg
	=
X-Received: by 2002:a05:6402:4416:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6c9615e164bmr1018131a12.14.1797411906283;
        Wed, 16 Dec 2026 01:05:06 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/4] spi: msc313-qspi: Fixes for the FSP and the window
Date: Wed, 16 Dec 2026 10:04:59 +0100
Message-ID: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Patches 1 to 3 fix three problems I found in the MStar/SigmaStar SPI
flash controller driver after it was applied. They were in my local
tree, but not in the version that went in. Patch 4 drops an include that
the driver does not need, as Uwe suggested.

Patch 1 resets the FSP when a command times out, so that it cannot end
later and make the next command return before it has run. Patch 2
reads back the window setup before reading the window. Patch 3 makes
supports_op() refuse dual and quad reads that the window cannot do, so
that the core picks a single line read op at probe instead of failing
reads later.

I tested patches 1 to 3 on a Purple Pi R1 (SSD202D) with a Foresee
FS35ND02G SPI NAND. With the full 16 MiB window, the driver reads the
NAND as before, and UBI attaches. With a 1 KiB window in the DT, reads
fail with -EOPNOTSUPP before patch 3, and give the same data as the
full window after it. With a test hook that reports a timeout right
after the trigger, the done flag is set when the next command starts
before patch 1, and clear after it. I could not reproduce the problem
of patch 2. Patch 4 is build-tested only.

Angelo Compagnucci (4):
  spi: msc313-qspi: Stop the FSP command on timeout
  spi: msc313-qspi: Read back the window setup before using the window
  spi: msc313-qspi: Refuse dual and quad reads the window cannot do
  spi: msc313-qspi: Drop the include of mod_devicetable.h

 drivers/spi/spi-msc313-qspi.c | 54 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 13 deletions(-)


base-commit: ee56c7448f7b745bfb97eedd199f10e0db95154a
-- 
2.53.0

