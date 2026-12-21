Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834144;
	b=B4qFW5xBClAE2qu2fW9H/AvoK0C2ep2dl5Ig5utUbzPA/PKRA9eTVLPBN/GO5aGJkhqz
	 svZQBGjg/2+ZLeXf6ax0SlafLbBS+0Xk/+tgzzJmmQ3yXDwaJkr+VqLeIrnIcy+LWtzRc
	 F5W7Gq0F7bm3UfPf1cBqauW9NBaKUM6hSqz4zEw2/cooIiUvqEp1TSIbvEtBUIpoRQANB
	 jEYoXhw0gG7UdvSlXUHK1la31O0VECk2arKwxh5Og5gW7nqmNnb2NyvUtTdVe7cBnl2B/
	 Yvnclp7xbibqHccmASDohz7Ail6OzkAmEUFZUYLMk8uBnxG8SHB1R2DnjvrHuZfakEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
	b=aPYLZahidp/WNBG0mX4y78pBoFf/pggpswMXNB+Ce+ckOjvItl+wRFwqdp7qw3ZxxmLP
	 2SCTsjW/SlD83l95UVIlXirMKZP6HcYgSTLLeKw7UeFLG8A2zu2QQcknAZAfj7kITNB6w
	 eR73dHm+JScEZp4qS30sa5P9NUIpjutla4kC3op44aXWkX/xhZhAgRE0Ky9nvCrsO+Yc2
	 LJAWBfB3q19eN1hFoB3xyxHfQPSu3C++TA6TYWQXrWsSymb5FLiyjDnM+NMJc50UvNHMi
	 D1+dVo+6Hen9r66bxqH+Di41n1Ml0vwHRHiXHm6LRVwODykcuxlSqEtQ4L1sLPszXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eY5o/w14";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC2E606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC2E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY5o/w14
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17354835e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834142; x=1798438942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=eY5o/w14sP0v+BYp9WxnblK/xq8stjo+iucN3rGsMHrFYkJV/fYXnsiufQO90BJMHq
         2uuOpNXjLAZ1kYzK7JlzS7ujkAMY/eWGT08nWjl1THEcGl8z810nUyoGqgFlpNa5aE2h
         9v7SRScdkN5gLSxvB5ooWYBD2GKfZJYKSHW47Vs9hjMHST6UAhTz1xQkwUHcmbme55/x
         tios4VbmM6xpJLOb/7eT98LorBn7BOTd1dcusuu5mPIbuG2BsXrCVNYjX/TGeFwrIFWt
         zfJ7oyk3/VBx5Of8a/sLv0hytAHq7d9iFZGDrfehUkx2GpZUvbvVwltLNThjq8W+GzDi
         /EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834142; x=1798438942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=aSZ9U2lmfZDLkm30PsA7yuTHgsENMVMllheFSqbLLerrzD0ELtQyTuXdcIap/bxyvH
         ZlOL7Io80tSPEM/GK/4lObkYKGs9R74XktMCfiDbfkGWoZexNophB3SAgC2ccNKa1ntr
         2kQQz6EHCOcsXWM722K5J9YjCJ99NjkAGBZ7xG3op/tU2Ic055gPBUfhZFCQy/p8PS3b
         bO/q8SKedSneqpV6euW+GldsVzbhyPs8WIEyOHbQ7gFvox03TUHJ+REQOXMf0rcQKME4
         b3Tnc32REO73tpgjSF8vf/v3XmKSZjTnj6XnWOow4mhkO/be8ugVVrlmi+fmKu483HD5
         XigA==
X-Forwarded-Encrypted: i=1; AL+hErGp/tLnHu5rFN9ZyXkgkyU98oS6Cs5KDiBF3FUZI1062TwcgFErBQcntT89c2cKRALYZ3mKDcXB3hqCEeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXE2u23GfEwbuQQtHnGNqEfWwogjU/22ngSTAEpb7uIMpQFgFX
	bNG6vzHhMKh0hj9vJwYl4VweXMW0ZpJi6gdIf47IzP77toPC+V8PyJSo
X-Gm-Gg: AZFdTZcy3VNL5nNlv0Q0+lBDrvndBlo/y+2RtnQ6aim84/3z9OeRKHBGDgHmN2cYZ57
	wlPFxzfMFoxHbU9cv0THNfj3XAvkY9dxDSd+LayqjoLO1AuMwruZ12hPQfQNX+r5uxEsOaDPRIo
	NWPLppnrQFSX34LLaw0VxfexUObbCshYWwd70bPnxVpoA5ahTNCAgbd2EoPZW6csPbaIhCKTziZ
	QnJgtq/8Zwv/rWDywNhPg9pAJMNcvkdEf3dUt6bwQRcNs6NRJ5SdCHCaPtgWGM6uxgrVRyPOwG/
	itjjV06u2x9WRLXhFutTL8y2eWHAfiuylnid4wtcY2KL2V028jj7Y+xkBrJdxAchpuXJJqekNp4
	sAZ3fvKPwNGP8JJ2yhIRGpxyJbv5rNn6gqx7Fnb4aQCFZaI5JDG+4kIj042YEsYl1UFh4uSXQc+
	q+TK5nonXPm4paMgvzGn1RZgPAQykZquB+A47cy4OknSVyc8f5grAw17zp+GGpQER0fKKw3Jmd0
	1+1zluYYTDkCXPImuNpumv6t7KSd9e+ZR9mjoEdkYTWxuOOu8EIt0VRLDm/oF9I7dlqOXgizGP2
	hkT5S6OKCutK962NAYyGYK5UiYyRBUq/8E6446PuFP5YfZhnaL1o61QdJzeABSMShUm0+yQvDXz
	zPK8sqA3UfmERpRZjO2pGekTky9xRZzC5rLUU14jM5Pf6ZEeyvfXezFKpvUB3yQ==
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr34759115e9.6.1797834142414;
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 1/3] nvme-pci: allocate the host memory buffer with NOIO in the reset work
Date: Mon, 21 Dec 2026 06:22:01 +0000
Message-ID: <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme_reset_work() runs with the namespace queues frozen. If
nvme_setup_host_mem() has to allocate the buffer there, it does so with
GFP_KERNEL, and reclaim may start I/O to the controller being reset,
which then waits for the reset work.

Today the buffer is kept over a reset, so this needs the allocation to
have failed earlier. The next patch frees the buffer on hibernation,
which makes the allocation happen on every thaw and restore.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    New in v2. Found by the Sashiko review of v1 2/2.
    Compile tested on linux-next; the 7.3.9 backport ran with patch 2 for
    29 hibernate + restore cycles, a new 64 MiB buffer each time.

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..353e1acd95d2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -22,6 +22,7 @@
 #include <linux/nodemask.h>
 #include <linux/once.h>
 #include <linux/pci.h>
+#include <linux/sched/mm.h>
 #include <linux/suspend.h>
 #include <linux/t10-pi.h>
 #include <linux/types.h>
@@ -3646,6 +3647,7 @@ static void nvme_reset_work(struct work_struct *work)
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
+	unsigned int noio_flag;
 	int result;
 
 	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
@@ -3692,7 +3694,13 @@ static void nvme_reset_work(struct work_struct *work)
 
 	nvme_dbbuf_dma_alloc(dev);
 
+	/*
+	 * The namespace queues are still frozen: reclaim must not start I/O
+	 * to this controller if the host memory buffer has to be allocated.
+	 */
+	noio_flag = memalloc_noio_save();
 	result = nvme_setup_host_mem(dev);
+	memalloc_noio_restore(noio_flag);
 	if (result < 0)
 		goto out;
 
-- 
2.43.0

