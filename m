Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394503;
	b=HbThT8NzQkvhShTes27Pz0d3U3/GwqQt8W6caCTKjfcskQ+kxfvUP+WxHyqfvfP8IU+h
	 gij/3+e4ohvhJ96rTbZk8X9nKH2sohKcvjNJ4eFbx33KIoAccrobs8y/jnH8DBaAjPCo8
	 wwkVCfVoHRkJk0QFC06wJ909hGl6qeGiCCoXKOJlCxnP8fKOX7c994MnwcBd5aSeGn9et
	 kFBlhOhSbWsYHsGWAoyJYmzXzIBYpFR/ksDKBCIzSAujPWDQG/is7+frFI87JN3vlYv1N
	 rhZtqtKk6W/mAwjVLUbW8dIZCA2Y0oxg/UFgGBEHwLQrfq8Zjn1qkJyYe6MA/4TXOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
	b=y58fw7A2yJGdgDeZmuo0LOSpIKahhx3DxmiDH0wc4VLVSqJ9flqYvON5WUiSDa7//j1G
	 GN1aKn7K+FXpt7ivCGAQ4IGNi4pZjVXIvCJs3s4SaC0O9+lTbsXOPEWIbleWlidTFGa3B
	 It/vKHBNL71tNt6exCtVlBLGpuYV1+gZJ0lX+Nm6rDKmoU7xa2y+J/MdqcC0yeebtNagP
	 ftrgnhPNTy4BzMJhrYMFzQE/w+4mLB2YbQmElgTKQYXzOza8davv8pmck1S9ilNkOou72
	 vYeXnXlj5ZLmHs0Ga2ez+b7JyoZ+moHa8WWKUF1HDSFGmsCtqAchRKqa82BCBWDbH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6595606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6595606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1432609f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394501; x=1798999301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=aeOPWdicrv4C7LsRPeNHS/d4Q/hziSTC/iOb+w11MRKqBNmpwIBvOuh54glVWgI/2e
         /Jvkz4EYOXoS95uEBBEgCwlVMTlvNFwv49pHTKLJoFRNEiHDa126+MiC6bXZ6QB4wWV8
         NNc58VohNwow9QVd6gVTCZp9qYSfxL98XUzTXYi4yZzSfZ3P1lyWpzXv5ZdTdnNDmpq5
         vHtLsc3Di4dzxmAp9TLQwrsRg9xEN/bhDbuG4YFISnn3w9pF+6YGwUEwZ20Zih7UQ2Xn
         ooywhtvIyoWBEwOnpH3GfPxv6As5WpIF7Eyn22EI4+xwpSVTGvJmYOO5Lhub1o0WF6Jx
         9dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394501; x=1798999301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=Nzs8qfyFCZUwK0yIKXgdAzVphFL2lBPOru7vQwXIeghFjaS/fbkBIWrMih1I4LPwPj
         jzuRA/d+vAkGZEzy6oeKR8NjiNp2GR/2ha9jUt2K+5hCvtFAYgH7ROvTvTPIPRfQ88Fc
         BqulHgqTGChrzLq3/PpxVY3fAQFpZE4rOWqqnKhDok/KeCajt0+LXeqmnl3DAL+NnWzv
         g6KnB8/SNVlUksIHVbwa5YYO8+Okfl0F1juf7PRyM5jlYnG5RVD1wsS888W26x9lmjDG
         /aadnuNNASGBmHcfiB4z4YZKFSyJPeyZIOGVrkZw2lHvPw8ydeJknGDLeq2VvSOpeOgK
         MciQ==
X-Forwarded-Encrypted: i=1; AL+hErHT3LV3y9XhLHRAomQFrLdBKQdsAdQnPNfF7CiAMqbWrWvgSIrXLPnnpBAjBvrj5V6wzxn/3tNv94yBQyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFC9YuVPwwIWV8xgPgcsKoD5rYjqDtMCGTaOEYSawlsSFupOSo
	7y+0zNfLZKKNnImX5Lis4AzP2SbQTKd9lwejcP+YieQhKT1LtSE+CWws
X-Gm-Gg: AZFdTZcVf+ZA/2t/ydq8+pKaGBWjklnQuGyDpaFrCApTM7DbgA77WzTkr/1joN+3Yqx
	rUVmeeOou5/a7ThO14I44IB1+H3JmdgLVyv/Y1BL2nAe42eMC50AjuKXKZKCAWq+ZYo3aXvca6I
	J/hBY4eT1ZRTOXGm9bR4zwWV3TBnGQ6CbK/A5r/28oOF+fub4msQcC3+1zp7IFx23BpcMvuc3/Q
	rIgxzT5gg7JduaKEr0USflSH5OVI8p+XYTCvcI6QwYVSrD2RD6sePPwRF+bLdDJUG+IpTyNTf5y
	kQILTh0kih48hKSAHIESoSINwptKl6IdenlGp3GBZebxZXJgtokD7KnoZ/Z18ZJP6gPSAS2ANMo
	OSJP3xqz4W7fcTAmo4FvDKAB3XhHZFMI7CbHtdctnUkuAXS6qVCdnTX4PzU/+VUagfGCjOJBhTQ
	+3dWAnB9JiKY1+bGd+6QnwPqItSyJkz4oidbFMNc7WnJ2SFYKpzEqhp9o6BPiOJZlfWLWOYIesy
	U2vH3GE2BO+84PcxELabrisXJs4jV14J0snBne2f1aNT7tM4ILNffFEsdriw3WZrB/KQoVjAUsZ
	rbuc/wWpGs8wJXpjowkzZ9Hcx/D9bT4aAAKVj7jUs4/Eu1wnmY/hmos4FfVqoC+IhE/IqqFL9k6
	T/Q==
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id ffacd0b85a97d-4eff7c29bdfmr22724875f8f.23.1798394501159;
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:40 -0800 (PST)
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
Subject: [PATCH v9 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sun, 27 Dec 2026 19:01:37 +0100
Message-ID: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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

Changes in v9:
- 2/2: test I2CR_MTX instead of the DMA direction in the interrupt
  handler (Sashiko)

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

v8: https://lore.kernel.org/linux-i2c/20261226162231.1483233-1-mehmet.fide@gmail.com/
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

