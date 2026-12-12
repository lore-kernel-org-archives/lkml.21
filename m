Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046101;
	b=jnSwP+WTkdyAAKWkNDPgiedDA/3gXCgX2zy8+hbqevrc+q2viwWJ00HYqNwQb9yRzqcY
	 4xLRuVbeofr3+nJXBD5SsRYbhcyDF8kJuviFxPBgXUx75aDwh/a1G/2uktzdG97bVBsz6
	 wiLgZil1wwJdzzL2F0/pBPZVY1xMffdjjpdyLmWkMpw4RTNN1Jm/89c9ihoUb31NQEPI6
	 q0XGxDz4/0wGUSgTFNW4c5lMyGn09A6u8bSZ3yfL1snNJjNUbRYXJ1F4nLrLuM1v6+oPT
	 bc4QWPlzMlZKL5+0yFKKiQWLqyo9vOMHF0kMitKW9rI0S6KhC8FaBwZrdcB2DNz/SeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046101;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rULKnuB2iH/wTG0KQBLLy6LOYqt/UoPa1bwQRoP/NXI=;
	b=RVi2M1/VlZU6zfzI+K+ERFWeVzHYEXmhRcrFmQ1a/rf3cZ6ak8C7hml48CAe8gpkP+Vr
	 TLguaazLukrMrSOQosN3h0OitQDIYlN9y8E1TRTt2YeHyZkvwSaC0ZzJnD9Jt0OgU6K6i
	 aPPMTHtFn+NV8K7D9ogmT6p6kgfYzFdhQr50wdAcsKOQZMWNymr+o57yFJhq3iRrQZKSz
	 /ijbJP7VDXbeulyIsOdhepHNMlKiQJ0gmrrMTp/Y0FIzAtg4+i2hsTNjR3wrmu3pgff3L
	 sPEJHzYr5bzLNHK1daqrdmfUqh9RDjaBwAKf+P6fCFaahjsJsBDXZmGia2npMW6v+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=wYPkAaH9;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DEB606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DEB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=wYPkAaH9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797046089;
	bh=rULKnuB2iH/wTG0KQBLLy6LOYqt/UoPa1bwQRoP/NXI=;
	h=From:To:Cc:Subject:Date;
	b=wYPkAaH9KyHIGT7oEayp/n1KJ0gGbYIjiyjb1SgQVgYI7DFBc+dS3DDE8lmuT5ia2
	 6lbUwcZYac9WYi0iCzcne2b8HyspFtSQqe7WCxv4bCkcuupQRBT/rbaQfV5RFaN/MI
	 wAV8o7WPWYoV8INv+eUOeUo0oLRINpFR/byJ2Fwo=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 70631EA4; Sat, 12 Dec 2026 11:28:06 +0800
