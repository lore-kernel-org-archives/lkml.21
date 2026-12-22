Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947088;
	b=FAtikPAN0MsOPwKMyU0MfUJnnsUcVLgS36GZI5ZvNHeayRs/7yR1+FYRuamqO/ohoAbi
	 CeJIc56LSCUZTKGR+hJHGIA8vj55XbROJdsNZpevVhVboaswJRysnng8YTGPNp9ZzyphI
	 f3qwhsW7pqIOQLz/rjSfWswvhl5bl6agV0GrjShDPAo/t4kgN4nlJA63xVufSk3hsCslu
	 9x39o39NVbKNRXQU8etYt5xFJBdgw7mR/eKRB2zbpTPjmoCin4iUI6w8LjtWZszf29jC7
	 jz3rQ9ykSeYJgfrE2ABjQ4xz6XTMH5q2zQK61uGLrVdBltNhJAyErcenMXUuWm8bQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
	b=hlIXrZi4NUrVJWFhJC9269UEmp96uCkfDOHGDgrkZqEby5Nrfp2gRvTKZmE2zO8x+JPk
	 UqoalilPoP5Vnx2RvBdQS6/VIUJ20JUm2E6/DkRG6ZYOsQ9d26FOV6flTStTIaxWR6iRc
	 KhlAUF9YX+f5O4JODBPiKEUciJCpszc05cg0vPdQFq41jWotTQPzqsOlAFL1rPsnuhwG+
	 OIFobautsmU+W/UqhtrJrSdOWwQmx1m4Moc2HqDK7Lr/Tq4BV9IOmwz7OWOn8yyJBru/g
	 wK9XUrueEFl6bI2yHQRelIeN+oaf95bSDGIaPTPrwtEbsw62FUD0xZ93xjv/gB/w3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw4DyqoY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922D760A263E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922D760A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw4DyqoY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso713722f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947087; x=1798551887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=Jw4DyqoYKNCZc/buuEbbCcHrjW5uhbTjR8J03twmlvGa4VlL8Yzd9DkZgtEQi5FB3q
         6krSgMq01DyoWsOhLubBtsR54KvPlc7THY4uqT+zo1LRxNTio658TqBF++22GQ7MzC67
         ORpSuA5TlEiQjkRN/6aJ2EHwBYekwWNcoN440DxhgLHxY8ClSE9/mjjdhurYHMQCqeRu
         RYZQ3YtAzIap6xrL5DZOVcx2yZGkUO4ABHDvEQRgNICdMhxFBmc4l2Ud+TFjmXQ3Elkr
         nmBrQ6cC+djAvp/UR1JE+Y1JBCWadeKwcRJfT4sXlPBwKwAd8qRBzgnaKmE3qmJV+H6G
         cy/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947087; x=1798551887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=zEl/7jeT1uR6CA7VrwtZIwtHWPZlD8eSMm5Q9UdtHL/AXKKJQm5JEJl1GuN+go4znq
         /DB1wDygoYN7nhv7GD5UGK8gjPs4pbE42tjk55eT088YxfiDGMRiJvVTdD2hF2IMrblt
         NMqAGAWZPvga1HqJ34ePk3+GVSbXb7WHdICiSY/X6zA3TYOkYT57m6F00+ast0d/Ikrp
         8kOVxBGoljYM8CDBUZV8XrRJ4MgCZS2IEBnVTYi7+evCXrdLHW958XeOiMxykvB87bVi
         CZYe+yihr27MEx5HlM9E77mNahTHNw3mYggfzJiug1AOSTDOD0vVCH9zWjxhbw/D0UQT
         LyAg==
X-Gm-Message-State: AB4q+uEUfuRK8Z1uG2UFYacI8cEQhF2IuzFB5A8LX4wx+BnVMd83VWVz
	PTsPWy2+2907U4kVmceno0z9gTxeNvsHe1oS0kY1yA/OX1kWagOQ1kZ4SmcWk2yH
X-Gm-Gg: AZFdTZdm7zjrnUZVlJAl/ssXJrVEnMimIpw/EEoLu1cBacZc6/g5/s9TVv058hUl+nw
	c+yBh/iEZarXXpuzXgWQW3VlyayNj2/d34xSaJ62RqUmEJzEggbNVkYv32vBOyrpzAssZzgTkcO
	sYEG86ARdRpQLBCBY93GiN2fZNVbiO0NmQDSWoJBhAuqsKzPgb+uxFhqMGTXTMwco9uPAkb6uNp
	tweSc6cy933A4zN8eveccgMifkJNjQlxvLzmYjXsOqtVjH5EsMTyZpkOI9cb05Iy1HAjkKhZYyp
	xnf/rPYJ42TWuW7zS4Y/ebW4g0WcV1K//sQVs/FbjpXU6+Ymo54qnFGhfeF3bj+rhaVorl1gWHl
	rZz4ghmfUQ3qLHoboG/M0BkdOgdpdJrTNY075vxI4xjQDZOTrx4mgMzSpe8/f34lwNE7CyLZnTA
	EohKu1Ked+DYg+UDYm7DKoEs70iPYYUjUbAc10CHS1mp9fZ+p+COepEcli/ZolCaQ6D4qzTNZyo
	cOaGk6tAOhvmSsujDZ8FMGKzLESoa2bEQ+UN74UPY4OmEJ70gH07UAlGFTa4CfMlgxOHTbTpvLh
	a/TpuYaSIlYL/ZAHLMzqq8S4GaPepTsWVcQfTHbEuJBl97MmEQGlZR8eIFAUpv6njzP2+YIcpxr
	+AvJLIuXN3CNzPNUJRCKb
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr47084905e9.14.1797947086920;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 14:44:42 +0100
Message-Id: <20261222134443.120120-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../devicetree/bindings/iommu/rockchip,iommu.yaml         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..9fd818928 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,11 +23,19 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
+      # NPU MMU with the generic v1 fallback so the node stays bound
+      # even without the rockchip,rk3568-npu-iommu driver entry
+      - items:
+          - const: rockchip,rk3568-npu-iommu
+          - const: rockchip,iommu
 
   reg:
     items:
-- 
2.39.5

