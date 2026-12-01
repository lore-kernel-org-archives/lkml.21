Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160955;
	b=AyPJA2HoIISu2t2Ak/SuEdLZzq2ARtRq6vtUdLfMEfkm+poL+wUHoOcgsnbVsjN/V+j4
	 AwhIg3+qO44hIKi97WmrELwLmdTEWU9yoSBddYzc28EqirYNc6acsVus+MEKhIXUDZNJs
	 yirWR0NNzbADh5Kmb3Agxj5WR6RTO7A1dqrnOBo/2RFOcLRUiw68GzqK5XF7sDUmjTCOX
	 2I4ktHBEBm378uG65bIaJH/4yPUTn+W1fM26GpiXw8vIgQH95LacbM+BQgVX1M8ZAA4xR
	 I8dFea/hk60SYEMVSiOqO67iA63ISVQvFSEPQKzuTXgL4lxF8DoRhFlHDVIrAcXrNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
	b=3dk/w7IdSFaaW6Eld86XfeWTSkX7hSdam0oM7QmJdHomxpx5dRiWiNTnAqXwia2W8AyX
	 9fp1WbQK32FWwwP9JbEc4q8Q3THx9EYsw6NX0qrGXkg+DmUT2G5q3wzPhYsC1un+5WHdp
	 8zBuY5VlmeMuy2facCTXo8x5tsd0AUcVTq0+hL4VM/2wg9QV7mQS6jNawx562CSZLJqRH
	 nOfu0QIwdET/GzJ+8uZYuW32xz+TXEqmosnlYz3pGvUa6nEqZdpkjoxd7NvUOKE6UVA2L
	 +L4V/5GoPdeOvx+0IoFbeoA8zKR140V1BYOZZNlTxQFpSbTyKEWMiPdmKEQEiaRp/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E525E60A2602
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E525E60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso95642445e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160953; x=1796765753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=KojLhEk5+n4osQjTJiUepPg3kheT7KHo4j9t7I9bvC3YGVA0d7fJQPZmnWxoXMgVXV
         Y52bXEDNpH73biC+lCQrbMtubexeYcEOUxns/Ut3ywlDBf/DxTf/aY2wTEUt+vBb1bd5
         qQd9bU0l9ecv41peNd/be8nLwoIn1SSPhIF7NpXQstrT1gGxeaO4ZuQN6g5eESxk+xDl
         5RxwAcjYc1hbWZl/jePTlc0gGY15ivrFX56mi5XETNRopHgSoX/DNANwtOIL8R946BM8
         PmqM2Bzw4h+g1R0tIoAFCNRmUJ87idqtNfgZKQcWhAgIphwNPong0l1c8pMoyREYBS7K
         2jPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160953; x=1796765753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=O4xsCrYCzw5LH/c9xhJoQVu4ZJQzmSvPY1Gd30NKtSd71KtpRlM2L7FIj+ziwmQ9nA
         o8uL9P01JJu3vX7p1X7Yu6B7gzxq9FLyF2sEfRVefGQAFj1wOBg1wbKBYavY7EPnjA8D
         ykxPb1IeFpZBuU9Sk+hwmiaEuPo2NkjPrPlCxDX7hnCkNKXUC/01AROXd/Wp2SeNN7jl
         ERuh4QiLuM972o2npPmgnZgs48Fzx9iHXGWRuXfA9DVGiZeodQ82wmMuYSQOiYl2JTJZ
         B/9ZnP1vTqZDmRrFhMVv+ZUEMUXI1yPxt/J3oVT94pXSV5W65+b2e/BFQiyBlTsQWd/N
         /KVg==
X-Forwarded-Encrypted: i=1; AL+hErHwd1jQxM5EO9FJCYDxcCyPrNt34Pd0Mjyi5tuC+MQ4uno25MPGA89esYxJ+GNt3VDXhVIEQO3wtyxSXtA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KQXePRlWw+h+8dQ0TLP2MSTuI+LeQLEags0u7jZW2OTkRZwfb
	pZ63FCohzG8UXZOQ2mPHP4kHdoe0R6CftHRn7H6crA056aLjEy0nhBm5
X-Gm-Gg: AZFdTZfFAeW7JV7NT1bRIVnvllu87vAn0r+pGIRl4Zy3gIGm+3+ewNRKyEix4gKL1rp
	+5DnuMrR2n1Du0sTJJLWBL5dw/LBbgOWkxkT00Gr2nzvyQPqP33K6HcVsCyYB3e4F5ypZtyAnFn
	zpH+rgz0KY7OoG7KXesG4SBarDB68XDwebyXxPr3Q0cvX4p36V8OktFBzwhf6dbiscV4/mU1Hgh
	cFk0ytq8uX3ULUBiFtacwQ+bqBlr/lRjP+bnYiWNaewGb8EgIUmGX69B5NB9JAbLmGUmRiMDcgC
	mDP4v0DJVcdcm1cFF+HJaPlPjyyOFCoDP2BlK89BCw850Ex9LmYQAoGdQ0G8z2yejhaGG1rOjvg
	h7o19wDQi9iDP7aFQH/VioWGNcdPMKYtm+F2MmZpOL1N8frCR7bou41pfZQaIA6rpre9GZxR0Q9
	ucL89fmrwQiKtet5dcu+AlSCeRM0vrvH8sFBnWA+ciOdjHORbW1Xiip5bh6PI4f4w7mymUU3lTI
	r48RzIb9TbkPCXyfd2ezMdXBU05YGRNqA85cKwokVtXRNU5/0C1dHrDOl8hVbUEcTOhILyvXE6Z
	TFb2vMwWeJ0taOAGYCI87cv4jT37wPlk9igNgDAAyQlz9lycdeGFjL4p2BBzwpDapwlnfl08tu5
	zlkk/fAG01BRGrLCbyBUHKTMebuZuq0HIw4ggy6QADpc32WXvnSqrkCXCwHDdOgZyXTF8pUZfMT
	VMwPqsimyKBUhWRpaM2zMbyJjjgTzKvqMr
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr826086155e9.24.1796160953322;
        Tue, 01 Dec 2026 13:35:53 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 7/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue,  1 Dec 2026 22:34:20 +0100
Message-ID: <20261201213534.343361-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index 5aa1ba130e97..5727a7263eb1 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -6,6 +6,7 @@
 
 #include "ipq8074.dtsi"
 #include "ipq8074-ess.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

