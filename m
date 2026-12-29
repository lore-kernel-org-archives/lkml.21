Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572206;
	b=AHmWdoIqITnsObJi0msrufw/12lkxYWirzxeWcDE7pVNoMVdiIXZCvyXXqwYxo/yK/kg
	 n1JmdxY1Yt4TItJjfDyVu8oGJmrHX4DPOGTh50BLfiUQ+ivB5NBWcmXn7bVYOUXa8EjgX
	 XSER+U5WsqmftpiebODs+TIfVb/4XRu1pS5kfMI4iC3veHQ31MFXXG0UWiZCg6uVZM/J9
	 04QFvqQXTn38bBIBCddXC8Ob3QbW5TVjdTqRXIxgkG942AsrdDWCVKgGuJucVD/a1OhLh
	 qkkRrFJvXQqaZCGubTQwKGwv2o6aLkMJwQjFeErzkI2zCw7saSkbeTOUClbXH5FnM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
	b=OIz0bgSVEbKW8FAoBAiOfXQYY58jowlEbDwYSLX9FjWNwtOLV4Vgbs4KeWreksBU14h7
	 LVxj0VyY2Qnrsp5SFtBMsJ4Jb0UiwvPC28na1KR4PQbg2BjLTq9UBts1IHCC4PJjbHxIU
	 BAUSDLFuHUNsC8AsVkpucAdI4lnpnXq5kGN2Nxqdh9QVgCUQH7qLdSb9KTGP8VbdYiX1r
	 hqgaWRtmwsqwO+Q1K9qBzl2DjJWVUtvYSkFwDiSC/67k4gSSgSkJbTzDGLhRFzRwr2lfn
	 aLYXnCjzpcyGJPshLhaRUBSJYWKPNRfR0ves7Yi/bsdRrXB9H5YzwEoT0Hx65imC8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17045606A6A5
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17045606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-586294eefacso2631543b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572205; x=1799177005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=kSMzq3ZSIxAL0nGQI1cWEGlkiW4iqUTS+1zgV/wVGciPc0etrcuds3L19+lRO908qt
         Tv+Aoy3F9e3C2/IRab9HtEIvqBdB9SJOYeuFdwTH+xQlb9MkQ2WDhLOhrXpjSnGT1g1B
         SBcG5EpDCts2M7nvEYS2T77D4y2ccz95urhQVZm22oCPKgtEishR8lyW/mD0xQCXYEjl
         EyVIiEBHad074P+6WYfSyLvdNeCyz3tgLjAk4S8rwnhK0Niog7iGdueitOeA5o5q7y3w
         t0lgbB8ZC+8hoaQ/LMhZd61Woq2d0AmfAeYArRBDcGfW/2fasuCIxh1UwFnUenFCwND4
         Pvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572205; x=1799177005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=OYCXzpw7g1UuINj8BeCnFMJg78LmQDtTUAYGZv6oCgALtdO8Sufjw7Dz2a1ZKM8ub4
         sdmhcRzQ5Z8pudJ7IJTQpeOWJmhr3+OALwF2GJ0ddHkwEFFXUnjrn6GhPDMppC9yrfGy
         cbqCjDT6kGustKyjv2iwtHHmW+JnZ7yUkuF6YVDQsOaRIhdZHNtL3iqWbVt0kArWXX0l
         Db7GBiaNNae/ORdQAz2XmrRxrA1INqzVj4arloSoGs2gjY0O/uEjBPZAwaF12PEc8sXm
         NMFXE6QMROUYI/m+qLF/f/S3/PlI0GF1EbLgzLWnEMyR2gps255sY1aMdacZXeA8WMh2
         NBhw==
X-Forwarded-Encrypted: i=1; AL+hErFyAwJIEGMlTqV1x4hZYrLdOeyEu4EmQ4nX+E0442O2j/SiSj3IS1aMIKcm/d+vM60ceY2+Jt1iSwEJsh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMlOnE2JJLJMKHffdQtlb3fZF9WxlWgXBKYjWoF4h2cmwrdPka
	Qx4YMUjDJB6JnmXTPkJO9Ywi5MR3krksVC/fGIl5QZc0WYEy0kD/ZSor
X-Gm-Gg: AZFdTZf0cGxN+eyNTjPD91oYXC4IpOLD/wzukmwLikAHRZJ/hN8tspmUZgdE0vGcYxS
	/EF4gyvv958aNY2D0Py0mEKCns8z7NjVEWOuosbIsEZHVJIjIPtX0lO71Ct97lLGkyqTXMsKQoN
	FBeTYXevDphQWXf1zQr5wA3GcVHxwhLh2aqRMzyFNym4d49+NRTecTbkixrhtaSFM9QXhjlyj1w
	ltNPHkFpXWNWFVK9o5v1S4/g+DS9zD2c+E65YH/pqGMKV1Oc9l1PD9bPR4aVfS+kPm8U3K3eLd6
	Vm7BjSVpUxaJR3SfM17DLiTkNkjp3teOM5LbC7QX40XHGrRfGQAME71Pz134Gwg75tvcMTUlbmT
	TEsQVqsEi7/egUfWt53SMSP5+cQblvIlhKTNZ0RQHU5ZFfN2dky0RjQEaCSIeHjQqHOdCt1Ln8/
	dCFEtoHbnwUwB0GOusWDy5A4oedxu6Y7fkRTaXeoWzG33/pKaTzA2mtczSzmrmAssEWcq1FIVNr
	rXuYcQ/CIW71pzS7zLNcHrksvnz+slZtLY8zsOfZWOccWVVwUPtq/JX3g2dFtwkkjeDxOJLPkPs
	yTyqK/khj1VtWyf/gfmmMV7hO1XlylHzHqjUTLe9bGSsfcCH2g7B/2u9imowteCBfMhR9OMTRIX
	QdDNpjXVFDIpBoPVuDXXMBBppovTTRPncCDugZkET
X-Received: by 2002:a05:6808:4f5f:b0:588:2177:92a8 with SMTP id 5614622812f47-5899dec1088mr19377698b6e.37.1798572204980;
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 1/2] media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
Date: Tue, 29 Dec 2026 19:23:19 +0000
Message-ID: <20261229192320.30-2-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The CAMSS power domains need a minimum performance level to be usable.
Allow required-opps, with one entry for each of the five power domains,
so that the level can be described.

This patch was written with an AI assistant (OpenCode with Claude Sonnet
5.6).

Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
index 354130aba9fc..b52878ac9773 100644
--- a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
@@ -117,6 +117,9 @@ properties:
       - const: ife3
       - const: top
 
+  required-opps:
+    maxItems: 5
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
 
-- 
2.56.0

