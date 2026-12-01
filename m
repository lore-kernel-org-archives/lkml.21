Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167582;
	b=REeo995SkQjKqjpUksTXAAIRCcKelMB00GXFPqqXfpFnURyyuyCsq2JTIqCqL+nvoa43
	 hStHqsxibuC5s7a0jbQ973Wtg/D8tU6JdXN/LfUtEBgDCqo23daEZ5NoXNIQWoN/wpkx2
	 wYcgLdubFurSPLKJltSAJY6KYsUrvrktZLxBZB4IOzc4R9EslCRzGadFRZtOJSGJYCYF/
	 Jws2NVII2fwaIo/ZhM9QWJpWwR1aZPc9s3ggOlhD3NQ7CPOnWgKAy78X1PSnAieVEUvep
	 KpiE0fTuvh+6wOsAQtEamCs/3TiiaF38NqGyw5eLiZZRsd/ldwuRvFmMW88V6cWSYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jdv9HWtEE2R3lQC9Tp2/zUJuqcebqjot9NQW5VRYRVY=;
	b=Q77nB2PNUqrE0v4pfBp8fHvUTDyP7Oca+I0qhHBjdhhKygGbawq2q7OLRR+NyydR5jt+
	 i6ZeYvrhB5uLUE7XF6XoudDwc3L1xfYwgsJvfszQs3Irmky1GJUj8YUhU8PYiKp/WasKH
	 L1D+mTkm3Fji2M586MKjDfDKZb1YI2Xz8TANyXTamZer9Udwn5HG1vQGJoNwGE65639SN
	 WAAFOOeS533dNw3GQ9u+Apg0C4uBobMXjzN8f24mCj5BZjqhyhyA/y46ArCAB/SyZKBcg
	 MZ7oFw2n5B9LXnXSSDcWyDXHks+1XcaPz28newqzB20tnPBAhMtUU6X+3Nan+p4SXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfqLPwCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ADA606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfqLPwCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BEC11F000C1;
	Tue,  1 Dec 2026 23:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167582;
	bh=Jdv9HWtEE2R3lQC9Tp2/zUJuqcebqjot9NQW5VRYRVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MfqLPwCwq+GT6iHz3r4oOo3Ufy9cQS+qKyuRtsxwJnMaqwZdy1NySQBlO/hAVqVYw
	 bd/eGKH1qb+jgniQguDhwcLyWCtbbFqepHMt6SmxM/NL4CuyQEADVCWjp6QtmFoD5F
	 nu015/QjDleyWvpN7Ng6HlPuE7ky3n6WzIQybnWsNMjX/QUUPpbmCvEiolZykaBAuZ
	 6tHsAdRUjrspCM81u9lFjDlb0IyWeTWbfpwd/kiAiADG2C6Wb7gnRsd52zgLraCbBb
	 I0+2KO8fUZUZqFHiXzW6MpnlulOmwmSSNtsmE6TJ9lmj//RRUyItdO4XnLFBbUloRX
	 7zmYXu7nPl+5g==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 1/5] dt-bindings: misc: qcom,fastrpc: Allow hex digits in compute-cb node names
Date: Tue,  1 Dec 2026 23:25:59 +0000
Message-ID: <20261201232603.537558-2-srini@kernel.org>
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

From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

The patternProperties key for compute-cb subnodes used [0-9]* which
only matches decimal digits. However, per DTS convention, node unit
addresses must be the lowercase hexadecimal representation of the reg
value. For compute-cb nodes with reg values >= 10 (e.g. 12, 13, 14),
the correct node names are compute-cb@c, compute-cb@d, compute-cb@e
respectively, which are not matched by the current pattern.

Extend the pattern to [0-9a-f]+ to allow lowercase hex digits, making
it consistent with DTS unit address conventions. Also change * to +
to require at least one digit in the unit address.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 49d2a5e8ba39..d9444f452585 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -79,7 +79,7 @@ properties:
     const: 0
 
 patternProperties:
-  "(compute-)?cb@[0-9]*$":
+  "(compute-)?cb@[0-9a-f]+$":
     type: object
 
     description: >
-- 
2.53.0

