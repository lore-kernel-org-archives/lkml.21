Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797956127;
	b=aN2iESuQFHxYVrCBQH/eJn7FqwAlFcwXV2L+y0orOouoiL8te4NSNuj70BPfatmUKMQh
	 qjiKveUbAlSzOcWj7jXgElHbi+0uZVk/vzxUPnNOxR3d5iFPa0yYlcFzd+HY+sh/jN5dk
	 hijttxe8kIkgJkeuHxwGyqsieTRsa+jGgjATvt6VvOYdtgepDpWq+ZXI86i+hY1s5BZns
	 aGYOA01gcIVKqJNXjfzvfZzQtvyV+Fd0t2eeZ4ZrAq1O9oDAm5zHZvsK6MMaY5yQPPRQG
	 I+CZ0Rs8z5Wwq2/iz3AWyD8/rS8vrxAwrkSSuU77GbxCSaTb7m7J8r9xdysb2wU3V4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
	b=eo/K0gRnzgUrl/2ee2i8emQr9BfGTvtagWyQ8dt6UMr6Y8cQwVuta7qLxGimBga5k21y
	 HnaracB1VNDT8VfLEZiPCZE4GhMD9PXxa0Zb9Hj7hUcl5LgJc0VHX5VUG+OgPV96JD/wQ
	 vsxtwG4HIEyGIKTqnAHpSZei20GbEnLNw0I9Sa52KbUJRRfT+ywCiCUfHXPhG6CLs9guw
	 kzZNus3UoMQFm2Hq2BEmBRu09A6wF2GrcewWwTi61rQRVT1WCyD2M+4+qmO1logaBbs5H
	 PcJI2+IRK+GIBZDU+PQWwqZaWyv9ate0M1enf17P3fcfJWVVH43r2AuV6O7ez/wy61A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNIktejy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807A3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNIktejy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d26094beso8615657b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:15:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797956126; cv=none;
        d=google.com; s=arc-20260327;
        b=GFM0+GPNAWO0js1DbtQZyZzWf5LYc9bL5VSx3Q13JJF0mb1VrdDmpr1uAGOlmRxyAh
         jYhHYN4a4YY5GAkc+0qmze69I8A23S9zV0aqfGCSRYXkXxaxbuCEGI2TLPcNx1Wo9orp
         V6zeHdzFzufv/xX9+aK9GEpHDWoA9YI4SErEtn2NtAULt9wHJ1fWBmAtw8SEfbDGuhCK
         9AZyXcCkWzgjxkwHQmgd0DJwt6UULU9gT9hGEkk8+DR7riGJKSN46Smyxsrwf91c8OUv
         ktNNJNxi/Z6CqP3dERGiPgMnu2brgc3nmo/SGWpVUczAyl8xaIMDUnK+vY+Jk+DSnpTP
         ibfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        fh=VGUFnvQ7/d3FsT6I8/otqLd8927VcFrOJ9WEy89nOhk=;
        b=Kxtf4xjvKvOLhZKDTIBPiqY53YuRkIKoBpQ1UNekR6nIBDxoP1lwXc/osG8RO1Zb/s
         JGFIv4fUXxLDIoPetc3Wuudl6b5fU5iMEEj8ztc2cb0jP31hLmkCg7TBT6JJl7PusNRc
         J/eJmryRfsza7YzrJ+2lCDMTJADlz0y8XMJ1aib+GEq0iu5Rr2g1ksCioN5LZJIwXE3U
         WGsSfR2yzP0iru7BY/ktVXwpT8EJTGLats71VKM3t0vqh8IOLhfhpRK+RbXs2T1FECYL
         xyXHfq8ur0fFJBkPBh+BgIeStsVduFlwIGQqWddsrpZBzC9GjGoZhs7ZS4Yk6H9eT7SY
         UcVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956126; x=1798560926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        b=FNIktejyHGo9uyaJKZG9phqQv7veD+6L3NANAksKvfmsbtJuXpr+eUjPABz6z/Nc4M
         E5x87OIm2jM/JGuL3J/X2bSv4pMdI0h3VVijxAQ85+Ifu0IPQaidpzOgevfFnRBWmKtJ
         CSgncdmh2jZz+d5a0WXtDr22pE4/oiPny33xFkYNO6aqS2OolP9gGdPk84O2zoI9GKCR
         B5cbDhKsF9V4FExIKuisgV2wBq5oFyt+MuLotE3NPYD/D6UHgtkLT5QWP32sJ8bzHACW
         Kvrvg/MOXK0Dw3x1+RaTDQaY0TNK4hMqYtKHSD45mP/mEOTvSxcZcYKK8O8VTvu8YpDB
         FhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956126; x=1798560926;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        b=pP4WRSA7J2ND/WsM16pSCJgsfcZLXkPHaXgtBOqqhVPaJAVwSzYjOdTZ12JoC6QRky
         NvgK8N6qGNAUyLroIexoSJH8d8W4NzS4E4OXv++qi08CNfvl9CLC0/nfArzc+XlulNa9
         gQCNwuPTxeq6BjenpZILBqLRC465et1WxQUp5l3lQLeHOBaGQVUft4TM08qHhxgg2dxR
         aSBrY98x4lonyvW46+SOte5ed+CD0yCv8fNFdFaL5ED9phjssOuZwUclHBB6vJP7wxB7
         C8ZPNZGU0aabgDBTpgIHWttibQGE1KD9vFc8yQU8T+CM+UDzczXOmK3dMuqqCIouktDo
         WI/A==
