Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156127;
	b=ThZpYh7UjrPT0fXjRjvyo2UDDaZe6MZxa/PDcJNJ9O48EoP/d3/56PRwIAzmH97TWtAk
	 J4USLUklH2uYZlfxVKBJGR+W/Dmpf7Go2ReQivig5l0FkO/FMqPGVWlB54jdTzNPIxteZ
	 WbtqzIabpxGRRtAT3yH7kTKDh9Ft9wksPylnjHwR/9zYeKgqIEnmouI4kNmcEjIYJh+f3
	 HEGCyrHf/5OlpKH8iIdbchwmwcr58YB+2eN+cBSPcdEP1H0j5kblE+bDPjmVDs00QlDXN
	 nOfTL303m2+FC1WCVmqHYqXjqUzsuHCmOwbuJ000bCehm7mdfUDvxxSrVMWcJbpixZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156127;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=G+dUFD4CYs2yguqAf3rZ01UgRUXKzAJ0JYGWhzMvLHQ=;
	b=vkhh/05Xpe53YFVHGfx927zOSDFumutb/IyknBgW3VPp2ooDnvfIeV6uCaHLjP89Ln5H
	 HrXFzo7RdgbC5K3OYxZPfY1OMz7uCt5wtRQ6MaNCoRWeO3haG6Ow6Qvev0gYqR4B6lY1T
	 Ejk2tdtvkch1J0tpE5PLw03W7VkZclfvNx4bBshc5xrVaA3jXg/KxGUHT0pUnyNvX6mRV
	 A7Wk5qELIwTEZhL+P5BckXQToeekXX4WbuqTIk6uC3QrqMwWei/KlmjFiVsbkAgkcWSS6
	 IyUiuBJCawjReEsVn549CYsWjjYs3qRE2bKKsE+3mt0yY3tm9XhSzYcfue0nC6Ar2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ABWakZXz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AxT97xCD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6001A606A320;
	Tue,  1 Dec 2026 20:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6001A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ABWakZXz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AxT97xCD
Date: Tue, 01 Dec 2026 20:15:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156125;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G+dUFD4CYs2yguqAf3rZ01UgRUXKzAJ0JYGWhzMvLHQ=;
	b=ABWakZXzIuUPVN6ppsrWQPT9pT0lnKIHItkLDhMKs1qizhFOFLbJvP4Wv0+EZlGLNn+0Op
	by0gAi4ZP7N7uQUUitRqZ0MROdnaPwhg88V+/WlX2CQVuFXENq4eVkSBIBh/V87sJ6wuHY
	xCj5u8ORFItMd4wuagBJlpW+NsFAd6kKhBWyKL0NiBUShuwXXlbmmNUh1NLdf2N5T8Uq45
	sXwa9vJKCR+5d0Z2sMH6rztKIE+plW/DD9RiU/o27oGtW8tuJegsQHZCWpYZD2wqdSXhG0
	lPoquTsnQbqXKebtQk8q9jmT3A3ruVTrDt7cefLci2O2sqRcMmeUxIUrCBSjtg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156125;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G+dUFD4CYs2yguqAf3rZ01UgRUXKzAJ0JYGWhzMvLHQ=;
	b=AxT97xCDlupYsdkN4JvfZ7ENKSTbSnZpDBq8V0JEU0+6b2esSjWIqC9SljcYQgCZ9dcrrH
	xynuUrodiZWZSLAg==
From: "tip-bot2 for Guangshuo Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/qcom-mpm: Fix potential stale power domain
 on probe failure
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 Thomas Gleixner <tglx@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
References: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615612244.1190409.8971117218995544252.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     21f3995610426ef9c930b49b1e8e21eb771d8568
Gitweb:        https://git.kernel.org/tip/21f3995610426ef9c930b49b1e8e21eb771=
d8568
Author:        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
AuthorDate:    Tue, 01 Dec 2026 20:31:30 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:24 +01:00

irqchip/qcom-mpm: Fix potential stale power domain on probe failure

Failures after registering the power-domain provider leave it pointing
to managed storage that probe cleanup frees. The mailbox allocation
failure also skips removing the domain itself.

Unregister the provider and remove the domain on these error paths.

This issue was found by our static analysis tool under development.

Fixes: a6199bb514d8 ("irqchip: Add Qualcomm MPM controller driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.=
edu.cn
---
 drivers/irqchip/irq-qcom-mpm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-qcom-mpm.c b/drivers/irqchip/irq-qcom-mpm.c
index 8c575d7..79f67bb 100644
--- a/drivers/irqchip/irq-qcom-mpm.c
+++ b/drivers/irqchip/irq-qcom-mpm.c
@@ -441,7 +441,7 @@ static int qcom_mpm_probe(struct platform_device *pdev, s=
truct device_node *pare
 	if (IS_ERR(priv->mbox_chan)) {
 		ret =3D PTR_ERR(priv->mbox_chan);
 		dev_err(dev, "failed to acquire IPC channel: %d\n", ret);
-		return ret;
+		goto remove_provider;
 	}
=20
 	parent_domain =3D irq_find_host(parent);
@@ -473,6 +473,8 @@ remove_domain:
 	irq_domain_remove(priv->domain);
 free_mbox:
 	mbox_free_channel(priv->mbox_chan);
+remove_provider:
+	of_genpd_del_provider(np);
 remove_genpd:
 	pm_genpd_remove(genpd);
 	return ret;
