Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189402;
	b=J1fK8UYUF0b10t5PbGNU6iJre/PS5bOfiF2zrv9LiIWurBZAtGH3oPPQNtgT3lRkKxSj
	 SHdMQRusE5MdtPK4Ius+LrKZuAiU0q4pBz3R0a+vnhOHXFd+TpPyVl0i9ClTYiysEZa1v
	 W4EMrvi65w1uNdEaFC0e5UgeM39oV8Tk5JKjdZP3aqJpTd6bRGmbSjGBWS6uCU+gKxnof
	 burYar9S+lCB+416ajcWih4rGXeiE0JoTPsggwjCHDMNKFz1aecWuirw692+Gp7Jjm33n
	 KeLcre4orEEUqk3WwduXhF9IZ7/d0WDRMqu5CLEp9xLBgjffEcdo1FoQt7vO0SiYTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
	b=hwn297s06ymt7JHlLS8VTzJzmNnbBIX0kiSOHgw2c0hlHAwBFDgdhmNW3OqzNCqzyljW
	 YMXNm4wRUoeqcMxKmD+sto2dicZdj316uX3WN2Y70+qAo72DwsREQvlx07huSAX5m7DnG
	 hAOaY7Pk9vQ0jReAfeU0sz4TFQfw6wkDWisbzGG3lKCV29mySIc+ZnM+hPjAsYQkFhS2P
	 wqsai8m8+Q/MLzldK1ySiWHNk+ftmEusR63CoMMb7gFlEmciTVzE7oU4XOISf91PH2Nm6
	 693vEdvhSdTMlKp8K6JZjTRCG/s4TKDclfjgWM19cANmzu0uQGk10/A19YzuYj0SzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD45606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD45606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33c10faf6easo219473eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189401; x=1797794201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=kGZts9SG78xAQ8zju14+Xc297Lj7aebmxxhGcYwH1mptBTj/UicHRcqlNKAXQV2+m/
         U0a2JoN5vwxGkpky2+DoB4HPlp2QEpuZ1fdf3LdlLBv0KjYnKrhj53l3qBKL60cirIRk
         KT16ET+5+XHYD6hwdB1bWJ6vDBZp/5suqtcUiBmksym6RdaTq+YIedvb4Pxv8hsZQIt3
         3w0AoE09EAY89kYtZcjENG7HnQ29gUx3byjcDKmDTBFMeWJCabVN+JwfljGbEIschx1D
         5ekvQh+hUMi0kZ6zn/ijZazMmb96k5PG0GlgUhLYN1302L0r6IevxZ3o/owvDfE8AqOJ
         ycFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189401; x=1797794201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=TSvbMrqMMw8niqfgV+EHwSiEi1uEKc/dsvU0Y4yZ+rgDagNGk0sIScA3rGp5Py/id+
         3N74gZ+XoqEQ561+ZrQN5IjfBdqZbrT49IrMa0xWmyTOF81TGb+E+1O09Gjj56iaSErP
         cor9lw0IKBMqWsKME7gozReUwN/1paEWC1bZ8QosNgWCcuNOnOxk5DXK6tW2IWPBbC5K
         PpVpfDm8ep5hYc/31kQoouGnj4QBdhxUygNIpmRA3myJHGcHXCBDFefGSJhol2XBVgCy
         YIdOlA+XbWNtjetodv+1xXcPRsKIxG4TrZpaXHHwWSqr/a6vzT+85H+f9t0oQfe0dZV9
         LqVQ==
X-Forwarded-Encrypted: i=1; AL+hErGaD2vejltPOwRGRnj4nVJA9dKbGbPJWUCl9wz0+nSZ6undqeZ1WWrjGWMNb0dLSLHAODb7Fsa4QP+ajCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhAx7AEnrwg838uph/+68VawJiuNkgfRsWuS2JQl2CkskOuMme
	zKuyyKSlfR3wf5UI+rIx+aseqwnGuyC4EWb0QblzEH9bTP7HDsbwAzOk
X-Gm-Gg: AZFdTZdT1Ry0m6JpgFg/JRPn9ovaqDjXcQ66G1uqKDR+lZLkBRl+lR54GolbS39fYP1
	XtC06Mc9DYJee80tYDwhHJNtZ2Jj1xxJunDs5UuKRv6u2Icoe9CP+LH7pVSrhl9/AverpoKhW4A
	qstB3H3ZQgjeplW5h1aADPFcxl0QFnlnRMJ8q1trFXmCrEvDYcZej3wwWM4E8I3/Oojm9WOpBQg
	LQENf6/8hgnyZeYw5w9DcgJ9/GvLz9GJ24vutWWF2IrsUcSASvfPV+sDcsOdAPPmxsfY7eBl1qf
	Me7W3H/NTh+JeKq10OSPsKbMTzmFEiFosWlZPQ2OsDsVpe7QgoX1mMbYJXUz+IHzDMHoFF0809t
	BVja8n2ckKI4RMsmQLIUescBtVG2fjUzt1GKgHNMoVn72GFXNGpNYxi76vtVQEFenzmsoRd/Cwh
	ph/YfPPbmfIjm5o/eacaZxN8XJdTPJQSAqIcKS5VfJoaPxLLa8wGnzknlCdPJ34H+DjfmIHzZ1q
	kFD5gPn74yKI5tyt3G1JDLUg2+PvXr7lD9RQOa+P4I2GU/jD+yV+aiSiLWxTPivV5IT1bye+/Py
	l/rx1NI77IqHrKoDtEa7nOXqIdoGK/soKf/E2VFZqw==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7648263eec.0.1797189401181;
        Sun, 13 Dec 2026 11:16:41 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:40 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:42 +0530
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add eets and newflow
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
Message-Id: <20261214-ti-omap-dts-fix-v3-1-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1408;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=rlrWg+G9NmfzwjVkihAcUXloNEFQ9b87PirQCvy7XHA=;
 b=8/csW1KcYXYjtWc+eRJqx3TO9j+l3GSQYUrJBezGNUclpXWEKz1UWE77v55adIi96+AQNzjse
 zJGm/Sg7Xa+DbkG+7OSoaBixLvzR8lItz2dlCxtHxW1pFvQ7iMJW4SS
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..447f1424bf9c8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -505,6 +505,8 @@ patternProperties:
     description: Emtop Embedded Solutions
   "^eeti,.*":
     description: eGalax_eMPIA Technology Inc
+  "^eets,.*":
+    description: EETS GmbH
   "^efinix,.*":
     description: Efinix, Inc.
   "^egnite,.*":
@@ -1198,6 +1200,8 @@ patternProperties:
     description: Shenzhen Netxeon Technology CO., LTD
   "^neweast,.*":
     description: Guangdong Neweast Optoelectronics CO., LTD
+  "^newflow,.*":
+    description: Newflow Ltd
   "^newhaven,.*":
     description: Newhaven Display International
   "^newvision,.*":

-- 
2.56.1

