Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650446;
	b=eGVjrwOgaaQiZx7YtiLEmPfQjpuXOJz8qqj2bKyb6cewZFdYwZMn4fSAqtdlJMm25fJJ
	 sg45qs6inlEFV4JfYTQlUg7z/18KxrKQHns1cRzmAB1oD9AgZv9HGOeB8xb/hbmJdTICY
	 0aU8l6RMHJkV65vfwOSHS8LjBRFRUfV61MwYlIoyU3/RQ93mxp6QE280TEpYn5+CgyiFF
	 Abqy7rHb0IuDVojJcGyYyy5fmBh2+3xrb+Wzrmf6aXAmM31qWZpqUILVBrl3+XsWH2JYR
	 423KqWndIYlzvuFMgjHgwt8DXBzwWkZDROXcAjSGdn/UlXVo/YFONWwbbO3AcsGRD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=ZsyF5XkJjre6qUZ4ONFC8/srFzauNuUI7d/p9FIMtIWZk4U/QhvCem3tLJuBCqkBuZ7a
	 XvGacUU/2ngymns0QxiZZ0AlU00zVVw9wuBwdAu3/qmAhI60RO25O06G/z4LxHPlO/LR7
	 DO4tXPTYdkDBNo8X6tAaJWTC502SZxb2NQA0R4JmTh0O12F9D/6iCPawqDPjV9Khi0rEm
	 yYUPryNVrXe3+wbLFWZXouSO9K8qIAjWDhM+os1S9p/FVudVJCjD8+FmQ4/VQg3B2qN+w
	 f2uIkebPpdgHps+nJ4CtWP28juzLYTHjp3THu1dgMyFbpKOoj+pJAJcVCPMiGfdVbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DDD606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjhsMe1j
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ac9e15640so2247546eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650445; x=1797255245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=rjhsMe1juNeT+5+SXNrJKk0EsSev5vBdzMDKdMQvQA90ECkfDl2FOmYFoKjpD3rG8W
         CT0z5KqgaSmeiAlVf0kqAHeYGZWnmINsYbHbBtOXTS48YNAGAzM2Z73YJsG9dgmZJbpU
         oJt/a8Yg/BSNoB/7d+97WYJ/8mykJfG0etVsKe8Ut8GmhnJUTJQoxC4CeEYuJTxxqq98
         GtGs0Tk7vbXFc5bjeV4bPH1tVRlO6zk1B3oy9jIgGQiutAx1l9IOQORLROH3F+g++FbW
         STLuskNgt05vR2BpZyn4Y5c48GqH0+EFD26gaarcYCqLPPHC0IloGuyUDYmOkpg7mUH8
         JQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650445; x=1797255245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=lxff/7oZOfEgos+Cgzs+e/B2CdtLGNOsBgfZipKCEfEwy3kaPvO3hssF9Cbkb9aXFy
         g4mVsnTspsWKnOxsl4rfUKCl3saosC+D0g+Xpg4uGxmVxsvYJ0PJxpeo0pvEO6qxafyg
         UvEUNSfzLQz/DUR/5dB8A4SBLyhSF9KlQeNNZf0Z6ZkfCNqr5E4odY85DqM8syw4oT6b
         8NU37I0bbUCyxxRN4urLFiW3+4yMq9SfVTNGRyqvGXhV46O8WEEI30gvPoQghg1nK5+z
         mBkggjvL1S4nNlDptHUIPICZxMQG+avxYGqBrRa/9zqilO60EbfvXCUH4E0yl8clnny5
         NKpg==
X-Forwarded-Encrypted: i=1; AL+hErEpRthgY28D2PkucMArhVF4iGZRrXTCxnQXxon4qlpwZgJKLGGxSMDGjQQT2P4wYB5Gw796XrqUlNP44FY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rXEniOvhV8ezu4A02FGU+oIHAVdbBaYyRQlo6lm4BzVVNtTLq
	DviDYvm8TjJKeVUf9A6J0c/Vc/5Z6ccodAuu8mffNTkCCm/Dm2ar6yI1
X-Gm-Gg: AZFdTZeD/NDvtbGUmMMXtta4il10vsQ4Gr2tLqtVy6uebvYkmelxAgKCuvggnBhPpoq
	NRBJRSwGGp7iKzIUzr8uYO6S/RAHGRl4LpniOtdsKHG/+gtXH+G4JimPAtypdJ/lg/TjxBPyiyi
	mQyTIfHiEC+GW/EVmzFRTSoz9pTmwki9A3Lrr9y05ZlFnzNgUz6eK3JWtFO+ExcrgULutC0Xt6e
	56L3d0mO3Yvs6Bog1wgNI83sb/4OAhx6Csw6bTkr7Brrvpi1dMzN6uAXkTqK8zQALl9w4nAs5kx
	tnXYQXoY8JQ/WzWWUzthBlLn2cv1IOgixyZR9o+2JPtQErGs25X+ZZ2FUQKYuzy5Xyb6RjwvcqI
	GAnvKmI18jBd7rr3NdwEmVunGxURnpjUC3llmfHsmr8G9l18QpIkFwAWGbJBPUdVDLFBdFtAD0f
	ikGgb/Fhq26wzL9X4uTjxfW4wU/+wGTaky7qxmutvUIeMkaXcMdof9R9aOyhoWD2M+tPETqGo7V
	YHk9DoNNP3SnhDmFi5Ktb8RCga+pW6pj6deryYK7JIWlaSQ8zL4J5RyzjsIdrA6jCCSDd+Qm/fn
	o6nzkrsS3MheQ+gOsRRc6ar9jaFt8vuYHa17ilW3oRM9cvS2
X-Received: by 2002:a05:6820:1606:b0:71a:efbe:ef1e with SMTP id 006d021491bc7-71bf1acf201mr7848402eaf.8.1796650445258;
        Mon, 07 Dec 2026 05:34:05 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:04 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:40 -0600
Message-ID: <20261207133341.6866-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207133341.6866-1-jeff.roach0@gmail.com>
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

