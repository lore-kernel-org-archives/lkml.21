Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324283;
	b=A5F9gS/1mIZgX2jM8lfUY+14ublxYZa+UFF2sDirWK1BDn+5ULO2QXZiw4iRllDio09B
	 yTsdFoogNJWlMMcePwTqD7RdiFzBuaBZARa18F3MDDQFsRWCl6pi5oLGH3qETix62imTL
	 3zrSUGmOqJMT1AcQ1HC8TV5iGvkXlG/ACMDBIVE2fKWyZg4zaj3uwwxv0zYeyOGRi13es
	 NzE3Nxenp2JcNqA12ouylKFpntIYu+FoQcnam9vtvzI4z0pOAekCK3I7yKmK694pX+756
	 JWWGZBiFyvYc6zTm+QV9d2uxelHIkUgjV89cS2VsBWnA1x0RCegSq2ozUV+Sr3xCqqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
	b=2+ejMiCTMXQ0LUDP+47lDMeazrJ0VlKFVcUlSU9y9GNxsrrjUZvipRkdgZH0i6EJmZH/
	 tzRwCLyGjtUYMZYzYsNeTf9F/uyelAW1N/87BPsUHsITVMHGvZWEQR40M08+xi7NNW99g
	 /2SFWfCttKGXcJevJU+Vcm7/kOzMmL3goC/zDUpa6MlNeUzbxAX9d4V7QXWTMOt3jr825
	 Wc0Kh7vJfjQJY5jXe0L4nyo7CI2PKDoJT6TO5D+smOyAJetumIb3d96wqak6vwl36AejC
	 nCd5KJqvMRwXnWEuSIJrJRAT2NxF8qe/erBWbJNsg1hJjLgkVixoOYfJ59U2/DTleyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CugnYa/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094C3606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094C3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugnYa/2
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4f14642adb4so109102b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:58:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324282; cv=none;
        d=google.com; s=arc-20260327;
        b=np7xpMi10U8zMMISgMGeSZ60dlaOYsO+PlTRyNTXIhFPvGfEF3u2/xJbXMVXuXpHbG
         H5J+jXCSP7sGWkCzEyHEU816NV6fVjvuVmCrP0EjQDUKAEmAM9YpS5gsFcEnm+7CCNDQ
         O+22Q+3wfXE/5pwoEcPyqMRbhZqYeMieZXbo4SDU4lQsCpfsSA+rYj+K60CvToIWZHDl
         Ox083/G+CR/wp9wG+1nbBpbA1uQ8tIJD+WJfAouXq99SQt+fmj5wtBE4mH9yCeENHv1N
         lgXiM7NRq9dYFzpAYyCxacDvX2Ekqp3xIDI5VFhtvX76TfHRXPNpJ6fXIbCa5JKwxTvX
         IbVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        fh=IxD4t9Fxjyew1Z1vzSwhqNZ394I+sh4shojBEEP9Mck=;
        b=gZs7v0Cvd81tW2AfY28KJbgsOgoTLOaEOmfnoo7VsSX1soJ3IIbL91QFWeZfFQ2IB2
         JNXAhS0QssCMUIJDPoIj43bBeP2GSwqNlh8M+jMhLozCUyntJ/3ALlWkrrPq709Yk4+2
         UiaSTtfCF0UaZ1m9cf7ideyIsGms8/IEy4/prEgppF4DdEf+ebbcGSnl20RQrMDOycpL
         cFqbijQVSMOh7H6W1RZa1u7pCc+fqHqRoJV1s9MPW5izKZgRzPqR1iVrSNl1cF2bTph6
         z6ZFIBj+hs7KGRNbmZCZzGjJ9H4R3sjpxWO8MUA5pB7VONspXyRGdVAn9pHvwez1g1qP
         z2DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324282; x=1796929082; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=CugnYa/2XxNmG7D+P+thE0O07IA868pr4qp8mD/N3RL+zR73DX/gIERhe7JMQl9BI0
         A+7rMDNn91Lb66j8uxodMvCX07NrZAA7iDv1hNn5d+wfJGiIQBvGL6nhTJQZohIQNP+f
         USaG9c9rkqHJO1JvEdq5+RSQAbwL61aaxxFiSieSUYeRfkn/nZJ1eYhOynzOHEweDOrh
         ydMK6k5pnkHXoHd1bstM6tRQjdLfpdysuhxgGc1XTa8PrSbbvWlhVC6z44QaFrswAUBb
         FUPBBmMJhKP7Gxraw4sJnU7YPoyQy+GaodNWnrtdwRnYDUNqUc7En+02h9EYNSNpAo/4
         ypsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324282; x=1796929082;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=X799Ksabip7r3K31sZ1QQJ6D9Q74gm3eT0L4u6vOJfBPUSXFZdpgrrEMUouGDTzSXN
         r6qOP/SXf8wM4z9bN6/g/TKb3J6zcPEFBYsFlwRKARkBVWrEm5j8hjlnhSDq76a95k44
         BCssbfzfa98E7CSsM/Oz13NrnOU4AoFqFEvxwitL3fIZqrwJ0VLGnPSAi3Y0nV8Eftn3
         2jOJwogIAo9WH1RDnzGuYOAjZds6/T2zUjdfa3jOaiALA9380D+/cjvZ6YirgVJLU0Oq
         GxYS+zuAy6+IoDAzBBnYy+0lxZYeH36HoMmmcZ6ayEgqFAWJmyUzzPvu8DggkdFYTZgR
         SWZQ==
