Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133172;
	b=rKGlTvpiYMsyNCrJ7j2SytjhcYncosXi1JtAYOjBN5ZTwi6gvUw13QzOGpO4eAl6JsSv
	 l0qTPoxXxZjeytL/4m5Z6swz+XqCrGV6n7hLOXHAbLRtZRRsVQVwyFV5uXncBARvoYXmw
	 d6jiEhJLdSwjVZX8r3fA5b3ZALws6u71mo6x+NnqZHOH3Irb54nKgpYsqlW1+OqsSJSg1
	 QvBo4alib7tEyvdk0nXvBAxSbTt6pPqE8xZTJcJWs1wWid3Dvjgve2dKMh160LVJDMmPX
	 Nk+vNHI5om1kKYihbLRaJkmn+avUKuSd3kXcKBdEp7FcZN3ZXzSPMXdyyKHZo58qxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=S+XdRAS03CCwLM0+k9eCl1wYX82UQXqf69ptV6E/45XsJzUzQ+Eeko3wGryssyGDGKiT
	 ZeUjW9hBVp+g+3ognTk1f5zdNKrLrKm6KCUnlmVXng3BlKid3eZSbPXxnisOdIu0zz1ok
	 UoqKJL1tv1OD+ftf73yfe9Hr6kooJyxV4BhgXrowtHlRLsR3P4JFzfLd0d4tAuKYNwJ5g
	 fqQ7Zf/MjNocNWbW6hrnMu/SWak6/72uHYW09WSNifzwsZ8lFuDguveOqizQzFQPA8Xm9
	 TyVfgR/TG96X2JX1macfjZB22DkR+Y5YALQ+NeqE4hQx0ZmSlfLY70rzcdAZp86Xabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767F9606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767F9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386b8f2f671so7021226eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133172; x=1796737972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=yclKopP7HAGSvGLUENIVjIZYFhpuE8xH4giUM3Qf6/kcq0jqBENokhPIHu5dXJUOoO
         b7ZSQH6wTTgiPAnkm+SoX2XmnENjTDZdEvVvfIIU1HEGKQHD1M7TlrQvifje/345zNeM
         FXmev2UNOHlG8UZ18JYHe48z8aem6rj+Uio+9qvUk9WhT9f1u2ux7J/wpGHuYOOeUNOh
         UXzAj002XXkIpyEVayRaUZkV2sr1vAXo99S/1lSLNc3I4dWbQe8LkutvGYJpFSTC0kL0
         4nWkxac0W64isDhqBa+ClN6U57plgS/2inhMUv6aWb2AKNUBqsev7EJxSYWvGwBKMsre
         UBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133172; x=1796737972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=dL9TCBjM1mrlLnwi4ZSl40yxvmL4a+eWIYRTH6gp12Bqh0IeFQe5k6hC8fV399aHfk
         xe7tEyO/6uRctkdkEz2pPBEuIAEFG6ZU+Lb6Kv/ZIiH34Fa1AvOsW4MiUN5xhr1XzSe0
         Zq7/5QjANUEw/qsaCYcCyFgooHmedTIDo/KYVo9t69ld2328GzCtj4PqadnAcKwIoxGY
         Zy9JQxg2vSj2BcQrpeVE1W5QfRHFFG111GTlCHB+Zey6siu2fr7rwYZBb2E4/AKlKds1
         QzfQaWtVeQkmyah3N28ccK2YH0O3fej5roBX8uNOIzsD4aVYYIp4EUDUoDG6fNxCT4Df
         6q4A==
X-Forwarded-Encrypted: i=1; AL+hErFn5TF46haSO6qfgGBsrRoluSzJ5bTUKwfdfX1viA06LM51SHtmJxcY60W+b6gHx0rD0FL8k5GBowWMwSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CH/UdIVLr95cjBmVapJa6TLj6GHNZTTWP83FReN7PIweO1WH0
	IjRlchj+0vqLNWmFAixF+FmDuGmRdvG9Rvc4xhVoq9thu0FqfsPUstr9
X-Gm-Gg: AZFdTZdGzcb+5NQzSA6W9UKsI6xKFw7sup5oc1PUCufGdxP8ga3s4hypeCG0hq4ZAaU
	NxK06Jt6oPVSA0r6xd6kqbv+Ma8u8ZS16AGG0nzJeUZzlDfKqSC8i0cbqQxIk/1DQVFfrRYOgBR
	ZimDmPdVKmNkstf4Rlfn7ARi2UKfj6ZEftbOWX10ZPBam6EODxforKoefDlKJIF46LO0kbWVMvo
	CTdYAtJqbKaZ45VPBpRd/V+dNp8hmlnCyfAxiwmk9+ETiXm5EqMXCC/6SRgWxvOAx+qjmCDhPBl
	v4flDLaR2hSZlwzUcFg8IbqLlLmPTxtfXmDEeMO21MmCBgBCAmUCILBryJO4LtTn/xCEyfQL898
	HTwPa811RFQQT7eOLjBp9JTkl+zs4CGzybsHiB74o2S6Zq6qHx82POEeWxZOqnmrDnr4SAgWS5F
	zZgeYB+1OlEkr1HI1pyx7xYvsc3ycxZhoB0WOfVNKVSDirneKLXyDpOsL8CXT9iuEbqdvK8fiuH
	P5+ezRUIiqB8QA5ORa2brBY5cic0KVZYPSdBYujiXzJ56aX628uxeKOUAE6njUv3lRjMCFnKB1G
	8OfEB6HgT5gnxuj7ZfYNZOShdsAS6WrOaW2TN7VlJyguH78F5z8w+b566zU+NPddE1vPrmcOWmk
	Vwnt+jZo=
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr35292671eec.16.1796133171304;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:42 +0000
Subject: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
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
Message-Id: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=2KIlC3jiBagKT7OnNRO1qXmud4KqVk6inp8fIRYWnVGMzyZEi0h18vw7BwKZozctn8k4cMWtz
 u1f7EFs5ih1C/baePRIxuj71xJHIKawec3YIM1Djtqr4V+bww0oxlv8
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

