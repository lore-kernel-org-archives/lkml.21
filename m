Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630637;
	b=3Fq+KOinmXTN5JHczYnCImKOonEhEElgLAY1F2pKUMqRD7XACrPAe++Fo/7KuoAAdQFG
	 bWrmEvJOI9nyKxCVCmhUogYX05A2y27M732DOJPV/m4qkUR6vI5FVjLpW2EqXdwRi1zel
	 LQVeK6c4d7dgpQtdV5bQ8PDm6XmoE64Y47qU+6QpGxweQBJuhRsjbjjEmqwLB/HBhM5uC
	 0NNjNfOKuSYGR0Tda2uiNRLX19nk7s0guM3kJXcP1VCp1cKMARwLhPbOqRmuG06DwOjcB
	 4T0sL566vN3B5A/vnrWHyGHXFTvM8SKu3hNAOhWcC3RraCK8c9yFxeSdhFRlGAD+VEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
	b=hIr4pDSMVKNAvdUpaOujBrERmdqbfTYwPZ7z6Ohez5br7sOMLfj/SplnqSyBRlodRgUQ
	 hUvc6kooExMrRn9ySIdvGLZQdeGRAQJjaIjJtUmlQaY8wdOA/2zpXaPbpR5jYOVXELJzH
	 0ojzmTgPfaGe9oQ5tAhZOtqKlweB1hAgUjzfavMb/VH/f5kDOjDDUnH8iXvsYv1uv2Kfm
	 gvqmuHWumS234tyCgQafNDZEYHSMLujOzNrC9jnysI1QkqrHmVndMvCuBoCFb/eO8sWpI
	 vvCrJVJMql/sFrMJaU3c/qSjpspXA48zTD4G5HBLIPSjVjJgLVJCQolY/veiuJW7SCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3MApojd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F34360A2630
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F34360A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3MApojd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so49354745e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630636; x=1799235436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=U3MApojdWVyiP7zgmAkDBgUemTrGhjRe54Z2uaQ5drLrKs2Eb//XN5hdVISrsq0YJu
         2xPYdq8KQwzzaA1IGtk8QNmRmk8xxr98DLj3Ei5DP7iB2YoSLGbtEHJwwm6hlshVRFNy
         W5QksN+ExE7KBd6JBOmzAJXyMlaJOWpgG5HAAjcxsLAu91R24qB/HOOgTUBK/RPifVJ8
         c+FqaLv7VaPhIjk7BQx8vp1XafywjK27z4FXTBLKfg9PU/ItlQk9a0YfBcfJ5isweyHr
         UtVqFGUxNijDnr8OruU32rzp7P5L6hfUgE/AqDgDYG1+VQRb5R74xkJ8kzJKj9Os+cmi
         kTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630636; x=1799235436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=Ma7k+ny2HDvZvHcIi2M4Bd48SLBBEanEkq4vzhvN4t2wHFGPcfvbQp2up9VmVt7Vo9
         ua/45xo+IlQ77jn6xXEzlfvgPUEpzvBv5YDAlXKK6W3T34zefZaGEKTIjUYJTBrDxML6
         FAE6cCj750+u7AM2NFU6D3jZ1QJODzroSm74gJ1vp/44L7k9XV3sswlJdcn6E+jGszmM
         MU+gEPbGxXKq5D0kRLZSiGpYGyDB8JhDyMsX4SHa5LT+bisHoTR3skUAap1Eh8ELekwt
         S9/gTm4TX3lt1KgtPGxLcqfzGDgY8c5DTLDhHGTxZDJBrhb0JRUkCgMDe9Yej4kEgHNQ
         c3Hw==
X-Forwarded-Encrypted: i=1; AL+hErFOo1eT/6fgvdLUBspclbYBo+f4sojPQteJIWeR1OkkvAQmqCkaVKUjAjMTDTIxYyeuvOxlqoVm2STnWzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH25AujjKZuhTCPQZcYy+I9eD2pwjDq7LyFVv+Td3fffycMgbMA
	gSa8htarfUGFONJep6YAwadym0XawcbaEsxFqTx/ouHkXeJf7lzViy1+
