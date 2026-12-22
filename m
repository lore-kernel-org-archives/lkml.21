Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904352;
	b=PIA2z7hmk+wBcQn0wNHZ66wZ/UFwmSxYmU487t/WKIdDjAqBk10hkw41WGcaboMkJ5lu
	 6/TNdXPL77+cw7FDx1bZkwHEJrrQe06d1rz8kwO6y9ebZG61GcKvH4GDIsGHI6Q6pD+SU
	 HKBAWBY+Rk63FFmHCfpjj3HSP2YsUrqofHqOVHLZJsF6UYPW+W0bYRRRKcUwQgWe6Ui7f
	 mSUoEM7wPy/DdcRNy//hpv7WA0rUQJUa4adTLC6l6zq7h2WrRHFq8yWMewq1c/E5kfVoG
	 AQjRq1KiPXPMfNLxnKvQPrV2RikLeVCFAS4yDPD9FSeB7B9fM5mp2dF2K+dZ9VkcbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=J9gmJrFeGSXPeipOKmagY9QJe43gvFo2GmpbJoMeAxU=;
	b=FUyrojJrIq7rz9doG7aIzAxhoXaZ3ZQB2IONRfXa7OVgHBshnKJHGWSy/AA2mfs5auG6
	 9kaQCVjMlSzfcztX1YS7WTAz4kVKcFBKShMn/pU/4wzYcTQFG9MIub7+KV7AZQruoKuik
	 GuSjBXwqxbsNtBkASlv1sYYEyTHKvyByPpM4qVTZ7mSkAn8Hx9hucycq0quRhd1cC/ma6
	 hmw8a49zDCq9VOGcW8fWS8Mobdojdu7h/0ggq6QAjOYrKwuJeUoNHNXvdlhdav5UPB38C
	 coD729kA7BFXzZPUIekIi+ik765itjfedsP2mNkVVALhkUPF7BsgZQnzzUIcMSE+DeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KX4LndHK;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60B22606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KX4LndHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=J9gmJrFeGSXPeipOKmagY9QJe43gvFo2GmpbJoMeAxU=;
	b=KX4LndHK77sW7FU1MUdHBdRUy149YJ3zj24ePgjKAbyLVZIIyBQGTmlLJ9rNzF
	Q/wUD8uRpcehD763SyhelHSP3s628fyuDbb2QMDNH3shTk99E9oterH9JcnnQXmd
	I275a3ptH3XY+y7i6V2YkUVsBiniSwZkGwXOSXntuqNYg=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCXiCDb1ylrx7C_AA--.13997S2;
	Tue, 22 Dec 2026 09:52:27 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDHGFTW1ylr4PEcAQ--.15252S2;
	Tue, 22 Dec 2026 09:52:24 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: sii9234: release ctx->lock before disable_irq()
Date: Tue, 22 Dec 2026 09:52:22 +0800
Message-ID: <179790434299.243262.7325185446527410145@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgCXiCDb1ylrx7C_AA--.13997S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJF15Zry5tF4rGry7Wr1rWFg_yoW8ury7pF
	W7Jr90vrWrXF4I9a17A3ZY9a4fAan3WayxCry7Wa4av3WYqF1SyFn7JFyYqFWrXr97Jwsx
	Kws8tryrCr1UAr7anT9S1TB71UUUUb7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1q6r43M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU6o7NUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUPjAAAsn

sii9234_cable_out(), called from sii9234_remove(), acquires ctx->lock
and calls disable_irq() while holding it.  Meanwhile, the threaded
interrupt handler sii9234_irq_thread() acquires ctx->lock on entry.  If
sii9234_irq_thread() is running when sii9234_cable_out() disables the
IRQ, disable_irq() waits for the IRQ thread to finish while the IRQ
thread blocks on ctx->lock, causing a deadlock.

Check ctx->state under ctx->lock, release ctx->lock before calling
disable_irq(), and then reacquire ctx->lock to power off the device and
update ctx->state to ST_OFF.

Fixes: c0374eb804a2 ("drm/bridge: add Silicon Image SiI9234 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/gpu/drm/bridge/sii9234.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/sii9234.c b/drivers/gpu/drm/bridge/sii9234.c
index 9fef332db248..4f944d63cf21 100644
--- a/drivers/gpu/drm/bridge/sii9234.c
+++ b/drivers/gpu/drm/bridge/sii9234.c
@@ -608,12 +608,23 @@ static void sii9234_cable_in(struct sii9234 *ctx)
 
 static void sii9234_cable_out(struct sii9234 *ctx)
 {
+	bool irq_enabled = false;
+
+	mutex_lock(&ctx->lock);
+	if (ctx->state != ST_OFF)
+		irq_enabled = true;
+	mutex_unlock(&ctx->lock);
+
+	if (!irq_enabled)
+		return;
+
+	disable_irq(to_i2c_client(ctx->dev)->irq);
+
 	mutex_lock(&ctx->lock);
 
 	if (ctx->state == ST_OFF)
 		goto unlock;
 
-	disable_irq(to_i2c_client(ctx->dev)->irq);
 	tpi_writeb(ctx, TPI_DPD_REG, 0);
 	/* Turn on&off hpd feature for only QCT HDMI */
 	sii9234_hw_off(ctx);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

