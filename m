Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298159;
	b=CupE48a4mDxd2HThnnG+nONqkDJvCe0wfDH8zHFdAgU2GjkpZQvFv48FbMB3WKakd9zJ
	 VPfhpb/V7MgDwcQY1J521xjd7nTq8igS5wzHTv/2r4f8ojfXQcuF3Di/RNZTaPc03AUQn
	 M4lIF6siC2wEsOS3MXrHR7WalAz11a02MDue6JK6ym4+YXPozQPPgKUdPSMyg+sEZk8xV
	 Ti3ctPQixDvutN30D41je+Bm5vy8D8BBan7+Mp4+9rgGHwvLsENU9KcKvTJ8Q+nb1u78P
	 aM0f8w7iltI0v2cLmFQkIOdSHyRMeC4UWZuRBAE6dTzeKmwz4KEtsYqMVhUmNWa2IWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
	b=ar7Lw9ZjY+NzCAr3BV+icc8XYBGWF/XHmm1x2jX2U3J+hLY0mgXzqHPW3iVeb3ipkqjy
	 pz881I/zAAK0XuMh57gHSkKDvawlMxi3Gt/n8JNpQSQIM1k27Xch8d+QHyeW+Goba3IGh
	 0Apo1+LHiPagbe+6bW1VgaXsPfeAJS6sagHtiVzPg27f71zXXkEXjBspCxxwOZ5O8uZcT
	 yqNbfcMyv/8Z/KgVi4X2sxTrvngNsXW/zN9fXRumIQYCek6qCP8cmvzJ5i+RIMFBWpO56
	 +XnLD8r29rTxF/gMJ7T4gm39exaDe0bGSOZA/0fSCTIdFNuNgYhGe3jFzZEgZfNKJXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoKnYCwD;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249F8606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoKnYCwD
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso3624620a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298157; x=1796902957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
        b=BoKnYCwDA+IWjd/D3IQp6wz8qIZ2xZECEWEPCOjAu5Pm0u8SKvpUujeGuxGprx5xO1
         PcYI4VrUz5zOiA3kSl0FIOYSl/TL34KU0vHINcjWkjifZ8WgdM8jMLVDnFc67zJGgrMO
         U2HtgVrMH64L0S/nOwjZgLB+KHmod4tyYs2FxklcfzyW+dv5bcf2sa26luyw8miHD2vp
         vXGbUPId3grPuXEe1tbmzDf9Fh/EEHynkXjet8iJQDY/gmFZha9GTB6QJrMnbJQj9Uc1
         1fVGP77DRcFT6iP5DXswTDDvSI6m67YN+Ie0ckpv/vJCYdxY2cdHT7GETG8VrQi6mYAz
         52Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298157; x=1796902957;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
        b=tX+TdGdRRl4spAOiEELxAtO62/d72PiMw6lMCNEaNqLV0bQFiSAwEF/9E9keDWPGu8
         juIGcJuWUzNQ7L3TDNZytevcmF/li2VjhP/Ki23fw78ac1Q2I2UM9kswlZmXkJjzvupn
         I4qu+X7t5e2l153rjaH4Zl6q1wRZu1WmSFvDnQRhMMFMztYJl+B712GHaUWfOO0D6s5A
         XyIAMlVPjNlxJqc/tv6Jb0dW6M4QgFwnn0kZ+hZz6SLUvwA+WB6ytVtS7mbyX3OBGq5N
         uJqiXqtMVxxX+F5Mu4bQdEjzoalpXCLuGfRdL1YhpMOnp+Hw+0PiVWoVChS5XTUZEXzw
         HugQ==
X-Forwarded-Encrypted: i=1; AL+hErHBl+IZDYoVLNtpYRmgd1XRIvL3B4ABxshiW0/qQkNIWjA9woHo27SbrpPFh+2x2nWhn1mw5yej4goh54g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z7nSVF2An3m/9hAHBrJeSlHLQ+U272jHWR1NtuNDfkFeFMl7t
	ABUcuWn1faBmEsAH9+eXPKk/PYvaFL8DRrDO8uosWvv6qahMacvJJOxO