X-Forwarded-Encrypted: i=1; AL+hErHZWt3IoA4VX9x1iWHHKeGqBOojxKpsd1T8xOfzLLO9QHhnhIChhoRNgV5vga6pokPdor9ilLFK0JgRqi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9amlAk+3lMKwgmX3DKk+7BfYTOCAh2ilwJtwMi3JbWbTuakN/8
	bsbdV5GtMuAQeiDeWpoRDRF0zEqnCbtXf6uoeQTthRhxAjxgLm5luoGxjFa4Ruh3LmoueqkpmW7
	9IjBrkRsdcB/+eWgxheP5VIgKDSBqcQw=
X-Gm-Gg: AZFdTZecA8IaJOH+6zRZH7rDGD+MTPe96SJ3G2iFCR3cnaQblwwWALBi5SeeaT0w7XA
	SxSMXj88wKrLD9/+xKyX4UySORvYLitQMcE1x+Lpi6Zto4yQPMBB+DIqVWRaI2rX0sbYCZqOvH3
	CpMcWBeI32kD5ziSzHtdkM4rP5Yw9Ej7vX7fGO1JpIWvhiyw2CnS8abBtmywieHN0xZHCWcBVWQ
	mtsuk1yWN6qv9N9JEreHFK1OuDbHbES4wJ1D7iLHYImi2IkZJQ16CpIZD121ZUVWJY4HePHOzkJ
	lwIp2EmidRYZZqhBXe1wUBUVLIt1nxqvtcaj74vkKRwUtElAb0p3OoF7kjxJfSDxQm3MFslPv0S
	1q/UHy9GUFvVxNkoIhZz2MHjOBZuO9+WyeobuLzW8E54SJlbesKe1KMOf5nhmLg4W/Q==
X-Received: by 2002:a05:6808:4fd3:b0:564:30ff:6cca with SMTP id
 5614622812f47-57a0c9c7e91mr53715425b6e.60.1796324282017; Thu, 03 Dec 2026
 10:58:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 10:58:01 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Thu, 3 Dec 2026 10:58:01 -0800
X-Gm-Features: Aa3M54rFaCNeaNJ8zrXOCnsFXAmTnbwpSnc0rqHpMIp0K8DHSmNDzxFYMYPAxBE
Message-ID: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
Subject: [PATCH v4 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These patches distinguish a failed EC UCSI_REG_READ (0xd3) from a
successful read with an empty update mask, and move the connector
fallback out of the EC IRQ notifier so a later USB event can run.

Changes since v3:
- Remove redundant runtime count/mask checks and an unrelated rename.
- Explain when an empty USB event requires a zero PAN acknowledgment.
- Regenerate and apply both patches against the stated usb-next base.

Patch 1 supersedes the PAN ACK patch (2/2) in the earlier platform
series [1]; please do not apply that older patch. Its short I2C transfer
patch (1/2) remains independent and applies with this series.

Both commits cross-built as an arm64 Image and modules. Host tests cover
EC read failures, empty and matching updates, per-port fallbacks and the
PAN ACK bytes, also with the short-transfer fix. This revision has not
been tested on hardware.

OpenAI Codex assisted with source review, tests and drafting.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +--
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 135 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 89 insertions(+), 66 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
