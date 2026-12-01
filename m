Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132301;
	b=MC+i8J5OV90f3ZwYiBtscET9NtmzvDvcx5r0yMRRvlWqgFEZOKS+aIXSjpgxOm+wCm8z
	 JnCKoN1ptvIJw8Vg979hFBACflqa+foa0UJgvVB3c73qZTA3DkL3KQqs9rZRmPclhAnbx
	 MaBZJSj4ErEwfi7lUuJfBKS9FmXBAIAGaQ/aZRmfFa0Bpt1YJ/xGFdYesnhaNg7uRmeWc
	 usQKOQODFecxV6xCk8i+wQWb5Bai6eOM7PwER3qLSYq0ZjDG3LpUxpfyQ4hlhYniKXtx9
	 22ajgRUlP3EZE3nlVG12GfhpcymP/FHSjOSxY1M8FVLPaXCyKuIqpG2zB+EFPl+mE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0RmRCkreZzJi+PZPZO2ZpYOtz5mMXqVx35D4Y2eOrIw=;
	b=XNWUZtP2y2nW2zwYHSH9CVh3joQPjpcIqJ7gpWcxXbW4OwBKc1ZsQDOYKc7V6h6jFzw/
	 yHKHmRNLHYkmksVY1wrX/R671kL2qFoBjhy9bnXt/nHSqsb/YLZI6pekYZBu+oCkVFJBD
	 gpxqXO9xoT8mTC1S3CpBz/F2Sc0afWMUPT47hipHi6xTF9TKG2zli0wiYOB3euyhlcmUV
	 fA1Qi4y498PXMjuJndN0I2ebwsV2tFkQP3osZocdqN6+ZwH2w1kRQ1O4+uRw0ug9PPfh9
	 56pvj9eMyks0uTHgGwucy2BArpx5djnHJ3uy9QM7VY0s4YUD7rmwUq3z+j3/mtyGZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwCyXlMR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F022C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F022C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwCyXlMR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso11634955e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132298; x=1796737098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RmRCkreZzJi+PZPZO2ZpYOtz5mMXqVx35D4Y2eOrIw=;
        b=rwCyXlMROqSgVnqECcRI0cY1B6Bn1j9uih4xenyESzFC6VCZszT1j4TbPQ7JDEZMZ1
         fnbRh0XqKm56l8d9KKTrY7wrwhsYyOWXQr03iWCUnHQyb2Z0DnU/Px7dOE1rXeiUJTGj
         TUg6w0/oJcnxWHCeT2GwnIGB6PVMwGcz30qimxWQ4Lg9sq3mtonYL89Nb23MaCkJ3mgr
         fU3B/27s3EpYyT/h2SYX2WbxkC2cl4u9NBOqfK1wYV8cGh+jDNYCGcp/KevYhzBgxke5
         POm/5Au4K8H+y0jeUArHQVYqqozmiWza2kKhOfh7JXzGKyfYnQOmsz7FY0DEXtonuCWf
         fzHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132298; x=1796737098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RmRCkreZzJi+PZPZO2ZpYOtz5mMXqVx35D4Y2eOrIw=;
        b=sv3xRMuS3SOHMybW/Pja5fBv1WpG+U6sa03Po53DHevi6dtyolDzstaHuZYvmA1Q34
         TLmtZyE/8nu4no7+mDwpX9RPNL00CC2qxkQ+VJw+ZA6/myw7qKxCKCFpchifAAHM5Bed
         OAQnF/mDkxgP8d8FziC8aZMzpsze6Zsws64m4JBh25TQw2ZS6DDTSc4giJlqKd4I97GE
         0pShGA8PJ2VnqqZ38NMrDRAQ81lP5ZaVaev6xnXQLn4JnYWD0VY5oJXUPb6j5cNWZBTk
         2eS4vsM9SpIdrkuZMH50aTdXz9qkupW9Y9hIg/DL9qKKJZq/bGbo79vl+U98sbPr1+Br
         KGVw==
