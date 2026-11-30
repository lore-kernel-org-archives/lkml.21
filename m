Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062769;
	b=aTXUEumrB0LXSDmUxNn8aF5vIp71a3Rwjxg074G6KbX51lJXXeaIohesE3HLyoXTevWF
	 Bl2hXL2E+GWKFnBZSE9rv61Fjhx1593gxQG3uTtm52869mtShmMR/KBFkVUBRZDlgiG72
	 ZSXU7i22Lif/bBLdLnxNn0QBGKMqAQhrvJbXtww73Llnz8GshAOCQjUn3AGrR3rPJpaxg
	 XTCdXiHBgQgV0RwEzDn8H6RyFIoffd9fuK2hnrDEYlmaixwK3CLEpwL0bOTY5tmM5Irg9
	 VhLPHLItUOssGTzABhdUqhtkL5ID+m6yZfcLiW0WFb2dpO2XPWBe/X0K9dv9AV94pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	b=ceDWQBTd3cm0uy9yQy5O3+vAFd5w+mRg5mIoqZI2vcYQQtJTV27rlWm2+3ZRudWNyeel
	 YGkCSs1t2iW/lcoBVX5tGNGMR6VWlt3miRZ09ygylLGiw5QGbb/nLJd0pQzbgGI7yuCOn
	 aNqRugJdQZjNnycd9M+7EWSpGlAUByNShm++YF/HQo3RV8d9MGapDStCC9jifaa8FZq5F
	 5qO+Tb0JHnuv2kPL7uDj9Jm4yhKSZudUL29MamXMJehxq3rRcdzcvGXk6IgyiKy3+7z3O
	 RrXWPSJp9JFl+LCrC9YzHV8OrGIdW0jDnDU872o7FD8jIo5n6lQxu2NgwKKQlf180rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=FlDXySWf;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E05606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=FlDXySWf
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E2C673F5D1
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062766;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=FlDXySWf/NKIxzqQsUjUoGppeWUnzoI+YsYzMQcXfYkRjy1e4/TxyvthO5ewbNlqn
	 GVXzoAodOC6rHi9PD+LaAy7jmpV9kYkjE/eiN9gDAQsbAc9PEa0xEMynb4e6qWFPP3
	 sQV5ito4SH/Uryqs8D+XrYeYslTT/8ep+/3M0DqCN9o/ISgvNPPtQBAxoWncs56psA
	 1jlCfLnS9X2DYOE687pYmgfV94yaMpZp1HHHTTjjDx30+PlTcF+vSTmwLEbQ90xGJG
	 3WvymDHDdi0Mp2Sq879YT1WVduKABdECIn6UBVj7cclhjkIgm/U+Ayq4FZhE+AqJUm
	 zKzzL5Xu5rGHa0Z2btgTBftaDGeaLgyNGyICRrTFEaHZ3hPNNCG8bTeoy+fJcBBhPw
	 4gfPjqlip7hzt7pXOUAGEu/F0va7TBQzzvkU3b9UfX73zH4J7FqLvArKk6CO2a+a4N
	 YV8A1bOJkUEZi3br4GbKJNcGIR4uItVkixeprg1dhC3CDczGCpaemgF+5yH/Y8wlF7
	 jv9erq6F91SzpJCe4Xw6zbGClEdHeJBU9eujSUY5LHPWxtVfKArKaE62rchmM1QnzV
	 LeZ+r2t/n7pgRre8rqut3DLr8ID/pi3f+IUSsIERH02sCRO5XiqSP1FiwEr052Rf9A
	 cj+o5PPj/DguUvhC9TkOyb+w=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so88219235e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:19:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062766; x=1796667566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
        b=d90ZQOuow8g6ZZUeEeAu+Y+EFv6BZpMJFD23fJEUt3IVOBKCS8aH4U6dJhYxyIUtpZ
         YvwOIUBb6dxo1JgRVRy4877ah3oyxsYgFoPXIbsb7RLW/+qN8E8czxMCuZpdoiScuB1m
         yNVpSmCEsa4YkpCk7qEyljdyNZlom9c1BsZDwh0JBnfMBxPxIQC7azGBmdKWBxWk5Ufn
         OI4KHU+USn5WBPk5p2IOGL+3X21SX6JqT5BHot8rRLAodkvPO1WiD7LH7sqdGVDFcdLB
         ahFU/SBxbmgcsUr74uWr9ed78ADyqR66Q4mqHNXQKtOmv3pROmLfW0erBgzcHT9vk319
         EjPQ==
