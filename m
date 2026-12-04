Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370545;
	b=Nsx/a2xxuUftxnY4Yv5aAtbSI0g+MSWWGcb9Y4orVIjypLHtFQSRwgn7kEbEgrSkqWR9
	 6NcMIB+4njMYzAXx8zyjyOkXWEcrPOIJqDl8YILmohMvrYTDbg+UXYvECtGlGyWrWtr7L
	 DuZn+roJHTCtasDuuH+3wXHfn9iyxH4wQEvtOr4xSSDGcNQwRH8vFBFklzRE1sp4ANo+Q
	 NfVmWd5y0oq8rrhzKIiv3rxJwI47p1PBZl22vmRUMQDW+wHXoc/SAeOt3cw+CDkVz6j4Z
	 3G0ZYXY120/XNBweO6gQOBTxQhqNm+pFaH9TUj4IhwGjrCWQyc7Gb+K3E0Nrifto3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370545;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References;
	bh=+sAJu/RF3D2nas7jQz/xCSslKx0GKHTc5+etMIc5xVk=;
	b=3evHFl5fjBgWYmWVRk7rgVLw9CzQFWW6PNaEWjM2Nb8PXGaV/L4vY0ul5LYUy78FnQcg
	 BxqboPSObtP94Vzqc57Y6j5hBtYkx5hqwgxGwB6ZKUeADg+ryGBGR6+RTgJmgTxDaDIIK
	 JexEvbS9QALx8hVyxnp/lzCJf1hXWoQ39xTwx/Omy9Mdm2/Htjy963bvR50gxJqc5Y0dx
	 ZxrH/ALK3GntN9TthDzKkNNGFozuUAjnSYE5S36/eECRCyNSifyolmGs6P6Hewq2CssDh
	 3bIlfKhEmGtmIkBmUVWrBZNDFmQvpCUDngVkiYzg/OCf4tlsOOK7P2lUdGgcFhnKsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wRTqpb85;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AC5606A681;
	Fri,  4 Dec 2026 07:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AC5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wRTqpb85
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796370535; bh=+sAJu/RF3D2nas7jQz/xCSslKx0GKHTc5+etMIc5xVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wRTqpb85vPmaT1oWTnfGsFASBrRxeDyqHpfgv0QHNUI19K2KM1BeR9H5Squ5htUR/
	 LJ8BYUFJmCfevZEZQT9IdFRCKbZq2tREf2FBndhtpQGzNJqkCMOWFhx3lDKTnAFzkt
	 FfeL7Fw/A7pyxJPXeRVKg2ubR/ci5SSV4CrA9+9c=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id C3234620; Fri, 04 Dec 2026 15:48:50 +0800
X-QQ-mid: xmsmtpt1796370531tucrlbf89
Message-ID: <tencent_3ED5BA051BBD45CEA724F0EF5BAEAE089C09@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+pCdO3sphA1aonRtAiVKkuS/U0gxsp6W4lOyEeHl1HnxxyfTrn8
	 ZqMe6Yd8fESO0v1RfnpzGCE4r92eANiDa+lGNxJS0s6iMOyDYRbSBSN9GXPQMdv0RGWmAOq/o3zf
	 uKmaAXcx3Yg2xGD6AYNbAP3bE+F+NCgvBdT/3y+d2dXHXZWRLlmK8Rtm/ZzwG6cGY2xTHhRr3yZJ
	 T+srCDLfBQrmTd1e2bn/muRAqH/DYB5ZYEt09eCtAFQHPM3MPRBXqmZb0EdpbImxNrtNJFozZuSS
	 MBGbES6ochUQdllhvUNl8ci/ZUlcnEzlEn0N6MJ+Wv+CE8+sZEJnekcuvDanK9E14gMnI0FGua5t
	 6ybEBh+93R9rS3jl6cOJbeBixdiVfXpFCFVFtzLXb0+uCcGHeht23PSPjC/bTqHe/k1/ox8MecpA
	 LVIKSvo3EDlD++V2OMrl9m240JnXLMiXuhitXEjn0r9JsCP+vfXcSU2HmzVNREgWUa98HKvqdOfx
	 YplJK6ESCjMAGzms341qDqJ51XiCmciO4tLwlFAyDP9rrtXs5WkH1/9RpuGejTP0LTx4fIp2aE5n
	 BrcbOlydreZ28KKav3LxOIGF9TrxvLnCecCrSQWQeiCCoZ5IOX0z3PfzECQg1rwICtxxY2s3DoJC
	 G3fdav9gTMpqS1NxcHC+rVGzGelt4LVLDFFiNlpNOcMQ75EzZ3VZqRMospuaWvFmgxdNdzdVGS+E
	 6pQmskGcTVaeSZHkhk/qyLrPokUu/ZCUbdN0l5a4gUCyD+OSFmQ3bdyIS9VJcwY5A/HXHftxtHZ9
	 5gKza1Jf7rF56TLOsS6PSGL9CC0320jgdJAYCGI0fK6cm0y6tC2DKQ28irZ7FMyvegJfyTKZkuFg
	 3H9u4sMtwDIMh1/eRX/yDfs9UnymzGYoaUeNMQ4NWzP/azdc5u4MRsrXb5N4CrfhVaPLsaS7U3BG
	 yZUhWAYO+wasQq1tV0gUg+f8pOeRUoZ2W/jak02upC+U5edQFhpmhd4MSmAmn6VdHrmDv5Jwaa+D
	 BBHZJVQaD9DKPtUXtQ2+A0QC0dLZ975/ZB+rQq5EcvaAjEmLDYukT7YAmtH9qFcnMW5Q6hTsmkQX
	 I0QCTpa2q67OvQMfDvjC2UlerNUFiwftZv9L3QXQOX3JG/uWc=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: sthho law <17236081@qq.com>
To: 17236081@qq.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Acayan <mailingradian@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: input: touchscreen: st,stmfts: add st,fts
Date: Fri, 04 Dec 2026 15:47:20 +0800
X-OQ-MSGID: <1796370440.32551.1@17236081.qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <1796370440.32551.0@17236081.qq.com>
References: <1796370440.32551.0@17236081.qq.com>

The STMicroelectronics FingerTip controllers exist in two firmware
generations.  Panels running the FTM4 firmware report "st,stmfts",
panels running the FTM5 firmware report "st,fts" and answer a different
command set.  The wiring, the supplies and the interrupt are the same,
so both generations belong in this binding.

Allow "st,fts" next to "st,stmfts".

Signed-off-by: sthho law <17236081@qq.com>
---
 .../devicetree/bindings/input/touchscreen/st,stmfts.yaml  | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.=
yaml b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
index 64c4f24..c0fd879 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
@@ -19,7 +19,13 @@ allOf:
=20
 properties:
   compatible:
-    const: st,stmfts
+    enum:
+      - st,stmfts
+      - st,fts
+    description: |
+      Panels running the FTM4 firmware use "st,stmfts", panels running the
+      FTM5 firmware use "st,fts".  Both are FingerTip controllers with the
+      same wiring.
=20
   reg:
     maxItems: 1

