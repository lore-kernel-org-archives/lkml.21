Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844553;
	b=omB/ZL5UvHMiOElPgYGpyYGJtdI/b1c8svy4csOIQ0pR4b9tz6M8bYCIZpoZLMwUZqVa
	 bBrChYbFGrV0u0lUXAzoMsSOaTzPC5asjqvmSewcwyzyPK2RRv7lQOlfE/abohrYNimtV
	 8x0EX5XpNTibhm1q6NrTYQB8n74fWXSPNLKhM+uUniwJm/q3jitrCRA/eYcBowSyHccU0
	 mJY4QEuNmdHdmQfldDW+1HniQhD/YyV/gxHSMOk3YL14B71mQVJUbS2LUi8Hbu4h6Vykg
	 xaCsVc02DefThqSMTVi12a+RjvR/fyd+2ZIFaf4X5DHmVmnhIKc1kZjvwvxckQrHa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=GLDHP/+f1zA+PT3t171tCYnJI/LxzdS3YNRnusa9joUMXGnZZ4fl5sG//3x07pglEHsR
	 A0m1ECG6Wdr84yj4ATSWEXH5Kq4D683gd9o3yUaxM+S9t7H9QzniUlPn39pvx9gw3tika
	 Car4vrVh+/IfQqlJoeYDbbR6vHxvzNZrOO/iYsgyFU6I2eDaFP9hcMDqP1ejWrVgz0El5
	 GcJa57Lxacf7CQXJKn6R7LOxG4aP7k8Cc8vNa+5p1v2FeruWf4FzPjqKtK/OQNBLAReJE
	 oDELOsnp29xR27Ut634O8PeufwON9Mk7sXUsxYfo3k1Y7f9ykBRsMqwbNXkK0ilgyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQtzQUUq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD1F606A6A7
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD1F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQtzQUUq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1250368f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=CQtzQUUq8zhJz1iNv+lUgZg01tmIO/0mF4tWGJdxUDGCpsNa216zYuOj2vQlh8LM57
         6gw+d+GBt/Ecm38aKAN6Lq7MVkynM9VJZOUqyiJUAn+wmO0PaA0SrlrwqrvWIxb8ho3W
         Dm9QiX6ZNCCVSPiJDsY+8ICm7XLZVZquZOOhF5tMgQjr7e1FU/VouGv7wXd7CZgpbrFE
         JzbIEa6KOF6cD1gUNWAM74TqO85kZUyTJCFVKn9O1rpLhnlnhZONdudPK+xVYNrhkenA
         riOzmmRLQgovuEgoQNdmFz3I616uJS/xx3wQP9V6amOsJ5aieGd1BF6fVeIa0LpQmI8T
         kUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=W3h8iVtrUmdKjC0V1kDhUR66LM7e4o7JC9E2tSCjDdPqGlBSSi+q5Phl9uQ5q3Mafg
         JbxDjGMAA0NiVIE+xWApKzTcxKIQDtDcgHD7iCwFb9ypmpAS1+qhPm5W8c+BwU6I6GwY
         v9HunSVG0Egk1ysS7tLEQA4kvn9KkQlvM/KRVvSMPjqjxTnHSJHmSMEDB7zluOsELDEv
         +/r6ncXO1XdDhzALRXR8DAaZl0/7I/M2TOgin7A+zc0OItNNQAjc4HhVS/uXvA0qjTfq
         Rxh61thtserqWtlfg0wKJ7nhRuIP9OyQRmA3FR8nsqYk8d+wjmXhrjpEds1odOh+Jib+
         YLVg==
X-Gm-Message-State: AB4q+uGDbY6OUGv3mArbOEr3/9JUYKhXPssTQURDfgBkzBLm4iJZSkjC
	nhgy1WQf7PJsRLfsS00aAw20T9nvXGes2v2kBsWWuaNzP9qdGRmvd1+IOgxAcT2m
X-Gm-Gg: AZFdTZeu85YKlzUk1BWIo+qCHsDrlCcFva12232NT7uPEd2urkFqdzbx8B5Ghf+5UBE
	yLpdtSIzMRmGgPg/QzO0DqA4ZKv3va9WISWRPos5BHuDM5exgeb4M24jvhgUuUlMc9RHYMl5TJa
	sxp2nQ1llpzp7//BQN08e0zuRlFIzqgDwISuk73CvhgTgaXfOt1Pm/CjSfqR3nUX962X9xMI4kn
	VC5hGSZrpAcZSQd3R3h0L2Xa56R+wqMKFPByQor/6m2OvNInevdJEkk2vzNG2WT+02jGlznyhRN
	h1Z0jaPeInHB63DUy5oSRnk0G/c21PFLwzmRXWeoOOCUD+HL1AJ0EGSZuWnBaeytNxye+1Wfa73
	bBTMyXeePxHZkcjbHhnAWh/Y2pznDbvIZKVngkGcvtOejw0qlflaWb0Aj4WjtmMsj6qBwRiICPC
	PJOhWXcvxBg/tBz58M/B1lMkFREFxuYwNsjTa1OslDOJPkxoa3lazwXoFzIlulvUKmPMd6TpAjf
	7hJNB1+E6reMo3yfYnXwlCBuh25uT07+r/O4WuKFFYZRChA7WNsr4NeVPNJpVWNt7kUdNE/cV1J
	HSyGu6iWuDSVCkEimJH2SW5ULldX/4BfB0oBwNatUKz7czHuK53GmbWimGALEMNyuQukxSf9eIW
	a8gYGgJ2CExXIT0+VOC1V
X-Received: by 2002:a05:6000:288d:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4eee4625ceamr11265593f8f.45.1797844551177;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v10 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 10:15:45 +0100
Message-Id: <20261221091549.17221-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