X-Forwarded-Encrypted: i=1; AL+hErHPL30E9TP65seHp4clU9iO2c1RBtIs1ExxYB50GnyCYhLr/B/4DNDA6gZcqsGzli44a3rDxcUSGPeYx4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xGe42TXwTCPXAExGil6FDvpu5UV4dUeGPAVEnwK+meue0/xW4
	5crOEUboacZMeqNAs8zYBQqM7NJ8YqTNSe7p3z+GS+dYOJYWdX+ctpxOOOFqNP5RhO2qqRh0SLv
	uuWJCNrP+I2SbY9ZJLFYUx9ft6ACoLhelrmrCWn/en9/gB5oqkn7o53XGVX/7HtMDuyOxNOQC5j
	1Juc4ozGYs+LBA7W8d
X-Gm-Gg: AZFdTZdi5uNRqsb6wxZNEz/ttzTQzH/sfW5TKHzHYadCs7bNKxW8l8voVR9DJKYFrod
	yPsMBBkS+D2afj4zXgWoxQ8MCkdjpzpmD58khhfkNRzVvxuyXFjEBGOJONU5uWmgy78weyicdkp
	yXPePqukW9kXZnLk8kGnfQRIuotRftRnfezf18kKXOUC9Nju+vuQmgQM6J6SOkieOqfzHTca0xl
	DJFll44KRzb52cVqjCc80PwGASJZb/XDslOJyCdYYaGIf7c2E+jVwkoTsI/aKEx0VDcv9ULx83/
	bWbhvtIsZSt0osKCQTb+PfK/uW7+TdJH32HU+KR2JUDZtQSghVySheJjli86ygB6ySSfcygBJto
	GoQUXYDmoQSG3CNKynF/6r/4lMmWMB5heYiTWamiEgGsF4tJ5xrAyy4FucudycUJMKm197uit1a
	G+G9/hEWFZfSUo+d5mbD+3OdI5
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265575e9.26.1796062766183;
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265225e9.26.1796062765801;
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:11 +0100
Subject: [PATCH 2/5] dt-bindings: arm: qcom: rename the HP EliteBook X G2q
 Glymur compatible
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
Message-Id: <20261130-hp-elitebook-split-v1-2-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1437;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=Ypg0tC3npM69PDKAM9NbaCDadYZcG3+2F8g/QAclkVM=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4p3BaMLlu+8AzMpGyhQix7zJZF6Sn+VmKAB
 FL8oktiGVeJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KQAKCRATSY8DLM/p
 2iZlD/91I1TgYbEXs5VsA/UGx3akcrqk/DXy71/V1JiNICoWmFKliiGqvDFs3YodlGos9W/cHEo
 JkqIV1UAdBdhb0WPMkdiu6PCeAfPlEASS16C+c4EyYsERS+/gUsynm3eYeTmb+Q5DTeo5MTBWba
 RAvV2qAJPm0yk19wlSjK251pyb8qJ8VQ462N5q9mLzCPVXAOxmf13/HtiIItW7ZJZVHCZ69ZCPh
 hHjiEi6ZAUTZjRohn7Ekcall4oe5jR9UXqvzWHM0iENdmXCLbUbh9KGFudqZCtCgvwF4IhyMgzc
 rE0onUUhzSJH9NgIdW7e2lZpjBARmiiNogPK5XiHIu+m3tlEQ94Q1RiAA4N2MdYFQtM/eVQpDsA
 Js7EEw06wgWo6QE1h2Buo/TBmOt2mb1ycWrC3V9wN6T9WsCSW55pFmyzSJM7R3J9iPspRt1E/NB
 ns+DkQeD1D72MFWLm3e7m8ECI6qdIfM5QWGstLFEFUe3Uy7YzjFxjMkuBP/UhnU3bQPxh13u+xu
 vOTlGR0uVFSaVDTr5mLxEr6tHgdus33gyfYdN5PhOKoDmKgkZlSHDjmlYhcULN+Hwb2ThDJ5aLK
 Q2G24MtrGfFPt0LUqiKhXll7WjItw8C5B1uYvQ8PWtFr0EWo+GTRGtaZOIcQD8Xag8/+rxEKlk6
 IKjHXkai/SFssmg==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is available with different panels
and SoCs: There are both Glymur and Kalambo models with either OLED
or LCD panel.
Rename hp,elitebook-x-g2q to hp,glymur-elitebook-x-g2q-oled and keep
the existing compatible as a documented fallback so existing userspace
continues to identify the machine.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd..2c436b4cd9cb9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -99,7 +99,6 @@ properties:
               - asus,ascent-qn10
               - asus,zenbook-a14-ux3407na
               - asus,zenbook-a16-ux3607oa
-              - hp,elitebook-x-g2q
               - hp,omnibook-ultra-kg0xxx
               - lenovo,yoga-slim7x-gen11
               - qcom,glymur-crd
@@ -107,6 +106,12 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - hp,glymur-elitebook-x-g2q-oled
+          - const: hp,elitebook-x-g2q
+          - const: qcom,glymur
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

