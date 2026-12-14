Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248389;
	b=GluyB7oVM+G/0arEgnfjtmbKebgNGX7GEKfv6ySNhbMyQYqTcmXN3fzfKPFfEnkxjNyV
	 PpJTOjoy4xZ0KyuDKLcoDz8nQWGarBeO2W1biUusFVZLWjVmf6NSjC6Bljlgp+ykk8v2p
	 vlAaQB8boap/CXNpszejTiI4TB96nZDLKgW8Wy6GlN4Wx/ljz9a/gKOqDPEx0S6e0EWtG
	 oRIhnofAdNiZoX8TRXAQD1ggic8i9R12fGIZTb4Tadt9dCCv0PO/n3VggFUap90WY0V3F
	 DxXm/2d15lTlWA6pvCR/rw+KEMpV+xQFUnIJCXL+HWY85X3sOcah6ZnT08PimtIbfqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
	b=4VYcwJO7eBXWuuhSaeE3y6ijOF7aurozs8LIiy5eZua3aKEYBHumsz6BI4xh8RrdvFoJ
	 aNjzruQoGtI+HyGEWDk2iVwiXYQMPnMCCiW151+6EHq2RFCCxENzjwfoUAWDtq4iViHCO
	 pGUSooAP46srQHJ3SD5inIgjmcu5YOsj/WBuJjKxz9qyFeIcuG44dnI3b4Y60Qkhev+TK
	 gvmORmaYZV3Ckqwhg9fGMfaG9DIG7xFP8r9jVPF4VUDfJnnNtoXz6pYGCZi0YDqx1+a01
	 zfJKSYeTZXvvuoVo2Fpp1QkEHpo6zs2pRrDUGANfQKLhiRSlNy9YoUgU/p7Btm9oAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C028606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C028606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso2095232a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248389; x=1797853189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=f+Ne7cQlvzXkLqg3hUkBHtXonC42f23VTtMe7ocoHq3X/SNGBg59KRpVj+l6/PWKUs
         eL9/cOTwUKj9e3WN/3vDfCXgeY8na/qQnTHamVrr5ztIlLfx5BYUjk7QWsjLVLgO0PHg
         c+o9zKJqArhBn7yNu4APVAQzSznqWPuavwk2TZILYplds2oq4RAKC4VoOEI4cKqNClrG
         E6g413e6KkWz7bKQV2tYscVMlG0qqDhjt/RJ6G/aLVgaWDt6c/eGUZbThgJfZJRkTTxV
         cM21kCuJKfA3ZXK+rBDZxrLOAGtOsCXIv57y+O0W3s/gdAaLv9ixpmydRK17jFnz4mSj
         lNNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248389; x=1797853189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=G5T+BMCwMcGCCiLOXUXSmZwu2MkT0VLcHQqw+rD+Mtb7J/q4+Ru/64+CHN8jNoGOwZ
         Yyuja6EcccR7wLhEA4Aaw2X4GCXd24wsejEH7LiaOkXzH/NcNSdMM7u9g0qOB6UOIb+H
         g1KE8P0AfD7x+KT1+jyRbOu4DdNerLFwHTKjPlE+MC7UnD1de9vgI9hHzr4oTbBS3LrT
         y7CqZbDTnmOSkiJbdi7xm0FEuW076yaJTZuEgpjCTdkC16nbOOJ73dfCcIpvuhUzTK79
         vx2uD9KLpTkWZ8jjbGfWkGlTNPcY2HzdUVCK+hij8Fw0HOiv2EsI3VUYJIGb1oc90JbM
         ynqg==
X-Gm-Message-State: AB4q+uGLIFzDXx/2RVzrog54P4dfakh+E4Zu8ELF4KdzD9W601NiPp7V
	1g2gLXjc21V9L/FQRIKNfxFqaNdQXQO4h3lI7XYC1cxAUF9qeyRc9kb1
