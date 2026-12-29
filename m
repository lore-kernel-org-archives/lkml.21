Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556783;
	b=CW2jKAVGySz9nZpB9YlX3GqwTVesPJNkrux2nWsuWRkq3awy9FExvBaMaaUPSydyJe4+
	 7SuQo+2CmktXY93nyASPWj823rJJ4BT8YvC743sNKRVyxszH3CpBWSLUCAYbVgApC06RG
	 AQBr6uRa/X3wgQzKJw1nZxDVftFqKzRdrE+HAHoa1NS/2jXKkcLllKSnB9BkyWwM/jUt5
	 jim3gYq9Cq47SKyDv7Uqe2ysjNXQuQYDZdY9GAkS0hIH6F4PkURQPkAvYSZUKiWITIj5b
	 w7iG8Bfi32yNRozGUHwwBgJHR6whtsq2dW4oxUnAGhAvxrk3HUJxP1ZqrXZlpmTiRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
	b=dxgxP1L1dK4DC3Oe/TWqAXr26TpxzxOyhmIJlShBZE7NI8l84JIOBNZe/9qwPZnbk8IW
	 jxlSoeabqo0hZnddyH+IsUYeW3KG07rEit97WIz7JVIjHjJzs7BtlZUgkYaaDBdXjaHRG
	 vMd6J6XelH+0DsF//leUhlQtbD+5PSSOnkvOmyhQ5lef6DSLhJ/E+u2Sk9oKmRTOme6Uj
	 q9oRh1T3P3Op0u0IhSrjvjRXPOtOEjYOqAprypT/HAvyjNPTWpxIaKN9tN4vgtHHMSxwU
	 0Mzk8xFAKuyL6lvb3pxGffPCK/Bo/5Wb+YMTEPDzuV0fwWrBmuPDfy0OSucpgyApG0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btxTRivQ;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1DC606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btxTRivQ
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3898515a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556782; x=1799161582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=btxTRivQLC/2rDeJ5QzaDzWaS31B7EquJjWrRimFfIplJNGOssiINBfrncAzCVCBmU
         YZJFo36U3O9SD5cArOeJon2wOgKusQ6veGF2uIhZS73h6nG7Zmc7gI3Dypy8dgdd0I1A
         jFqlYqHHNMvoIfohjaL/Bken7N127gEtUWjYFuRzs7sv7KO0feQtVhWwhEOZGXi8xjVh
         Pofw4zsUVuLvi9Y8SVjqvo9qfhiXChs3+0SKqYoxa8r3pf8i4vIl118z2Qrg64mB5Pyr
         kJ348PXKMPLm/wgOwR+L73H1Nakl5yxSE0Bx5nfrWoIZveqqlnttoHvDdwDAvOzTHHrq
         +jMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556782; x=1799161582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=0HVfSv6buGf4nQ9CV5oUrHPRR3TvQTKtZxl6ZRDJ8ZLK354uLWiscVM67RLu4dVw18
         pETHs/JWh8bcc52Cs2MJIrWWPDqn/N7pW3zjI2uNyDdddtPk32z+6gvHhs18OPFiZca7
         OrExJJPU3E/DTnII93st1wFeth1ALieuXNV9/K1L55VuQo8vkPGeqoKx8b7RBrwhBkFo
         /TCd/tMwkP872aVsP/Sd/v2vts9OWWTqchNYH+8zxEr3amr5EsIg4kGCHqUzXdFyFLzl
         kFXGhXDgti9EVxiRhWezujkAJFKY5vJYYO2GdXIVam76oZ34sSqIuyyQ0mMNyHgqdTWw
         teiQ==
X-Forwarded-Encrypted: i=1; AL+hErE1Gd00pwdRlSXrMpiuxIIVGFSIPpGmGgJvbyi1Jx1x5KqbDjnV+R7GC9Z+L8YDddWTOsKUUHKMiNuER0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFerScZIY+IEWQ3S48fHwx1te5KckJcIJhJrl6QSjDIEnxGiPl1
	7yPl8HA3X/dNqcEPkl26BwIg2y+is0LKfsUe7EHRG1nr03vUh5hdjzep
X-Gm-Gg: AZFdTZcCYAdFTTvLEvz7IFDTu0ot5i5/J++UvyBK674xmdT8t205UATttdGoCEKFO0n
	YiFE0XInUVbISSL/xwGfCpDXf6eLLpFup385PEwA1Wqfs0aWQ5o0OAfRSmX71Zst2d2kw9GkZ2Z
	4+QvxB20u2Q6YgverK83Wx6AJbxsC9W/h15rwO90BscrQfKsjOElhS6Bzbx6RdWfOFMK1SiCKHa
	h3mMaGYUVj4NNINbp7u4llJ79O+Jg1HAocp7TXfOtLi5eqGbGvtDlnhupVA9bYoONAuEKsuk5po
	3xZaP3H3RqsTz9vlL28PAy6TtSIASOuY3WCr8iVDFSbqA6OMQF0RACwtwqtBiBjInhCiqGL+xZY
	C9jYxTqQ0QF0SaodvbMDrZppFDJLZQVWTQReC+1yImgJy5w5MKcrGkQEqo5MNbQMzcR+1UUKYMk
	eaoLMupT0R90+/24kP50ntDzPfhYMzFHsBHdq13TWlvkqlrmnfjr+J5EXbKuSY7knQiFuRBt62y
	+R3ryZ10khxsgcJBcGGmXO8xPP9/r9pDaot6guFfJH/9nRGJ3gxGE8FsOk7cFrQ3DHh+vnH/FkE
	tn4VQ3sYBriRlDT8circpAAhps8Mw3b4QEvkBfajr/aMsLXi5v8=
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr13390749a91.10.1798556782288;
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 21/29] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue, 29 Dec 2026 07:03:53 -0800
Message-ID: <ed0f4b7bb12ef7bada8b72f27177563b8e415810.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

virt-dma now dispatches completion callbacks through per-channel BH
work. Cancel that work when removing a channel, while retaining the
driver's separate error-handling tasklet.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/xilinx_dpdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/xilinx/xilinx_dpdma.c b/drivers/dma/xilinx/xilinx_dpdma.c
index d9a3542c4531c..7e147ea11368d 100644
--- a/drivers/dma/xilinx/xilinx_dpdma.c
+++ b/drivers/dma/xilinx/xilinx_dpdma.c
@@ -1685,6 +1685,7 @@ static void xilinx_dpdma_chan_remove(struct xilinx_dpdma_chan *chan)
 		return;
 
 	tasklet_kill(&chan->err_task);
+	dmaengine_kill_bh(&chan->vchan.chan);
 	list_del(&chan->vchan.chan.device_node);
 }
 
-- 
2.43.0

