Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124579;
	b=eUcTwLbq1Ar+jxh+KRFSDrcycePI/HMYnvqif/zsN6rPjdW4KKA32aaEIY5fVpHCjmwD
	 FbXH8HgUcvlwKCdtZau/BIn+wskP5LlBMUIWzT2m+5DSv52m0cWp1YZBWSTxHyfgmYyes
	 k0RpAZR71mkgGdrOBdfMqlDyiqjglBg2DHiitHpb9E0LJ4brilgFDZo+9DL/39Sx+gyrP
	 gO7rZmd3aoX9N2UJpZQ8Rn1ouwhMMn+YuduORVqMNim948z9N/7iiAo3P0OdU5rZ82Bma
	 4UBhYSySfxGybBDOc+7zrObw2/AeqOhBadDK4gvhJ8KvFfrKUUiacokZv1U94OdNHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=;
	b=MKEKQtA9kW915zuKJUcNR09AKJ7e7qtF26479ibRS1lJki8THu7MCvdtif9njhtqpxDk
	 hFRyhUl6zDoRAY1nrIQfzrd6lKf3LYw7vef3xAqKKPYZrqG3TZr1U2ObXctf2YlAvkXHs
	 V+6hiADsZM7kD+wuJGNoRd8aLvze4vlMi4s6Vf+5e8l5DSQ1ZhEJOLLvvWVm2xsrZZ+0C
	 R9WTjfx+yXpb6oDANW2avib0hCsUqZ5ysibvrkZU8v9AgLmBs73LhN7LVI/1QcWq9miFb
	 Z0GGhH+MM2ZbILtY0rlP0qjyCm32iAEm04dPBMdmuNXoaJcKCab+12UgM6/sqgAwMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1njqQk0;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4478D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4478D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1njqQk0
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1317601a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124579; x=1798729379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=;
        b=h1njqQk07sghNGiDoY0ZZMGCIQErwYlkl28y7ylUhFyeagiKJW1u1YJoDCA/wCTVMN
         1/S0hAYtUebGQz5QuLnb5T7TPIl8204OmtVXWErbOFxaRZR93Bp+CYZjMJ6LTJJf/2Qt
         tsWR259FdxqwqDL7uH8h7WM8R9tVRAneiByykAtm++OA8pdg5JvVfw9gbOc9ewNUk1x7
         R3TTj0Tl1yLbdrsfqr8bY4NAZbw2YypTngyQrp/s3WmP2xsf7HV+SEQErBmhTNyjMeoT
         zr8jStCNv+zz4Mm1ZH8XADJAmKzAi4ut3/v30zIWnkmOSKg4AbELkD7MjPN+4DG/4atB
         JQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124579; x=1798729379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=;
        b=onkzl8xL6RC63jOKdvZYyn7sEp0WuJSAeFehsTYmBk5tJLln+2nXJpxPZXHdp5dtkV
         W+t0n2oqHew+8G8abrfiDSW7DJ+jiX5L4T+I4nffOmfOg+0nWeWNZrmg8tdLpTrnr8XH
         r+c0Nt179/TdKximltLMwjXeZSMCLc4OQqTf2vJx7ut3BS7fluVoi0SyBZEdfK3wTs9c
         WJZSRT0oMbwkkAS84ZDjHNFMJFJFZxeZ2t2+mCA8Yf1vikHrQMY1mZXIDe67KOyfzjg7
         9BS4NUzcfRFh7Ch1ljFUj0znMXonsdwUohQN7nOJ7O0IyHxq2P2Q8Fs1HJ5teT+UVfVG
         6fyg==
X-Forwarded-Encrypted: i=1; AL+hErGDNFVobK6oBdEznMio4NS4XEwUrHP+9EtxX9S9Bvol76jg2TK6MnGSAsYjNLIWq6QYnPJceLhwAvFDXwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6cx0fQhdvx5HLjPreyl0tUtJc7DtLJfD1uqfVE7gT6h2cecxT
	XZRiXW2cXKY/b//oqnXlB2IdWIYBE69yDL3hpyaU/dnSBAqETV2NizHs
X-Gm-Gg: AZFdTZeujBZhNKOs5Vz1qLwjyBhfHnGwCg10C3Te4kwL6VEjSFT1UIfSiDV0S/DqN7X
	CZszCT4cmCFbb+nP8rs6qal0h1/szpXs/YSzvl5ua7D+9fwFBWVBELkeUHsHpx0sUYzhsPQrGwx
	bES4otwkwJY3KK9xp/YTZRLYPlXl3xa3U39sV46fBjoNrFNVaOdFm0sakd6b5g2qeCgg2N/YuMx
	gi2AlRk4CtOaDNZxSOzoJm7oHPkq27tD0jX0IEJN4mmXkD39uqqz+EPyGUYXX28uI2r6k0Bkoh1
	RBe75gga1v8BB0pSiqM7pWUNuviAGoR8hidVMExxJe2rCOuJdhn1sjsEvrmmCN7Y3e0ZBMtH4oh
	B7edpzllI67l/r+Fyy8XrLsYKNb4p7Jk6NmvUn4CkKweNQ5jiXHCzocaItogF7RbL0TE28CrqW2
	3lgKR3sqSRkGuUXYlSKlLKYZSnOyzZuJXlza5z2+vM6NPEaXDVIL1w2wFwBOM88ZuvkVfydBcTL
	F9GaTGblIZxmnc8p99WabBsYapuEmgThmHrAPrpyXjkKj5FXyIktU9J9Clc9GupHDkAYJOO/zFb
	0l5cKj8pjTX5X6yleDSDelmpnzJVPqewZOaqwHz9v/NTJp9xmOj8chWTv1qXwTBtM0HWPahQr6/
	7QRqe+aYvjkAzwfOxQ9EiSHzVyRcGlvCYDog08ujr5uBQAW67K9jKAA1lpFP+Rz96ERnacKE=
X-Received: by 2002:a05:6a21:32a8:b0:42e:7dd0:12c8 with SMTP id adf61e73a8af0-430dace74cemr9553004637.3.1798124578474;
        Thu, 24 Dec 2026 07:02:58 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm14073950a12.8.2026.12.24.07.02.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:02:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 1/3] platform/raspberrypi: vc-sm-cma: Fix cleanup of failed dmabuf imports
Date: Thu, 24 Dec 2026 20:32:21 +0530
Message-ID: <a5f7db7fc257d88fee7f1f596bf5ea3dd02c4ceb.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798124500.git.sinha.aryan03@gmail.com>
References: <cover.1798124500.git.sinha.aryan03@gmail.com>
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

When dma_buf_attach() or dma_buf_map_sgt_unlocked() fails, attach or sgt
is left, holding the error pointer. The error path only checks them for the
NULL, so it goes on to detach or unmap the error pointer & crashes.

Hence, We Set them back to NULL before jumping to the error path.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index 7ba6e1f2a..d9535b88f 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
 		ret = PTR_ERR(attach);
+		attach = NULL;
 		goto error;
 	}
 
 	sgt = dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
+		sgt = NULL;
 		goto error;
 	}
 
-- 
2.46.0

