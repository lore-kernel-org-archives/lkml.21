Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796585665;
	b=R0pdaU/zBO2UKYeyle4XicjttRriWjUh2YYAAe6cbnFD+WGy4TtCrkSHcIE3AuccNfIE
	 vLmDyphvUf4wp9yA0xegoYLLg4C5wAkz2KEvNNy0/H30oicfisGBB7cOtB4YUI0SaPwdT
	 WgcOgxXwmcZifp/nnaBoAHC36wLMQyxXDSiew8Uel8zv21kSi57YzttZjszeP9YvKs87u
	 9nFh75JDLhSWR+zNWZYqCYNdAW1/ybhDZhBg5ZeCP68lQgjDTNAIDv9gWWWByHsOvlj31
	 QK1JsypXzScnFlBV4l38n9cH8lGsV/sx4t17sZjfm1A7PNbwl0qSbATfaJ3noec7u7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	b=rpjU7tKsESOmy333r42JwIXCsC+oHXq/RJcht0ePc1TfmZIeO/JPTUTjgtTkINOOF343
	 0jBtO8slje8ERKdjx9OKO23KLrcXYJkzTRDqtDYUzFx1YLxmoERGBREwtYRHVxw6WI8jF
	 ewhXHryDX290Jh3BKEPoXOCxbT+lSoUHil5+2eOTpRgE/YeRjWIyvvK/YOpgY2fhOdJSS
	 jpQKF8Z0FIrwD3fgjkgUna2nqMRmUNx6mg25HYhbTdoyglEcCuBnhxaugcV/H+vmfeX8B
	 OJO31dZfOQs6sCFJh9xi/iQ4SrsglttTQQdDC/+HKLasqzRb/9MAQVLtot6PPXjnDmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiGnZGom;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A75E606A321;
	Sun,  6 Dec 2026 19:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiGnZGom
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585665;
	b=vR4pOupf6RmkiKUaATPDb3hxZFMHorsSGaB76ojyunMznQQOvKjTazAYe02bKmTL46DI
	 Zf6jTwWoGgkyXENcgrFmNJnIcmS88b+uLaXGjcAVaRU/dOWT0hUMjvDmqPbrG+elI42Qb
	 nYLDQ1tx7cHBfJFvvqyui5HK0oxcl1jmZAqK48b6V4tp/S1IfnsfuCLSMUX/gqG6NZcDa
	 BLCIYrsIqtaiTI75s5F8VMCXdmtzten2EWFmT3hdJIZAGn9zN3SgeKnS32E2RM2IOXoRA
	 tU5NqAWKfh1IIqPzDlumoZEwX4tS8U8DbiRaSTXYWHlhT7ahqjKDFRGCYxtHTTbGzug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	b=OWPxiiD6LJpDc8msaDrAPSuFwdw4EzfnKW1gSjqgGgrMH2z4pYnKUOp6V9YNT1htcqUL
	 N0sYbBHgDin86lXT4nLlc+RAF93FSIXo9VDSYcUl9NnVPyozhvIQIJrIJg9SENMatnqy9
	 y0F40DKNxPZouWVsm9SF9d7N5PXhD7nKEXQIOgLbP6JS3KaA9dYPB2Ux+gK3wwj1reIDj
	 gmUMVlPb8ORongJqHtCOL2Fg29/NU+TqsUAPmV460trdfmPV4EE+UMF2pQ7KCZqJ538nB
	 WldlRIG9Jom4vWBzceBcOLp9P8UF2ms7yAYJFD0dERxmRfOPdR3JZpAFZNUMz2oV/0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90A271F0093B;
	Sun,  6 Dec 2026 19:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585665;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DiGnZGommX3f9t2vPjQ3X7EJrQoJixEpOenZbRdY935pBG+l0UrOznWgO9U4W0K8O
	 F8CKjWmxVlPqA6y9RbRZMnPNzedT6ptSKQTlH14mIfKJVo3qm++AHAAkbULYvVRSb9
	 r8YJ3r18+MvBVeha0I81SHpDlaP00QJZVhnbVE2iaYlvjNHnp3Knzx0oXhfKkUigGD
	 UGNGexl4JhkjYnG+PjptY40CbN2J6h8k+hBNLtInQaPmMtZLU2ydAD3zPy6Y6Y+mDh
	 dGc+oFv544utbx4M20bpXtEeonL6XSpiNMa+SpDHh0FI1LPIcLLd0wFZVl7I6XpRFL
	 rCHrpjB0Ggfxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25A2D508DE;
	Sun,  6 Dec 2026 19:34:24 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:34:18 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add OnePlus Pad 3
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
Message-Id: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-1-52f223793285@gmail.com>
References: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com>
In-Reply-To: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585663; l=778;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=jDw2NlIiSaPmulgRjW+FQtaCLuxlKuHhv22iMapbKl8=;
 b=v/nud/0iw3qbHUTCMJuFBC4zt/J8QYceO3PTBNcKGhprBaLdt7Ll4z5rvcn+mRwSPndKO/2rl
 wbihzTJIjBYBJtIY71O4Qb1RykKFpawnQbPCRx6aN3Yi1KOdlROLhrd
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Document the compatible string for the OnePlus Pad 3 (codename erhai),
a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92..4aaffa765 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1270,6 +1270,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,erhai
               - qcom,sm8750-mtp
               - qcom,sm8750-qrd
           - const: qcom,sm8750

-- 
2.56.1


