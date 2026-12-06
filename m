Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569093;
	b=GfrGrjlgMdtQdF4c7vausDoSMvUEJ+TZzKK71GB66S1Z6YY3nFwrYEG4rH0B2P5lfIer
	 FlPyGmpPCevpVNYC1mk17ehvEF9Z7WNcFRIcpv75G0KXFrvL2OKSokxR4T4XxpWoCcx8F
	 kH3hiFWhneTwWxJMxiKm0LNIi42R2E5gOCsPglhxGRaEUz8FwwxvK/AnhI95oRgEqIhyp
	 IP7QItJL+CUEOFLuD20e0ZKSf/7ES9h5Y4EqAcdi6KuQlOIYNLfuMtVmiy+2WFwP7J0j1
	 4cVij4KY0gQCoNgwJeBIOvv1kf3L8wkek0sUf42SwUSyOpXLe7oVLalJfykCs9ntymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
	b=1Ez9nplRvout9BkGvQZawVYAnlXwsVYhXErMmsW8X7Tk2A/zd2eW2bpKcFhKi1+8mtte
	 /VXIFCUCCZIwZj84bFO27I22jbjk83aSh97b7yKFmZo6TAFl5jrVQLhZfLvLYS6XAStIA
	 +W0T+Zn0ldQ0s4ZLjsGtDH5m8yIsj5IX1ArkYDWfS2VulX7USda2+ZRd7GT59UFPFhXsR
	 a/jykQgB3DvKR76Eh3/fSce67XO5tNnnCVqXpMLAuxg9UhPG3iGHUYoi4aNWZQ+0yx8Jm
	 uhhs7yrTE0/iEx5DqhAnCglA9OkWWkEwj23wDfVM1tfeEeOyJcOYT5SC27M4AgJ7tnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnsFdO9s;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F79606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F79606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnsFdO9s
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso16187695e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569091; x=1797173891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
        b=EnsFdO9sk6d3uijlMoB9KCo9C/hal+iIAk66Gj8HctjhQahF23dsWbUfvWFNLOZPUQ
         wt7GDIIibm3V8EJj/YOqY1LdF39ewYYFELYL7FJk1gip0EZNBYojkM1e67+hRU6zgcm1
         gGiLLIdLyy7w4gfclDvtTB4VOsRKwRrlef8aAj1zxe7DOQUhOWPX13QW+ar8uL0GdZ8D
         4DW/XTYKN2IfUFxISvXfdGP+JGdS41f+pd7sSV7m4vDWfP3Ir2okeh4hdzDx+5BBV3it
         oaBGyits1V6uFSDyTlMgq+685lS5dEancd+WtYeAzXh657mWbpYcVZisNSYaw49PgzoB
         kOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569091; x=1797173891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
        b=cyYbbq7VpU8g2VpuIwWttv4jbr94M49diUy4A4ORAca4dPkHuxuj3YUoKgnSTd7ec/
         QTTBgNSYPUtaEkmYIvy9xVvc67sb8kIAPORFL/9UjyBnSm/HuKd/vZlNZAu5QEcKrUGt
         GFzXOIk2FjYOmL8t6+cvYOdV1IMsohH+Js6NA3lCcQXGhTc4nmTxPy2aD5Yb+HG7VXkI
         3VlRlTdR7tUNapZUSDXGWHF+31OaHs91ifCCfsuhm0hsFr/B/stdyygvAJvjWNsWuEQ3
         r+rAPnSLACOfj8dDuDqHXrqbHjpx0Qyt9ulgI+fqbwvKiv94wVzN5iZtIWaHIgHFN0NJ
         JD4w==
X-Forwarded-Encrypted: i=1; AL+hErEY8Mnu5g/rS9CjAGqC6G32B0KdHu+U+P9mNZ3sw1CP9wUA6RXj/Kbipc8jsA9mZbkpUde6IefQhzPNOQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VrhhItsWwtf712wyLpEEsxLPJQwCbpzNs90+Zd4VKXmqbOAlg
	WVrPq2KTkzf4MzGs0LEEpplt1cJHH8/lpNrxK3Cj9LKKBblR1KYsakNo
X-Gm-Gg: AZFdTZcSYpToZQm0VPrmQ+c0GyK52FD0mVKQDe9zhUysX2xIoXxAdCOH5ng2PAQWGYe
	fSARVax+yXk3qogq+8+SBgopUu7megCO8biLSVIAaHxCxtEf7Oe+KLEE/30zELzXTB4IB0lNjSZ
	tquRhFHNGF5wkxxTNAVkp3KIeqRCY9t+af08hYPqSQiYjEzuoJAfXH1o1XMAtfKGWEFZMGy6Wyw
	LUpC61FfO7TOdS0gAgf8TMByHltYZcGl2cdtO3DRNL59dBWatdugIKY21Z7sciSVyKnxm8FKxll
	vXSMxYBMgLGMr2OeWnGc3TRuL+dtbR4OMrvb6maFWLeYfLY/Y01p/L7uk0vYfyqgKYDlcZXcNHe
	9iJZWY6UfoXMYgkMHrH/rJAp8bOCyEUK6cjWmBiwida0XOtvrDW3jFZFryz9ND3zAMTVHAs0Yhf
	ciTGHVGgs7z2AGpc/uPF7iXXNXJ+zdC+Z6FoxaA/wa6L3XzafQPe2uf1JA4+MFWpKPByawdFoDe
	7DLNK6VKdyhOsg8hDCozBhW2+oBbpNbh9Y11fRQctVJcJmBglcB2MY4JVbhpmNcfr+YGuc96u8f
	U7vnR49zNcYPentjGMA+CRuvrgvn2G//7yKTv96GpKWwR8xg+oBScKRAFnVa2/4g
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr147427205e9.1.1796569091506;
        Sun, 06 Dec 2026 06:58:11 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:11 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
Subject: [PATCH 1/8] serial: 8250_pci1xxxx: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:38 +0300
Message-ID: <20261206145751.25751-2-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/8250/8250_pci1xxxx.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_pci1xxxx.c b/drivers/tty/serial/8250/8250_pci1xxxx.c
index 72fdb1bac2eb..607245041509 100644
--- a/drivers/tty/serial/8250/8250_pci1xxxx.c
+++ b/drivers/tty/serial/8250/8250_pci1xxxx.c
@@ -10,7 +10,6 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
-#include <linux/circ_buf.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
-- 
2.56.1