X-QQ-mid: xmsmtpt1797046086t3gf3lug1
Message-ID: <tencent_6FC847B01F1D64D1126C7B1EC638C71F0907@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznXpMMqve4fHGYC1Cm8YZhIBDYTnjuMoQVtTu2HS0a0a8MN/l2aG
	 uXoDPF0fYPyhY3W7ziiyqJIRxjBBNJGUXWgMFhgX2S1aie1wJW+YfBG9ng+xMVu0CWGdmo6x7sV/
	 G2ntBvIHfbjw0cg0KocFy+z7Iub9iUw0z9Ll9Ya7CCWUC9jTDEwR7j/QjRbfKzdU5zKGsJqBt3/E
	 cFxe8d0ORAGzd+Q/SRnGMH8wz5hW1BkXDubwf6uKY0xXiqWYOshoTElkcMOZjZ1jxgSGB1Ctrobg
	 dX/BnjC6SUFKqUVyXJTC2Qr/HcXO2QGBnGv4+T9YF14uQUTi5eHDNMj614sqcILVHroQRqtE6jIl
	 S343/9ZxB+Cd2R5UD2Z51vrq8boo81uq9Chm9r3N+m0lbXjk/J8nGXiPpI9n8XaPh0qZZVUrJnwz
	 eUcLXLtJ+fzJZVNB4RDh7bk5gmeNHUgbokWTnktdmRXAiW8g7joWf1V9O0OQS7Xjod43b/i2LcK6
	 MI1Lzfcbl53YBhYmIbx9gRmqIQjtroBFVC5yJ0xfzjHj+MpDRTANbD7nmtoU1SlKSs96aS/uKDI6
	 kjy0U3gsMT3GbmyvqGKb82Mlc+NmZkbX7w92R8X2PBS/u3UowFdvIJPbRDbMqOg3emVvQ1MRq2kl
	 CpBnNqFhtXx62Scn1BMuYKI5/MJjoiP/p5LbcttcXJtr0SRjgQPconN1lkyhe8WMpvKG+oDJQ858
	 OkdGHjC400GLLJOqhNMv1fNO0cdoTbI0FAbZN7XaVNaVXAwEtkbxLh+ZsR7SnKlXTjVuc2mxbmiq
	 rKrX9AKfM4JJ5TS0EtoMzozB8trQSRRxAdurmtS8aP4K1eqa5Dz5f8uFMYrmsBWSk64KieZhYdxw
	 Mn+pTwUsXjzqnQNbXbCiFuYPM/HTUm65rbv5eQxbLMjMSHmGDlZyPnTZsCZznZiUNb9SqQKrLycN
	 PfJCFlExS9jmNu8aUYpXAt7LjjCKz2Wovq+YGMpEqjaoDDw9B/d7iFAZgJ0cOGTE0iNe9x2wJb8U
	 V+0D0G8GULvfcuMcqo7F1893jceo9fxe5vZsVb4DPTgGYzg+g2olZoD8q/jPg=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	jinqian@android.com,
	zyy@google.com,
	rppt@kernel.org,
	kees+treewide@kernel.org,
	o-takashi@sakamocchi.jp,
	dakr@kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH] platform: goldfish: pipe: release the IRQ before freeing buffers
Date: Sat, 12 Dec 2026 03:27:58 +0000
X-OQ-MSGID: <20261212032758.25937-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

goldfish_pipe_device_deinit() frees dev->pipes and dev->buffers.
The shared IRQ remains registered until devres releases it after
goldfish_pipe_remove() returns. An interrupt in that window can
cause goldfish_pipe_interrupt() to read from the freed buffers.

Call devm_free_irq() to wait for both the hard IRQ handler and the
threaded handler to finish before freeing the buffers.

Fixes: 726ea1a8ea96 ("goldfish_pipe: An implementation of more parallel pipe")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested as root on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled
and a synthetic platform device sharing an IRQ. The test used a
kretprobe to delay devres cleanup after goldfish_pipe_remove().

KASAN reported the use-after-free in all three runs with the original
driver. One run with the patched driver produced no such report.

A reproducer is available privately on request.

BUG: KASAN: slab-use-after-free in goldfish_pipe_interrupt+0x115/0x280
Read of size 4 at addr ffff88800e639014 by task init.sh/85
Call Trace:
 __asan_load4+0x92/0x100
 goldfish_pipe_interrupt+0x115/0x280 [goldfish_pipe]
 __handle_irq_event_percpu+0x1a7/0x6c0
 handle_irq_event+0x65/0x100
 handle_edge_irq+0x235/0x4c0
Freed by task 94 on cpu 0 at 13.502902s:
 kfree+0x165/0x700
 goldfish_pipe_remove+0x59/0x80 [goldfish_pipe]
 platform_remove+0x4e/0x80

 drivers/platform/goldfish/goldfish_pipe.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/goldfish/goldfish_pipe.c b/drivers/platform/goldfish/goldfish_pipe.c
--- a/drivers/platform/goldfish/goldfish_pipe.c
+++ b/drivers/platform/goldfish/goldfish_pipe.c
@@ -864,6 +864,7 @@
 					struct goldfish_pipe_dev *dev)
 {
 	misc_deregister(&dev->miscdev);
+	devm_free_irq(&pdev->dev, dev->irq, dev);
 	kfree(dev->pipes);
 	kfree(dev->buffers);
 }

