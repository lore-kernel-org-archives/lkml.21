Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106841;
	b=UE2UoxjPuYfvHlAvY2buX9ALNk3oi2zH9OI7aur6ij4nuCYhtcrTYiF8sTHhwkmpxj7w
	 A+999Uun1hb/vFcJunn84ObGL9l/WCRxrN3JM02iW0G5/af/iBu4gtrNM2MjS0nWnuhMy
	 Rgqb3vS8JjH3yFmDmFMKgw8F9/WZS/GImXF/RZPPmD12pnVvIuQBQAV5wS0eGra9zdGhZ
	 8DpYuvWrJbadbKzYQHxkEnLAqwFCkpMvH6HxMIA1unKBMqamHjI2Hm27uUUY6MIDTfbop
	 0etEe52hyPZk8N2JZbcSSk0ytHplsCPTzGbQbK2u0BhXo1gLVjK/X11Gv0zW3Fc2jyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=FRJwL62Q5626gLlrvOdoVuINREdm2JNKQqua6eBDTKc=;
	b=0tcihmV6HHIcXsXCu9WWTvQ2gRtY6o68LHBgRxU8AxTFpA3xbupwqvBbv3+UXxUsSf5n
	 QdAeu/IVwI2fA0JeAI3zH+YEPbLmFRWpbeVFxUhPZXO7QWG6EHHVPmcdQucBFiZgoiHpW
	 IUlxFj1dlEghBH3eIws42lbnqSpKS7norHI7VJ4wj4+5LS6ERQII2QeLvjZSVgtEeFvOI
	 TWmZq49ryc6d78IVRMSBTe7b+laA2jBKy89jbH29eQe9LeE2NGNuL8lPZE0HXJ1X4q1vV
	 4JS9I1no79ogE6X7/gBiWJv0r0jO1sXEg8z4W6u4A1agaoRhnzPdgLi4e2QeY0aTTjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8pCe1rC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56312606A335;
	Tue,  1 Dec 2026 06:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8pCe1rC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796106840;
	b=isMX5DIEtpdVN9OTdwp3ZhOdX2m/p5vSY8SjIRz9Dx1XpFz3iwNqrzn9JZO1iO1ZSCG9
	 vyIMe2Cd8cB7jk+KNhsDrRDPNXWeNakpJ8W/79LsIpi/Nhf0B/KHfmHQAV65dkS80dmXS
	 F7nX/DYmIoMeNPM+ExHP+zVpQUSR6360MBnpkGjDhA5qbnmOhyeUbZWN1hxX82Zp3hZXn
	 u6BxnVze9rcF4fqi9y129Qkfh7LnqMZb/9ReG9O3NlVem2mrWaYNnqHaXhKvRSJr8IEAE
	 Sw9IZ/hG1A/xl3fvTqFQswebWYPBGVnnM09Be9MIeLVf+263jznCAiFIeqDfiCCQDbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796106840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=FRJwL62Q5626gLlrvOdoVuINREdm2JNKQqua6eBDTKc=;
	b=3m2tVL2T+Gp728G1zaKcUi8Mbl0d/0cj7mwBboesCTMpPIJqRfLJjpnJZdCMOrdPocHt
	 NTiWTA8GU6LG+0y38hZwnllo/QiwQ/O0fysxfTz81bLJdzZkz4UQ7p7tMR5X+vRqJcBT0
	 1npNb2I4YN+9nS/xyqBnLhrN3CB0djuBL28l5fwxz8uMvRKx+jAEJRLDYr2RUaS+t+VpC
	 uypgeeaCtn4I+DZTmo0HMfg4mT+mFnflGc4nKhgqi81g/8x3Syjow5LLPuDN0SMXryFew
	 DKF/KaGoZXnhzmE0qNTBg0nDAXRRFM1gPpykVZkZBiiZVJ4aAm8GVkjwfCI4fa0nXrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 578FC1F00897;
	Tue,  1 Dec 2026 06:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106840;
	bh=FRJwL62Q5626gLlrvOdoVuINREdm2JNKQqua6eBDTKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h8pCe1rCg2eZ9cIkS8VCUaqaX3DhwfsnPkQgp1FmlZX3ZRbWEy46UEx8S9oBJ0EFb
	 YK5FajN+qdFD+/DIL3Agy2z47V7cTH655hF1gqQ1MOQnCaC6mnbtnoDT3ucfOUqG75
	 RQjWpe5hlMnUI8qzHib2vywqpRnH63dxIg2cSBXR7n7MWSsmL1jvLWFA/310XrSvc1
	 XCNLH1ntRbbvGafgxhBNrLnshA+MGCk7w2HYVGRKMe0yYYfOR9GbgRx/MupD+cu/om
	 5oEGoAm/y4msY94SyF96DFm6TEqkVsdyd+xeMa//N7vF/Yfzs8vx7pVUJXB3DOHBIO
	 ctJJ/Ki/WWEqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4A8E4EC02;
	Tue,  1 Dec 2026 06:33:59 +0000 (UTC)
From: Manivannan Sadhasivam <mani@kernel.org>
Date: Tue, 01 Dec 2026 07:33:50 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add HP OmniBook X Laptop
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
Message-Id: <20261201-omnibook-v1-1-48e94b2e4414@kernel.org>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
In-Reply-To: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mani@kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=843; i=mani@kernel.org;
 h=from:subject:message-id;
 bh=zhFltNVO40i5fhsDxwVnzuB39a0JZXsqT5OVvaX/aAg=;
 b=kA0DAAoBVZ8R5v6RzvUByyZiAGsOalWij7bygTL2Yagg9zpRgJgNDyQPLgsunHtdtYJuvndY7
 okBMwQAAQoAHRYhBGelQyqBSMvYpFgnl1WfEeb+kc71BQJrDmpVAAoJEFWfEeb+kc710GYH/in2
 8deCEycIiujAeMuayHJJvsuXsOTm894iy22eDsMlhmyCUmzYfhlzGyQC8SDriODcSkIDGFWb2CT
 Qk2qOLmYmCqHThnS7QZIPTiW2r5dXuhXbWCEgRj3fo2cUeTrGmTzsejY5pSHt+8FGP3Pzka+hCJ
 JW3CBg2rKOxcqTeM99htDnM6QxIw/7pd3q5M/6a2JDMeAw2Q93Yj6U/OS1H1FOpJKw9f+qis96U
 6CRc3kV+9y1RskCV02Kv5mBxTSOBFph6S6wUvm+NpqSEqhSyEnXzAfLIcVxhxsGcKRftr/PyYgU
 vbfw14pwZKnGCnmZSSqUaTgsB32d48jjQkv68ZQ=
X-Developer-Key: i=mani@kernel.org; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for mani@kernel.org/default with
 auth_id=787

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

The HP OmniBook X Laptop 14-kr1xxx, is a laptop based on the Snapdragon X2
Plus SoC (X2P-42-100) codenamed Kalambo, which is the 6-core variant of the
Mahua SoC.

Add a compatible for the device.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..798bfc3557be 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -203,6 +203,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x-14-kr1xxx
               - qcom,kalambo-crd
           - const: qcom,kalambo
 

-- 
2.43.0