X-Forwarded-Encrypted: i=1; AL+hErGwTVwzMUcTCdZpgmt8zgFZrjWjHSyW/JJ0+77h0O6my1xfKrtvKjGcsLm4+K1eRz3FFw238Y0mxxtSjPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S5G8Vf0TDXzCQP810e1LL352KAMvvE8ctkjPGaEf3PvRnJ6Pv
	HrVxrK/+Sgp4P19dBQg2B9thBcyZ0pctg3PeSFMSxyl0lQF581N4Ux2o
X-Gm-Gg: AZFdTZdASgPJiGsqXvZxJhw3uQxoEeMnAotjrL/vN01uBMNybSyFPURjFqVRAC2eU4q
	u3q2N/LL8OqBncENNpljascsjyyNb5q15Q5meBP816ZBpTtuUteWSpLrdXWZGjo/7hgqoqynR1X
	Y8l1Un8WltumOg6/8CHH64uq1BLHbHVM9G2SEGUYk1Q6eWpAPL9cyP9vYit9ZnofoMUFQIDL6Qh
	ypHye1xm5/h1iwIShaurJNla9TpN5ano1UhxQhRSWet6waxmTRiNJ20D2kmzySV0lbjfn5sk349
	cn2psmLY/6WXVcgVkwBCRsi7WygTsb89w1dbwCSue9AzpYj6o3ojRMGdEfpHA70w32fS+ExJAfb
	oRb8n8aPt8CAsBHpnfHOmXlcLZ4Us17C7b9/cSlB4bfN6UQI0G3ehSJ7EddnEAqyKd28ysxz85q
	k5VxDczMaBAuefA9vcs0Yvi0daRr+xF8lzizy/5zNccCJN8DGLpdj4JtaYno6G7xpj1aq8dADPk
	BM5EeZkqkeqjGsd0kHlNGA4oo4jPGiK777W5NgPTvk/4SbXS3dH3b7MSkD4LS9z6OexfOBLlY17
	JLPcAXlCHkR5/lBNmkhRJ1VxmLKxYVcDuX/qM13UQMLDmhnFN2f04d/ProMdcJDi9PS4bnHechH
	qHFZyVUEwy0od2Ygs4w+9txv+GLBQHlix0DhvCZDp
X-Received: by 2002:a05:600c:8210:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bb88785da4mr681945795e9.0.1796132297900;
        Tue, 01 Dec 2026 05:38:17 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm73276287f8f.20.2026.12.01.05.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:38:17 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Dominik=20Karol=20Pi=C4=85tkowski?= <dominik.karol.piatkowski@protonmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] gpib: fluke: Fix possible null dereference in fluke_dma_read()
Date: Tue,  1 Dec 2026 14:36:13 +0100
Message-ID: <20261201133637.86262-1-fourier.thomas@gmail.com>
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

fluke_dma_read() maps the DMA buffer with board->dev, but when
dmaengine_prep_slave_single() fails it calls dma_unmap_single() with a
NULL device. This call may dereference the device pointer.

Unmap with board->dev.

Fixes: 55936779f496 ("staging: gpib: Add Fluke cda based cards GPIB driver")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/gpib/eastwood/fluke_gpib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpib/eastwood/fluke_gpib.c b/drivers/gpib/eastwood/fluke_gpib.c
index 1363f0a1f570..f08a8229aa99 100644
--- a/drivers/gpib/eastwood/fluke_gpib.c
+++ b/drivers/gpib/eastwood/fluke_gpib.c
@@ -585,7 +585,7 @@ static int fluke_dma_read(struct gpib_board *board, u8 *buffer,
 					      DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!tx_desc) {
 		dev_err(board->gpib_dev, "failed to allocate dma transmit descriptor\n");
-		dma_unmap_single(NULL, bus_address, length, DMA_FROM_DEVICE);
+		dma_unmap_single(board->dev, bus_address, length, DMA_FROM_DEVICE);
 		return -EIO;
 	}
 	tx_desc->callback = fluke_dma_callback;
-- 
2.53.0

