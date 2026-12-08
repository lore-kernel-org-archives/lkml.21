Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749195;
	b=0KzhVMTVT9pTOx1GMAqIgM1cJ2Kd4NKnhuhXW02bJCxIem2TyFVg0kC1nkqf4x+B9FV1
	 Jtvq6wjkIa8DDMLqoXRrYks5nAAZ3+kkwjTJzv0VBV2Mth5BOnIZPRqSpkrT2S6vWYg1q
	 XxC6bPDAKDaaL7aB/CM9eB0M9mogSDJcDqevZt2vrUPqEIEf4kHgBo62jpao6qk7tV0Jq
	 acbGwmKWqqeaifUTRM0JzGP5N9AaqG+oFF2lZ7106EKN9FUcIsj55WPIxKHC+ZnJIYJ+f
	 JhJWGv/qt6sr5V+vI2/w2fKaOw31ovbSJDxQf6Usahwht3xv1DduLoYwunJGnSK4qJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
	b=Poibb6FHSQZB6qUqJwz7kSYbv1QKgtj2XJqRnKs2GovUoSKnei9izQXcviWIeyIITCQy
	 7uNx1/4sjtrcMPCW0Xg0SUG2rpPjjnYG2KYqVCPeizf/0jQycmqmCrkPyHveMJjy2VxAh
	 +XAYl0kd/NZZFTpiZFP0vkfb8+S7uo3fy3EelJ11l0aWnrt5nOBrdD+sx/EFwW1dvV/vD
	 gmhbuodrc27+5CI5Yxs5sdTkzzR/aRaraj1mZZKu+kCTP9YsZOO2HWA7wZKQrLAt7w8BC
	 0wtYU/ipvsjFnwPYDIHVl3C0b9PBLCVOk3uji+MwFS2wveIwVCkG/K6Abx7Czsb/I7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y11UgohS;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA0B606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA0B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y11UgohS
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so9729930eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749194; x=1797353994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=Y11UgohSUtogNjfWy0SA11mmav6vHJ4gcmmaq3ynpw9bTJPZ3cck4TYpNUGmf9+rlZ
         CNSq4h3m4f3VFGjPoqvlmjem67HKCQRXpRJmBSRP6owZFECQJjmqYusOjbvotXFK7Yju
         +LkSXaKC/oUzWbZB+X/mseWSSOPvjjyN4ZUZ8HEESzEVTdjFrXCzA5Ucwdh6wm+vc+24
         6br6Ivm04Bho+qMisQNquAFiumE+9CsVDHAz3YrN3qvJWv16X7QzqaX7hbCUsrRng12Q
         UNKwx3SjiSqnmRaQMJBdqUiUhhn5eJ0ys6FltapftgnW/CAhd0ce6y1oOO/ghsAIGLKK
         RxBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749194; x=1797353994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=o3Uem59bMYjjNUONXJ6I4RomIG4YuMvXQI6bI9D6IxSYjuZwoWsea63o5WFm+z+sgN
         Zj308QnZiDdhaAmD2v1Gcr3I5OSFDRoimWMDiFB6aSgBwzjMuTGUB5cj1oczv9NLjISh
         gygXDRj1IjlxOK1vo+7BTupcbyX37+nEr5kBZm4jsPzbz3sRB9aD2v55SaNvqUV3oFFp
         cMYFkeZV/aJ35dbfpwQ4qzkbNOJPuLP1X9Lk+kpaMmRMcNR431xpQOh/GcK3DdA7p70X
         b6yDxib6OrOJpaBlwWeD9TYxgcrsHKOVfoBJrdksLOSIZcstRCdPFuo8qDIwY+G5RXnX
         XS7g==
X-Forwarded-Encrypted: i=1; AL+hErHwryOZ+0yGJC40Onp9XAnn6Wo796/8tbpCcpMDfWXoulwo801pt7D7fm6CIQULqrePoQ1nI2VAJz7Z9cM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgikgVxJ0x5JYSFX6RIQetlfFKS1DxQZOii9z5LLwTjLgBhE91
	GiCDrfX+fHNRcO0WExR1lV16Vew0ZRLfvsQaD1m/7VWfFnqvhGpq93x7
X-Gm-Gg: AZFdTZeoA1BEWg+qK1ofpHAzKVbp1h3DTQ/CEZNs71EUiu6N9ffNglVZPEAZnq+VaTN
	ynr1MtGXeDT5gf40w6NqcOi140scCB24D7/BRgJ7AybTihncGiE4YVWU2Zksy87oS6J9lhXdO8T
	YDQnkxgJbOFXC66tnEKnlobc0U4fLBdZ3HaRnT/ZuQyYPZwhCzm+K70bMCyKHtSpSwGSWR9DnAA
	k0l4aSH4anIaC4r6XaUr7FXD6SGxSnxce9Uz2BMDXg22sExIzsnYDYx5SLDkTh9ySKMJK3z6k9X
	2tEVgia/Qh7Rs9h/rS9CC29U6wdHBUYI7ory5dK83xdm7wtEoeG5qPDi8GqHQ2173L1shKbS8BI
	qbVIvWrkfvmzeiMtH2fIl9nGXRRh5m6pgcDsbyyyuEjqQwTM11vVWt0RLr9xhY51JpPKOmO1MKM
	S64f63Boquz1lBOYTv2XUSh3L7SaE+eiH5bv76m8B4apeG+72O8xspuquHWEPlyCsQnLg4oyRK5
	uEVdfYWmJtkx24T/UQQ2SSvUU3sOcVFikyJba8yhTcDHVhcvcO4LLkCBUNEI+2rFpBS2tMt0QxE
	i/7nc/YtWuljJa7E0uS+XfkRiDMn4FcCP8l2DI5m3616FJnwgMXaS3Pb9d7sDXIV838mPMe11eA
	=
X-Received: by 2002:a05:693c:8641:20b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389bc520f3amr96420eec.15.1796749193579;
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Tue,  8 Dec 2026 16:59:45 +0000
Message-ID: <20261208165948.1280063-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Vladislav Leonov <vlad@zlab.su>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1