X-Gm-Gg: AZFdTZfGKVOSGRisBDlByoKTnCqqsBO33jdT9j82dImjkdxOgV3mDplSmSc3cegSwWO
	iXAX6wXPjDMcDwI/F3JBGjzYTMwWkBQD5CrYrClW/EOOtqhwcEgGWAzSGHkv01YztYaNH9ITa6v
	zfNrlruHmoVsyAcaXbagqz73QgoJ4PKZSrXxEz4c9/hV9mStzodpgBpbuwoquv1T8RbA4FF4L6T
	/EfXCnCYsSjUGX9WvYawm9XJlrbrKmKx3fQe3Omjw2mzKkb226so6HvFsglHcynAqIQy0TWQpJ+
	+95D3Rb09z1fCkuD/+XlTspTbb398jaH2He3QrwptuOANS+O5jTH4wYKwNwNd0/ZZsxmMjl9rSv
	75BtewCkJNKS20a8BZZhyfp85kZgowVmOw/JSjMAjMF9pmvohT6Ea3t2ycBSGcZSUKHBtj1XxDn
	RNvDsomktDCUUIovgWB/DY420rRCELVBX7f10dQImtA8tecy7YZyrzla+/udymQAe1TZCNgQGTq
	4wVjQxMeBiJnqNX5Xg39nWKOlaBqZorESkCSf8nSJd/Hsw7SI7ZTTPbPE0M0z7G8qFAH3ozW75V
	Rl3Q+VsRwsqklZE6b5QoHTo=
X-Received: by 2002:a17:902:d542:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f4a92b56e4mr48445195ad.26.1797248388716;
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
Received: from server-31.. ([64.112.43.92])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm42798565ad.25.2026.12.14.03.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
From: Teng Wu <wutengaa@gmail.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Teng Wu <wutengaa@gmail.com>,
	stable@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] rtc: sh: free the alarm IRQ before disabling the clock
Date: Mon, 14 Dec 2026 11:35:57 +0000
Message-ID: <20261214113557.1247693-1-wutengaa@gmail.com>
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

sh_rtc_remove() disables the RTC module clock while the alarm interrupt
handler is still registered: devm_request_irq() hands the IRQ to devres,
and devres_release_all() only runs after ->remove() has returned.  An
alarm interrupt delivered in that window runs sh_rtc_alarm() with the
clock already disabled, and the handler reads and writes the RTC
registers.  On SH/RZ the RTC module clock is gated by the SoC clock
controller (CPG).  Accessing the RTC registers while that clock is
stopped is not allowed, and may hang the bus.

Free the IRQ explicitly before disabling the clock, so that no handler
can run past that point.  devm_free_irq() also removes the devres entry,
so the later devres cleanup does not free it a second time.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: 0209affa6eef ("rtc: rtc-sh: use devm_*() functions")
Cc: stable@vger.kernel.org
Signed-off-by: Teng Wu <wutengaa@gmail.com>
---

Tested on 7.4.0-rc6 with the driver built out-of-tree (RTC_DRV_SH is
limited to SUPERH/ARCH_RENESAS) against a stub platform device, a stub
gate clock and a software-triggered alarm IRQ, widening sh_rtc_remove()
after clk_disable() with a kretprobe.  The unmodified driver executed
sh_rtc_alarm() 250 times inside that window with the module clock gated
off; with this change the same run executes it 0 times.  Not tested on
real SH/RZ hardware.  Builds cleanly with gcc 13.3.  checkpatch --strict
reports two expected warnings: Reported-by has no Link: because there is
no URL for the report, and the Fixes commit is missing from the shallow
test tree.
---
 drivers/rtc/rtc-sh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-sh.c b/drivers/rtc/rtc-sh.c
index 49f737206..c4d205dd6 100644
--- a/drivers/rtc/rtc-sh.c
+++ b/drivers/rtc/rtc-sh.c
@@ -450,6 +450,7 @@ static void __exit sh_rtc_remove(struct platform_device *pdev)
 
 	sh_rtc_alarm_irq_enable(&pdev->dev, 0);
 
+	devm_free_irq(&pdev->dev, rtc->alarm_irq, rtc);
 	clk_disable(rtc->clk);
 }
 
-- 
2.43.0

