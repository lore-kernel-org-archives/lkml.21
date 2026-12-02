Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230186;
	b=S5jN/Cf9D16TCCRD9tN8xBb4RSoLAWFBoW4RgZJ09HY5hzTCYaiPhWhPEbDkV2RZBEDU
	 lr57/G3ilXN7mqaL3VbPOS2E201IZMkMTolr8G4hOxFDJbP0CwVwUgJfGeNlFm63hgZLK
	 DMnVt1bCZ4I9LDzqfiZ5hwwEeKzOf6yZU9EXXcGIvu5MOfANvI6ChyomexTrMjHtHtkG7
	 kSkl3GePf4jmYT/zLGBlOaX9R7fHIBBCy5PwPDyK+tqav6gL/JdPH14mtlx2rkc+EihLM
	 amPVBKIwwJTzM7TxbFmeLtzahn3p9+qBLPiOed31xdnX0OYw/Zbh+ccdYHUuSkxRd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
	b=bpaF3ZneD3Mw6gTkg+D3PKXt9RPNnnQOmxIpZXL+G6oUIYDyA/j7jQTPHl9OAGuFrz4b
	 1rmwyIragSQGRm8vmDevbF65Qyrlzo3GxSh1denxv1OQuKUedhunmNrHlfi5qv6wBd+se
	 E87yE8DuD1YIedh72svwnuLqYoS4LA+rA5VMQ8h2uYUS6ny/kitmIB/AnLjjlUwIaJEUO
	 FvKReGAFknzmrOo3MatBC9NoM0MYkJrQgjOZRzYyCvWlS1aNL2X8LtOLDohBnYv4A0Cep
	 +NuI8oGPBOR6Qo5LuZ6xIpTJkwfPlEl8Z99vY4POZLWo17tZ8wZbVNSSM7u0afT/sRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gb9XVoFF;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64022606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64022606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gb9XVoFF
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c35262674so96859481cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230185; x=1796834985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=Gb9XVoFF+HYQsuxNdamLaga6VTCsQibaRz1TTZaTSfYSA81sPDiEOaKY60L/l6r5L0
         C4mg0X0Wv1avXUS91gkbNsUg5HfDLiNzBUZAXpjc2c3qIWVFf1GxKOEMG4ohYQ2qH6Ef
         1X05uUZ7V3Z+0LDUscn18vhcZ+djEhn1a+hANbBxQoO0Q8WG2S5fGum4PfOp5zAaneB2
         V6a68XGa5NaWbObhwkqnxi9iLISYPFMfubj9kaapAa9KsOo55vg1g7curcDZlUxykH+F
         GVVWjKTa5JVybID9nEsLl76qFan/GbmpAhher1lxxULEiMowVYxX3RSDMAXz6vak63Ay
         diuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230185; x=1796834985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0phsNQL5zcmFB9YR/65goZcJG40tqW7hkyprRwQ40g=;
        b=QBaM2fWB9+3HdU94RlLUVaRZw80vk0QkRxkroUhYpFtKjUzvzTL6FP5u1fBbkeIKRr
         yrrNO9i8qZpo9PGuEHxMu9gW7STevl8E3RZ7xQD44e+hYvy2tvIF0Ox1RPPlsYK2bxYT
         w1tn59M0Rq1d8D2nK1spNl3QizGV2iJZSdqxKPxboynyzMvqJY5YYScXeXjh1xlQFqWs
         Tc0nJyzrhgVIrEcUszaSpiDtGRrnIYjEbzP71u0xMsZNRTAclgSEasrN2jwLP1wyNQKS
         xpJxau97pDlSGYvoK9MmcWBGxqUKzXIBTOXedS7K6Lt39JzdVoRf+JghzXzH6b7GaLhl
         Rybg==
X-Forwarded-Encrypted: i=1; AL+hErHraZk2pdZ8mGrZZ0RDjM3BWJbwhuUUTekSs88DSLNcdl1LoL8VQk5Ps4f3S52Aqo+IWURqmyN8naX5dr4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WOuvMjdheBylSRoaWTPQP5Xrd0S0Fi7y/p1/pSQCqru1pzG4X
	bLBAs3Lbml8VHz/NQPDXb/2NxPsD9VW6zFUKtcUAUIrGMnYVPdG+JfDldqnh7ihcWF/flRdpC1T
	KafbSXsE=
X-Gm-Gg: AZFdTZdO32VcCu3lCrcwqI/nyIv7pGV7tJNXzIsMZOj46Y71CeDTJ+z7XkKR+CHH8mR
	8yae+fBeeEA736qJGfCrjfBU2zDozPqRvpbPc1FCMI3ZTV/RjX8yjvixCgp21y5H0dSdHVm6GAc
	6H2Luu0dY7rpNjCnXn2nnEx5JrsqxPSPEImQGAvwB6encx9yqwR9wheIwGTn/uh9ht+xjbDey+m
	gLrlHdA3pRwjjkUBgsf/AgHMqyxEwQZ29IgQjCgM5AXT4LYey+5AlPSKz0pxQu53qKU1kX4zKhC
	dEqci/AytP2E+lk+lOjdfeEnRKUABSacauVHBFb6FfaMf1RuQ3mvB4gLLYzuXRpzlXavzd9MBvs
	V9hDYBmG/s1RRVZADY/mB/SUs6ZH80T3kQdxKEl8Z99WdLQChem9JEPef8Y3KxWExKIrXpapMBk
	CdA+t6OUclK7wNvyB0lc6oK2qolDY2huYvVyXc7kS/pL0XO5PIgs+7QEb1Q0uGVyXNkHAZPgwGV
	aoFkl7X+O2KgALu8UmqhFEsNSf/Vo/F73pdohR+Plt62VlTGSfxNPbUeesovBLsBBKdx8jhdhas
	TkwYaIcHy+QXn5uliyiAWiz378ccOuqPXaWGcslc9HEyH5C6bYi8dw02a53yTuj61J2Zzyr5uGv
	0
X-Received: by 2002:a05:622a:2512:b0:536:3600:f0af with SMTP id d75a77b69052e-55d7688dc30mr782573221cf.7.1796230185142;
        Wed, 02 Dec 2026 08:49:45 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm341248071cf.9.2026.12.02.08.49.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:44 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: requeue keep-alive work when a Keep Alive fails
Date: Wed,  2 Dec 2026 11:49:44 -0500
Message-ID: <20261202164944.49770-1-bugs@stellman-greene.com>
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

