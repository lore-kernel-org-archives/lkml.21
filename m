Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096169;
	b=kOnDi5MxXABtps/YZyawUl2c7ur5XHyQst3t+Xq+RAalb01kLv60++lReTS5ql3Hrn+p
	 3Ep2DE98OertC9d4d8iI68oBmuz2IQAANkO8XobGc/EsBx8dSc+dbpTwuXm6OAz+A08Bn
	 vnbhvI2UrNSoUV8l9Qe2WjmgXwJMhWfzxo24fgA1A6qzcltmNS0AThAXzUpqThpDy4Oq4
	 cjQGzQ2w3guoUMRA7Rgpje495ZtUyYW4iOYFHmm1mu8IxqKJ4Tl2KP4nvD8d9gJX147yg
	 7To5ZhaPe2ccjdYNeikZFfCEEtoxvMQmyhe0EAF/Qq+Dp5/INe9okrBOHRLAwRu4T0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tx2URZrvABMisumuST5egNqos00Ix1LGh16uOBYWos4=;
	b=SFrqKh62oqAAWRZNBWjtUZUF6RLKlsRO6k4VUhKSGQ2aXekjHwxHu6c5JodUotFh3Xlw
	 v9juTgGFFVgyKVrdUWoh8j328Yac0W/Tusc1Kc6Qg5JHShaTNuGoVYKAQv9HenA2OTmjI
	 qZu4qPUl4zOw1pLNJXZcQ32kX9yuvvLhXvcYVg38JScvi7UGr3T7pjt+34rB5scKRvghv
	 emEd6farfe8hdRKnQ7xgrz4Ki62xItVNcg37pdsRxOXqut88im1zGp075YBzU5fFDa0wX
	 45hffL+eiQOaUKCOcNTdvZ9zmMQmnxqonAB4hBvOjuTwie2mcaMP0PYu5b0kABR8KRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFHtLGvb;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4EF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFHtLGvb
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1786888b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096169; x=1798700969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tx2URZrvABMisumuST5egNqos00Ix1LGh16uOBYWos4=;
        b=nFHtLGvbbX4OtfvLdlCgEOvjK6Jc1GDablA98h5Vxjq8wiE698DQmU3X268byeNIK5
         wCVIfnqOhgu9MotUtEDwOgihUUrxnPVGxoKqxhVV8klhAumVesLt+4wdz5L87o+OY+qS
         WMERnV7njvoRT1iayHYYuEujkSFQlZjiNLEmq/QpoVAV6uG9QrBrpuAP5XFVAUtvCl/a
         arABHecj6m+APNUZdVVeimtZrScyS1mVGOU0Io5dKtHKqbdWRAfN2dk5IPEA+8iyfTJw
         zd7rJNpEksf0bHAOWiJxBnHwdq7BYJTVepMBBLhhaYDWKK7gwGj+/7CCYBYD1p4SxwJk
         MIfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096169; x=1798700969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tx2URZrvABMisumuST5egNqos00Ix1LGh16uOBYWos4=;
        b=tlSrvzEDA5Jom/2pHuGPnuJfJBYK4nzLKO1HHRfnc5ylfUM380A3qNVlui8fMcYdMB
         ii4V+I84/1MFqOKDwha9gDOpgMAF5SQuh2Kis4wNeKqQ3tRyY4VYpU4H36G2XzP1vZVj
         lJ8XckZBKq9ZrAG6OrGEmNxok5ApRsUjheCq8vbIxkDx8fDwmlRtv64cpkRWIBfosiKv
         dZdIrQu/99XrXQr5Ss8qKYEMqR/KMn+beIye2ESo0d/+XDzqbqVLPMbLH7bw8kAH5La5
         C5++wSfpEZf+Tq4hWs5l7TdTws0GvWUStlxz2N7nY2kfLLWssYT3+c2PfMCT9npPU4lr
         tAww==
X-Forwarded-Encrypted: i=1; AL+hErHXQBZNQuJs3uVto8dYRe7Z1Nj7BfjAJN/9y+i95dxp0F4iLZL8dZll2TL39lGPy+AeldSI6EZXH3is4qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC4uFdfVQffHC6LZGNBAwZ9em8BOACUnVa+z//VLk+d+KqEWKb
	3sjKJV6ZoXa/1ODaZWR6WOXyXSObwfJaLm/z5ZuiiNTZeYvSkM0mfqKU
