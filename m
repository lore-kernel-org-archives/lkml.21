Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916483;
	b=wYRuWQ3d0jGnA0s9wRCT8ybIpWo+PC/bwKDYQyVHmO4+ZnA8g5yrQcAkftl0OfxIng/u
	 vVD2QdS35jEqw6OLh81rm2LOvKuH8Ffi2Es1llInJJrPeAB5BmV046+L0NYTTpiHd8dsI
	 6DEvmKx6N0yWMatK4MCbMIpSjTmetvk9XHY56DMVVWmhVXoI3/wROMRZi+zm/azcYvpil
	 Xt9bqvfvSghslRqXLbrmSjBBVl0i9xfXY5sTu7oYzatnzRWGJuzcoHI2FQY1rb3+GIdpp
	 XQ803+8BpZhv/399S4/V3mOVp1XjvFNzJcRO0sxEjv2K2cjw8XIU22Wf6LFDJncy8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
	b=19lFqJHKuu6eQtZ9xYxBqnnRiq5BcpUku95JhmGvUxkAilropi1I7lFqLq3VvCQIYoq3
	 FB9hnEmxiRbJQRBNjcsIx8/w0HyMGV3DTx0ZVWsaxJuH2OjJFYddd/YF4n7csrCrG1OB2
	 0pbPP/LKxNECwm7WoqZDOQ1oGiNMyo8TumEiZwqt+s8ZaTHS8JPYg1cmKVE/xis87Ownl
	 6e4+aGqKdSKctLH7OsMGDLql87obFRqdaL3d1jdf4uEbkV8d0HHt4WMcG8sM5/9ntSsjy
	 1ppJwIqBJmLldA8RyWFqBLthR/jjRn+MdxvE+TJRS0Ei3Cju483JpDEBBhu1YmhPi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xfceG/2g";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CBF606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CBF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfceG/2g
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f01f296937so20885195ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916482; x=1797521282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=xfceG/2g3NGrjuz2RRoK6M1GVtTMGJRq0fR0R+YLCjeLFPzcf2ECu+A44/WAtM/6oJ
         onG18z3J3ZOQfhdjSY+zHUm/HZpS+1Fh8AUnnvChUxpZI9HbgvGBFqZ824waPy4rqknL
         LKV1SSZb7w+sEuUFVfXypjeki/0VSyphq2SOO6kobYkny4wDZjUGmu7bx5m64Ei+Fl8Y
         oy3b6dFeThTiYgq7Uu4JuR4b/MPz+U3M0GtdRC7A96BOMG4gl2UlT9z3Pelm0UP5LIgJ
         0GpH4lRF5bdjhPHYDHZBvdmzk/QuOZ8SJyBsa2Mcg/wq6VoquXVNbZgCU0qxeLratTfp
         AI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916482; x=1797521282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=01TdmL/gx2mnHX/V/HtRJfU/M3e1Sw9yXyosExMT5QlvR+KqGHuiGqUv4G4Xkn7/2i
         y9KrEObiSf1rE6SEKh7az2YjS7gBEOdphw89R59gUwyq/TpQggGkWPgW5AJpDlHzk4es
         cIGig07jYAdwPljcp9iSSFy9BnQF6IZ3vrxwiU/B3Ew2EwvoVJPCSQ2z7M8Xsj9zY3oL
         eXh1Ja0j3ZkEdM33/RMyRuYaKmXKiN0E/x03bImeXDsWcRYveilhfmX4s1PshyTyqMz+
         hAaSFX+F6hJKZhrjkmNVPqguIsaMzAplVHU95QrsJjtQS5CyAJb4xgWNexpX0lr0BVFX
         3xPg==
X-Forwarded-Encrypted: i=1; AL+hErFgO9ZySf1/AMjKL/wTzmoXKuwohhVVfmvpVYiOfVsJ2adfR3VZxQiFJY1ZlkbeiIaBkIoum/9gV+3pqCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5i2dlmui5zRRDmbOrz2MgCT7WSE+1W73KLDzbvp0Of7Jnvfg+
	J8/IBZPn/MKC/7zs/ElCjBzD5sxchv2xG+lVk5IiOvczO0n+30CDW3Bl
X-Gm-Gg: AZFdTZf+oxy6E8/7PndP+5cnlBOIwP+q81L92aUBaBUcxswCtaPAiD5fZ0G2WXeCa7W
	6Ls3LDE3ysJCR08pR7JswAGdV0lWmwlmqMB3WpyRebaYvMwddVtc1omKGiPXiGplxpdSauaf8mS
	FWIfQwWfNUl8vNj+o3ps4N7vRyDX58bpk6saykFX4pZAr27uL0wG1Tv8Ul/gRTF+gIbWIJD+jUy
	7hT1YAAdIfBiDOv6avnJUluetU8+FgkdSDJkNVuCR9Vf8AubgDBQxLMXz0CeYVmsOogRdhQSJSV
	Ksv9ihtIPMK046svAV5C7ELXQqqK26xAJc9wypJcWubn5MySKfdEwsHmatlH1lK23xc9W5pbxSN
	CcSQ/p8tWx8M8Nv7CWIgAXW61eJ+gnPhESHfmMlmsJlOGs9yuVrDdKDTKygTCHjOdGrJfgtvYiz
	pHkau3J8KyphYEr4rQU95qYgCilGI9CWy+wUoeOCK1Z61r8XjpD/bRFAZ4hJrEwcBJzzAebCvnW
	LTZffbEHoa2LfKZg8ncBCHnqnFWNLTHUAkuPOl+bWRqZpe+WV/6gAU8OphDt9008bWJ7/Yrrcue
	6uCm+EnkNUc6tiS0PkOencw=
X-Received: by 2002:a17:903:1aa8:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f42c56a545mr63596245ad.41.1796916482431;
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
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
Subject: [PATCH v4 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:25 +0800
Message-ID: <20261210152731.95070-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcdacf..49976c889f123 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

