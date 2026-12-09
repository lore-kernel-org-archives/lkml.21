Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835077;
	b=K/a3ytpHQEwz3WfC4gUKMwDZ+eUEN2dS4FSccYl6jyIrCcy44bc2eXkFdS1cY2WaYAof
	 F03Qv9erfiRbt/t/zTl9soJvOWLwu6IwqzbVtGZGbOKiGH+hmVpJogzpX7noTVJt60CyC
	 0N2zO7EwB7z0jnQ01Apd7shVaYvPpHenLwjk2DtW0HkgHLiqJRZ88aXjxMiB9pVlx2N40
	 jBZeHI4VR2Fo2QQ4A/VOZMtSZAWQESKLu2vkCDWslKfmPnmAVaspYpYuZ4JTdYcNq0uTq
	 3WaFuEVkjLMngnlcw+tUM3fJFv8DSNB5UrAXDRp4a3x2W5Qil+WsV79jEjAUYEWSQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835077;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2AMPQfPk4HRO7XtgTzGXo/U0U/jnqfXSJ/Z5MABowgw=;
	b=1sytwavgBcbXsADZUEUv8fmlHCgRqJ3KHDBX1XF3SEasS8pXNiONio3A5f2zHkAnYgP3
	 xR6zF5KjE5uLccmlwyvjEVJDa0aLnLU1gXXEIS2b7nt+ztb8wEWOtKxP80RjtcU5ZYMHv
	 6ARlozVZgGkt9cKiPxHczUGUSy6Yk8IZdYy2//0QkA1N2hbRi+bQX3SGzvuhCd0wKukNv
	 tg5koo+sOYmMqVlnFf1kFDkRdFwXZx3DwuNPsjQxYhJBNjCv02lBe/ZHogc1ExDmMztEP
	 C5bg0MUgoq000AGde2l9ai4IifgubJ5wZ6oHEM7z8hQakGf5MKiavK/pPCTvG3vsXew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=inA5kUZb;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2266E60A2625;
	Wed,  9 Dec 2026 16:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2266E60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=inA5kUZb
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8E2D12336;
	Wed,  9 Dec 2026 17:48:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834906;
	bh=JFMU/wykQboKxgYO3qKMgVkHtdNAOqwplTGph/IhWv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=inA5kUZb2TYiEkJcZsMt2C1vQtH9IVu/0/MPbEKzaDz5r8m+ZiAXYGcy2pK66bDfu
	 z1VpQjNgQw+vNUAZwHKDo4aWGU7fkEhiUr+pb+L7DnbLiJLtC/VsYi/JzvfCb4ULCY
	 7joNcGZFtbgbMk8A1nLUe5CeXL20blEUhlEDQPys=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:33 +0200
Subject: [PATCH v6 10/12] drm/tidss: Add support for AM62P display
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
Message-Id: <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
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
 bh=WlFYeQmed9Fc3Y6Mho6rt19BVPOikW9wlnUtwBYDGUc=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbu8SQSzbywmZ+elQxo/gs0EXdtTlxYxQSEZ
 yyips2kM8iJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7gAKCRD6PaqMvJYe
 9SttEACfWSXviHof2pramGQB6k7/XTB3WGB43BacE8MzHE694Fytcj5DtwNk3ACiKYt9XPMf/tB
 NWgvTzZW5xlb6ZVwFoanZLS6pSMqQ+nEBP/oqEzi4/lULm7biZ1s3DMGSOZA786TIQtW/YPcV+p
 1XLD2EqouATvAf/O2fEx/vgcZ6Sjrw6ZAyQTL0Dh7SnQ3aNzzrr2esmxxmj7nWUJDA0KubwsDHO
 NxIJaYVc3MmD1JeBFZ9AWUuB5YJaIJfzV0xqRp4wNd9831mpycq2ZNTTvvW8Qo9XzEORfHLOYmF
 +VzV/2HaFdUMA8nNmnuvUc8pWYYkJ1wwiyrPiHctkXkT3E/DcLbzSqV7AAzMs1QpArPEzPxrawD
 xYGkleoFi5jv6KU53YJRupioiJkehEmJZy4ni2pN0PrHOouZGwIZr/wY4fUtgzFXiQ9iIq+NF0S
 OK465dmO2GncpCYo3lY0wiPP2M1RZsGcpxACReREPJBTf/9ySsbWRRaHuB33ySgZDoBvUJkwXuA
 j7HPCfWC0w2K/H2nSzHXxFafY3g6S6yjAYp+tbv06JSG2AuIh94Oz8xqROc+nmOo2lKfRf9u7Ql
 hSEy6NG49n1A6q+YShJuKWdUsXNiSJZ2f313C77za2nLvbpW/gr8WLww4f9yW5Pwo3LlbK5jvRH
 6EIpDe6PSy2kRvw==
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
index 01e9ed91e0f7..c94b89ea6818 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -321,6 +321,7 @@ static const struct of_device_id tidss_of_table[] = {
 	{ .compatible = "ti,am625-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62a7-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62l-dss", .data = &dispc_am62l_feats, },
+	{ .compatible = "ti,am62p-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am65x-dss", .data = &dispc_am65x_feats, },
 	{ .compatible = "ti,j721e-dss", .data = &dispc_j721e_feats, },
 	{ }

-- 
2.53.0

