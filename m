Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184886;
	b=Jw5qdaa/FwXhQNtPB5TzApMan30WrXyAjJlIFqTvArtyGMScS0aDHMwyNiJkwX5UzvaE
	 zbfN/WBA5dXOq8lisFos8CfMsYndA19InguiercPv31hL96I4/cFuHU8zp1xdvBxjJd/N
	 JvNQEcepd74SeQMXkrvwhQw4iIj8/CHI9pzkDqj598DJ3ERVaS65IOJ1+aidhSOOUT594
	 2O+MQu4UlzttI+voqscxno2H4Tgh03bqtlNuQBO0IgIb7WyLCW7N0W97gFE6HBWdQjW9T
	 lURaGQOdvDZC6mGwViq5ZkFqzVRk2qg8AgP8VEkx+x5yf72jvlVacCjfCM4MyRhw5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
	b=AnPcZBPOO3GlY1NIELTo5ZzdH6wPrynDzZO9/+ICNRl+xRoCjY5Fllr0NTASHCilWcOb
	 t45EW/6jJzPjRDQM4ss50/BYL+seyTbrtVNHWfDQwAJPo/fhyf7EJOa52cglTLLcx5AsO
	 F7WO2NfAC7uJPXkhC3b3cZSwgk7fKUK5lJN3pqC3mc7DSKUtnM12ETuRzVeg9PEF4D2tQ
	 asiZJrv7avAjXQ8ZiXeWgVbFpW6VYi07BFBmjBpagFCbcC0ViYOLOVFbaEgid8BHmOSBX
	 rFm6tftRToYNNbtGDjz5ZYRVTMSyi9r4f9MkgJgUfqxm4BR9RRnErKcNJHtqcd9GSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwarX0Ej;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CD0606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CD0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwarX0Ej
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so5229373eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184885; x=1798789685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=TwarX0Ejay5EzByr459kEHnFWg96gMZ6Gtk0ZTmDxJnFOJC2FqLbBJn8mbt0bQBTtw
         qaZNW+z9/o6m1J14RFn2OewSh9+skxf4CuLmnOoa2DcbHl+VRFCBfbr12M5b2Z9PZ4YV
         hNZOFTDuNPbgylPRfETWDN3Ct9x5arDaTmBS2vtLPL1ptyCWpqKUxQ92nEnoD6IZHhH3
         LoIn3ltuNtrZdSfJBXELun8uLdhc/wSGseb3OSzo7GpzOfCcvfc4zKlcP6/bMsnJJYg/
         hT3sjRyoKU/DLIbGiW97L1VrSKr1UlpyLnYNzFwwxFd5M9lT5wU6SM7jjLKHha3p16z5
         l74A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184885; x=1798789685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=wE6/zac6cnHpqI3e4SY9q6aJONlHwqB+i8Z5dVqR6HN6QxnSUzwKsaJIwEDpmnHzLX
         xz/6fsdKlfVIWI22U8LCdlRKGTwy4bbBJW+Ffb6S3VIgj4uS92WtUCSKyvZnoIhBozec
         HfKTCHgjgp1juYcpGlsPHf+q/xAQ3KSvsL2A5UoRSpBwTu3R2M07kwMKEv+0zCtfMpbB
         KOzfOrVGL79eEwTcrTXHqmoZHjuEZLM693RHmfSP0FoQ1Av25pkFyil+fUpmIC1bEa9q
         Xd5uDIwNNMQO5tPRjhxfdt9GymUh21Fe/KzsEmW8bK1n7s7qDbyvnJJqCbacxbrQWpt2
         FsGA==
X-Forwarded-Encrypted: i=1; AL+hErF/v0XTCohvfyUN1+yOh8D3ijcl8CNDDWeJnTwAjWRbPNqC0aXVhfQv89xecLS3IGsRc9MB4qmlFx5Ll4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHspM929xyloMvwqd+CjwpRVmUhxDfrZB39q4jvRvGdJ3C7FdJs
	cfYYYM2UcmmTBcL3+8Z6goL9m6gP6Vm9yJY/7tDwArk8mxc7xQX5hPwy
X-Gm-Gg: AZFdTZely8a2RhTLpr8Ln3TMuiKvdvxqjPPphkfExTeSz3dZR8nzmeKo6ZpywfYHn3v
	wlhlqeBn9IXpOvSdvabeni5uTIM7XeUwaDDs0pvx+ygysVGPEab1dKST/A7HBnb1DBvUkHWzSHx
	u0tioPeITDuiXH4JLdwYaklheELhZ8yIQtESMakYngW28I3Ny48x73gDp4FTHdKroj1qluNFDSJ
	7gYMV9X1BJNDw3YlFOgbo5CAy5L+khbqX8KPTWJ5kvuhugk0C/Q6RF0+FqCutfqAmAjhuR3pMXr
	+SuqKlv9//JqvqaXSCN1It4mxcedivzsF3vJaAA37VDxwanRT4gVdE6fxZle849KXFAAFEEUiru
	H1vOHok7uuNP+5WsisB8ylEouECrhVeIK1T6YJ1UIGHHbmXJ1Frg58JQ/GuIXefQ3dBFDKWbZnP
	v8851dqCIelFCN49S2oc6XRnp29Mb6jhGkFLTJ6s/4Jue0vue6Ed7vbOwkSvR4ev64H9T7v/0vo
	JN/DVF8X0LYNbO9XIzxYN8z6Edt5Po3AW90J3X4bY0Jo86zKO3RoQI/r0Kdo5Cb9NegEs3MbBid
	/XZxk8h6cLImoeh+mabgS+Wih5uN7oNqb3oDIcQFbKLYJg==
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr14819870eec.15.1798184885214;
        Thu, 24 Dec 2026 23:48:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:04 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] media: stm32: csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:44 +0700
Message-Id: <20261225074749.299670-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

stm32_csi_remove() disables runtime PM without powering the controller
off if it is still runtime active. pm_runtime_disable() does not invoke
the runtime suspend callback, so the bulk clocks and the supplies
enabled in stm32_csi_runtime_resume() can stay enabled after the driver
is removed.

If the device is not already runtime suspended, call
stm32_csi_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index a03de0da306f..79839e0da643 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1126,6 +1126,11 @@ static void stm32_csi_remove(struct platform_device *pdev)
 	v4l2_async_unregister_subdev(&csidev->sd);
 
 	pm_runtime_disable(&pdev->dev);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		stm32_csi_runtime_suspend(&pdev->dev);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 }
 
 static struct platform_driver stm32_csi_driver = {
-- 
2.25.1

