Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167674;
	b=3NJ7X1ZQXinRYfcWu9YB36Ut0LSyBSB90naHol2vY7L6HbAbtcrx6fnCF3ra/X290Yym
	 QpzDdveBGOuBrC7piDxdo43EEVtBFNbm3ZP2vY4BjKRzMPLHNO0f6Tr/vHCJTIL9zq5gn
	 u6m/WJAI2yOyMQeVfrJsjQ3TcAL/h2utREGPRQkb0FPYUO0+la92g9G2pM7gtDulxcuIH
	 ittQWn3DH38MiP1/UqH7vLEgXYv26jSzpYYBmRAboCWEAjhaLQ1PHEA3XLIAV4ir3U/Zi
	 3ScFVQ8BT8Gpndp9ImAUryR7cEBf0XzIK4+WfrxAj0im4OnmQpapsTyT1aYg3OVPzsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N8S41m6tbQnHmMaX2wFzN+98nXLu2WxlBkOC3Tmvv8A=;
	b=V05UWX8jBZNDkYyArsL5XA/sCU5IJt4O1unBhiC7KgqR251R8MD4DYniHDhjOkJvT7xW
	 ssFmRmSMYAai6stXLgA+rxhmQo+J2pBBIZkMVhcHqkQccgucEOrRI1KohBoTWUI8z+9Dg
	 ZTNdATDbOBLZwn7IW+lEvj9nm/1lcuFsMIIudwbWFtZnjR7UKSfzvJmm+GE4Tx9d/kLGV
	 BdUvsPpOV5UpMRgkEDCWCu3aDB8Uq2oF9PUkPnGyTY232JJ+6xRDbtHMhB3p1qYuZFRIM
	 CdTu/IO///1p4TYxxDqUW5o4yFAdLe9ke8KppSCh4Q6d3EIWmUqt/cfzKSrnFymsjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NP/YihJg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7012606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP/YihJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6154E1F000C1;
	Tue,  1 Dec 2026 23:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167674;
	bh=N8S41m6tbQnHmMaX2wFzN+98nXLu2WxlBkOC3Tmvv8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NP/YihJgGZ5P2L0+6+Mowvgv+dS65rI04YL3E24mlJIQhR8TuR/estazvqgifTnz9
	 SMzAglbo+PzHXTGc+lB+WmhceJq0nVy4R9BNgiT1hXsmIOvNv3+6JsWMvWa5GyP4jK
	 syCag6z3Qxh5c0Y7dX77X8KOG2QqdRUYWBsJy2yeyAScl3itGet2UghpaUdMXIuTPq
	 m8UI1WXgSyyVQDooPxuWPg32benpWMDRPQ6EtxpDGXAJjAe/QGqnFTH+8zj//2oAau
	 41B9rpq6xg2YXYrTmDtw/Jo36hy/paGhqmzXQ05gjqvwzcLcVAPUjokTbQBmuGdaNW
	 3aqG7rcd8naDg==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Demeter Barna <me@fromdisposition.org>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 2/8] dt-bindings: nvmem: qfprom: Add SM8350 compatible
Date: Tue,  1 Dec 2026 23:27:30 +0000
Message-ID: <20261201232736.537847-3-srini@kernel.org>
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

From: Demeter Barna <me@fromdisposition.org>

Document the SM8350 QFPROM. It needs its own compatible because some of
its regions cannot be read, and the driver has to know which.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 646f2e8dcf4d..864291025564 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -61,6 +61,7 @@ properties:
           - qcom,sm6375-qfprom
           - qcom,sm8150-qfprom
           - qcom,sm8250-qfprom
+          - qcom,sm8350-qfprom
           - qcom,sm8450-qfprom
           - qcom,sm8550-qfprom
           - qcom,sm8650-qfprom
-- 
2.53.0

