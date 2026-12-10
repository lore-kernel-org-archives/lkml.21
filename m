Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916477;
	b=f3lbr5o93YryoOzmZ0iwyYDje1+HtqzqlMRZO0QSrycv0txUCPBU6gpi94v53UQCVmZs
	 +kdb08gV1y9EexXWJmXWJMaZeKqc5NbiMNpwWzm3uztviWL3V312DLRUvNWDoOt/S723k
	 UMX8XKAGFSZ1uBHZ4WEp5l+aWrlNVv71Kf5D4Cuyb1DuwEIBvz5UuQFb/KMu7k6pIOOsQ
	 ub8V863/3D7gVFyg0D+3klcp9QHSRx32mR8FcHbl2gE0cKcHIcek6dRBWLr3qdqeExr8o
	 X43kZ09jVqKmVoRYDAivpe/gGITnGM3w9nHJVFDY+b9La8A8EY8azqdcoGNeRklxI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
	b=Q0Z3+N9MqyNDjMobCcAJUnsjudiH4x4EB5q5Xxo8SBZisZfNI+IoTmI3gpPFFnP+/D+1
	 0+fYbztMrEkvGTJhi7C2VWQ9dKpCOWpkRgpEImA8rMb3b/tIfLfQ4rdiuct6TkpseLnSl
	 8RbHHbhc60z6LSMme4gg5lWFoi3Oo0y/B5gsbK3mdOHsfkCrhrha43aeoHPQ9S6poonH1
	 HIQngSps+D1Zre/SLkUe4YD1j8fFzXR2CczCv0XRM1VWI/vbdLPGo0POtcdmNPeOxF17G
	 dzfxmX3Q9DbeXSuarGt9wENyczYvOGOPdVdKspXoRPjomMRZAQ4mmHraOjBiLqhA2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kMe5yE/x";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7B8606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMe5yE/x
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so20245555ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916476; x=1797521276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=kMe5yE/xzWVRoDw6R8euNZGtN/Nb+nYNrQ+qDOTXw50cNHGdjv8Bu8Mic6GBEmyBD5
         OaxzfdGZPiDlUM84xIKWbNiEvkgNMB9Jd7kHrz0M3sOG8azeY7Gi1j8TeYOnxx6yH7BZ
         zezbUPIFPPvZDMN8uRbaAc99kaYsRy9HRceU/de4U7lNzrhSKnsyugjWXqWrkCjaLWtp
         Cf5fP2exYOlOYEfenrycsdV0O0JFluleqgJdCSs8X4zlIgZuEPmnFdn3PoTErWTObR3A
         cSnE/Gtx0IrubBmoWZtTnDpZGe2a7yqDV7MlVSbH2MfI26YoLVFifMSchzZJo7aG2ZcO
         qgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916476; x=1797521276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=IANYaD9cmLraZANsbWbx8BBnB+jUQ53gtLhTg2/UlqXRfiejKTqZ09k8oni8MYZwL/
         Zi0TxAg8DX0WJfCnlLcIW/hi0QknZd0pv/iH1bAOC7vvC4xPE1+6WzSRzH5k/z/XujXo
         nz3I4kh69MLSJvFjr1jD7CCTtrY6hye1NypZg/xP4i1bfQSzOPOXM4XzWWwpZkDudzSJ
         DN+ZjNLr/6GyILY14gMa4bdo7/giSbF4+pd0jfq/6hr7q2JbRHxdLSKNwvRPxisg6pH+
         +gyBZRt0PV0+4zIP5/JUtLDxf3+xI9kUzdCYXRqu59kZN6fkOZJRIy4kqltMHzq6h2/h
         /eJA==
X-Forwarded-Encrypted: i=1; AL+hErGMw8v/kHgigkFGiooVGf65uAIfojpiEvs7fDinjGOLdlGfg0UclIo+tv+0+721eeAskKb2BLmehB2zu3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ5BK4n3VtLiSw7UYDjjXI6HbFD8O0xo/YO6drIbeH5RaouDup
	2H+eMUaC1EBTUYKg/ijG5K5Ym2928GcE/jiZNXU/TnPiXl9MsQ3Svm6p
X-Gm-Gg: AZFdTZdIiORZhW4MZ4xZUH6G6Gd5RpEv7RuHt8VVyX/OBXQ7hiWCf+jDqqH4SjTkIuz
	Odib+x5NhgtrcN5aqtopvmBPG0cB0KVsHoakvi4LzSg0SfJnHigIzie2djF1LP9yoj2n6+p4gi3
	Dxtil1Vs/HJ10V2V+iER94CTGoCnhlP5d4UpVe0Qw1g+rcV2gE7djiqtDbyO/IjMq3g4ZVkZBmM
	DrU1k0x+pTnr3b3l7cRQJth5UN2ZZwNCpzCrQRUarTzal4nsJrOX10Xwo6eb05QO8KdCxqrw9D8
	U4iWqkluapl1ZXn++/4dA3qpHQI0xHqe+IW02Fyy1GpbO8hXgG+XLqY1jlxfsyyNQ9bEaQ86LwG
	qtgH9uTfHJqzjsNnqetoSmPJqf5dyoMIV3t7YPAVtHF+JPOJccGiL2hhA1/jhMXiGPuTCKuKw88
	187FSOusxqH/LQyMXafVpREbJ0FA+71IpHL9JDcv4hsVmwVXNx9o+bra3rrHyBROocNu7weNHUh
	ZejkaTRy8iiaES3GqNxmJTg5zSv/ZCKZEzgpeMhLaAuOo/y1h7hH5GO+mNlnBsttoI8JOS6wuhX
	15weCNQS96f5y5L+pNBs4/M=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr70175385ad.41.1796916475809;
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:24 +0800
Message-ID: <20261210152731.95070-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd9..658da1fdc4ff3 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

