Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972584;
	b=OxBOwqXl8tBh7PKbN7WlTlNa39g4vH6zNzw5eNaWaiDhxfLf9D0Kv4glsJjo9XTpzL/w
	 CDz7MrnjmOoPlGqFTVd8lO5SZJcssBPaIIo8Extiw3plH31b37OjvxQdiuF+cuLTsU1kN
	 kqHqlyrEAKs+XxsOc7WWrrG133objOfavAdc88J98ZRI1PA4pFKYdRZanK7ce111lBr1m
	 j668kZev0TLfx6HvV04I/aoWaZfRJnWNB0AFfd0h0ahQiZ+ph8vyS5D3oUi4fJMaXWuj9
	 YoB/fPB2eSrpuBh20ydi0lCJulpg5SbzTf2b6iJSlmDA56EUe4RIA0tVRlRrrxsdUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
	b=3s4HsW6rtOFClRs20C/GcYcOBQI4UqEIXSkMc9ZQCxGijjnbkVlqDVctsU273E/n5FsN
	 KwyLyX6acOZTar4VGqLLb7zs/PU7vYVm3LbkGFb0BM1FM6HZK8JGvV+VjD/gyzxma6lHx
	 o400VXV+xRUhDU1tptWuwCbEtoETbO5X59pTJ57euVpZtYCI+cespSU1EGBcAtU2EdWY1
	 80rP5e6VBQZ/Klrxg6PxJ+2yGUW6jtV8gWHldU82yq2ewB0G72Gs6Y7KHQGoWRQX1l1bV
	 jjffmgcpQTsMy0tm8GSFnb5HwJWHFIOX36IqhLYsx3kRNoued+jjKcMorzXtpO/DWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4ULb+oF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4F6606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4F6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4ULb+oF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3863db981d4so13658564eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972583; x=1796577383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
        b=G4ULb+oFbNW5aCK719vVr/eTegmyP6YM/6n4CQ+mEVeA/2BZcd0BqESdECxA9CMAGQ
         gp12Qb619CvEzotwk5dBHRsDEyqFOePgQHTUrJYtF250snua1SFSL/gk6mO6pQmoRGUY
         SC3zsql36QeZASlQurmTYJqCEC3pv6tshMXb6Z7LQ15/eCXIoi98OUyLrO4rtmaQFYMg
         rP/Ez2nCxug+OTIoiMuPFC5dd9ol11yJhtWREjtBJj7hQX+4WRHVTJKWzuo/6N9Wl8Oq
         ka7pUkjGLsMycbcLrRO0DErxS7L9/SDiaRfUOw8HJ5lvU50ZpiE4OHdzXk8gpmXKjH4j
         Ze9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972583; x=1796577383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
        b=FY6Mh0P9MUfGjPNWpcJdepZyyYD0JsTtwaL/PY6kJZwelRYPOaQuMnTs7DpzsZ6ctE
         zlH9JpouVEv4tCprEpItE/tcxGUeiupHmlkQLl0eAer1dunN9gM7GOBV0c0lMl39OcB5
         M/jK3nj5lHUpBIBn4G6PEqYrVTyFTuPvUsIbRNjqp9uty22bt01DjIxVRA6Spe6VUHWs
         p/47xVmyQeP+YbSIxojzHE2/v3x/UC5oFFSGP18hIqMSWAi4Mpxw3e6D/NSfDkfJLr7C
         5teBjjLL/+E9i1mYnO6Bqcv02/GCWSHfYMGAp8rG4xXzdYvnd0k/45JPTLs3yafBGh+D
         2EXw==
X-Forwarded-Encrypted: i=1; AL+hErEVHbgyvKL96wbwtCwHSoonQfa2VQCuYc/XWgfmPl2XevBk77usUCteBO6iE/cLmnU8KxpAlQ5/LsJRuT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XxBPDFYvvlwE7VwdsVx1n3ZhUFPmRctsHqImG9bVNAxHePzOf
	T9f4a6AcqBC2YDAL1KhnlytVSVSU6dbHf+1gwzCCRo1t6tn2Wal8J+mT6DBDqg==
X-Gm-Gg: AZFdTZcWcKo+/DtICA0QICKC3xrIidR+N9Nurc9Lg35Xm688oFwaLA/yYmndIOwPj5K
	lvy+2SZEuoUTz1CQfuuU5tcZs32BSKqWMcVqj8/6NWQGl5Id6muJEilfcCBjczaz77a2Xv2FKBB
	de3SWa9oanWSdDiEIx1d/j4MSi7eeIS0pOR+306gzn3/UO5O1KlaA9ukf47kMrLXgPT0p4kxCH4
	BQ1xTYuaZFEXfK0700J0p+kn8svvBEN7TE33Yxs68m5BO9IrsblDL7c2Y9KGkyoBaL3gG/t5tsh
	jGfY/uiOo/+Z2V4tpXFYtI+M62Ul86QrJhVRLuf6KbcNmwZxX+HefUiaRvNEz/kLzqw+p/o09/9
	Jav5smclJawFqhyCSiqwkdZHck/WCtz3R1S6jKm4JNrdrQC3Ips2U765cRdAF5NrJ08PBLCp0a+
	x0VZfqNX6Y7zAbj4S3KZCrr9URfEm17o6MXBe65PBMLVQ1ZZSL8Lhj709D/Qyreg+H/xPABQZEx
	Ew8Qzx2XJFG4DKxGVdA/X0pkNZZG6iqOD+N4d/k0P9zu2REGrc0jIyAZzYfnmGQt/AN9InG9ho5
	iNhMOWCJkiVAtxeEts5Lfj/oytNVwtCFr35XmIAxNoNW3IL86ottk3U21MDa/rOl0Iaj
X-Received: by 2002:a05:7300:430a:b0:379:7bb6:9c4b with SMTP id 5a478bee46e88-385717083eamr37465295eec.39.1795972583053;
        Sun, 29 Nov 2026 09:16:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm16866080eec.12.2026.11.29.09.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:16:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: =?UTF-8?q?Am=C3=A9lie=20Delaunay?= <amelie.delaunay@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmaengine: stm32-dma: drop the runtime PM reference when suspend is refused
Date: Mon, 30 Nov 2026 00:16:16 +0700
Message-Id: <20261129171616.487312-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

stm32_dma_pm_suspend() returns -EBUSY when a channel is still enabled,
without dropping the runtime PM reference it took, so the controller
stays runtime resumed.

Call pm_runtime_put_sync() before returning -EBUSY.

Fixes: 05f8740a0e6f ("dmaengine: stm32-dma: add suspend/resume power management support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/dma/stm32/stm32-dma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index ba8121d37f51..5e1bf8cdedb3 100644
--- a/drivers/dma/stm32/stm32-dma.c
+++ b/drivers/dma/stm32/stm32-dma.c
@@ -1738,6 +1738,7 @@ static int stm32_dma_pm_suspend(struct device *dev)
 		scr = stm32_dma_read(dmadev, STM32_DMA_SCR(id));
 		if (scr & STM32_DMA_SCR_EN) {
 			dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
+			pm_runtime_put_sync(dev);
 			return -EBUSY;
 		}
 	}
-- 
2.25.1

