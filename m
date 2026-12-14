Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268721;
	b=sTdO+/cvlxWpbFBJqfjzOaNrRIjVFrGTESN7IhZxq2TELURShq60m1MDGHipsldm/2sK
	 73AYsOepYeu7TcVwzAGAjqdS0E5AqEJHpKs2wZP1W10CCUAOOdvT0MXmXDgQrotWtERHI
	 4FnDD8IlW6GSH1IvBN+nM1xPCTArsp3Xgkqd0CESjV3qctXcga1roFKskY3ezRK+HUaX4
	 KTUOYxZ+Ic2DPUUE+9ahLdyPCJ4QawpZ0GM10SkQQQUAIBhT5GnF89t/4cOtkvi1TzyjK
	 kTv/I5dXPyAApNV5hZNyFtyUCWJUe6sHIaSuJ50iaxXM6HeUOxO3zFd0euSmMDmnw0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
	b=etnDS9rmTN4N9OwR0xObHJV/n4uZZLaCGGCsIMQB9Ojg+NXKbN455DTIMbhp4pJIXQ1y
	 kuf+1fC43qGBsr2SpZwYR2J0VZ8qiz8qdz+otFjmFlRF05qGQkgwm+wNQep0+W2i/jJjI
	 BmShM0F/DlfuE+mZOIKDVjQr92RlOqz8pgruLYtfRh7f/YhDqynVVAFCgVW2tsIArXx1J
	 RxDVGI7FnzRKyzbPPoEqX9vbQ6wWXmYZ8K8Op7N/u4H1e5uDBu8UqkYCq+k/StW4aD526
	 cBUswBTkE8pYmNBOCdG/zF7sKX6b96cSrUZkdzgyAxHdgfdzaYqCF0XBN7RPb+DCy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0b3nraz/";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9D5606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9D5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b3nraz/
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1547984b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268719; x=1797873519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=0b3nraz/AJ1A6I8g2hlDaGWlcqhD4rIeo+AKThGeHXVGsW2KzjYgSDdXpUxIFSOKDr
         9NaD6naUPj34a2w2VBoAZACA4gTrpVXXpNiWNLr+if/gZd7z4XTZtR8zcRT1/drAQam6
         h/zxAdQyusjNAT+H7eAEDrQ6RBuK4D9h9Drt78sqGKZq4nvFqO9U9SLAD+B46GNlVRW0
         L68vw4Auzjx7xCbrybHUaKxUiMWcUCY70FHEqkGzOIBndmV3EO5opRYZ+ZMB+Z9BmMiP
         xd9UsRlCnkQh2Jpail1JydyLp88sTF1ZrgY+vLY5NgPKeKKhR1HSiGHa8tMKVo16rlKH
         ThyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268719; x=1797873519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=tP/rcEzYVmIWAa3QPoTXxapF6w2U/Y5As/E9w0n8dEMUEu0vDkqDBLEE8aOFYYHYP6
         cpsAwUtOSqYVZ7UxYKmlXaEKQdxzZNl4U+vhjx7phx4ks9iQFwONj0psu/63MMTTFKa0
         ohCjUDa9RmSHvLcaowb5/Q/MXV9TLIayDux/sAxcnGIjjR0ZfGSGWPeGawG7JaGvHhD4
         2iXIO4C1eM2BTYXame4Eef3DUeyXF+H/vhfK7f5SSCwuvXD/n/KI53VpKhr/+JrNVRt5
         2JHtS9xQTCv1S7QkEZtF8n0muI8Oof6OBguQaQgYOKeeTHGyrJD6OtL5wD/UKL7Ktx6V
         Uc4Q==
X-Forwarded-Encrypted: i=1; AL+hErEOMNRdveX51txA8iV8/5vTKrL7phahBSQzAmyWDw4h67VzMxCLz7TcKYFJGqEPyxji8H52mJuX2rKsCyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEW/D+UavfABZ+lNO+jfO5WJoDg0r6ONcMkA9tL76gn+UI6KIt
	l88WcCEXu6Fqg7/mTvUlhnjwLB3VHtGyKe803HYGbuDNunQtCHawson6
X-Gm-Gg: AZFdTZdV/Qt4X5vm6XP8WWD/ZwgBayoEcxGQpmkuDXdTinvrxWlFfoasv50fqITqN4A
	0ZptXAp57HRVRsRY9hnkxFzuKMgz1TFYEbY7BAuC0yL4aZtDJEM04Hp+JI+MxvA2V8c4+tRRHfT
	yPa+IOkcSM625NyfUyqO77gKYMxRQ+rUQsFZI7R0hQynmwS9E4SIpzWYhfwmWiL9BugPCOnxW53
	L28oU30+bMfNCuG3rpWjqNy2bfMkFS29c240X61VegfEdY9neJ02+c93ecPGTyG5VitgYOOw2YV
	qoN9O6sjV+tkGSwQ13x6286lFKX9dv4ygXfs3oWLwe7pKkxKMTI+u/JEFIgbNvYS4JmKIFoC4z0
	W502R/Vv2CT44yikHnAppk3DLQwbj9/dMJXOfS0OCn9LAQCAAH+53LXStVejGpnfVBla7GWzQ2P
	fiFADJqA2VbxiH+AD2T080SoS1RJAGWvF/mZG1g83cnYmwa3K/b9/sXUKC6kzS7xiRkwxjcBN6J
	fX5K26BLzhGTVRsnT1+znnka0Os9E3n8nX5RbQ1ehX5jvBXHlDehITSmW23wGeo/vUTgOmd7/EL
	ISeDeksHtJTulfeh
X-Received: by 2002:a05:6a00:2993:b0:8a0:70ff:ab2c with SMTP id d2e1a72fcca58-8e9eb095543mr4702763b3a.57.1797268719426;
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad753sm4013877b3a.9.2026.12.14.09.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double DMA free
Date: Tue, 15 Dec 2026 01:18:34 +0800
Message-ID: <20261214171834.68328-1-0xbeac@gmail.com>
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

unicam_async_complete() does not take a reference on struct unicam_device,
yet its unregister error path calls unicam_put(unicam) after
unicam_unregister_nodes(). Dropping the baseline reference acquired in
unicam_probe() frees unicam prematurely while the async notifier and
platform device remain active, causing immediate use-after-free accesses
in async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

In addition, both unicam_register_node() on video registration failure and
unicam_unregister_nodes() call dma_free_coherent() on
node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
free when unicam_unregister_nodes() or unicam_remove() runs:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

An earlier unmerged patch addressed only the dummy buffer double-free;
this patch retains that fix and also removes the extra unicam_put() on
the unicam_async_complete() error path.

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
  (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
  QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
  and verified 10/10 iterations pass cleanly with this fix.
 drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708cdd7f..2832fce0ff5 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
@@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0

