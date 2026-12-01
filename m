Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133182;
	b=TfxvAtUBzWCsBuvke9zdHH8/8TWw5UyBfbyuaIxSUnUnfsdsCjDoYpkC+eDS+z8S1lyc
	 N9kpTGiopSEz61hFRCfsD5D3zmbnzBWcOLntaR2eOqrrpZQ4ISXkBw0lnqBWCf3acsJ7e
	 byrDEAeC2ObCDaZzkjVOYaTtZqBUsfCYtlbDVcLvhSO495iSQGpiyKGtu2RRqpmkTepoF
	 Y4lne5bb2IXG57oUrYP0X9b5NsKi0rvk5zSoli5v+a3Um+sDn33cMjmgme7m8WBZUUSaI
	 6b7SDw13wUdSLfstshubDZXLv1VwB0SfPW4VLcL1ffBIcSfBcQcmZRtty2Slb55RSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=stoysIYnBYEj7Vuik7/rBF8Qk0GloDTSo7cVSSoypqMi1ku3habyCuhyM8VHJSYh4cTw
	 ofdmAya9ov4BLVAY6KgZ9DSeGNTJgC7P4nCwoCzYwvCqRvReouWIQkTjEJp/QSBSBso42
	 bD5A0XGs7gsgns1+UXoFpND+g+UayFtN1cGbBUwuVLaYszAplkOnKA1t+NAsmJYjrUnXT
	 Dj3i9Mo7ng6PQJkG2jaMDKjnLqh8DkSbStauny9CHIwYtyefnFqNrZ0PLCKWn7X7W7lGw
	 +tg3Fk0acMvZx5VO2Su8YsVkV/QD6jAQs1LB1tnMa3ASyFe0WtCfOH2Y08G/e+PSyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54568606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54568606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so19263755c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133181; x=1796737981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=C3chDMFV/P6jlSXyTabypuBi/bZZKuQsUYsEUOGmThmZ/cIPtI/G2Pz2F3dJTlhf9g
         YQx3qYGA6+Cprgv0ScrZFwKvvNPRAKLlJusSYWxOIqs0nzRydQXyMDKcASOTN3rBSy3t
         O4g7XEPV1gS7B8INx5hS6ZKtyrqlfhwfayykwJaiQibJROJJtwqB7/pCBYCpqW2kZBQn
         Sql3gWbdLKgMlut/MMfDuXSXdimoyL36atU9G5Zuua9jmlKui4d5gxWT9ovZg9lBHX8C
         PpB0chyQludkopU78bt7JccT/MZ9boemMwa2sNKXjpT/pvKnp1X5R73UDdiW+Fhnx2n+
         yOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133181; x=1796737981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=ms987pY1zPBv0QGud69YAFM/Foz7nGtHTqhxNsctgr9SMQ633keHJ8FXPJPbiV45H4
         RFsSRSLjPSy5sDEqMh77k5SNm0M8zF0cqP/onLaYhlFZQCOlrvC3sVgNaMLfbz6CFxEX
         gy/QqT/8Nw1f6Yb4YHAg7mM33uJpIVocvpmRv0eLRwO0VjtpL7u4JT31W5d0DUGgiyw9
         GSopQl1e7lL4L7I0WEJHazgy0XvZf/L7c3NmX5HEobYxyh44RcY3nqjSmwNrlRF2mQjG
         ANFadeYwe3fEYl3SM0Z5+G245ImAJEOFz9iGlbNHT+rshA0LYZ1d23seW5TxzJhWOYR+
         qDVw==
X-Forwarded-Encrypted: i=1; AL+hErHQ9hEbJAJM54pQSIO4c94+un2RC/olGpdTUAeFg6GQN/2Spz0oWG2GILPkqWsHVFtWk2vDJRRUcHMpWaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/iBcUwsmbqKYzhKFLZ4JqbpjkGUs7nMsHu1rXTeqHxBULZLKe
	OEto0GY76kUTCcK+pW1zf8HIx6Rsa0p648w6zdKCyjzDr6McdUk7fGwI
X-Gm-Gg: AZFdTZeQlI780gm+OwEMg+anoPN3zXJ9+VFKCs77R4RNGLPNo7tTIO2raVt1rn6w34n
	Zg8JlGxXnL1lqSSJczWEzADZZhws7E/5IGSyNcUTPe7p2BRBmXCSveoFsaJkPuXgN46HREzWV3B
	IB4zSkGG8Jg86HJkCCK5NvgM975OG7NZKNTYSs79TeYGeuKvlSUfi2UkUCR9brC/t/Uo7vOkDgh
	RKnrtIQ6w3Zr8FKATr4Qlwu33edlhQON+eMp71yjz+PsS9831TWojXBWY3OHuZ4ZRYAMYEAXU9v
	T2VHenVslljLl1hmOuLgrgDPA//Cr5GnPVZFi9hDpYE2ivFCgewGsUQyVXXM3EOyPdSyADscE3z
	JIoZOtj+MWGyR1Xwop+Vjdsfm3rKcmaSAAd/sjSFMc2JA5ixF0/QdmIsDzEjy7V8Z2y5m+Ia1hm
	UbGXWRNPxQyFfNan5BSdXaTd5bNBFJu3ExHz+lJs84h/R8biTp6qtAU8+v5gjP2Nmb4QCl3ob9P
	FPniIsCtFIQn4X6f6aZ5MUYOmYUr/DMxxW01l4AUhPYpq1EQeGMAhqGAhraVGTRFMjwiceuEWjw
	lXHYSqzXU0VpIjig8XeegwiYnMwe9ofhxg3q7FpMS7RCQyiPdXj6Nx65Xu65ioXNjq19ESuPdLH
	fu0WdKO8=
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr30511742eec.18.1796133181302;
        Tue, 01 Dec 2026 05:53:01 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:53:00 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:43 +0000
Subject: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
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
Message-Id: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=HKVKfpT/FLB37AazMyR79NVkTIIsf8DO2Vx0OVhRNExc0HVnCb3Yt5xi0iBXf0cEq0rrqIS8z
 weL83F6JitNDIimRM5huLPR4Ffq0NueSsDUdfPqWCsYUz5sOG4SWw+y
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

