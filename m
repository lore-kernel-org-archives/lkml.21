Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167587;
	b=O+oKF6WhxzAa5Mltk+5f8gn1YhAC2IFtaK8mRbgulYGMZRMQDSmVz5ut3YyN8tgkoj9x
	 fOe1CTnIoODzpZH4hlg8CHuiAqCTg1F3LfJT+2nA3mipiqpEpQwmzzXVZv4mEBCS2fErZ
	 6jQEPhkiMvzm6utvsDS5EY1gxtwP+zZopBgqsqbHRORFwt5AfsG6sDS4ou2AVRSrUEjxp
	 F/tNdcSlDMI8eQP4Ia3R6OfBDRurEJAPu5dSv/Re2tukIQcBkoKDwEn4RN+DhWQ+3dVJG
	 kRTrG+HRchuqt5ot5NYAfOZsIE2Cc6V3yTsyfw7fa+GuHXGU/FQP26pSrH/8FRC18Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gSj6EAbaeJYSbyNHgKLHADVWEGpX4PKaR3GZpFH5LdA=;
	b=NZw68QNFUtBMDtbOrDyqlJJxgO15qqjz29hVxE56fmvrA1i1npLco5syaNqtKPtrbou/
	 O3xtv4EneHBUvH4CKpqIJmwLhGs08e1V534iYMAKmaPnduABLQGn+o7FZe9A4gwBu2qjZ
	 Zc81miv+NDcalfBnaPht4WOM+gf8RoQH58I+2rNGBRy57HJPOU0yuvaJWlvx+2f+59r4v
	 Ou+r8uL0COxXGDNzh7AiXwRavTsU8mPl82Yd2lpzNNKZOxYj78UOX4OKaOY3paYx0dGIm
	 SJ5+2bEr/w6CQPHhQsdVd4yV5q3uLGdXc4Fw/zhHkQHlWtOlUj+XIgEQ6u3GR+y+g9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmTQzDaB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D88606A680
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmTQzDaB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB831F0089C;
	Tue,  1 Dec 2026 23:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167587;
	bh=gSj6EAbaeJYSbyNHgKLHADVWEGpX4PKaR3GZpFH5LdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmTQzDaBVjk6i9AhvvZt0mBnW2/b+HQykw3cecce7EKehxIz3VunlYGboo0XRIsjg
	 yXp4IgMvLLsni5vdSo/5hab/t5k29Ie2DWdDMqsBMRmvHgjRm+XikSq1zQf+VYK6C3
	 8NxALRgQt5CTQ+zMYElNRQh9TFWHQzXVhcOWIPDEaQKf7VSnM0caXyNAIMyPd/1wap
	 efOtequYJ3LtC710B3Y65Q+6ePbmoENiIP3HIfbyqkFCw5n01he+8alFt/OVEQbhKD
	 uEx2YqlC3yXZ8NsEcaAce6RHbkDBhNs/o/mSHymrJ+3/ow8Ou+YAXLkjHSa5n9e4vv
	 gPiNWF9ehxd/w==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 4/5] dt-bindings: misc: qcom,fastrpc: deprecate qcom,nsessions
Date: Tue,  1 Dec 2026 23:26:02 +0000
Message-ID: <20261201232603.537558-5-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232603.537558-1-srini@kernel.org>
References: <20261201232603.537558-1-srini@kernel.org>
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

From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

The qcom,nsessions property was used to duplicate FastRPC sessions
inline during context bank initialisation. Session duplication is now
handled at the driver level, making this DT property redundant. Mark
it deprecated.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index d9444f452585..6b6ad95d5cf4 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -101,8 +101,10 @@ patternProperties:
       qcom,nsessions:
         $ref: /schemas/types.yaml#/definitions/uint32
         default: 1
+        deprecated: true
         description: >
           A value indicating how many sessions can share this context bank.
+          Session duplication is now handled by the driver.
 
     required:
       - compatible
-- 
2.53.0

