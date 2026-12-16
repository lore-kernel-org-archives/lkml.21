Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430638;
	b=Po7rX2Vbz2vu4QW3xATbpHGCQMbldF5ls6c0bVcnDClPYdY9whp/1qarIaiHnbH9BXbo
	 X/6ZkoQLW4So7iXqCjTsKDUmxESSL5lwthg1vBmUMrq96uoWzVllz9qD3AnvQJa+wWDTp
	 ql/PXCJSCYDolzrd/bvKIIZ/fWUuzxWNxsY3Yf8noqpFvN7FYGzNzGhCYZvNvSyl4BYau
	 JrF5Sg2iRHT+PhaXA1NeWByS+XZ2YBnsdSvVZ29YsuVR38U4FkMJ7Ps5efNCuIFr9Z/HS
	 xJNEWhr0Ll2TQ52wEOH1xn+OUJUWolCkApqSrnNNegeWhqNRp/QYVgVFsLPtsJuSDxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
	b=JVpjKNTDCBDuj4ud+JNrIJ9bLg10OCT/21KuQzouGxYAuuQVI4G/QwOltHgZUR8Zzinf
	 hzrGluGmH0wfaFIcK424Xmb/LcDItlse0/vXVIGawetQgNx8xYYEN9Q6fvKt53Q651meW
	 TtZEO7zce2bHgvncq0lbxCyul2m3dMKL7E+L9Fsyr96mSBXmK1kxxDw7NN4Rc13Q0lm6d
	 0IJVT3XExBn/7c7PQRAEHDBOUjvSWvtRTic3wYiVrbNJ2uSoi/JTmJUn3p8NCAzc8hnLx
	 0J3n1LQ7pEilFUbV8qfkHt0RctIM3hxUngzWlH64/3PXltPHZYxwmtZE/63TEqZSilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B621F606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B621F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so186895166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430636; x=1798035436; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=cC29fqfmumLspWi5MdWo7gkRl9YTFatmwhq6QSycamxO8PbgzQ0Em4TX9KIPt7jF0q
         ydHW1UxM8OaLO87tbAONptwbTuVRf6/26of1w3MW9V1qJ9Q8Q0MNW6fwYoFboEyY92Rb
         /hRqs8bj3HSAY6F8OQIYKxqmSw81hxodqdRBiyZHTp0oQYLbeyGe0mnOW0qpYE9K1icZ
         C3/RXMDw7b+S6BAge6D49A22F99w2rg7sNqCG0v03uqnAPVxtqMywDHo6IhGhixRO2At
         WvpNygeHYcDwdj827xrYEYS88CAqu3H2vXgHn8gq8KIDlJmltHCrwCsfMImRtlbxAIUB
         4Cjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430636; x=1798035436;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=S1j9xReCS52ORe9oIMfcURCToYtwc240T6qEtuoOjFkhgQdzVchNcYuIPTfPb5eEcm
         7jKRChxI7GwL2sWHO3njvEJ1iyoGd4HCcTxlAs9/uZFan4a2xR4+8mBwwbwURu3TxlgG
         tOQ7/hLfWxgLqYbAOoPNspGbxxHvyvreY/mfkVHNAWPdjH3/oXylcU8XZeoHqMA1if2T
         dkgYFgnAselbP2wnqve77GKjhTOvvCTE1rEMxlxNWQKURcdmlgV0fyMfpzio6wQcp6ha
         fKWhmI451qrRtZSf3d8fxNfCZvp3OAmH6CWUnjffMErYv4fMRfBRYoZlq7Az2oO/3r9M
         NxSQ==
X-Forwarded-Encrypted: i=1; AL+hErELod1EQZFUWIL7iQNMzQjSFncKHMu1QkgVSvsMS9NkPSljobAMcmSlbtS5XfRj4vkr51cLm6hH5jLPsJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1OQMPvZtzpqzAf8GFzDL/h8PPiDqmIMugdDdzosjAa1jqVf1L
	p7UarCVgtL5KRLCcuhiNKWvHXdfy4wxTf+xI6ZSAF494ccZ+jz/XlQoSO879S6gjEKA=
X-Gm-Gg: AZFdTZdKXNbvbUhJvgMDJ2TpC67AvEnoviAeFd9xdDE3C+UmC0LjaaPQbZoNDoGRWDI
	hIqoADCzXCiAzmwLomMGpFeZQzB5IzrafRNa6SpHa1pAC/++CJdSDSb9jJwvVbINdvvxzhRADRq
	nqMhIyyNgF7I373OwE5r7FdtljZwk4TGw5kxy7lnTtQNLmvz8QLtUQ4uZai60+aI5dzyqa8ZBE1
	fyUQ05kFg4ISOAvLtR1Ni0EVQKj2TVjPcuWAb9mEJhlWAhcWWbkpyvw5gLWFOHcnpNSemk3wVBB
	ETv1JCrCuViYJYz2PfFH4VqT1+euxiJv6kNo/PL685cRx1uTJ0uE0/CaS2I27+32dT+LIzVFSBF
	vtOThQ+hnLQoR2n6zyY4ncsljMaa56rHoqvVCe6IYsHfqs9DecIhpWRCkv2vItJnA/Q/WFs57Rj
	VO55JLmZ2wPzRN0dhcm95x/WibxvZBq82KUryQdTiQNFd3TDb3dgULCJgGnc4JmYt7s6gzkVbme
	q7Nh/QMvonwKJ0WnqLrGU6+P4FFwHtxc5AUedaTldw3Sx5wMdjRKoY9xOgQt8LioFSTgyW2DTmw
	lResQw/KcIDLk4f3BYDz/P6RX5FoZWbOjcIzoFCB8EnuHGSm/g6Cs1EJiB7qJI4l0Eq8f+ZP/24
	PF6XnDxJmStmBTM+r5ncBcenDVz0t5oxQLCH0OtM=
X-Received: by 2002:a17:907:9603:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c566e4ef2dcmr293281266b.9.1797430636075;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Wed, 16 Dec 2026 14:16:59 +0000
Message-Id: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFudImsC/x3LSwqAMAxF0a1IxgZqwRbdijjQ9qkZ+KEBEYp7t
 zg8XG4mRRIo9VWmhFtUzqPA1hWFbTpWsMRissa6xjaOFYGncO28yANl77vZwcTQIlKZroQ/lGc
 Y3/cDfoH/vmAAAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Fix two regmap cache issues in the Samsung S2MPG10/S2MPG11 ACPM MFD
driver found while developing the S2MPG10/S2MPG11 power meter driver:

  * Mark METER_CTRL2 as volatile so regmap does not cache the
    self-clearing ASYNC_RD and ONESHOT_RD bits.
  * Switch all seven s2mpg1x regmaps from REGCACHE_FLAT to
    REGCACHE_FLAT_S (and drop .num_reg_defaults_raw) so failed ACPM
    writes invalidate the cached entry instead of poisoning it, and
    unreadable register gaps return -ENOENT instead of warning and
    returning 0 in debugfs.

Both patches carry Fixes: tags and Cc: stable@vger.kernel.org.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Split out from v1 of the S2MPG10/S2MPG11 power meter series into a
  standalone MFD fix series.
- Add patch switching all seven s2mpg1x regmaps to REGCACHE_FLAT_S and
  dropping .num_reg_defaults_raw.
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (2):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps

 drivers/mfd/sec-acpm.c | 39 +++++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sec-acpm-fixes-779b6e0dc5ed

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