X-Gm-Gg: AZFdTZduFk7qDN3KMrWbSAqyPLhzLUQF7bPFDFhJdIACBeOJMyxpdUDwMzQzELUbfF2
	UEBhqucNrw5FvIkNIGoMlkg3/6wjYRZl4J9E39BYrGUCgQJObNEitK5IunbhIsfHEMeN4+NZJQq
	+OtI2EGxOBDaUKJM3ki5oAEWyInxH2JEYQQxlPkRc/c86Cz5EyRYsj9R64pT/abdNSM0Bi2zXDg
	4GgxH3TT27xl4LbitNEsXDeupKblQSrdPU1PzWmBAYd3yNHUWRtpDP0bdAkGeYEfalVWIfpk2p5
	MebtndarmIY94p9lWafFTQON2S6QI9GUQfB6AjuzNfBKWxnuEg1Y2eEeH04oUbuTHFKGyYGT/On
	UfpBgWIoqKVLf0fgZTwj51KTi9o63Dmy/QnJO7DSAFWdnqKXnmapKRpqk0VW1x0BcUkUNQA1QCm
	fvetNEWwCgkNS2XkrzbsjkrHwk0Qbx/Vrpcd0w0TgsQMHsArXnX7W2+0h4DxZ5yHIeEeT8Afeit
	3OIAxg1ocqN32OQ/+XPh5qVAa27DG7vFCJstol+gblt+qclomT9sn+k8QrYGc1NWaSfyq1QLHG6
	LM3bluwxhxLVIhfOyIWaspJHWVhmuywKPWWO/vOP2C/EDgfsxvrgc9gG6q84Ssk8OZitRi3Ur8d
	Wb3VPQzIcafV07U4D+mhCPQauzMxetnJvKZX9otFRiVbDMtK7eoMFq3/XiQmZWWnlLifmx1Yt
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr424302575e9.33.1798630635485;
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm36901675e9.13.2026.12.30.03.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Guard the shared IRQ handler with runtime PM
Date: Wed, 30 Dec 2026 12:37:14 +0100
Message-ID: <20261230113714.1817191-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On RK3566 the CIF shares its interrupt line with the VICAP IOMMU.
The handler can race with runtime suspend and access the CIF registers
without holding a runtime PM reference. Accessing an unclocked CIF
can hang the bus.

Take a runtime PM reference only if the device is already active.
This keeps the clocks on across both the DVP and MIPI handlers without
waking the CIF for another device's interrupt. Return IRQ_NONE if the
reference cannot be acquired.

Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
Tested on a BigTreeTech CB2 (RK3566) with a TC358743 bridge at
1280x720p60 using the media-next rkcif driver built against Linux 7.4
with local HDMI receiver and RGB888 capture changes.

With temporary counters at IRQ entry, one of 3343 calls observed
RPM_SUSPENDING and failed to acquire a reference. The other 3342
acquired a reference. The run included 30 start/stop cycles of eight
frames each. No call was observed in RPM_SUSPENDED.

I also repeated the test with the shared reset removed from runtime
suspend as proposed in [1]. All 3341 calls acquired a reference in
that run. Both runs completed. The counters establish an overlap with
suspend, but do not identify the cause of the earlier system hang.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

 drivers/media/platform/rockchip/rkcif/rkcif-dev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
index 2a57587..f98260c 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
@@ -171,14 +171,21 @@ static const struct v4l2_async_notifier_operations rkcif_notifier_ops = {
 
 static irqreturn_t rkcif_isr(int irq, void *ctx)
 {
+	struct device *dev = ctx;
 	irqreturn_t ret = IRQ_NONE;
 
+	/* The VICAP IOMMU can raise the shared IRQ while CIF is off. */
+	if (pm_runtime_get_if_active(dev) <= 0)
+		return IRQ_NONE;
+
 	if (rkcif_dvp_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
 	if (rkcif_mipi_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
+	pm_runtime_put(dev);
+
 	return ret;
 }
 

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
