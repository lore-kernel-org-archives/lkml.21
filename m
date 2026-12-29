Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=VVqOzhCPR1aN14/iIVg8l4dUJyfnspUgNK0Q0fZxnXe+uW0qz5zpwFFnsgYmBCExj/j+
	 t8kdhaP2KC53oT91Eco+7tKQH2Wy2tlXyGPaXuAOiGeHBqXOQYNYgZ2NgR6xyuFchISXV
	 oxH+JqPmYtdnOj0+fx2UI5wtrmIQP6vQbpd3Rj9NRuXzLYJLMPW/xZ2svXOz4dZsIQ6Y4
	 NhHIJNmWD1dMjDo4TmteIglQhZwJADy7qKg5QpHXl6C48J1CnhSFsKjTDkI33EW0zLG/p
	 lkkA1BqG/GptH0KId/RjIgyb3zCcCsUXontpM/jLWHbJSVoenCGA4QPrCnVmCeV2u8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
	b=WsDEjvqMNFa1EiuZ0s9fwNrkxwzH9Dg7sqiz56eDW+4gGbirepi9ghZ4WoQ8t7ge0vke
	 4DOZhWsXIzu/bs8+IfSZTOxK/N528mMISkDVvFfAGfsJyRUoQvqwutBvwhooIOY8Lpe8b
	 5OAnI9yC13DOA8rGV4qQh6VFeRtYZkyT8R+/mTq/uVSyar8rDDHoz/709K0tgRXk09YQk
	 q1yUw5gJytNY1B9DFBe+5Oftyjr8v45t+teFMggVJUb6q6mVq48aiypWwAa2ZMzbIgxrp
	 fCrE7gIZGgUqKDEJF7Zc6R1wmzK7ibT1AOAuWx3f254PGmzUPySIbxI3fC11B+tQ3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HomHZ7v7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B80606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B80606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HomHZ7v7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so43962965e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537965; x=1799142765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
        b=HomHZ7v7SgMvD+RQ7pKUBz85hGHl22YYHerob7bDZof2pTU85zJ4ShqBIeYA/Bmddc
         KMxb1rWhzLDjo/xFMXgK8Wnrz5L37PG3BFIhBCpJ7HHnrX7plAbPCzOFRqtxVT6aPrCw
         6tRCwCtnTnfPSlR6CwvqZVfAYCl4ZdcaBv0X66TDguBC3OORsXpijPzBdy/0R/S2CToF
         wiIgIc7TG0hgm2szIATYtFHlHC5auZHnFweTR40bXZlUFcEyc9uZ5mmcmZ0XPrP0dhYO
         +muZpacZMXSH6kyq5BJOhKEmUW9u7/Di4iZ0/h+sfB5OS3YIRk5d4N0DEr4BTgsZt8lW
         jSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537965; x=1799142765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
        b=volJJIR3HEqF0Dgs0EyqSmzip0JbO2M8Iwqoi556L8cKzti749XCHUMkDHBwz+cDNC
         NFyuCGzEZzLy9PI7AvIqKEbaAXiBGOeGeMex3JKi/1peosCOhhV1EBoGFRMvLxXmLuX7
         vvZfBlHALKH+yLaA7D3wjRN8KBmHYlmSosLS60fzKxZR5DZ7jyvk3GWEyDU29omoKFxh
         MZIhj11Ke+71teFQr36dBJzxGot4yWpJ3VIfgKOCYHhQKfdun0UFvQEnQQkajAsbWXLf
         S+YcfMxEZSvlN83DFl8rb9Klw+LYvhAlL8yOkHC71UrlkjKlScNIsc+kruweWYKzhMb0
         o8eg==
X-Forwarded-Encrypted: i=1; AL+hErG4cLYuv9N4JQIflaYuTt7AdyDGwWOpxgvhx0hSjSKKTWJPZ/PT9hmhnkwsUqXlpUOBTUqoEkvTtlRch4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHog91+hyda0OC+yJkjwM0fRYZSBvo2GxwxMkDvSxuN3BPf5rZc
	hGL/kukrOmOkBKY9dZDmDbTaMReC//QAsO4eicK3ExNsHH5cpVgYbqjxp0eljOO4omU=
X-Gm-Gg: AZFdTZeUlNMvgor87bpJ5FrkPVG3tlpvHBd0umo/19aRPHVzaINoJy6GMOhIINrvGWI
	kiaM85k2Ve6zGHYise+LbB5iqlV63M1kn8nIhQt/DfvxouYSUe2JM9mXkMTHL+0AMACDrvOPqL1
	PX91ZnpXIOw/OFPJ9M91A5UA2zoxYSTTdOziMenOtj4umK9oWehKAN1NDcJaNv91+gn7EaWoKwW
	nEZBYeyFqcmOSNFjQ0eZHShhedAFqrxRbLFn1ShVuWg7n8o9bQLG3LMX9oAI/ZKkLLCtgAgmVbk
	W8AxBcAKvmC/Lhql+bMabfbJ6Jw0u2r1qml6/nEyixk0AxXnd5VmQSjX1GEwuHEp/ro5F1zhCUv
	8V517pr47cpPXb3wShhF4Q16RM40cneR5pJs9eEpZdRVJe5abT9/T4BVnbAGL04a8HFQ+rDvtpz
	1fKxHaqqD9wBPmucypUV2MTlEc5mgfLjNYfO5RKTOFUawpk4sfF85RhPz8sVMaGZWTy3oriJqSi
	Q4npoT3ZSroGFbJc9fQ/6Vy2+O0lPpd7ZQUbjwmtSGcv7lytnhyTOfcyKsZv8wsWxE6cYCE2H3Q
	1DwhXx89TzD9BJENH/eAr/ThBjnPporqUCN1Fwr9WJ0PjECe1XzREuR6p9c2uw1HX9fL
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr312973775e9.33.1798537965499;
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 0/2] crypto: omap - fix a probe race with two instances
Date: Tue, 29 Dec 2026 10:52:45 +0100
Message-ID: <20261229095244.299598-4-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

Hello,

While testing [1] on a BeagleBoard-X15, I had an oops when loading
omap-sham. The driver adds the device to its list before the
crypto_engine is allocated. As there are two instances on this SoC, a
request can use the second one too early.

omap-aes has the same issue. Without this series, omap-sham oopses on
the first load, and omap-aes on the second one. With it, I can load and
unload each module 40 times, with lockdep and KASAN enabled.

omap-des adds its device too early too, but there is only one instance
on this board, so I can not reproduce it and did not change it.

This applies with or without [1].

[1]: https://lore.kernel.org/r/20261229084222.252318-5-jmhautbois@baylibre.com

Jean-Michel Hautbois (2):
  crypto: omap-sham - start the engine before listing the device
  crypto: omap-aes - start the engine before listing the device

 drivers/crypto/omap-aes.c  | 13 ++++++++-----
 drivers/crypto/omap-sham.c | 15 +++++++--------
 2 files changed, 15 insertions(+), 13 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