X-Gm-Gg: AZFdTZdAvK1hsXI50d7yiTkblgWB/VKMU15k2yuhTVpbGdlGvp6NP9H5zXSiKM1N6O0
	leb521ryzEDADzQbKyG/VHpdoswH5P1Ah3pl1h6hFDRXDLF2edXOa9L71nvcDYG0oJ6kK31sXSs
	31ANfAfozxtmUFQCLfPJ2ZEgLLip+KeqX97ekH1tAIqsNIapT3M3FBd6NL4OUvHXKss7DTxuOJL
	vdy+NaeqAFJBKiT8tjumLdWGsBT3WpBQxlQzALfZDZu/uW/UNQrA/mvnUG/nkBMzReHx+0ExLO0
	SqajQx4uzNNwHs7vg6m2HM3a7SDzVuIELTLeSLAmRV9VtxSZ/cQISFamhKSfwLMHs+yw/stsqez
	XzjW55lbYcMgz+zLw3FwXx0N78oyQlgJybcUyOsdn93mWRpVLniJeve0t/zEz9KLKFTJduUW380
	zAp+2SF+Ia5IAKBF6g2hEoPyh40wx1ZbbYrT21Y/2P3rTaQa249kxh988vklzNkYZ6sl/6V3U0g
	MQ8KamXChh45VaMiM6WUCs4iByujp4Adq+B5Y//sUIm4G4KtdqM9UTkZngYQDpYdomYIC75IsuM
	qQXhLpo32xBfVSRKnLYBzIhkHlDiLS21rl8Y9/+boXY5oygjiuEp1dqYuHFmflhtebJ5+Uijmdz
	pWC1w3tQXlZGs
X-Received: by 2002:a05:6a00:1743:b0:8df:7343:746c with SMTP id d2e1a72fcca58-8f274da3f31mr7512231b3a.18.1798096168582;
        Wed, 23 Dec 2026 23:09:28 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:28 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 0/3] most: fix use-after-frees after device removal
Date: Thu, 24 Dec 2026 12:39:19 +0530
Message-ID: <20261224070922.153945-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Removing a MOST device that is still in use, for example by unplugging a
USB adapter while its character device is open, leads to several
use-after-frees. Patches 1 and 2 fix them in the cdev component, patch 3
fixes how configfs tracks links to a removed device.

There are other pending patches for the same files:

- Patch 1 conflicts with, and also covers, "most: cdev: Initialize
  channel state before registering cdev" from Runyu Xiao [1].
- Patches 1 and 2 are close to the locking changes in "most: cdev: take
  the unlink lock with interrupts off in process context" from Sasha
  Levin [2], which fixes a different bug.
- Patch 3 conflicts with "most: configfs: serialize mdev_link_list with
  a mutex" from Yu Zhang [3], which fixes a different bug.
- "most: configfs: ignore repeated create_link requests" from Avi
  Weiss [4] fixes a separate bug in the same list handling.

I can rebase on top of any of them if that helps.

I don't have MOST hardware, so this was tested in a VM with a test-only
module that registers a fake MOST interface. Details are in the notes of
each patch, and I can share the module privately if it is useful.

[1] https://lore.kernel.org/all/20260910091719.1283885-1-runyu.xiao@seu.edu.cn/
[2] https://lore.kernel.org/all/20261217130421.2741545-2-sashal@kernel.org/
[3] https://lore.kernel.org/all/20261026125607.73453-1-yuz08559@gmail.com/
[4] https://lore.kernel.org/all/20261028115119.902049-2-thnkslprpt@gmail.com/

Danish Khateeb (3):
  most: cdev: fix use-after-free when closing a removed device
  most: cdev: don't use the interface after it was removed
  most: configfs: fix use-after-free of links to a removed device

 drivers/most/configfs.c  |  28 +++++-----
 drivers/most/most_cdev.c | 112 +++++++++++++++++++++++----------------
 2 files changed, 78 insertions(+), 62 deletions(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

