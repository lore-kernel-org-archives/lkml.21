Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927318;
	b=fMYWUCn6wWVLEUJ2qTFhAJ0lWkF7/Nl/wnSlw2FPjGEV+fir4hvoLR9HRusnuUh7pRrv
	 CDEqQMfZCTLaf82Yw+SE146nqvvWbn37E/YZ8ncXFHooso/NuRAbdZSxORtGVbex7tHAU
	 scX7+liTt/a0jPhuTs391GkkaB4GfyFQV4pL8n9r0O603WHK/CVEnGLtYueIplnVSNDgo
	 oMnHz1UQXUG0Y+LSy7pbPwNJ/Ct0OF4DGSlsYRd3XeiC4zv8bn8m3phWAZO581ewM4UiP
	 g028ABNIj1t6octckEojnePgfng9CIXTZHDPoGuJp9szdJfGJEMJ0EsuH4fNwPpELbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927318;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UVZNzHftLD9bKinsybk6OYRomsAoi5H6aLMKPI8CCJ0=;
	b=StIpG19w9k6cqromvi65QL2195ldmHAjFKSYJk6GUklRnhkX2OjBU4laYUh5aMy8iWQ7
	 wwkETzAhT0+BE3WkEHf9kEt4DGRELHzCzoGiNvKgf+j8MImiT/WhBVoBkcMAdh16/dTwo
	 +An6XjDWl2UnHu3DPFz52tRnjVeIE9FnQBQZyjXAN/qJrsebaZLi/BOforkXWoRd7YLSy
	 lffwWuYTJsMGIcFQGv5/3YjciZjVJU3gGJeDcLGxQ7FWdFNTAjf8iVfLENY+C26GQ42YE
	 Gbi6YBNgTbL7dtevBOwKTPj/FSQYwJqJ2u9cJW0z2Z9rcc1hOZA7hgdIYhsExj/9dIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sOUSv1Ym;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A707E606A6AA;
	Tue, 22 Dec 2026 08:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A707E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sOUSv1Ym
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4666518C7;
	Tue, 22 Dec 2026 09:12:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927133;
	bh=+P+kLrwiUquX9ucZzfm7Z8Dh4bPSCQELy+aDWZa0gCE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=sOUSv1YmNVMRAp+9YmxB6EC1+OGbDs1Fh2Y032Pkfjbzqsl6L4lWIlhrLRt+A9Peh
	 O4tivCf6jAdRNer0LO5kJsh1pD53SJLlyni/51sbrBBHJo95GCRI/LPdJbSzlV1JTi
	 jAcbdfqoJh1kkXf8n8CR3+KNEAlSsTUHI1EIKIcQ=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:26 +0200
Subject: [PATCH v8 09/11] drm/tidss: Add support for AM62P display
 subsystem
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-beagley-ai-display-v8-9-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
In-Reply-To: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1532;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=Ocah2BgPgDTYFVFQFk4MgwMlSCb4uMmkx2EYyG4SZBU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF64k9qfEBkVYJvpxdSbYVt6RA6XFl8fnFa/
 I/QIrqqp1mJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxegAKCRD6PaqMvJYe
 9ReVD/9WNArNzg/ojZfpX9NK69mjQGfeogAln/EewqqRGqw+4Gm3yJ1pLazkYfIjG8sA7G5lltN
 MrFA5J4+PafAlpMNORd9xE+alaSNZpdn9fqx3qMxZAI3iFhS1xk1qaaBcAN5qwO9+mvzndlZVF6
 HjynHkj1Od7J45DePuHTiD0iqCMKY7Ghs0i9LYFAHZabW0z0H7k6yJcQ0evcrJFwVCR+06japki
 ST3pJHngw/t+gWq/bXuIIg2ve6VU75q98/EaYnkSWvgHU98nVAMWVuUzhKiRTLgULlFwUvVR3Ru
 zMaS+NTS+GowBoi1MzfnhQJbWTMlUR79n9RAX1Cr8zvv864t1uXQQ8aDM5OTF6aFI9w/D61j4lH
 5JPZke7iMyzCAIRiCz5d+qRT2VEjOhgAh7MPfaNZdbdS+h1EAIp/miggP7GsnWsEGRqnvDWZMWy
 gljYG72juDTNcj5RsUgdLT/gJ9j18L99KndSy+VF/i89n5NcaAL4zAZFwL1Dlj4viMLeRNctMeG
 eG90LWyBGuXQi1Yqb68sSRDyBRDZBmC3tCU1kVAbn7NzZueWSmMPfya/5UfKirWZrKI8TmUzox2
 IqsahG2BmGJ+Hds+M+Z7O7gx1jS6xb5qX0/saGlfm0giAg42zACLfYLZknjvv1jAXwLKbQduwxX
 QD0dRcC4RKE3BIQ==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

From: Swamil Jain <s-jain1@ti.com>

The DSS controller on TI's AM62P SoC features two instances of the TI
DSS. Each DSS instance supports two video ports, similar to the DSS
controller found on the TI AM62X SoC. This allows three independent
video streams to be supported: OLDI, DPI, and DSI.

Since the DSS instances on AM62P are architecturally similar to those
on the AM62X DSS controller, the existing dispc_am625_feats
configuration can be reused for the AM62P DSS support.

This commit adds the necessary device tree compatibility entry for
"ti,am62p-dss" in the tidss driver, pointing to dispc_am625_feats,
thereby enabling DSS support on AM62P devices.

Signed-off-by: Swamil Jain <s-jain1@ti.com>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/tidss_drv.c
index a16101fb9ad9..9aa463b81b86 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -268,6 +268,7 @@ static const struct of_device_id tidss_of_table[] = {
 	{ .compatible = "ti,am625-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62a7-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62l-dss", .data = &dispc_am62l_feats, },
+	{ .compatible = "ti,am62p-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am65x-dss", .data = &dispc_am65x_feats, },
 	{ .compatible = "ti,j721e-dss", .data = &dispc_j721e_feats, },
 	{ }

-- 
2.53.0

