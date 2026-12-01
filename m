Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156128;
	b=2yq/NCgsSgmdpVUV7/K/2059EVjhuC+IlAO1OnUGrn1gWVpEINm7KNPwcxbkAAmMTFW2
	 MH4uK38G3hB1hgk2qhiwrqrQeancvZPAGihYr9yPwvQLkxFi/XAnH1x47EpJz7smcsP0m
	 oYJvpZlkIakO9adxCegNCB9P72RIDe42n3NQ7bOUVj0qeG1bx8hR0CQj8/BE3/cPofsQ5
	 U09AbKxVn3d1g/9fSJ59rJ/H73/7jy3HG6xgR4WMwK2RaC18CpJ+hP+XiGTaK/EVI24Bj
	 pv7VhUfo4unFEcMmzFpdBK/dVfGblW9Qw176V1HZkLSfBbgnE6teW8A6i1bqtKc84+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156128;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Y4/eTlW3Q0f1c8P2agMjRpLtRA/uefN3xIJYZW1rdAo=;
	b=mc1+D/4j93jn3g/brxWDf0QmAfByGVc+M9BhvLa/VNXB64USAWOfaX13ECA/MIMpzSOt
	 RIgb5Y7N4XYqmUuVUEtj8e169LFoFk34Wpe57ykT1moLaGNx8C0xosOosaSqe2ubhbGrL
	 GDi7WPKEGBYaBRgSieSZ6w7Mgnjd5m2Bl8k4RqvvZRDLz6/AAmpVOnJ+xa95oBR/9N499
	 vZvlI3caQgjqAuml4LlbFzLRksikXqIv3q/sGt0Ehx1xbmP++NL5Yrdj5kFjNY0h2YDUE
	 pFuVGvqAC+yxU+5VQvWgaSV8iKrTxZyMtXVse3UQfCk/hl6p18g2LNSa8IbWTr7Vk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="S7B/TmaB";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lwoqar1y;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E6606A31A;
	Tue,  1 Dec 2026 20:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S7B/TmaB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lwoqar1y
Date: Tue, 01 Dec 2026 20:15:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156126;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y4/eTlW3Q0f1c8P2agMjRpLtRA/uefN3xIJYZW1rdAo=;
	b=S7B/TmaBpaEzE+XPzVeaBMer1sCKsaoHtLMjbEhzsRCDS6TWmI5n1bWDx4wOofChxTHtyM
	wo9ZWLXnPD5fRhD+emso5/IaPZRQ2cC+VWTtbHY2fkL5fcBeVKqLDtmo3GQ/JzSUWTNu23
	XBOGGAH2lb1AKNe/7oS1VzrVFo/FiDFhDxDE00b7vibRTUobbAFRRF7V/z5NjSGrAIyGGL
	8evR1OyroT3XtMOxEwkZYKMUwq8fadTky2cIZYsny2NdZrrbgQLQLxl7hdZHRE5nCbgS61
	hPXIvkn5KUiEWRldO++6dgY8QgY4o3JQX1rmltlNBoPsEbVwiRv9X4aJWxsYXw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156126;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y4/eTlW3Q0f1c8P2agMjRpLtRA/uefN3xIJYZW1rdAo=;
	b=Lwoqar1yVy6RnYFwq0K4S0peAty98O30cDcZ2pkGwCEFFs7o1iSyDx9PUz9Qan5k+5Bri7
	KtikmmoYPRQWGgAQ==
From: "tip-bot2 for Guangshuo Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/xilinx: Fix potential stale domain on
 initialization failure
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 Thomas Gleixner <tglx@kernel.org>, Michal Simek <michal.simek@amd.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
References: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615612453.1190409.10269896686105928902.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     6394034c2b0c9569417afcfb4f5d55775fa33c13
Gitweb:        https://git.kernel.org/tip/6394034c2b0c9569417afcfb4f5d55775fa=
33c13
Author:        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
AuthorDate:    Tue, 01 Dec 2026 20:30:48 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:24 +01:00

irqchip/xilinx: Fix potential stale domain on initialization failure

If mapping the parent interrupt fails, initialization frees the
controller but leaves its IRQ domain registered with the freed
controller as host data.

Remove the unused domain before releasing the controller.

This issue was found by our static analysis tool under development.

Fixes: 9689c99e4950 ("irqchip/xilinx: Add support for parent intc")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Michal Simek <michal.simek@amd.com>
Link: https://patch.msgid.link/20261201-52610d65e6-irqchip-xilinx@mail.sdu.ed=
u.cn
---
 drivers/irqchip/irq-xilinx-intc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-i=
ntc.c
index 56246da..96ed056 100644
--- a/drivers/irqchip/irq-xilinx-intc.c
+++ b/drivers/irqchip/irq-xilinx-intc.c
@@ -228,7 +228,7 @@ static int __init xilinx_intc_of_init(struct device_node =
*intc,
 		} else {
 			pr_err("irq-xilinx: interrupts property not in DT\n");
 			ret =3D -EINVAL;
-			goto error;
+			goto remove_domain;
 		}
 	} else {
 		primary_intc =3D irqc;
@@ -238,6 +238,8 @@ static int __init xilinx_intc_of_init(struct device_node =
*intc,
=20
 	return 0;
=20
+remove_domain:
+	irq_domain_remove(irqc->root_domain);
 error:
 	iounmap(irqc->base);
 	kfree(irqc);
