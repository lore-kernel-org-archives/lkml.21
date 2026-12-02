Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229450;
	b=M9Qu5pZmKIjkkpscuvX9xYLISeot0glosrZKbfgwZy3jCUT3hdBsWK2+sgMaY2qCpmEr
	 4czDmQolJ0D6ORoM9Uwnwn6tra6ZHmDgQlBj8HF3EclUZo/HSnFDx8J6VnPNXkBX33aJ6
	 XYCZ8lgDVWZcn4gKJGjNlV78rDX3wKtfp0p7Hi2XcgNt27jlT3KlaW/hdTgMo7IgrhJiM
	 qAXWI8sho7fx81CFjSAnZzuK4RjfAroYMrNCjX4zVcuUftIiyMWF4pojX4G18OeHlpfwb
	 UpHjRIYSOcmk/8VjSxyWZpPLORknCq81SCikbRmz4vFjt+4kUjTuNC2wcWBH+taEtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
	b=pFEA/b1L21O+dcPjN0BTL+lUOPkxRlYE7vrSnVZ62JPHwqvTkE9lvemHgHMqR77YuwTQ
	 NJaG3MsFaAXfz8rZrYFfpvH8WB5n7lwLhnGEaxlg7IOq5bMq5iS+jURLOzIhwt+fQYML/
	 fGYz4IA5i1eCOO4bUWPUL+h1MLQwA2kObwxy19loI2W03cZXrpORyfSDFZU5mx4pem2LR
	 UnO2gHtPNMW8nlnErx/U4b9mQKpkfnraTNAN9+oJJn6zd2lfEP58nNKuU4M/atxZrnRaR
	 uD7iDgDFTEG4Y5lCeknBxpBWFJFI86Da88o3gu4Ph16hx0Zdyl1lZQ0wjV9oWzD70Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HCCChxQA;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E6E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HCCChxQA
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213fddb596so105882046d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796229449; x=1796834249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=HCCChxQAefcCl64Dr2yPy3aR0YhyW7NAuvcgQKp3Ac+zJ97qWHOTgczMfu1wyaKiLs
         PEigwVsCpqLROFlVanNan17fVJST05/dUVtEUtxU2NIGS+UYtJur/yp5bK2U2TvI+8Pk
         6YAeCuTKkt/qsqTtUZjTY9KusV2Ukaz/wHRQ6gH8DjXHL2UOqbq3L7+NxEzUhfKkWY6h
         PYxv4QjiHCs5Fk2O2cs8GgfQw3hIfnuwyZsVOMLJVzDYmIyMwp8ZLSQLiY6PeeaOvREV
         nLJMh5lEt7P/vo0RadmAf/mWpi9tHIX8h3785rEa7bHI+oSU8ysjpqsoy1pnXb682uXD
         n4Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229449; x=1796834249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=fplvtbiBEu1KnUD2odNV7v4YiCqd6HAU51HEEVWr/0cifm3zN/4FFcaVGmxK5c7sCb
         ne6vXGI+k2B2o2AqfN7iRpSFUxuBksVpASxfO8BCE+e276y9ZjPhXzn0lXtv9/LCemUQ
         rqEOzsI5/l2jgEYVfCn/DZtqaXgPKSDCvCuyWpfJkv5gIxet2Q2AR/iimkoapXwx80qV
         ZfXeKNsAXwr7qgsiJXrAGUoEphoKmqQgryzTitBC9nd7xp2fPWGQDWiLpOSZSjIc3pdw
         5jqnC/KgbqN0iUM5G925Dwz6QvpTDerZfGSPNaDOphJfm8cWD1VfTmimA/Trr4n2HT5S
         uUQQ==
X-Forwarded-Encrypted: i=1; AL+hErGyDZyooihqq94oYYDf+ZERYgvJuuJtimwkcvWcWys3+3aEz/6cMHramOQ6g0z0T0ml51TH2DbK3V5wg8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qb/o2PcjMGR3qqu5Dzn2whAmtpBQajrasz/iY38fiKGDurkL/
	rYtMrU7qdf/YYB0OT0jwuZtjBaSgV9dx0SViENbmjrbclCqEIrq94x29Q/Bj7hTf2T0=
