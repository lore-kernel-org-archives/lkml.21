Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018313;
	b=IsdupSBd0d/M6WyEWIzFQtUmlN4RslDKcX8kPhyL6oGsTdFGNLbyBp9TjqFi+d1Al3xP
	 g26Bm1VSKxZOoO6px8ZQ6h+BGe5A+qX/6Mf/+qBlWiUpBke0U7cc1HvErdK5dHfL4ucS4
	 HtThuDJRkYbJFRcbIfXqZFfPXqq4GEuBXbR3Z1oluVEWy0wk9SUVzhFtdDCqxahYxnKog
	 k5YHm2vvo45BCxzgK75r+E2SWJ1TcQLKMdvK9u82NOwEEoHLMabOyn18D/tWXxXBmHyzE
	 STpBvZREgX5zgD5V7s4tOGJYFUoRRYNcD3aNF+gcdENRUFpUZz907Ym8MTSYUahfzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=mB2uVPHC1U3H0kV6hdCt/n6V7ha1q0jL++B4wlBkhwGkO0t3EkBdj8CDfGJ6IUa845fS
	 LwjP29bT4ELMrJ5IqWfeCIY8p7EIWgtuM/SpCUyikkbAYznFvHFouSSWeTauH9Aa7Qf1z
	 eMwndrHBz1Bo5sYnE4F2bkwVKRvf6VEO+/QDKaZwd9y7ZAhuEhRTSyKZk9n2jkILeqvCj
	 gA5AvyKUx5NkTN/rUxhv/t28cIFNj4g1IJQoovujzqO4avJmqp/f/zpxwXklvEfEtruOs
	 qQTWPon+/eBm/ifP9eUmrOLLycf4XBnh98o8jQWcemxzyfzP0+5sarDQo0HIvZfHnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277D3606A686
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277D3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso771731f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018311; x=1798623111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=If0thVIe/xHGlZSe0c3KdA9QABRmKDjN82qP2ylcZGAzZ608JRMP4fvkANWpStyyC/
         qkBkXJTvpzz0GTz0ZqG1oLz91hdtaf31nOyAOFpfcVFHrocyVLDbd46C1KvLUf7tdofT
         ptG1Cfa3QbNOEKAQ+IaZNoDfpNOtwPKGy9fGdG5PS4JwPsvkXQ7GcC/yO6TqePDUicD9
         H2akMjVI8WGU5piCFV+UAARXP0rnPRmoplcD+oTkA4tt74Yat+hJZaMO3x1jm+BN7CuF
         ApT2yDOCe6dlT7QJxUQVOTN6GVb3NZ6hWEbKPKFgfzUbMM3J/sPNojDBRP0f0h/2vcJH
         6JuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018311; x=1798623111;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=EooAPiYirwAcF88AfMpKapudYtce2c1DH5oTwVN4hb5kaIzu9RsvWXed8GY0LJNmPz
         VVNzlOrFUHbosIJ5w8dRiyp3kQYkcnvdACs88spxnzc5r9RxxMsGCeomu28WFE11tooh
         B+cMJbjqOwzx0zXFPi4Sxhj1XaO9yVAdO98+UUY9tZan2arF0u+wbLpY7Dgq5AzTnVi5
         gf7YBiaCPF7NPR4QgYdMjaYXMh/ZRTD0UkMP373cYIR/Na3pu2z7kPHuz0EZjHL9o/9r
         HD6pQrE4mOhht5xg74pZ5d/yzkEn5EkRXty+uaGb32KCmDUAO/zslaBmuWovdpwp+DFg
         INXg==
X-Forwarded-Encrypted: i=1; AL+hErFshOKnGEp1OixtWhVqEKGerysWMqGL3GK9X1kuV0DGVvaR8NTSQhHSCQGgPd6Lj+8VHfYPcr8tGoDWLsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfVemPucLxzsMQfLl8idsxwqZWPLJGVZvRieFeN4h1zUuVa1LI
	OUwt6+aDRu+Iph/g69zXYX/ON20A7/bfNSdn7HUYXa7hNM/2kjcyf+mF
X-Gm-Gg: AZFdTZfW1wp97Z+R6SVmuUA/fK5ouKjp5Og2qihboJ5zy22PYMJSzpgI8i+Jx0DHDZ/
	gSZ+v5TWnLv5SAf28v4ulHSmLVwPSLAXQ0MDkNMfPtegN068iIwLSAUiSzPRViLSHvMStACuSCH
	5k1A6Kyuac63WgGCJhedI7xl+JOtbqNexPW4L7YUUCz8qHV49CNEloa2EUiRpvNt5gCjzy29Hzn
	oQNj4oo/kbLTXM0INbOthZ9NNzi35KiIRbQBbSI/1bsXHbM8DAsd7osIvHFlx2rO2pBONrvLIru
	Xb/cwccE664gIaTcJ8gDvyCMqPXFFUBFV62v5dtwL3rq727h4PKu5A87d06Z1F27HiOaucDagdI
	QiM/UwEiPf0kOOcjfz1lp4LfQLb5N2WXEyjhWLaohaAbt2JomLNAE8GKFYn7L1jD1rvWSLRF2Uw
	/osqLUJJ9FpsffUkgQuIEx0k14ZZpcScpB063aroVmK7GLc6ch6HvIAt/VIQQVEuQGDVm4Ek5hZ
	zTTeEes5Nl3U3xSgOQDwaVc1E0UV55yKzR/NCyvDafsy8+IHOsPretfMvGOKZGAXXJmTIBN1QvI
	BldW+9oH2GyXQFL0MUpuYUXRm/iMVVuBv9gkyg2aIDmFoNdAJkz6GRBlI/Fs/24OYIxl8eOtfdA
	D8OmZf4zICaHcDOmsCPFC+so90A1Sk34W93489Ov4hHWiQPPYfeKUnitTuF6nkJQMmOx2f7blBr
	9BNChtx1HK/qoOVZCU1jtFrWS++a5CTG9WgaLitpH/87tJS6MtlkLaKZ1ZbfuuyjKWaGDSybJjH
	7xi25VU8DPNRUSHBAhO
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr80846425e9.11.1798018311385;
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.4520028262865133606@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
In-Reply-To: <179801817593.382350.17491054554636592651@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1


