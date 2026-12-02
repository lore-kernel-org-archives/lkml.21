Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244053;
	b=teICPC7s0rck6EmKqScp3nkZ2eQzsRdozd9AG9gK8nd6LRSYwGckJJWt5lF648WW8TWL
	 REj2+M8TuHjxKHKh3kbj9LWfXgtBHNx2uoQeER4eipVWDeMUalMhsi8QS2/Jd6BtW4BMB
	 w2hOOE3rKxcJFOK0FJa8kJMiWkU+OT5QIjOjdJ39iJs/ThlZyeifLDOjDRGdscoPxs6R+
	 m/hlVMbJ8ZDcYuw5YriCr9lFfxSqaaGpNQC1ktMyS3EZl+Ct5hoCEMEgRCZ1iubDCuET3
	 gTuSP1v/oxyBXrJLnv/HX8tezRKFN4h0Odk7w40AyM8IQFBrfTo/P6uzRGeP9ZqO0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
	b=gySfmrLAsfBnFZRhMWy8e1Y/9ZP5qFxDHM8KFMbJt6hzvVtVVFcpukooTgycnB2hvrA1
	 qa4hdvOrpFmK9GFiuljJjBr9hjMhv4l7GPcheS/x+vmAXmIgery1ERhZqwVFs4A3k/8Dt
	 SQFa3vDvMqyLOYQYxOWRi5RFnsdCY9W9gTgIrcugD6yMSDtAPOgVu+iA0gKBQi94pK6nx
	 tWh85/lGpwWoNt8aB/uZSz/WD6Qbwvw95gGZe8cORq1BAp/yPbLoM5eM6cTeekhNB/6GP
	 Wr/jlrTCcPYqqPZB8V+6bx8U0Fj6C95C0SY7mqH/QSuocQ3JuDvC0/J0pORK7//UrHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z+a5E0/v";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF2B606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF2B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a5E0/v
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso2004955e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244051; x=1796848851; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=Z+a5E0/v0azjVTKEj2gzng8Q31oHDWC1gnGiQE3QhsZCePaHqLdCyCM6cr20twjvD8
         YPMVF/YcsmjNZ20ninAmBrqDNyNxgSep42Gqpk1Xi391uBqwwmByTFj5IWta2S+C+Tu2
         a25ttfDb7nEJrOBliaUSFV9dF6V0DB0ZDWsO3EZe6BlhFh3D3DuiVxhyktM0yo4qPMVG
         /3oV7SoG1D5OQx2sSTHG3haZifxtnFtRz3kCXsODLmd9Y9MRG8J3gQHR67Q3lfg2ClFH
         0OReZqFi/j3DUpyN/Yn95KXkTPAiuqaSYM9GHFZRBBshwaBBfjULeni6knJ0HITB3+Ce
         NMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244051; x=1796848851;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=BKnqZIhZIbSjfWpGwqTkz2tSoAxCYcKkhd1J4RiSGB710vjGEp0MErolpRTnAVFSLC
         maN3977rVSjveZvvAlsGFP2b3Ny0NP6ZVfsLnQn2TsUH1nIn0Eba5Nkdpu8gkjLRfYQg
         kjqfAUzKqIW0wGVZD2DXU6pri0kltUsR6gUCApA+a6tLwGxBVz1azXon2uZcYPoa7Hnm
         CwJC5ccDrmFvODPWhFuNevXH2FYmKGfxBM1qa2TUIdRjiFJvNtK8GH9YVCYOIzw5OY29
         ccYNvFErCPXoCa8Nu0HyZA7LMyTUE5nS5P7VqTrfOzoUrqqUCf9UJKPo9MhMXdDRNZ+J
         tyNw==
X-Forwarded-Encrypted: i=1; AL+hErH6y+IerdGCTs2Xn6rBrjivHyp8bYsxuIF6bky/255J20YNUhczLoLgEUnDyPJuRN8ie2X9HOJ4eXUNBwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T7jm8jlX3r/jxi65XGECnw5bDzTB3hlFxrP53MBQsTVjKxS4L
	BuE85ecns8Ttbzr0nfbgHYw7TAnhGwp3T3vb3/kJMY+ILeh1P8WS9M82
