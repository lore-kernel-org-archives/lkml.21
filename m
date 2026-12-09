Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835069;
	b=gqxil93ulXxC7ynf77GKnd/Wd+d+l8uwrDpxLb9sNAjYA9nL0lENy/bNFDUksSIYfbdQ
	 8tgCqJOsHh7+Fsbu1ZN4Whf8cytCD/HIS/JMF/9CYwFsLY5XI9ekFaKI1X+b9S/Uxx1rP
	 NBDu9xAP+YHt8jZpQjx/csxhe0pHGbpJfdgTjxTTMZgDb+w4rJkIXux9hC3cLZeqkfude
	 sC7Nn3fmqHeHBA/M5QLPs9d9TH8SvFQveMYN1Ou2v1z4+mXQ6FOi4AMyLpB2OelpF3lFK
	 vttj6E6Vc59A4puG4GWHe7y3XS8VoG6BrJBZ3icFyjbf9ccRUiPe7Pc+iIv1evS5hZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835069;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nq3UUn2FbYwFZwS2t+/XDVanQJ6CtnTsa2zvpY0R11I=;
	b=hTE996ktzRvDgiTEXAvEyAzcd0nt5h7vr2+f3/+00beAZ/IRl1usWM0r7iQnotYV+4yA
	 dTn3Ee4qeLdkh9uBpW3pfAacM1Jc3/6sfo4NZd+Hq6yrQHSP6cekqlEOHYwANGCuwPTZQ
	 5vbQ1ZUWqGzzqbPTIYBDnUEUn8Tds5zHFxvmiqlHSSkw+e0Fk5p1v+ZwW9MPY3sRHUGD0
	 asnT9noEZXbHmFqUKRAsv57vD9PK5QeUehCz/0tjDG4GeXD6Wpxy4rqu2xd+Ke4+c3yaa
	 Cy8MVdMxX2ObLamq0lQpmXE3wAUPwhD4eMv9i42hLifl+wvofmh7375p51ThcrWIQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="f6j3D0/p";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63350606A6A7;
	Wed,  9 Dec 2026 16:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63350606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=f6j3D0/p
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id AFACF5B2;
	Wed,  9 Dec 2026 17:48:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834895;
	bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f6j3D0/p4uUNGFyB6VDoUA0sK4kSQCFURVGXOPZqSXjyC2Xv8CBj/8mGY55aA36EW
	 PHk85x7TwO8ysVSbOEy8dphrQei4GZxElS1bGu9mgSi8rqt93y8ARItWLLvk4fHwBu
	 XVB0UYZVcsalQ80H5O4mJmHUGiyPwVqJYRuW6Rqw=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:25 +0200
Subject: [PATCH v6 02/12] drm/tidss: oldi: Skip the bridge lookup for a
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
Message-Id: <20261209-beagley-ai-display-v6-2-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2632;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbr7iJJVMTiOKrHrEI4a1lUgicsbXezNqBQr
 5napj5+Y3SJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG6wAKCRD6PaqMvJYe
 9c74D/0bFR5JIK2d/RHQnrJp9Z+8/J98tAIX2Lx+/+fZXhmzrscJFcYOYnf8lVuTkIMT3+aKg5t
 Gg7vlUOMkargYYX8leGmJMMUXH7BS9LQYDuSC6ccWVBVNVosmq+4Sb4RQvxbWpFedS3rbuZS6la
 Tt8rCjOr+e9DvO2ajBVUJhGL1Al/q0tOR4GN2W+1fTniaPu4vXwyQPmVniAeuM5IIClCDIg3SMn
 3miEDuKY7sgfbJsmA9f8Z0Y2J86YphjC4aia5I07Uqxm8z+1xxHtKPyBjPFkK/Fg/trPoYCkjx2
 viO9cb7nXI9sUT0yTELrgPuG5Yx7puxQISyd7xhGTR2ljusnhc9wlDyQYlibF1D2ZSWLKqGcN6f
 9Qea8ugYFMwvOB05nPZZZ7QXmTShY2IxlCHr+mhLFerx8z1DW1TlXSrUiPB4gqmQVts3q9RQZ8y
 ED2fPsbiOVHieDJdvavmEq6SkP4x9PbFg4kAs4CbBtSVMGtuptZCnEmKsjlXYiqFVYoiYxkkKjV
 5RXaX3sMuWl/099rj8njwpxY+Sd1iY3DZIVoFm6ZH0Q+0ZsEqiKOkmnuyPnlC6G3W2daJMzk8Sj
 76tvkrsSAjkDgR+21WcAB3KBO3DIv47vEXpiLyUbmKit5seuqJXExXE7pwro73+9O96uN6v/imn
 uUw9aOVaSzPZi6w==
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

