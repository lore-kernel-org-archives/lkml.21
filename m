Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488821;
	b=G3qemYmMnq0ydd1GjgoeuekrzqoMAnyMVLErAkHCcB+TD1AS8oZgSk0tciEwYI4z/q4p
	 TgHNOSsdwU7c+3+01jlJX6ckaEmqp1dWsRHDJtbEZ1Z4au8odqpboSo6ebKkmZvOXhbKt
	 RFhoMByaPQ4tzOeySVbB9dOwfZ0dZOBJeajypxKFrJ+H1LJ0JJnMc4zBcRkknHUbDRb90
	 wWw5DwQL8hAfENeIWpsYRtcHjK9DxeO2UPn+6vYdYLYdD12s/1ED5BuTau98fzdijBSC4
	 dsFBoi1vUCu1q4UayyN+o0o01F66LWQV3/sZFBTyqOdGs796s+8D+74pm80JL4oPQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Smj3cbKu8nTNr0M9sV6RI2gXfrVx8DmXzBNarGI7Oqs=;
	b=XFUqUwPNtxg0rZK2dY0sZ2owHYr8a2vawJq820foT0ADRnYZE2UcCzmHzwjMlRwXTP46
	 /yWkw5U8ne5HvvHa4xLTs/BWTWwqgma2+oiwT5SLFxnrjJ0wsa/VQ/u260rZV6j9eFNnS
	 oYrPULBVpOMyGP/Xiehb6XaIvjkqoWMIk0rApKfmgRUvMjB8Cg6vMGvnII8OBOQslHOmY
	 aoD3E5ju//uAEv5nU8QWg+ACVI7cEwq2YUZzyexI6BOawjrikmF5EZYUGyu09Z4pTbsyO
	 fpG3HO3FparbE57SxCwNo1JY78hqrbeehInO5fxiEgO1yYpGRI92n5HCiSrQ+ZnsfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6YnkMie;
	arc=none smtp.remote-ip=74.125.224.71
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25889606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25889606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6YnkMie
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680bc51760aso654136d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488820; x=1798093620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Smj3cbKu8nTNr0M9sV6RI2gXfrVx8DmXzBNarGI7Oqs=;
        b=O6YnkMie8/eTwiLl7flpkweqKP1ElLgPJ8e/hSx3ebyvzgSKA3bAr7go1bqyefUOOI
         QwOvs9CuiLlyvQ+8Iv0Dwr+IRFsVT0yHHlQEvFhOHWhd7pLgdcn5xe2n+/XAU8nlMUw3
         7vgGCkhSxiPfijvCrPgooJ3cJxOuZgzaGP5zsiRBmFyIgjsjzwzRRdnrHsMJ9AYdPQrp
         N3Klrd/szLe6n8k26AUFulAREAD/myjELSgV3u1UoH3BCkbv7cc6IcRxUZx+38ErVS0/
         eGrBpVvDxAIRE6nCLqBMR3dhEYDvP3GXnxlkaEUZjgqTWsfCnmAju3Wph+mY1EfStMIZ
         6a5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488820; x=1798093620;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smj3cbKu8nTNr0M9sV6RI2gXfrVx8DmXzBNarGI7Oqs=;
        b=z0CqFKGD6Rym7WsEQIwlcv+mUictOM7c+qwXx/Ki0zNk0XahiwVzdB4/SjF0DZ971c
         zSMd4yYQ0eDFazZgu5pZ4nC+e/zq4fTayMrl6VUvitiJwdh6HCeddk7Y8+hbK0DZ8To9
         G96b6NzqeUvCI9244GSe/Gd5LHY3O8m2YVCRgtWFp5NELjE5cN69Xa43uWX2eRyfcve8
         TAevteslmDBa7QzCQpwWqAhuYtWedohkFWjZ+k3hsNbnjJGNeV/h7dOdVWZLCsDmVOhb
         owyALLyVzHTvn9SMIoo2CfNxy4+NsLJpfMs/StNBCpZCITzF2o8SjnjJBl+fnDmnkdyY
         vmoQ==
X-Forwarded-Encrypted: i=1; AL+hErFyyIOTyLiYmpj0QcqPtKUyP3mrXXlllvL+Qh4ZGZEBaI52+Gid1oeuUovv3IcLMrg1czyMp9iesJts0yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7+9Crxg4DSzUQG00qFckxtKk9NXo6QUbDGVkt/zL2aNDThFyZ
	OSd8HOTmq+zrRWYEP7xSAYnYCVcS/v2/igZdbRqw2RVLBs70s2NEVYU/umh+CLYUtbVgD2ebwnD
	MwwkrXrxR/o3L1b3MfOHt3Q==
X-Received: from yxwl15.prod.google.com ([2002:a53:ad0f:0:b0:680:9b24:57e])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:1382:b0:680:57fb:6096 with SMTP id 956f58d0204a3-680bd5bf06cmr287994d50.81.1797488819799;
 Wed, 16 Dec 2026 22:26:59 -0800 (PST)
Date: Thu, 17 Dec 2026 06:26:48 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217062650.2954177-1-madhavadas@google.com>
Subject: [PATCH v2 0/2] usb: typec: ucsi: Handle composite error masks and
 retry -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series improves UCSI error handling and transient CC
communication error recovery in drivers/usb/typec/ucsi/ucsi.c:

1. Handle GET_ERROR_STATUS Error Information as a 16-bit bitmask rather
   than a single scalar value in ucsi_read_error(), so composite error
   codes reported by a PPM (such as UCSI_ERROR_OVERCURRENT |
   UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90) log each active condition,
   return the appropriate errno (-ECOMM), and log zero/unknown error
   bits at the end instead of falling through to "unknown error" and
   -EIO.
2. Retry partner polling tasks in ucsi_poll_worker() when a callback
   fails with -ECOMM, capped at UCSI_ECOMM_RETRIES (3) and paced with at
   least HZ delay to bound lock contention on persistent errors. Also
   preserve cached connector state across failed reads via temporary
   buffers in ucsi_get_connector_status(), ucsi_get_src_pdos(), and
   ucsi_check_connector_capability(), defer publishing 0 alternate modes
   until no ucsi_check_altmodes() retries remain, allow
   ucsi_register_partner_pdos() and ucsi_check_cable() to cleanly retry
   partial failures, and suppress dev_err() for -ECOMM alongside
   -ETIMEDOUT in ucsi_read_pdos() and ucsi_check_altmodes().

Changes in v2:
- Patch 1: Unchanged.
- Patch 2: In ucsi_register_partner_pdos(), resume per step from
  whichever pointer (!con->partner_pd, !con->partner_source_caps,
  !con->partner_sink_caps) is still NULL instead of calling
  ucsi_unregister_partner_pdos() on error, so valid source capabilities
  on source-only PD partners are preserved if querying sink PDOs fails.
- Link to v1: https://lore.kernel.org/linux-usb/20261217055646.2906771-1-madhavadas@google.com/

Testing and tooling notes:
- Verified with scripts/checkpatch.pl --strict and W=1 compilation of
  drivers/usb/typec/ucsi/ucsi.o.
- Drafted with AI coding assistance (Google Gemini) for patch
  implementation, changelog drafting, and build/checkpatch verification.

Madhavadas Pottekkat (2):
  usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
  usb: typec: ucsi: Retry partner tasks on -ECOMM

 drivers/usb/typec/ucsi/ucsi.c | 222 ++++++++++++++++++++++------------
 1 file changed, 147 insertions(+), 75 deletions(-)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