X-Gm-Gg: AZFdTZfywFAW+SDcaHKlDYs4Cz2naqzaipdrR4bOw21V3rUHp4yLm/d11mH+uk/q+Pi
	ax3H9P9Dvg8i672mlBH7FpSp+RbY3rvwHaZ9ThF0wqFWFj0cgpgrBtaEI2dpiP3nS7mPCkzhCCP
	Y82Uvn08FmsohABZJ6kPp8A9gVRsZQk9+19q1/U2dAIhlykF2sSM7J++GfvW33vl7dDzR3NV9wo
	HmbTirRfDzok7A2Jmfzq/fRTQYRMShIjVgKptXyDDjnpH33wu5+CNPXx2CGm6G35FxC7OMqlWDg
	D3ZrY5Kx/8i1SY+S8aeMHJB+uPQUw2ehAnPm2QP2J1lFGdoWKquzgsw2AI0WOT1TFI3/387IRs0
	Zxe0KcwlvHo7HiWl+kNEcpWpiE6Jil8ZqsTpKXCBZ5W9zoXB0tUEvXMrf6PgXkM7WiklLSpGZzO
	BeiLWwl4e1iYY2XVE8dsfpZamZvylqm2XQ1o7gYtw7iQZLxbJEmUOqky2jMkMe5bqy3AYVL8AkT
	wO0FVU45gY6gQuL3+3IaPx+vcOSF1ebg8+dvCuSKsfnGCKnLjNCWYoAjAod8E7kih6nYEUtSHvQ
	bdo6sdKWuvYKm832dc9u644NnlQ78Sk1HgQSgw==
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr41122194a91.24.1796298157029;
        Thu, 03 Dec 2026 03:42:37 -0800 (PST)
Received: from cfe_v1_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm3920259a91.16.2026.12.03.03.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:42:36 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] media: raspberrypi: cfe: guard against empty dma_queue when scheduling
Date: Thu, 03 Dec 2026 19:42:27 +0800
Message-ID: <179629814789.16896.15718250883599448511@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

cfe_schedule_next_csi2_job() and cfe_schedule_next_pisp_job() call
list_first_entry() on node->dma_queue without checking that the queue
is non-empty.  Both run only when cfe->job_ready is true, which
cfe_check_job_ready() establishes by requiring every enabled node to
have a non-empty queue, so the invariant currently holds but there is
no guard at the scheduling site.  If it is ever broken, list_first_entry()
returns a pointer into struct cfe_node instead of a struct cfe_buffer,
list_del() corrupts the empty list head and the CSI2 path programs a
garbage DMA address into the hardware.

Use list_first_entry_or_null() and skip the node, or abort the FE
submit for the PISP path, if the queue is unexpectedly empty.  A broken
invariant then yields a WARN_ON() instead of wild dereferences, list
corruption and a bogus DMA address.

This was found by static analysis and the trigger is theoretical, so
the change is a defensive guard at the scheduling site only.

Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
---
 drivers/media/platform/raspberrypi/rp1-cfe/cfe.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c b/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
index 8375ed3e97b9..9d0ac4262bb4 100644
--- a/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
+++ b/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
@@ -532,8 +532,10 @@ static void cfe_schedule_next_csi2_job(struct cfe_device *cfe)
 		if (!check_state(cfe, NODE_STREAMING, i))
 			continue;
 
-		buf = list_first_entry(&node->dma_queue, struct cfe_buffer,
-				       list);
+		buf = list_first_entry_or_null(&node->dma_queue,
+					       struct cfe_buffer, list);
+		if (WARN_ON(!buf))
+			continue;
 		node->next_frm = buf;
 		list_del(&buf->list);
 
@@ -565,8 +567,10 @@ static void cfe_schedule_next_pisp_job(struct cfe_device *cfe)
 		if (!check_state(cfe, NODE_STREAMING, i))
 			continue;
 
-		buf = list_first_entry(&node->dma_queue, struct cfe_buffer,
-				       list);
+		buf = list_first_entry_or_null(&node->dma_queue,
+					       struct cfe_buffer, list);
+		if (WARN_ON(!buf))
+			return;
 
 		trace_cfe_fe_schedule(node->id, &buf->vb.vb2_buf);
 