X-Forwarded-Encrypted: i=1; AL+hErGlSMhTyc1YuHUn8Q82G43BPe0NgQuNd97CaegCVYRD/mRbP7Xs64T6sKg5PHzat6SzLV83w1mfnc5W0V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrUFr0SzskDunFe3JWUuYlzsuFJQzOvm53fPecKBIkLlatdWY+
	i1JDpaepF0J8rSsCo0P2z69EuQvm9imUkddbHjXRJxgLWmK0qU4knkK4hMT9e0jGOSEkSym9PbP
	tltiozwz6y+es/TU/vopdiLRrV7bryB8=
X-Gm-Gg: AZFdTZfgfTYuUsoOCWfwFcaR4zD/xxxnuZ3jpie47N6OWgSpEtO+1VxIjuA1NZENuit
	8aWPGEQZkW/PNZ8HlXBUjEXx560KvBn913Kw51R28Qq5lBSQV0WXhPhS2kvaKc7zvZcVqBleJM8
	BW6MZV1vve/X61psGR9ZelFCd3YmnzayHiNA7xzfsSlHJ/IFiqUkNuLjGCbfRyt4LeTbQD/V0i9
	fKHnRdHCs24EGtf624ww+Y8bKUX+5wxSjO0lCNivxTPdHp4sLzBv42EgLM9QINrA27/IKY1GjHE
	ajvENwhWy+G7uzyIWGQ5I+yHDmIcJN4R/8m5pxbuwM2qaD4bGvm+6DkNpkgdpCcAC3qmp5uXfz5
	U8b4SsSyTPQl80wtejqypUOoWsiTWRpb5XTlD+OABZg/AWBe6INsUsyZxpD0lRCU/HAIPrdq7vC
	KWt1Q=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr937505d50.103.1797956126527; Tue, 22 Dec 2026
 08:15:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 13:16:32 -0300
X-Gm-Features: Aa3M54q_RFvmnNSwYhoaLeSUuJp0gyI0l11lPSnxPSHjPCSiCHgdv9_U31qeUjI
Message-ID: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
Subject: [PATCH v5] dmaengine: switchtec_dma: check ioremap() return value
To: Kelvin Cao <kelvin.cao@microchip.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Vinod Koul <vkoul@kernel.org>
Cc: Frank.Li@kernel.org, george.ge@microchip.com, 
	Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The initial driver skeleton does not check whether ioremap() returns
NULL. Subsequent accesses to device registers can fault if the
mapping failed.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec
DMA engine skeleton")
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v5:
- Restore the v3 error handling, as requested by Logan Gunthorpe.
- Keep the formatting adjustments from v4.
- Point the Fixes tag to the initial unchecked mapping, as noted by Sashiko.

Compile-tested on x86-64, Linux v7.4-rc4, in v3 before the
formatting-only code change. The exact v5 has not been compile-tested.
The exact v5 create/probe functions also passed 10 mocked control-flow
scenarios; this is not a kernel build or hardware test.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a..4104c76 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)

        swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
                                 pci_resource_len(pdev, 0));
+       if (!swdma_dev->bar) {
+               rc = -ENOMEM;
+               goto err_free;
+       }

        RCU_INIT_POINTER(swdma_dev->pdev, pdev);

@@ -1339,6 +1343,7 @@ err_exit:
                pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);

        iounmap(swdma_dev->bar);
+err_free:
        kfree(swdma_dev);
        return rc;
 }
