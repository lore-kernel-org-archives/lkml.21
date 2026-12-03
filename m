Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310006;
	b=zI77pa9l/qojW340ecXL9ZT0aZqL0DSISlNiVK5cZ2ZNp6cF7qZYQSXLr8vwP95kbNxo
	 h/u/IjTxgOIPv1sym7+JCJ/7h+uc7DDNEWkjNTyiQXS3qiVkLz/hvP8V6Nvyf3vZT+2aX
	 vOTFbo1njOZaOOOZsfLvk60bPUXwnUBUExFxDsOOyHxJMOpqmnISMj55zrKXz0fBmadZ9
	 6EbA8NmCyj5J9zcctdGIBMuWeJwrPunPiApB4stVDmOLInQydfoNSeaHlYSuBAcyHHvBV
	 dLlEFC2GdF/imAji+ozArh1R740KpNmRCY/zi+i6mUvXt4smE03YgiErFv3TOz5caQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
	b=l/kTi3h7atZg4wyDpXBT8NVJyRIvzB4BFBCuvAUXMVbCLMPRXPuKgarb18gQC+0cP4tx
	 0dsNYZVBHLQwXpO85XZ0OJw6v3yey5WbIiDOfZo5tANuxVuUPyE3NzAjW0hFf8E5VocFc
	 oWKwLAJvlOHVirjrACr8zmuJxrCaezc+0juCajbXL7tTimc5R2M6eGFRdp94jzeveSrwN
	 N9q9KA0mC3GinL8mBUspeREBxmmMeJpipdjqt4QmrAnuNJQ3OLpgZ4o+SiBDjkz7mZwz3
	 F+ko5+F5gbgefRq9ZlnZlffBiAIWFwB3eaMDz1PKGmiYXHkodxv7PwDrLxh1e+waWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CBF6070AAD
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CBF6070AAD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso1700445a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310006; x=1796914806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=q3Gubp2zyryIb+gbAFVx9rg9Fnm7n3seuSf39x2qpidWEjRg+UFw0dGpbWppf+jv0/
         2dmiDTto1Ye9zqeUDcxoKL0LeLKpVHlGrVb0KojqXHOtmQt+S4oCyvpWDvc8jiZ08xpI
         5kGb3EHCVX7aMR0XDsUDFZTgBBHGZIjppsZEXx3pIPDvrNPTqcskrCJTVU+nJk3LMCix
         ONfu/RWjdY0Ewz9jlS6zF5LdX69tFRkbLjWmHwpbHyedkyDye5Ky5+DVBIMkvv/9HFQu
         FEC7SUMYfzLDlueozKN6HuXb4WF5MX+IKS9bXiRxTu8YT2Woe0hVbwzKIYSbvk/gMwNP
         kdYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310006; x=1796914806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=PlrUiqOGoQ6K2IwpWYleDdZpvYAjZ053TaR9PHYVn49iAegVTIf1HIPEQUerQZpsUO
         NPqZ90XjjyNlf4ac4xJg8o1rL+tuM0LgEXSIygxZJKysQtEOGEEWHYS9XpKO3rN8lSxq
         gHEJcoL2CILnl4vp4yI+OjmVcwdSN86bN+LTJpqyGT2z3WY5jE+emXX+LTMKELynKjlW
         5NKvPwMWUtilEsaul1xOBMicpbCVO7Maosk1P6wiJRE0FJdWISFVFd40dVOTL8+fwWC7
         8pokoSu/6oVvSMdtOiMEk60r+2lF5NnL66aQUAl1b5zaYYDpicSbgkV+GeFdBBiPO8b2
         /vvQ==
X-Forwarded-Encrypted: i=1; AL+hErHvI/f5EVNXXoDyhUgCf417+Rqv9EpezKCNc7KNc04qFHCVa1gmQXkgn+NbN295lmmFh8PLffCgDwPvKc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+VVplGMEgP9EaByBW+HLD0H5Jwz6QTq86sv2ONF2EHEuMwY3Q
	EioTXT5C9aBFhkG/+c/yemkyshO5is6L+MeDN1fsKj607e8CBVBvGETQ
X-Gm-Gg: AZFdTZf4I6l0JeCCyS3Y9v4pIPP3eAAJxDv9+NCJNh7gXE+R+n90RPEzxFNvL6qCtiz
	U4E4KmrzrppVREg4I45jw3Yx58ysm4gRRR5QZYZAj2MV3klIb0pKGft6IeXxKaVM3If6ChKHjHe
	dvEJocBZcjG+UFem0qX/t4tpWHaEeWiADD3SX5SuRZQ2pjiMFe2aSsGV1S4Ak9uUojYPUjG4ZDe
	lX/sEzx6RByYe68jv8ytBBAJj14hpnA50lCiE+QpdARrNW+q4M9MoBzjZBcWYIi72rmDocgqL03
	FHJD9vW6FGLUOKKcssn1gskkhqCE84PAqMFVz8Eo70AQgXT/jslImcLa66s/CuLqZYmlj0+hHdT
	qZsn6izQB8tNRShvA4JmflWcltpZblXpAxVIiYWl1wZ9t4xz7eziBBD722vjss0O4NwQ6Gvz4qe
	8oNBsGWfROYZdZOu1TFyOZdvSg5XhrLgU1UBO1T0igUY/TrKj0of+QvFW3tDz5HA8I+2jf7h7zR
	de7so9O7HInakHO3dXCRxYfwjNjeMYRVUyzs09+LFy5XfO+3S+yV0xDY7l1fBfpFj1vfxCOGRP/
	smL+D6xzoc15YFLqTaVsa9w/XXsn2yvASIOC
X-Received: by 2002:a17:90b:2c84:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b41c7c4e5cmr46517890a91.5.1796310005558;
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Thu,  3 Dec 2026 23:59:52 +0900
Message-ID: <20261203145953.1889-2-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
bus reads them to match a driver unless arm,primecell-periphid gives
the ID.

Allow the property. primecell.yaml is not referenced because this
binding also covers qcom,coresight-static-tpdm, which is not an AMBA
device; primecell.yaml still sets the property type for AMBA nodes.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
index c7301f1b28c13..7eb49815c26c6 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
@@ -83,6 +83,10 @@ properties:
     description:
       Description of a coresight device.
 
+  arm,primecell-periphid:
+    description:
+      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
+
   clocks:
     maxItems: 1
 
-- 
2.53.0