X-Gm-Gg: AZFdTZeW8eM8Fd1JjQo8oyTyrM5TT/Lapcm+sz41EnXmxzyUnrbEjMAJ01ZFmwDomHV
	Arem93ewbxZkI1M92LnEHsEVdylLvSSenSV3UnwgLPRmJRZGGozx7XckXApdN0WDVgi8Psi9gQA
	xmUuKgk0EaUa2qcLV2fQUd4iVtESsGjsCHenUWkvA5kYHAFNxxC3fXCLcVdSfyFuhkAj01gvc0R
	LyMSoCaGMw406+93GXNrFQO6Sg70d4UJEeSiZRTwt7B/1+eeh3+h6ZcZ774PLzFCErZRkDRvSTb
	R7xxWTdxeX61N3wwboLiZhf9X3u3MlGBySz+Bri5hRvv4zhYi5kEBKZrsQEB8JU2Gl5nmWPnh6F
	RZc/BEPjHq4xbztFk1hFup+Qukrf0K6YyOAd7XlWpclpPuvseKX8BLu3Ca8hoKdAXIkKvjTsbeV
	0pwdvJNz+CWc4YGk1mDjjpTKx5fBwvlpM4Xv/QMkNfJHTA/O7xAfdkBVoDLL3QdmqfGwawfRLnB
	Qo6/5b6Hrdxb2rq09x1nV1KqsmC3O145vyegq1JGcpdL+WZOOaqVu8dz0iACeDRHq1gDah6udI7
	PCaIIN9SJXkZSAXTMaoceHva4ImjLjty6J5CDNX9p8s0kAGFgB4UajRmfPcyMIJ+nyEkY8tEKB+
	O
X-Received: by 2002:a05:6214:1311:b0:91c:7b1c:2748 with SMTP id 6a1803df08f44-9213498a6cemr814935066d6.2.1796229449064;
        Wed, 02 Dec 2026 08:37:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213479655asm352791266d6.4.2026.12.02.08.37.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:37:28 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: requeue keep-alive work when a Keep Alive fails
Date: Wed,  2 Dec 2026 11:37:28 -0500
Message-ID: <20261202163728.48705-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

When a Keep Alive command completes with an error,
nvme_keep_alive_end_io() logs it and returns without requeueing
ctrl->ka_work, so no further Keep Alives are sent while the controller
stays LIVE. With a test-only nvmet change that failed one Keep Alive,
the target's keep-alive timer expired.

Requeue ka_work on the error path under the same LIVE/CONNECTING check
the success path uses.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: 038bd4cb6766 ("nvme: add keep-alive support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
This changes behavior: after a Keep Alive error in LIVE or CONNECTING,
Keep Alives now continue instead of stopping.

Tested on mainline 7.4.0-rc5 (19cc08c1a6a6) in arm64 QEMU with KASAN,
NVMe/TCP loopback to nvmet with keep_alive_tmo=6, using a test-only
nvmet change that fails one Keep Alive with Internal Error/DNR. Without
the patch no further Keep Alive was sent before the target's keep-alive
timer expired; with it the next Keep Alive arrived about 3 seconds later
and the controller stayed LIVE. No other status, transport or the
CONNECTING case was tested.

I found this issue running Quality Playbook with Claude Opus 5.5. The
fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me. A
reproducer is available on request.

 drivers/nvme/host/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..ca04ff0f437d 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1387,6 +1387,8 @@ static enum rq_end_io_ret nvme_keep_alive_end_io(struct request *rq,
 		dev_err(ctrl->device,
 			"failed nvme_keep_alive_end_io error=%d\n",
 				status);
+		if (state == NVME_CTRL_LIVE || state == NVME_CTRL_CONNECTING)
+			queue_delayed_work(nvme_wq, &ctrl->ka_work, delay);
 		return RQ_END_IO_NONE;
 	}
 
-- 
2.53.0