X-Gm-Gg: AZFdTZdERUyUwPcYalEZ155hPnNCWntpiP8I1w3z6X/Ql4MzY5iAJE5MWyPbNPz10f1
	3Q+qeWUOR1JQVrr6KHdIknSYZEtrt0zxp7a/WHD2nxxU+Rfa7PhOLa9dKUhBHEB/taeXhVe+AHl
	+FcHOiWAaVDe9Z1G8DzBNQEQwZ9IwdrI+aZ2BxCfm943zszdg+jNEWK/Gh+SAsoCAJ2H7RREfZc
	Ihhmp1U4T9RFKRdkcYWgUbVyMcYhbPw9gGBQBPqLCs/PQfkpQLjkym6H6asI9sjQJzXpF/+cPCu
	trpVsNKja5MRxvS1C1YMuX3KiA8kS1hxD0ftOY8TccVhKhgPwaNmxOTIN/+rG+/ZixmEqIHk238
	LK/KTezoz/cPLjyN2E3wspZrtDLhy37jPft02Fn40G2HBASWEA8pwn8hkrPqe+v/pIRvT3/jflj
	WiWyJXESu7By6EJojeuNF4TFnDi3rI++gwzZmgG2JxePGjb9NqQEISctDs8oj/CGExro+GAMReM
	VWrATk7/M0DbHwlQ+mAMa3zY2eJQvHjNPDPuHxPFGIV+1sXoVDPceEYI7XhVwU0imw+Kb4j4evX
	2ZNToJgi8SW+NVG9eKrYUYm2Vpi7KuLEUFWPOPZNNzpajcfL/AG7kqog5aY=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr43140275e9.14.1796244051205;
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:50 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Subject: [PATCH v2 0/7] spi: spi-qpic-snand: use generic code from the
 'qpic_common' module
Date: Wed, 02 Dec 2026 21:40:35 +0100
Message-Id: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOS27DMAxEr2JwHRUi/amcVe9RZEFJdCIglhPJN
 loEvnsUp/suh+C8eQ/IkoJkOFYPSLKGHKZYAh0qcBeOZ1HBlwykqUNNRt1vwakcOXq1ZFFuGsc
 pqmGJbi7VrJAsmsF9MkoLhXJLMoSffeH79M5J7ksZmt9HsPzHCfOxQie9FaqdloZt5532g2HHx
 C11tmfxTd3qmuDFuoQ8T+l3l19xh+2eqPt/PVdUWqGYTqOQt6b5Oo8crh/lEU7btj0BCv9ASho
 BAAA=
X-Change-ID: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit cfae2182fa7b ("mtd: rawnand: qcom: move common code to the
'qpic_common' module"), the 'qpic_common' module provides several generic
functions which can be utilized from the 'spi-qpic-snand' driver instead
of the locally implemented code.

This series converts the driver to use the common code to reduce code
duplication.

In order to make review easier, there are separate patches for each
functions and another one for reusing the 'qcom_nandc_read_stats'
structure.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- rebase on tip of spi/for-7.5
- rework patch 2/7 to remove dependency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2', so the series
  can be applied without that specific change
- Link to v1: https://lore.kernel.org/r/20261109-qpic-snand-use-common-functions-v1-0-1e8601e2db84@gmail.com

---
Gabor Juhos (7):
      spi: spi-qpic-snand: use the common qcom_nandc_check_flash_errors() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_read() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_cw_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_first() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_last() function
      spi: spi-qpic-snand: use the common 'qcom_nandc_read_stats' structure

 drivers/spi/spi-qpic-snand.c | 137 ++++++++-----------------------------------
 1 file changed, 24 insertions(+), 113 deletions(-)
---
base-commit: 1ce9be23c0e4ab6dc0df8aca2a526b9aed435032
change-id: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

