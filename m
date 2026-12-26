Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302157;
	b=w2GVzRWsYBMhcvv1k7Lq6Pq6gMbuz26mirmN4E4RNJh5lm6TPtfL8XJUSmTagdrKfiSO
	 WFBrEu+nUqZsLnIlGQcxDIHrZnR6PPwydHsrHpqNj4pItkr097biVeujPLLWgezN36k89
	 sWCb5m56jd2jmh1GhWpO0005fBiOcjzyfayU5+QSWaDJk5XJKjqj+pi5UJgbzJFxEwEHb
	 rqxbYqBBW3xugxX9oQmL3n7WjyxSzB9CkxSBxroDBtV1If/8zHCPsmFfXBzErMMPR85YA
	 42mW97+jHRYIPMR4+iyK4lsP6+SAgi8uJRJUBU77D9+LgsREXDLAb1cAM1po1VG78vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
	b=nH4wgUUMBugP2+DNYAKX87A0SjU1ll0tWI/B8UTfpiGu9yZx3FbowsyXGsicboQdkeuw
	 5UCFOYmi8SYlCllaxulkUYeJRaRcITNs1Z3yWl/MuIeVNqetK8FYDioHxO0UnZOXJAAg+
	 pOxMSpX7AKoyK4mfalDMNMMcjTH+Iz2gqEOFlkqX3GIgHyGsHCYfgeABak9RqA41p02J4
	 kInbjQEL8WLLHVo8RsuZ3KT8VTOYld8h7N5hlpijpGgz7M0CCJvykTDCRCCTwoX4LhPNJ
	 oCChY7LwWq2A4ZEfme9cW6QohDf9893ncfL0QQAfsuY3peg/CxEUk4qT727Sr/MV01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24140606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24140606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso38355925e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302154; x=1798906954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=MZd5ZNnjSnghZkIHIQsgqwoqsXWK/bFjd9pznDuJnAeHOug7pGshyA6MFealYBzNZI
         RaxOpbf8Sr9EJKkdPEFiUfIb8PBEM1KgrCB+hkdmRhbEb4FbF7J1IMVateHvT35MTSOT
         gHF4CcDSzWNd4QqY6n+cbs4JBHsZYhmrGfBiJo3cxIB1rIRtSt8kPwlMKXkxhVW4TSTV
         C53/nP0PpwDe4bcHotkg7uJYqEhKqn+GFe6+NulsdauHiAPkgf7QxV2fkbCI6KbymUip
         A2ZPp/OcPBKp4IigsyZSL2Pgk6DqL35flJ3kwMP5ei5ue0yIpLSqLZVl8afEaEPS2Xpg
         XSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302154; x=1798906954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=Xu8skU2DxkG1O4yBKi2SQAkhJKQeqiBKistCCH6APwtc3TSomWQyuDubsSBlHedeLO
         9n6wFzPuVlibPlfJgqIbgNJ7EwRvXKJ4n8DngKqaHslbrSgEZBXbK51xupqDjp9CRNmU
         8rBOcXPkUzg2+oPaX7BS+A19OXWX88Rvp+6RGFKIOLCObj/vhniPaRRNGxZ1sXzexEcW
         aieY1HXPi4PO2Lpn5C1PuZe2hySnEQI4HQOkNydtEyn9mytVy5ZsvG6RtsKLy2Zoj5DL
         Js++kYRihaufUBZxM0i04MwbC1OHay/Ofc2xkBN46VbBqSx8d4MZ/vwtYRLH5PfbZCE1
         aRuQ==
X-Forwarded-Encrypted: i=1; AL+hErGIykZO4sxTmQ+tQwdVy4/iNaUwf95UqXr5sMHpyw2f7O8oV2aEngHPdXp108KcrmzAyOrrEmJomWH1B6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0phd8yWlj14HYa+PdUd/JcoJgstuPQwv083+WiZ2gkTJl/i5j
	ZBI2uCXM5r/DuEynBjpRG43NB93flkOS32+sRDkb4TD7MPQEsA7FVoZx
X-Gm-Gg: AZFdTZc7+MjX9tyofBxvSDBnEY5j836xRuRzEIwPsm4yX3f5XZqWY493l5NEZ778C29
	P+6dwljPE79GX9lf3uab9+DWoBzqF+3EBUUh4ARVOtm2UKYIsqVl4eU980d16R/iqBj3q7vyHbO
	E3jFNkC9KqcMZ4FnqlvvvoF9flGd4LMTptbD1CpBurpI6R9VBx9FAc3LvZpDVHWWLcwWo765IQo
	FDNEbWR60XBAxjVK8dzd6zopxxD+7qCae4bdhCGVjcoqxeBJHGVs8dng6qcZj1RY7RuDBrn6z1o
	9ksX4U/66VCFq4K5RKSaQdztkODxeqI2qSmnBgmxh+Irnn7z9gM25nKhTStqhdDpKEO/k6nu8Zq
	yqq9/QUcgy6FZZuQU8pZhxbTw9W4xkfUbvD6LYeQWk/hfV0/YBGj5xhblB0PVDDQNGJBkVIWfE3
	wvwpi5EGhHRfr/Skpg43cTTIzl870uq2+v/3AVp+i/SFW33Vhb2FL8MSclUHCekc69QO71JI+V7
	laH2kKvW3rKhZle97fmArc+OSJrz3KNqiKjRMPskQFicmtZPX+Mfjpexb9UP+soN7aNudU5WML/
	B2fg7sJuu9sVYC4l+ws4GGY49APefPhuiTeiPO5xDvuFFtVNJUXG03qw
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr180913675e9.7.1798302154281;
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:32 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v8 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat, 26 Dec 2026 17:22:29 +0100
Message-ID: <20261226162231.1483233-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

