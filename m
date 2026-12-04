Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380082;
	b=XBka7Z3/ryr1gIwsUJgnCP8OdSovyUXRSJF5KgnKDVB4JZ/ZXZl0+i9Oo20qQu8lO++W
	 33ZTnpZ5FpuPo3fuIYFaQnZZZ5vAUdf3bx0rqHmne049h1kw7JBev/6V6PM/+nartgFEs
	 8QqR/S0MjeGhlcYMMkh2kY9NFfjxwis7hZkvHdqN2FhbRe4vUFtWGkzh/CVKBjKd5gpJz
	 mu/YzBVnl4khHqqLmVk3ZXRsqBjMwoHyQ6cHtwJgLtXPEhX8u5oPcm3NOxabzO5ooklZ2
	 X32+7cQ/PXQuVH+khwca+uV5TV+ibTy76vQt6oZN1YSdfrYi+/F0QxfKdMaWzD2e/4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380082;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EBMD0VgVfyfCBH37OJWL0zYZr7n0iyhWzu9mNuI0v4s=;
	b=DEDNCUx0IPBqRxxBCUpFNpT2jZBwu3zev9IFJQIvyGXVp6Ntsx1kYeY2gFiu3tezyhrr
	 BNoh2ZMxw2qSjOtU04bkFiMW2lTDknXPUqubEbOEBg+YnHcAcQp10LIXm47dAoQ03Q/rQ
	 nutpDwq0J9SccBDiQv5gRGxEqss9UoXUAlFm3892YziHee3LqCmn4rKamB4ER+hQAFP+o
	 lqvvag6efisC33r+O0PmFJowZp51TubuMPOl7MBIKhpNSNLz5ei24aNIrqT9tNXcpKM2l
	 ZzdVhXPYYF/RY2HRL3vqvcVykeBtfm7KEzSbWMg34Tl15aZxqvl9l8OXJinckH2rAAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAMwfaBv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC03C606A32C;
	Fri,  4 Dec 2026 10:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAMwfaBv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796380082;
	b=OzEsfAvUHvGo/za4/VXQEvpKzb4pSclqP8DZJ06KkFHbqNZn5orsooCNhYwnaOdaMXa4
	 pD8TgtimYVUmd01/D8jbqidSG93+UZhuZ1ly3loq6AsGTVS7LvAw5lgzcFUV8OEtMerUm
	 C5WuzIlWXAi07KnvZD93NVVwPKoT55+mE/YYiazWbi0jCwKW6H+yjZY5+tL2KVrbM/JS4
	 gJKe6JlPWQcMjNdbsSiJe9l2ikeeS08ObaFqOAPwpV4R1M0Zl0ni/PdKd5kFIXEXYDKyW
	 i1w1TFYYDrHcxYEgRhTuCooDaq/Ru3B50oy3BY2u96mINqB2GcGUTF4qGT6/3nMTv9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796380082;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EBMD0VgVfyfCBH37OJWL0zYZr7n0iyhWzu9mNuI0v4s=;
	b=Az7fXUkNIcEZ8akqfDzikFDvTr9Xme6Kmg7zkfARZgWAuZnMsZ9XmSFsx+zh8detyiiB
	 052asbingSyAUuU/dxNUUjJ71EE+V1Us/ZKJqdoXsQPO7T2BR6RUk9baRq/MJeGP+XFAD
	 zhzyObH/sCrYvdFHJAj/ygX6+yZdPoUA+ZelVopNLhJE4yjp11ypckqEyG5kiW/truJMF
	 NUCHdXdmElaeHTpQKMBDxBR340rb7zjxgwbfcut/Md5ALXJV6n3jT5dh+OIudA8mpD8pm
	 cDZMIEOuCVz0JIrlJGByb65xYW10CSFmcUwl8N0E2Du7+B/KsdYFMEntoitKXNKoFbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C8EE1F000CE;
	Fri,  4 Dec 2026 10:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380082;
	bh=EBMD0VgVfyfCBH37OJWL0zYZr7n0iyhWzu9mNuI0v4s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QAMwfaBv7YeOgOjuKT0BrXDo4AuqWakMfFjfEDYOZaFAI2ypz8l1x7Jfp6OhamGOa
	 rVmhaqho5pRGMN4DCvm7uJk7f11Om8NUoSDdmMCZTSWy0ekoSwmAPOcrKdSUOuO+Ah
	 lmdrJW0HqeZd43PID0FxpnQJdjB++QgzmGDSUB+AWMix4zyD3/XMBJNf1pHHiSqyuW
	 fkeKeqt/C0B4JeoDd5pFUeiOuLz1mPMRXMJwmO/MdRlS9sxHKd7vAoeMiz0+MQ4COF
	 Pc1va03eY8nSuyZR6kfcDXw8aOLPdDlule5nN7Qg437Unciv9daIZRP4OA31bN7x13
	 9VTC5D88plU/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C3924DA24;
	Fri,  4 Dec 2026 10:28:01 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 11:27:59 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add Xiaomi 13 Ultra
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
Message-Id: <20261204-upstream-ishtar-dts-v1-1-b11242304cd1@gmail.com>
References: <20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com>
In-Reply-To: <20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796380080; l=804;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=v3qJ1WByC/kY8wIiRsKQGFV1Zuh9GEulG6EkQX9Ka4U=;
 b=Zfd0STLDgqUhJpRr/tHZKyH+QNC6rF3aDEycuUWpx9zuqqcSUuikUHj+jdsZu7Xhvj/cFp53i
 KeT/SvKiJFxC7JxD3I4NcuI9SIKKrJuqP11HWtFD4sWlL54ZNvh7ZuT
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

Document the compatible for the Xiaomi 13 Ultra (codename ishtar), a
phone based on the Snapdragon 8 Gen 2 (SM8550).

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d32..28ca989c71aa 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1225,6 +1225,7 @@ properties:
               - samsung,gts9wifi
               - samsung,q5q
               - sony,pdx234
+              - xiaomi,ishtar
           - const: qcom,sm8550
 
       - items:

-- 
2.56.0


