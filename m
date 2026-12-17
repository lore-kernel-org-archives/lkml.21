Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526228;
	b=vqaDIlL2Wetp9yP6SmgC/PDbTleIk8R9ig7QQXSpUVBd7MCc8d4EH+zlWT3qx06kwryL
	 7SebI/5+oqAYqnNWmcstzEbzDfVNRf8xZHgTlrISWqmhKnEY5rdhp7A27j8WJrwyjlo7g
	 PAGPet3AzFwob9hVyIdX0KUQjgzBM0Po0OArjnxiYElR0QWOrOCY+Faps/0oDIorReu51
	 iYgnumj6UV7jUglZfInJKP9CdE1ZDYaGZAvmsRjdc6YujgYBNe51WPhSh4ycEJ8PZKRN5
	 cql61vLoVwTueoo2ykV97ZWfLMsLy1Ie26TWudZMUrR2y0ZIgxbqhqAvrQ9jrbyKwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526228;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QMT3hIA0YOUuxSC0wYYrBKRxYbzeVilV3Y8XjFL+Y1k=;
	b=bxTIMUvKCpoy0d3ixyItus7Lv5t6KyalvIkeCffWYKHKfYOQvEn95bMRT8tjkQWBqih/
	 fBOTVSDn49M8xbFwlVr9zZSWP+dCKEks5AWNUxceuPbx05veDhP/Jg1skUzKb3/8ECcSO
	 gl3mRZsD5vZ4f28+TFsFgn9b48+MC/wwtuMIpT3w/O6dJ2KZFJDzjNb8G3ggpWaKJhvKJ
	 WwiF6Lni4/mnSCygJToXbIBH6bJsr9Y1aEYloAK0ABkEfx+Cr997BtKYzs4UV87Rd6swB
	 fydKhjQS+a6E1+393NsuLPaQ0fMdPq2KR9ZGByUEhmNQMayOscW96fL6IRrAT3SEdwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UnsTGceZ;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C37606A32F;
	Thu, 17 Dec 2026 16:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UnsTGceZ
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id DD45D1D0C;
	Thu, 17 Dec 2026 17:47:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526056;
	bh=laiSqlcNe/7Ds3O7d13IcJnX5zBuONrERL5CiZYFjhk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UnsTGceZyNbGh2tM0Xq6MLvcJnB56CoGniToFRReXDZd+xxMolBsgaaN7ZWTf5kcG
	 ltHNpqK25PKdOm07eW2QyLkIoBTJAmg7z9UyvzWTxBcpBUCJrcTlvkP+IefaoFyzV/
	 SDRJcpD2O3v9vOFEZq3fLB8UMeNVKdo0KygpJm70=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:54 +0200
Subject: [PATCH v7 06/10] drm/tidss: oldi: Use scoped helpers for the OF
 node references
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
Message-Id: <20261217-beagley-ai-display-v7-6-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
In-Reply-To: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4910;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=laiSqlcNe/7Ds3O7d13IcJnX5zBuONrERL5CiZYFjhk=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLGpc2/8ZGHZUQl+p+SDG8xdzUZgZ/+5XwkG
 JP3Re6tY5OJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxgAKCRD6PaqMvJYe
 9SKuD/0ZUX5CCiwooQSzQCPdLvOfdzvDWsMgtD7FkzPXXJ+o5+4rMcXv3TFbWhQTV4lZloxG0P+
 Pw3khifRk0+9G499TJlYcYb4gpDTY2rue0QeOmxMnntXZFBzPi0zgWUZVFJgy0uYM6rl8cGvNc1
 8pm7+I5EJV6wI5bpSTyUuLHKMvKg9tF3fWka1iUyJ7nRMkyoSkAxuE+mbmxJITDwt8sE6FLmpYZ
 JExuFdaqyPd2RvqNje79WyODZyTuhXzCZEWH0cxV4MWZ+oztaDPUQWnEMxCMvJCmwBvqHerKq0S
 ot1SfnuEfrn/RKwhqcjt/blFji1tt6qzO/EVq85PiZsU4EVuC8Q41ZdgEHS5bghFNFKgfwejMuv
 xzps1XTpBIqQ1g/AhQcMocIfvdXLwwcrhy7CPKaTroLgODip+nWUwcR+8tWMXWAu4+pJrBchPmA
 ty68O520uc7u+WiLR/Q7i98qYAao0EpOQ8mTVgJ1DZnYeUz/U53kqLHtFGRsRg68nmPWfIXMF00
 t0IQILgQ0P/et1eFlQYn5BhcGWxD1RHGWVRVMwupsgiO0vPJ305vIkx9QTqfX3cSuv9dSFY7Zcb
 Y6pSAwrKhbITvsDhU+sGCiEOlircxP7CGnuhryVBiUF5ZCkCl8GDfJz9LUzjS7WkgcZmwwQ4buI
 yteioPx2p5yWbuw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

The OLDI driver does quite a bit of manual OF node reference handling,
with all the related error handling gymnastics.

