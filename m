Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128769;
	b=gJgcxu1nZp1lVRpE2lLmXZ8FIr7jX6CSuPaY/1xcSfhZCjz5k4jiqTkdHVQU/DPVSUNp
	 RkBUUzP0OVo/L2hMImO1KHU8PIJ4yuiSfVbFHWvXWFYTZwSaa25v+GDLFLyuDhL+AcWaY
	 cDsm5Py+HmsXYwsESaULojiyv1R7Q3chKMl24ZwIxmyt3pAfazch2Q9qLuT4uTPFsT1nY
	 zBUnVceAFccKVaog+GYAx9Qv3mfd9noge4dKUv9xOUXRsvVMJ1BWpRUdAKn6R5R0heVdL
	 JvIR6G+K3D2COfRbk1ZbRf87YpJx2XRsLI/hQzxvsRYDHvk8lH5RFd6ZpuI9s5K7CKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=pE90xOr3eqWEnzP8kaE+TAFSxPURbWJ1iF8hXVmYaLjznSzQAEU9fqReeiBtITo2EjqN
	 /JTfMfYAboBIOFLWDAJ0HZGHiObYi0W01/RNikHEYI++GOjx5BXruN26dsjbcwS2dSjlI
	 3OQJScc7JuYruTQDgt+giPVTN5ec9VmvHrLR6bIjFdD+YwuMU6GigEHUs0kQoaqE0NzWC
	 gUT+FRs4Q2OQPd6nTCGstZyp1lszIROeoJ1s2b2VunqZULjk6zAPnf00FEv/r9AsmZ7UM
	 DolVamrk8z5UfCR1prmG3uKt+o49T4+vT2xqomF96IFLt2ccAoivPPd8LhdziUqZ4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D291A606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D291A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so5515986eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128768; x=1796733568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=zfHHy1Qhuw72uVD1WqEXG1qIu2rMPhetll/BYcOiQm4AgNfd+emUmFuj46ZWL/3v1k
         CimO8NSA0k1dyHmGy/F8flY0L3u/+aNq/Ye29ggNSynFJa6AoWYV7SZllyoDwddzjHCl
         3PQmrRr6cloSt/MUtQ4iDYCF2LjST3nDOVjoUCsjFPcR/ox3okhzhW+FLbbANu2LEaX/
         weTWGMujFoi37vTBgtBzARj7TwbQ/aCIYo3GImU0ZN8+SvnzO1QO8ZURbSOpyelqff6F
         54sLMDAoDjG4QUvwnUIC/NexsbI073oIx5TobK2Az3Z426fYlNr/yQiRZg1j1c4+K6QW
         oldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128768; x=1796733568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=vYUhXtxAFnXNQu3TC6hoWFYpRBWOMQVzlLLIaCl1cnFV8iOGqYE6gh20tZ7vdS1raC
         oTm5FSeQDealJ1NQbXulPr+v7CfYxZ9vndcRtnV5/8ux2SlTxdOgQWt5KmMtn8X1l7RK
         FZFUyZhuJhYlGbuzka+Nloq10xdhGTMWFY3uMXvey2DcLnLhH0HMhl6z+8OYLTG/dVaZ
         NdIkd7jn9ractUGKLMIisoEvwavU9cqCmy00d1XxMBdfKt1C08P3wMII19GUrfmeZ97W
         Hijt0DKEaBFndOTSgqBOd13yAlGllvHqFAc+baMkJ4m9Dj2s5u9JnG0AA08UeuF90gZV
         Ymtg==
X-Forwarded-Encrypted: i=1; AL+hErFh/HHQYd4QE0PJdUMPHZkayfkHDeXWdQCiEqtZwk7XLBPRGZocmaH9TbQvpWwWLYx6hXV8DePkaUNjRXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T/AJmGblXy3+7lrypCkGwK4LYJZHJRNueHTtBQqAl1JnKbJbA
	oQMP8XEmTXbNoXoksgNXDDPqvMLhTijAhh0MzGWEFRdIY5YlBWYqSpG9
X-Gm-Gg: AZFdTZf8c207Fdml8LlPRkcFqMwqjWWjs7m5pMtE/Ze5Ea6u3rQP6FrcajkAaEkKWYn
	Hcd4zu3uIZLNX4wdZIuKB67x97rcidbbY4p7B84BmJQlF1pafTxpDgKkz39CIMgLNCyAXC4VIAM
	NpDMuqCJ+BFr+367mEAiMDWDdXH4x2+pZVcDtO9xBn+nTAzX1Mp0Ff7/C+tbq3XIzfbcu/qwawz
	uEyB3jSLh5Wcn5XZBZfNMCIPwd2P3rDM6hPVfEQ7ZOTZZVWSLfx6Nc4UFDCRO1qXIaX1sJZUt37
	50XjDDPMUPUuv5178ktCTQh1abPyuPx6cLdCQCxsamozwNyeo7Iacr4cpgkau9N4tuh0pIPSM9L
	VJvN1DmpLTsMm/k2L3Q6Cf/0TZUfWZUxMVx5oFFIDAxSpjT7WSe+xih5SlXdHVv63NzPo1FiWy8
	NlOhiIs1lFwq+03zqZgGf9ueANW/EAIyVIGzc7oXxMHadfPznI9MGaQL7OoBsyG1GzAdzDex8R9
	8MR5C1zkJs/Kmwx3VEKCDGp+lpLXGC9xQMBxMQZWbA3RuFCKF6Z5WJKaNZ/hDvFJKAAyyXb4j9y
	e6B7UW2a6/ksicIQRZaTy+EBQjpiK/FAuVu/Zk7/vN0xZh+TqhuThANsVvuvJkf5abyica3t0F8
	eLgWZJEw=
X-Received: by 2002:a05:693c:41cf:20b0:386:dfea:4434 with SMTP id 5a478bee46e88-386dfea468bmr17542953eec.2.1796128767783;
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:59 +0000
Subject: [PATCH v16 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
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
Message-Id: <20261201-sm7250-v16-7-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=iWFxWIsaA3EM9fXJQOb3uX8EcLq9YH6UD9usl3OiPJgGljFOF3vWhbyo5+q9+qtl8h2MdWrKc
 OI9M3jLLj3LAT+s+LxELs69OvwKoFJ++c/+pMi9aYVtJ5PfxNdSYR3r
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

