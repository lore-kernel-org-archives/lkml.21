Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195297;
	b=HtHHUMgG1Iy2UvwoCbbXzazV+ckNMVa/zgN+uCcFwjshP469vpow/i+Q0KdSTroDLswc
	 B+B+sKJOfEyfvTF3N5HcYGPDT3oyZJrWJvc8Eue1PtuQjnyzLEC5HEOAbICbaGYVxZMQj
	 MDX1B1tuwCeSLO1vLbqM8kpi19niZRpWOvMBhZH1RejqdMxYjuXULecNn44z12soE+FDL
	 HAH/ak6JnfgcmlH1Mbffqok8uiNx7ifoizjhtCtwMZVuAHWn+afiCboIYoFao01LHntdg
	 sqUrsFnu0fITs/FgTN5d1/chhJUjfje8+BvhtuSHLuB2ejuEe3eSiPTuUuecy9cjVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
	b=XyothrP3AbDZSnwt9bU+TsYPGiNkLlyo+1zjH3f51gHnC0D7jFzKK1nvOHkHLllZ6ueb
	 40812ohfDDY5o/M2r7sM0ry2JeDvC/zjeT4quTOchtimp6NZAZozV9/LG0bVyRhijdCZh
	 uizRfb68qrmHTNz6EDbbcCMNdJd7RGskt51+wks1BTDgywi2I4DL/DA+7H4i/UC0UdgRk
	 QKogW3sYXvoMP+Lq5kDWi9Th0/zU6cfRWLg5YtEJQxvjdWbBOYy52Mib8hwes2uXivRsM
	 3lLdAhhYHso3HvFtM6fidI2T3h5kJeEsDy/gmQqsLjOOBdoEOEorcCipa4WAIui0+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10546606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10546606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2158763f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195295; x=1798800095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=jZ7VsK4uO6qxLe6bTqnKuHFQld5ZbMckfqtLDZ3lYfQgUNOEI+F+nE93koYICh9xNC
         yxpoYeqrZzNZkhZ1fJTRCLn5zQSrd3/Yp+t/KKwQ4b6ioa8tapSwjw4u0S0LTICQpBgp
         nZqz+Y0cCfVJkYJhJpUw+ZZRWt/lrpYLudZfiFOhClnoDGfTz8dSnxEWp0VNU75gFEFv
         yU/SoLU9bQiMPNq9EyvQ0LLLKABjsV9uvcoK0iLY27FVELDi98aAXPbU8wgjMbkriFus
         I338u5Zzujy5PesHrzKCKRfQRRSEmEBd+i1Z6J6Nz7pjyiUuYrTbc1liUhsgslCSvm5/
         2GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195295; x=1798800095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=nngbN3p2p/0TkLlG2mFO0aurQxh++kS8mTrM3ipnZ+KaSJ5OR60WtH8dYTJy8w/dTt
         DoVjz6h2hnbIaV0GyUxix7nuV5b4Auwjm9BwpIOMBpKSkIvijL7cET2uSbQNBW5WCBVp
         gWV4sSYzJfxlMnr//6JrFGymjc/bjMCt2FBCmKjlMoB9QMQ2xWKigF5nzGCRSBSFbAe9
         aHWaLtoYGhHn8Y6Kppzlj7OhnU3rcNVSqHu3MZNJWSoQPy1NmZsBTIZ9rr1+dyErjS2F
         MC9fkzNGgMoHu2dPyObweppyWVTVlMmA8ANPOYAOjZ0FWyck8QifR0+SKucp7u8dy2Yn
         OxgA==
X-Forwarded-Encrypted: i=1; AL+hErEuRzdEjkN2mKwPxkSTv7Wrol6Yrx1CUO/FqufNPrDqOp3eprEC/g7l0GsH5dREJzt/HeD7Vf71L/htLiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC75HtvZ6rqcM5C6DQGGmnkiVyBF+V0ebRqXc7xkmpUN+P7xms
	EOZjvwuH7HTGGXbdirKN+wllo0q9br60tWV8X6V/3lWf4z/VAOLlS3LT
X-Gm-Gg: AZFdTZds7DnSYDAIoOR2TwIOrw+HBQYEi38e2ZwlWlurMAcb53djAykQF0cTlxxpk3p
	M/62TInKJk/IMouSZzt3DUoOjd4TayawKTwF7anOIeCwiKRrEC7u1I9MfKShiu8VlXQhvDEHKY+
	7HRpXPDhx6CtqkWsvIoXcix3fQ2qBgBssnznQkABfo5Ko8nFd+dvZ0bWldEPtY4TQjEAkL5vAjq
	W8ythJd96uKH0ov+pfusGvodmZCTDs26fr18qb7QcMNkYDofxPzQtYMD0Gj230Yl1BmjBekGUWH
	D0Asd5NkS2OtqYcXJlIfa+L1jokJPaWOAf96omyQimR/yxvcuuFfJSKFgEl5mcLkbdxongfN1/z
	XmBZEO1F28Qe8J7+cr6YjDU35YKqRIBSuVZh7pC/RycW7a5qG38E78ypr3SsplFKYfjEvFNydMv
	uIiUK5Y63zs49SxWpVyyZRDYf0olPNiHa9eRIMR4wwySO6/HVrepnmaYm0ZERMs5/gLqWIL6o9n
	uZxTjDsgXUjtHsJ7cxjo7T2+i7LxDTV8z8j6gkL4AvMmazfzLrgDtp18RD8m0T3V8WvdQNzIY91
	jXEGLaZOI52b8Dk6Zp3ED16sSUUFM1ed3JnJCBB7BbXYNnQ++N5ubfsVj0qfkwaH11gg4K+guPq
	tmw==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr200767375e9.24.1798195295167;
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:34 -0800 (PST)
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
Subject: [PATCH v7 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Fri, 25 Dec 2026 11:41:31 +0100
Message-ID: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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

v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 75 +++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 18 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