Use __free(device_node) for the node references, and
for_each_available_child_of_node_scoped() for the child loop.

The initial assignment lines do become much uglier to my eye, but I
think it still pays off.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 73 +++++++++++++-------------------------
 1 file changed, 25 insertions(+), 48 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index f5af745d5de8..9345a10c13d6 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -356,8 +356,6 @@ static const struct drm_bridge_funcs tidss_oldi_bridge_funcs = {
 
 static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 {
-	struct device_node *companion;
-	struct device_node *port0, *port1;
 	u32 companion_reg;
 	bool secondary_oldi = false;
 	int pixel_order;
@@ -366,7 +364,8 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 	 * Find if the OLDI is paired with another OLDI for combined OLDI
 	 * operation (dual-link or clone).
 	 */
-	companion = of_parse_phandle(oldi_tx, "ti,companion-oldi", 0);
+	struct device_node *companion __free(device_node) =
+		of_parse_phandle(oldi_tx, "ti,companion-oldi", 0);
 	if (!companion)
 		/*
 		 * The OLDI TX does not have a companion, nor is it a
@@ -374,16 +373,12 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 		 */
 		return OLDI_MODE_SINGLE_LINK;
 
-	if (of_property_read_u32(companion, "reg", &companion_reg)) {
-		of_node_put(companion);
+	if (of_property_read_u32(companion, "reg", &companion_reg))
 		return OLDI_MODE_UNSUPPORTED;
-	}
 
-	if (companion_reg > (TIDSS_MAX_OLDI_TXES - 1)) {
+	if (companion_reg > (TIDSS_MAX_OLDI_TXES - 1))
 		/* Invalid companion OLDI reg value. */
-		of_node_put(companion);
 		return OLDI_MODE_UNSUPPORTED;
-	}
 
 	*companion_instance = (int)companion_reg;
 
@@ -396,12 +391,11 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 	 * OLDI TX ports are connected to. If they are marked as expecting
 	 * even pixels and odd pixels, then we need to enable dual-link.
 	 */
-	port0 = of_graph_get_port_by_id(oldi_tx, 1);
-	port1 = of_graph_get_port_by_id(companion, 1);
+	struct device_node *port0 __free(device_node) =
+		of_graph_get_port_by_id(oldi_tx, 1);
+	struct device_node *port1 __free(device_node) =
+		of_graph_get_port_by_id(companion, 1);
 	pixel_order = drm_of_lvds_get_dual_link_pixel_order(port0, port1);
-	of_node_put(port0);
-	of_node_put(port1);
-	of_node_put(companion);
 
 	switch (pixel_order) {
 	case -EINVAL:
@@ -437,26 +431,17 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 
 static int get_parent_dss_vp(struct device_node *oldi_tx, u32 *parent_vp)
 {
-	struct device_node *ep, *dss_port;
-	int ret;
+	struct device_node *ep __free(device_node) =
+		of_graph_get_endpoint_by_regs(oldi_tx, OLDI_INPUT_PORT, -1);
+	if (!ep)
+		return -ENODEV;
 
-	ep = of_graph_get_endpoint_by_regs(oldi_tx, OLDI_INPUT_PORT, -1);
-	if (ep) {
-		dss_port = of_graph_get_remote_port(ep);
-		if (!dss_port) {
-			ret = -ENODEV;
-			goto err_return_ep_port;
-		}
-
-		ret = of_property_read_u32(dss_port, "reg", parent_vp);
-
-		of_node_put(dss_port);
-err_return_ep_port:
-		of_node_put(ep);
-		return ret;
-	}
+	struct device_node *dss_port __free(device_node) =
+		of_graph_get_remote_port(ep);
+	if (!dss_port)
+		return -ENODEV;
 
-	return -ENODEV;
+	return of_property_read_u32(dss_port, "reg", parent_vp);
 }
 
 void tidss_oldi_deinit(struct tidss_device *tidss)
@@ -615,31 +600,23 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 
 int tidss_oldi_init(struct tidss_device *tidss)
 {
-	struct device_node *child;
-	struct device_node *oldi_parent;
-	int ret = 0;
+	int ret;
 
 	tidss->num_oldis = 0;
 
-	oldi_parent = of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
+	struct device_node *oldi_parent __free(device_node) =
+		of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
 	if (!oldi_parent)
 		/* Return gracefully */
 		return 0;
 
-	for_each_available_child_of_node(oldi_parent, child) {
+	for_each_available_child_of_node_scoped(oldi_parent, child) {
 		ret = tidss_oldi_init_one(tidss, child);
-		if (ret)
-			goto err_put_node;
+		if (ret) {
+			tidss_oldi_deinit(tidss);
+			return ret;
+		}
 	}
 
-	of_node_put(child);
-	of_node_put(oldi_parent);
-
 	return 0;
-
-err_put_node:
-	of_node_put(child);
-	of_node_put(oldi_parent);
-	tidss_oldi_deinit(tidss);
-	return ret;
 }

-- 
2.53.0

