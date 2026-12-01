Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167673;
	b=IKu0YZeuIZ4KUj2GYBpTYyRcK0PhXL6JuTdtleAtO9Yo5Q+qScBzFerXuaTEtJ1v7aBy
	 k8uNpEkbDyOLVydB1GWkGn1oFO9hvD1aLpBJuFzJ87UCEb8bHmlWnxWh2UkkVbzomktnd
	 6B21+LbewaPWS7dqZu+l19iCvFBQwbXQxvVeGJF7nxqFQ9vln4bupXLE1atq4UlQ13y0E
	 zjH2C1H5p04whLlfaFjSX6RsoI2plAKLShsa0A3ZmUtxXOx++kkw3ajOwmcyPfDN/ldcr
	 QMMq4Zqz5qRkPVO+mSCRrCwHu/skaqcM2NACf9YMfVHWb+0ScXiU6/GMHkT8uSP5Ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Is1VSYYVM3CmHgEP/uhRmGm9oYNwjRRCAPghP8/9TfE=;
	b=cuP5xIyGvuKuAYdCtmTazQW29ZxWufhPi6lPj7ZtQLdyrasVFi3nKwsf4PULGc98DO9U
	 yV6yT6/zkk9Olae6lQsDnQB3mdiq7ppY2ahQXYF/wQDh/4MRogFEGCPhcEb7WKYniRnu/
	 owv5qkLNYdsRHqtbC5QQMvs/PE2Pwe3I3rLnNLXC/pdqMWf7XZHSr8k60q2NB1O7u7Z5M
	 BoJpUdbYBgwnOaYJWMzvGSRUm7RDZdBMLoVWmLnAUPwS8tRwaNaiCfwH20qgDO89JmRZ1
	 oYxlV3d0LQOZ2NoUIKmevRgeR2/9/V+WtD2nV4NBpdVwBNqekzWsws8znUo4MDR93zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D62AQLTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234C3606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D62AQLTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84E41F000C1;
	Tue,  1 Dec 2026 23:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167673;
	bh=Is1VSYYVM3CmHgEP/uhRmGm9oYNwjRRCAPghP8/9TfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D62AQLTku0rRfXyxIX+WZfLQQm+V6qt3Jaz0bu4QK2et8WdbcemhVCjwwSfkCebFz
	 fJUKp25hkBMyQSGCwNPlw8jUQyMn6BNIFY5Y8qF9DWnzIZB/UQ14Ig32F94IWFRmc+
	 6kpA6bI9JESd6315utEQqFJXSxvnc0mRioXO0dddQyX+2dRE4KI1yLEz/5jyQcy0CH
	 GpJqSGFxksHa20+xNNJa96PeBRFZUclh9a/g6o1yum61j3AIxNz627huGKrnAFPvAV
	 /nLPeSeQOBW0vE9n4XhHA39k9MXW1OA0SmGhg5uKpdpXxgJ9q+aPDrEfGI44CBMrOM
	 nqUl5HnZZM0og==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Muzaffer Kadir <muzafferkadir@mainlining.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 1/8] dt-bindings: nvmem: Add compatible for MSM8952
Date: Tue,  1 Dec 2026 23:27:29 +0000
Message-ID: <20261201232736.537847-2-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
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

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the QFPROM block found on MSM8952.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 566304ed4c78..646f2e8dcf4d 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,msm8916-qfprom
           - qcom,msm8917-qfprom
           - qcom,msm8937-qfprom
+          - qcom,msm8952-qfprom
           - qcom,msm8960-qfprom
           - qcom,msm8974-qfprom
           - qcom,msm8976-qfprom
-- 
2.53.0

