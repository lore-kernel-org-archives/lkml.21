Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363202;
	b=5tBOYSh8AL7wwBKRXPfqIpOro0M18YiIiEQDN14a03cYy7M/vfT1A8N2aLhP7vnQ0Szg
	 cOr2HhTOqLzR4sluclUGE1qrx1qAR1tZMJX+mxmy0cVICFbUvkFLbbdpi2u2EACoEy8D1
	 yfh8IgaJorDKY3It+b6sDVcZPJMhotcGjXlEdssYuJb1qcj9BvjG7h5FQzOJ5yXb8veQd
	 pHbmFaXb3jqWccdI3mo2M6vKTItwmqXr/WwGyi5M9+FBUxtAsFKu1yRRQwjcO2Rp+3iu6
	 tFe1hUw/wGKtZwUAoaigtW7C+G2GrhJGt8+NbjbptMg2N8lqwmGDCCnz2VbcAdARn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
	b=4WKhiHrctnmkf8RRwItEHCY5CI1juO00NeBzPtr55JprALQJmqeNW4l7uvF2rauksug3
	 Htdtwh1my9ABvEtGLUJJDWKfLDgSVQVwnHNYrcKYYotwAErwLkP7nfNXad7M0t9FTyigk
	 cRFpcMeI/LTnl0llBSmi0avb1yt1QlH8kU2ekZQ8xPGJAte8wyhNBtUwTCjW3YC3Mi8mT
	 YLY+kOcbLH3ZOEtIqZZuiCmjgRaFJUzNt0AHgLyLuT9pz4YSYdSLerG5uqH7fBiP4sdnF
	 45oiLBqegYfAmQWjiWPCFkJKxrZ7kxeO5V+4ixvNrXVW4yqvJmeEGk0JF3BH55RS+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8Z3we+E;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB083606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB083606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8Z3we+E
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd81927addso10814215e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363200; x=1797968000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=D8Z3we+Es1pKkOwS5IMc/+L5sBlQIlDEdWhEqbzxr7RSS1mtnggPaByJUKqGrL/m2l
         BiTuawgMDzIGWMoXYOgVv4NtK3pPrBQarRzmEcyOYpxUPtnOdRyDzgsN1ZzaA8pTAVAV
         QTQOTVMvDnxgvLUWt+ThjllowvAtE176YNbWYZtUKHA87QHl8YyNfCt289gPmEixNFnO
         lPQ12yxItxFl0C76uYtAj+w7ETZg/oe68BJhcYGVTYTAXnhtGWiKryXyDjm+QBhEM+b4
         yjEg432rfRle8ytsPnrHr6ZrYvN1Vsj8GNHjT8EZG0PQto2IF5VFKuwYE+7+Et+av5pc
         htiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363200; x=1797968000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=NbJCYC3JRouyiJEzcGxkitiaOjkVacDcWr840qDEvkGlsRd8HtHm1/pukfN4j6sXhh
         R7dJDlkTgTKoryDI+Xtpc5FDxhNrKv9y7nL4NrOIc4pi4JHNO/4C4l9woL/LxXXL4P4B
         miaYJakHzVBHI6regaozKNbX8yaopwOvXUfi2ueksFS18jZaXgiHw4+7fLyRc7TvSy7e
         NR9FPdo3EeU9mp0AE8Qj2QL5DovT5dTNa8+YRub2UVB/JQQsEqwEGUwaRpomLnxwv3o8
         +kfCj+iPaYew9sAw43QOLLXAt65/HjHKj8aIAXvsLi0r3Nk+XZOmXP9ZR+veo/zsUxkW
         UqUw==
X-Gm-Message-State: AB4q+uFbov3v7zcgQUY+kcPpNXDR/MAFl1fQh9H64lu11hBmUmZnJ67/
	vf5jRK28Bh5YLyYBdMqlIazm7XCxPNq0qt+6kE9z7EKF9sfEEuDmxOBTiCcPSn5XNUw=
X-Gm-Gg: AZFdTZcY97uIpjGQzrDrm4pEPXFIyYejtOhl67IhamcQpe7l5pyYEA2KnUyNVrNL5kd
	kOdcF7hoEthHnWztkWuDDfFQ80sgoqmR6GcqmI3uuVq+vhyx6b9Vf5tvllG+0WFa1cRpzrqVNKp
	0f/c7RUU59f73SqPSOJB/QmxcCJ93PVeBUFau1xIe53V6AV/pbwO2yMiS4gxM5Ncl0fcoi30KqO
	ehC2aBEhtwfAkM9L0NR2GxnOWf9u7s07f7w3AMu+pey50NTHdUK51HFtJWZbPUDgIaE/ZNtC5W7
	xemuQvFke4HysxdQQFZ3l9q4cNHTD8e09R6CFQ06R/crjpjQogeXUKszdE9jxreZVfTfeKPVAre
	LipKf/ptJxhBQB11Qqgw5PbmROibpmo09VfXOvYUR4NNLJ9fdfFz/op7J6DtEqwLVycqshltlk/
	aCiFLd/lFUdWR6kdMWAQmO0OrCOXY3yqk8B3IYQMhfBaeSvgUDwqfRwZc7A9W1SWrL+/Luxn5t5
	pLMKLFQmaxiP2qvRfZTXpq06+rxwZsy5oKLVLZr1tDtqOLSkxKP7p+TmJqH/8mexByYk91ne3z3
	uU2r/Ith1gb9jhr577dumgBL4w7qtvKDq/eG7SEBoBKKKQVLKhn+aRmjFD2pDYCDtQ==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bd92cb3458mr5934465e9.1.1797363200186;
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
Date: Tue, 15 Dec 2026 23:32:27 +0400
Message-ID: <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 4aa347da9b88..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
-- 
2.56.1

