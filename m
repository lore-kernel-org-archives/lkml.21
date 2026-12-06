Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534194;
	b=DV8MpRJ3GCVObvDSANUVGTn4k6qqfzVEz+1ALw9yvQAqSbpx0JJcmtYsyzcaU/4X8IeK
	 Ake/iBFKaB7BSDgQjckpYrgCZibdZ4hbKJZk0L5/iC3wIqoGfVQhbjstmF5vmttyM7sg3
	 lBDnJ7Gt1jGOW9Fi9ZtwfDwGBirwCei3GStpY8vxCUjb4QBvUT+teLNwPqXq3RjIkyjFD
	 9AOj34uD+3hIy7iHUBFFKToshdOZFO8s+z7IgUqOrwucsvWyt7dc53Jl8qjfWBAiFJioR
	 OJGqUymrbRVLzIRSaC55LWglDKyzt1fx1/TOvIH3XO69CcLjIBd5Kd0d8ZI9VsdiCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
	b=bbz5XG8HAQh/bcDoKUrI//CuUdrWRSHlOCTOj8BAvYpkHQFVbzJbyhfUFZc2L33mKjvJ
	 V4/T2QIa3MU/sfIWoJ0GPrNiFJEtOIQgNzs2j3MFArGpeV6fyLjsQBBe5xb1m1gZ5PMQo
	 fAupGKxYHLQVFRKZNzM/Pl7pW/S0rd9ZcLCKBqOpOBE5wRzsE7n71+nnNMEboIMO772D3
	 aK7qqjh6orNkjGsBQvhCTcIigj2jsT8OxKGy45scrrCSdbHpu7qtHTZ9QUwcISkiktp69
	 bgwSHnNXXBuhPkUU0CVcQX5XCLQON9W94VzRgm1RyimM/ngWl2Kk8tCC0JOl6bUbISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6FF606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so3185830eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534193; x=1797138993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=aa+musZiCCWdfGPZEzH9lJw5wfjlxlw0mJEbCSTjubTgoOMMG8FFwRjKQW5U/nkXaG
         frjtEb5bc3VrWIA1DHNgGoPsOVSHMwfNZ9ORoa8r1t+Z4YSeg1b8ymiLNnEKUR7bltxx
         5tkzDetr/Mrz8AtG7JNVPBnjhY6i/QkLg8C0gIiTrw6TtPyhdyX7lGG6UV2hDlVopeme
         oNtL//XpwKnAypRT3k+3BXwuHzPmFXpeeq3lyuwVh6WgwPkQRu0i2z4bwf6gYXUh4x9F
         3WQZPqLx5nrIBA7wM/XlgO4WZhEj09tlXmljxZNxjf2uxjfcm1EHthbgnARG2KQpMLRo
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534193; x=1797138993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=2qer3w/VJWrb2riZXrkFVg12H+tzij5tqk/etkmyPmQCh2govXsJz+d1qfLjd/SvjS
         kKgAobzep0jxY89mfkFwnYHp+bQ+r6+v6+sZRjg8L1wgKThfEeEsF+5mSBwZzj4SkTiY
         X+l23/bM4gt+xiKZ6DNynyD2xod82/BOJnbW+gKEdvfujnSZr04HuJqUcviAcqPJPZPl
         kiZO1F9LMUc+KzP8YKIVW/zdb04/Xl0Ip2irhdQkKY2P8A+V/4Ab6Tga572d5Oqx+/Rh
         0zwN4KJQEqbqgLrxPjMvQKu0pFD37KxE6uPdFNlregLiQLIfwPrCqnH3OA0WoAz/z8xT
         +7Fg==
X-Forwarded-Encrypted: i=1; AL+hErFjllzuUuLRywAsPOjbjiWBlEi9ZXrrKeMyIPaSuLVQSrvAwIpkwBLa1imayPJx59yNag0JMObOXPYAPiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY37UR4FNFzCheV6PaGeBpdmBAxjLYWqPK+PcILTxJlF7IwRGl
	VFB1NZGRmyailqPX81jZHGMtdCfxApKJu9bOfsh+t4MDnCzNZAR+Y4IB
X-Gm-Gg: AZFdTZdAkquaCNG9Z6QmQuHbuMZFCihgTgHTbp2IVSlkInI0wfnWZg8uR//Hda1fliz
	ANCsABY0TeFEY6dW2dUZ+OwmCd+kLBvdLBGyJ/NI5QUk4FTncwrGB46tL2d162n/j/exFLughGT
	yi50r6WdAhkOg+UBjp+6bw1cqLd9Fi/ALJMvTOHIcyQFCKl3XdMZOh1czzUXXSGlfzzhqG5S1ro
	V+P42uPGpowcD0rhP3SKoQMJascExpr9Q4l9zIw4GfnrMFfu8MXZjpcIp322fo9sXvjuYJjOT5w
	Q0IDAIk1oAsK3WQle4p4nA7bZw3/c92pf+CuEd2rqHno9JFytcxCN9/FmAyHKHl86c+Ie1tfKb7
	vZlvXJBFvqKsFifzqYgl+CyZ+7GJ7Ys+wmria1ZZqIcuV7jUsI0igx31evjBoGBjGUvh3jgfOL6
	3mvkAtjjOHwXyNzBWNJAzHjIV+77u2Z0AU5VHq4vHNBLt4oKjN6JwzmQpdGapLryrog4sCBtVvk
	bKQgQGKJX3Z4NuT8tJ2l/2w/Zy/NdN4PJoutUUWIdKA5fngQTxjkFBP+4GHg9zFBmyzv+Jq0aTl
	tNFENk/esWO30AjBXZs40WjnzeePPqiqXeif2yjn3xXLEkUwfg09oIlNQa5HPbOWJ6g7a1yavXi
	C1I8OyvU=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr7430884eec.33.1796534193283;
        Sat, 05 Dec 2026 21:16:33 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:32 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:18 +0000
Subject: [PATCH v18 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261206-sm7250-v18-7-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=1196;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=147AtSBGxFF0QYhXl0NHCsAVFha5o1ybZnYo6HBnHx4=;
 b=5Nq+52HCZ5wPrkIRis8wauIv06SnQ5D3KKFiSH6lVwEtcTYrfG7Rw1URpVDLi528lAxAbyfHL
 1lvK3+jSZrhBxeueofp9PqhhTKpaKkMasPX8N0ZgjKypXLlJGH9QF5/
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

