Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534184;
	b=raqVWGo/YBCcIRY5PVhOLsbmxMInl94qvwM3a9eQ6mJxehAsOmNfmlVdctntVFHTt7HZ
	 cC3WYGME7jAT2zHK8CDoy2kEKV6DqiMsoMYzibIBuyl3S3BM1uzgdI2OmP8qLk8aaYoX+
	 YlzNjK03TRaWl9YHxoJ/AZWjQlPQahfzzi/kFHTqO+fmUdqI8zyU2rtc7AO+cvGIo5KN3
	 HC4MTZpu4V1gqgHkpEM3/mN39odDZlNO5B5UCAtdh4Q7AbXeYxCe5EYSKwij0zaIIlmDb
	 XAIkAulCKggw3ij25Ad+7UBcp4GEDHBXXKqaMvnDtXB2Ny0eYqBMHozm0oJ4mXCmZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
	b=hKdwzCuq6BH2/kG0csm3DQLx8dYbfGZTiKS7dSsUNI8J73EzeFPm8EXPUHe3uB34yIFT
	 5CIr4EFXmcwlf1DPn0OsS0uZNEdn703UDukGaxQhmi8uHyjLYPIPOx4MqThBfeKpLuLs+
	 /Tx0p5CEe/ooPux15vtgM6q2bRoLau7fz4gMwatsaXY69hcKm8Od008clbFvTeUJa7Zn0
	 SbXRW8gm60g6m/eEEQDLYR0mOO2Sk2qVB0xTVYFrhbSBwBTLjGwG5Iul4QAQU82iN7DEk
	 H/TCOETaZtamNkD98EbcFbwI2cYO0uq6w00IansOm3Gc020n0kQJlyEdER1DmwGL1uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/zWze+T";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58468606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58468606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/zWze+T
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3311850eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534183; x=1797138983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=t/zWze+T4p59YrPCtaKlGz4NE/pYmNoFNP2g91wLOGq9pi1Z5v5g9CtbPrZRPGGmkq
         uK/NjJLHkctSWmwUq4120gefRPQw9INWq0FCGz6V4hBTyFnGj7pRa85EGTOpnU6tl/6o
         TFv9PdCrgXEQ2tkgiflnW4PloYj2V8AyZQezTdBX6Lxu/1sSQxdguskHdzrbZvacX46l
         JfS1xS4MpJO/YhUco1Azy4wkLi/SrhKnBNwaa4YMMssjvhFhvaG9Fr7umbTVpI9RDV3V
         Si7b/J+OsuoE06uLf3b8YRSYFhb4zM3I2reIfc+ssMz8G5NXWesmmOQA1ah8Hd0hwisJ
         8anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534183; x=1797138983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=e7LOWrMiONEPT+N9Q0GA2ZkatJXC6rDX4010ZpwCu3l/4zp0+dcCL3zDVztnLuwk9K
         X7iGBKQAwxHfwxBze7/B1v4Hb3OkhQHlOSW7RPtwwqLz2/Y6Wlms5PKrYYzTgJ/Cun7d
         V0ttZtVxUooIJ3DwsGg8UclIuCoK8D55F5hNuKIy4xOei21N3NHuJpLp5dpjsiWgX/GM
         V1yil2G1pmV77c+Wo9M0Ot13mSQ7+19ApWL1idj7HaApSA4SVVvRjvL1sVnvcBk1wcln
         700wtz/nPjFcjX3ahanJZfgBtcV7TKw0C+VWHKtRU+DwEYuHABJn1iWWw/HP8uvLpwbI
         1neQ==
X-Forwarded-Encrypted: i=1; AL+hErFdykhTCd7vtWislRpiwnJ6b5B+dJLECgW2RG0o9/iIeiQL/B5qqe0HEdEGRgpdRWHL2LQGOBF5SSjUMd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AEqwU2EBTEqMg0Ly5+NHIHMmb+mCe5FZ2gvbDavuLMNlR3KwU
	CHHIBxNlkFZ2zm0b/N4Hl7nuGIi4/vPY9JcCVLGYeFbx/qmiocAZWs68
X-Gm-Gg: AZFdTZel+Wc+UKiwvEnXWEdb++WoST4Y270GuIjQsTe3JEEl6uJhn9B4pfjD288zZSK
	O3o+R+J3KLCY3eFgx9V/D+1XEPbpOqa+Q5F673vkfdXvQpQ7HCtFU1g7+UQ+uLQ+jc/3hmV/kyu
	WPKIeZD9q07vbMGggM6V4XobYNyRVdy/VYZiXmIO72hSBx5mAR2+SHFBo88kQUBI+rOdtT9dGNe
	9bo9yS9Nch1wlHlIt3KPaLZgENnmudTUOz8uybPU28X94DzKLMMjg4Us+FvIVXow5/vNVd7Yrr/
	HsQDdU0cBF7LjXC8nfQg1nmpuiX4nixE4wW9ysVMIzaJWJAG7loHp8RqgoIzk8zYu+c4mjJFbFn
	6LzcURs/A8NOYLtlWjsJhFn29YV64ZVxmUoom1ZNehpXHSdNqC8ZA+dxpEzHw8XTsVIf9lAWm7o
	Wbe6vfE8UpeNs59eibXWwfUtLcFQSzGWULspKIXVzLBOq/Ianx76ivAVJAUzzZikTh2D9Wfp+yC
	SreashtibcYzG5Q0HMFSKs5uL5v69mSg/1M9QDKJGbNFT8AZLPLPuOGqG5gkzShk6h0joHlW9BR
	hKtmsbZh2yHqLWULZdLvbW0PO+e2+evnPZr0InBVWQ7HMC7EAOPMy6m+BNfXD4Q9XYv2uB3e3Hn
	gQ1r584/FpyfFHUrXvztjrL1WZE3zEg==
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-3875211bd90mr6601042eec.16.1796534183545;
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:17 +0000
Subject: [PATCH v18 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261206-sm7250-v18-6-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=880;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Iek0wPbNgnvA9RR3uq8PWC5Nc8mc9/VH/211tSNi/84=;
 b=p3JT5A6ehAGJTFOBopADuI6ZpQYK8nifBmmlvkkJd6WTnus4kowWyuk4PAIAotjaq1bwlDHEU
 OIFV5zul5O8BQsjMifbjberdJ+iW8J7owkhHZx9F7VtHWeo+QKOdBd0
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

