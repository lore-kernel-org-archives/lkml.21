Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927308;
	b=rDDLYn4CyCOcS4vrU0N40oaAWZ/X+aNOJ0+jQQQbjZ9LEIagXdVBBwQ2N0isvqV49fvm
	 A6nnwlOZXBbsQBv1dEek5z1/PKxjBvCmBFETNxsHBYCqLitWldbdnmvpGE3OqjZYUo/ic
	 kJdEG0kyMi2aYGOXOr714yUabrhgOSMV6nhGHuHr9ObSaXZxF01hr/8HYr3MwE0xi8LrT
	 V4IbndvzMY3i+8xC/zSI+FnAhbsWty7ERCsxKIA1cp4U0EWDsZuDK09yBQ7HRsa+Glmyy
	 wX4mTpCHXbJDmC+Kcu0L3OCqnndW2OCK7SH8SeSm/9Uc6AssX6lRoFWj7NU9IDAHMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927308;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nq3UUn2FbYwFZwS2t+/XDVanQJ6CtnTsa2zvpY0R11I=;
	b=D+6OEj4vn/Ka0z2LVl/Kure/cziGqQCl4sQfULAsA3QSPP2GM4GKJzu9Cwpx2e08UrN5
	 BOgN9Niv7KGqbRVb9lG606KDbTTcH8EMMiWSwq78KKe94grYHf+Ro7GkPDrTBTdLcw+x8
	 OHhZI9Q++jTkG0aXTDk5HKUKhjUxL6dc4oStjERlLXTg5Z5ZDFNIsJvUINcfl1qMMsYym
	 HPQrmQmzarr8Wd7YJVI6NBbNsrw7K5Y+MsuC4+peZoUO0sM09ubW91bdlBruyhy6DT59L
	 xzEaL8ZKjHVzWXY9JwGlIoX72hXJpTMAvMVwc+3vG/g36H2ouZFwfIFRxv6j77uToIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NXDVWoJ1;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A1A606A6A5;
	Tue, 22 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A1A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NXDVWoJ1
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 509BAC3D;
	Tue, 22 Dec 2026 09:12:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927124;
	bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=NXDVWoJ1lp9oJg8M3mVwOzM3OyBwUdbvEG000htx17B2PnPc8XQA7N0Ip6KLII6Sq
	 TNAAHniIzVqqwJLleLgD9Xoe/Pxb5pQPYJqE1BNwKuAfOIC/Ib7XVdpKrp2esx5uFP
	 TFE/3eaoe6CH5dxVlZ4I/1r0UDv8nJrGremdc4YI=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:20 +0200
Subject: [PATCH v8 03/11] drm/tidss: oldi: Skip the bridge lookup for a
 secondary OLDI TX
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
Message-Id: <20261222-beagley-ai-display-v8-3-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2632;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF4MYGRT/Rav/2z8JW7UmKVAmizkFkonoDLk
 G2+BOHhSYSJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeAAKCRD6PaqMvJYe
 9XN7EACrcCFVfVweTqUIqH/bpDutNIYT7p5jJ2L/+2s2aIq1Xi+gXtSTxRqzwus8BL++BWgkHPW
 JJz/vxZdNahNv3ho0AyCmNAYufT795epxU2vsLGAev2EZVDR7zWOglM7suDpO47JYrOhj5hUnbr
 9jrbsXrGqV7Mgjs26sySipLW9gM723/9MbEJXlraoHmIwxR25vMafSI+LrCnyHtvSVHyRPb3ysU
 YeunuzDeu0tp+QhudBLL8xKdQIQo1Zuqu6r2AaqIvEmXpJdX7sE4/GkZ0geX3nESoXg6Cw3e1FB
 dR/g6ihhf8mQkCUuk5RRtpT3fJbN72oDWvucA0zcsfOwMPi3TJFCRhSBfbHIYdlXtz0rlaxI77D
 ipYvQTZVzdFaTUjfYdQH1Q1P+XH+YBCv70cPgIpWpjsxERDc4rHAqndZLL1CrG7qfjh4OjrQH2z
 ZCHF6ipO0Z80nJQlEmQj/h8UrEpMY40DyYh3P1wHM6B8Gy7xi80Df72nhz67GvXDFU+qxfR4LJl
 lz/SwiiMoZJIBewdygRl9xGM4TJ9H+5Yq5lRw7oJU0TP7UVrnNAhDP+DVAqvzzWzle3EL1z0Z5l
 Amksr3boae8mV/GX45NEKIHeOUFdK6YgNTCan6O/Jf9C6gYDtYSlKk6g35ZbYDPjfTe85UCNeqO
 k/AWkWy1zz8Buug==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

tidss_oldi_init_one() looks up the next bridge at the beginning of the
function. It does that also for the secondary OLDI TX, which is not
necessary as the result is just discarded.

Move the bridge lookup to happen after checking out the oldi mode, so
that the look up is only done for the primary OLDI TX.

This also makes the upcoming change to of_drm_get_bridge_by_endpoint()
a bit cleaner.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 42 +++++++++++++++++++-------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index f767b0c115ac..bcadf9d124fc 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -507,27 +507,6 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	if (ret)
 		return ret;
 
-	/*
-	 * Now that it's confirmed that OLDI is connected with DSS,
-	 * let's continue getting the OLDI sinks ahead and other OLDI
-	 * properties.
-	 */
-	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
-					OLDI_OUTPUT_PORT, 0);
-	if (IS_ERR(bridge)) {
-		/*
-		 * Either there was no OLDI sink in the devicetree, or
-		 * the OLDI sink has not been added yet. In any case,
-		 * return.
-		 * We don't want to have an OLDI node connected to DSS
-		 * but not to any sink.
-		 */
-		ret = dev_err_probe(tidss->dev, PTR_ERR(bridge),
-				    "no panel/bridge for OLDI%u.\n",
-				    oldi_instance);
-		return ret;
-	}
-
 	link_type = get_oldi_mode(oldi_tx, &companion_instance);
 	if (link_type == OLDI_MODE_UNSUPPORTED) {
 		ret = dev_err_probe(tidss->dev, -EINVAL,
@@ -567,6 +546,27 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 		return 0;
 	}
 
+	/*
+	 * Now that it's confirmed that OLDI is connected with DSS,
+	 * let's continue getting the OLDI sinks ahead and other OLDI
+	 * properties.
+	 */
+	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
+					OLDI_OUTPUT_PORT, 0);
+	if (IS_ERR(bridge)) {
+		/*
+		 * Either there was no OLDI sink in the devicetree, or
+		 * the OLDI sink has not been added yet. In any case,
+		 * return.
+		 * We don't want to have an OLDI node connected to DSS
+		 * but not to any sink.
+		 */
+		ret = dev_err_probe(tidss->dev, PTR_ERR(bridge),
+				    "no panel/bridge for OLDI%u.\n",
+				    oldi_instance);
+		return ret;
+	}
+
 	oldi = devm_drm_bridge_alloc(tidss->dev, struct tidss_oldi, bridge,
 				     &tidss_oldi_bridge_funcs);
 	if (IS_ERR(oldi)) {

-- 
2.53.0

