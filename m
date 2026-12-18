Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611159;
	b=yeiauC/pXpAk8OiYmC+d8HY9aRvWJ0kvzNNpucH3yI0ZzScoS3vcF83qcEhsI6m+ZWrl
	 I0nekFzN/mcrT0HrcOg/ZeoR8R+Q19Bl547acP8KH2trHuNcOZWsQ2Py+PAXJQJJxjby4
	 6bBNlGm7MTfBiVNJWlDRXlnyc2iImSKHaaJ+Wem+5Q0Aj/cS21CKYHZWaXxEv0U36SGEf
	 SSYBhSthuqmF9Gjez7O+JUbUSkxl66US0d6yB7qyHEZQLimIxciEXhK3HXXEEaucIjTM3
	 tGwl5gO8BWcfAz5WX1DYW4KfhJ1POyZ/folu0fqsZM53EMLULTmjnHzYU/yYqJbDU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=r/RbBHrvybQcveA4InlWPBnkb/N43/+b7nN2ld5Rx1LAbRj+YQWQ0UkHIcHjztB2mCI1
	 lM8Ut6krMkDKSfRyZqX/zjlzWXyC2WqdHWoeapUMD5Sayhusa5G2+P0MO6IAkkwMkVD0W
	 zrljxKxLv2VNtylRTF2NihBZpfbVQH83LFwjscTjsaNyezi3t0m5w6YpLFSx1FbvLdBa2
	 utmAukm6sYWe0j6dLjpZ99etwMzVbr0qdy81FMx9Hq1WV+Hokkms5BAm2PeBXmos4PERC
	 vLAb615fNpejHIV2vpnpXWSi+vi6E3uOIt7dd1bV/EmcoYFXKpFuih+xvNVfAWpEzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D31606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D31606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1490457e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611153; x=1798215953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=xHMeftSI2Gs4YGL5L5E15iIKcgkaP8XUUWGSrnKN/yxbtv1RGyqd1TA+K3aIBstWcE
         qr2wvDnhOLufIDzPaJTh7SXIr5Mypyuap9eCCHnnCXGcq5sJlsUjHvlocv1T3UYwomFs
         z2DqG/tPFm02uA0M5p5HIiKi16IDG80rTe7wyxrzjTJpH1kcDfKxKOWmU6HA+eAKiX+O
         ehAByn5bsXEDtGPd2a6vB3OeIpoaCtZ6eTQmhDgE3TXxRIz8OXzPHUlky5IeXBjFh0WV
         rlFO+M+V7NUUcZn5LRta3VkLr2OGLoRCpzUM4Q8m0A4tAO+gdSMsQiYKMCieblPqoJhT
         Bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611153; x=1798215953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=guvkSGusrKPiPmFAqYDZp6PwH/yhHhLjua6QlRL2BOhwA/L2di45RfgS4s4tQjv0Ce
         KuFKs+mEtszG6eELZf0yN5m1tefnnrRSvSuTDd+spu4fJ48tBYrPI7rJNULkwrs+IDLk
         6Vt0sRX357Ka7cslPI0+Cx9dv1xcHvxMmxhg23ZV02wy2kAvpvpWjNbQHEkHcQ5ruoDH
         QWgqCw4YQifvKS1N89rBsFSnbHO08sRD+bcpKSgAzFdxx+PgIa/q2bB/x8oMH+nDVgX1
         bav7flSkKWz9fjK3H7ic/M2sE3Pc0Q04PgxCXhdq9WaC34HkrfMjUiIVB3gp+IG+Umyl
         f2Aw==
X-Forwarded-Encrypted: i=1; AL+hErFrPxMjjgzeXmTw2xPNKnQEn0J7Fyk9RAct94G+kgM9wN8OnWJrwFjdtU8PdAv9cu4wKvu7izsr+l+UKiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGzxdfT3sKFnyI86OrBvb/EU6fxBksbSbocL5P/O+lI7DSvwfq
	0QKmMUqpV9GtmhVuWMONA1s4HY4bxshr3g2sx3AQSaACLxIMtoqQmKTE
X-Gm-Gg: AZFdTZcXAbdQNhqePDC7+dhY/CO/V28fUqJchEtXyAFBbQjE7K0MzmXlyQMfHb/X1Ya
	L12PS5OWX4uwIL9Rl/ye9TePorWHmZMZ/q2/sD9lT08u7kDQMsyxKhun34kigFgtLcsZyPc8Mzc
	6V4V6hUo1pZxd4QSziKObFu805yImEbkkasT9ntkwupVRvbNq/0Ogwipm73E+877zg607vTxpWo
	TOv7s7x8UJRwQDxl7An41gFu/JJvKyyXNZv4psFGQzhYCh/JjwulYyxYRZp75lGDzeqWLptTum2
	NYYkAGzT5fDEWIp4a112HMxjh5pgW3hQJItGoZ87tfxY+29KTBdZGPIWzntXIitjRf53ifTkriz
	PZM2BA6mGtq95lRNBw56AKsR5eQm7tdQY1JBxpWFhqadVUaVZ3XBJeuf5ZW+zSpzIJIAEuQFREL
	s8QJF1J6bBlUVK8oEvE2Lilzh1nlho53etjk+f8/L5fcu5mpPqFAyyVDEtmvPk4OsMOQKawH6B8
	KB67StK9zqk2gycwiAi+Fg8XpoixMFRQb9Cg9925DhSiTDPXIi3LQCjeTqihhx5KRrqWbwSwPlc
	KYBX4iLIkXDgRv9Lg2eXLeRB0hCZNQZzHh/HEko0mLC9tFSo1m2Wd117qbwwdF4I8EWEHo3dG6R
	lo/pboZ/ibQLyJp1lj01yP3x6J43jnRs=
X-Received: by 2002:ac2:4e05:0:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c56cdd94acmr735838e87.48.1797611153391;
        Fri, 18 Dec 2026 08:25:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:51 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Fri, 18 Dec 2026 18:25:01 +0200
Message-ID: <20261218162507.144870-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

