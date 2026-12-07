Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630643;
	b=1DsgOYnKA/4R0XEY2uTY+zxRLkRS64YUp/eXNp9GBgU/vvv9Blb69lcS2tp2IH4zHhAP
	 sszf132j2GdxI3IT7lCJJvcyAO7XQ52/lFXgqB/IfUJ0keLot5FZ71+Fp/MwRSlOx/Mb+
	 NtVeSlpNBQ/7K6+usSfbxJrSuI2YLTC2XNX/AUH0qQXBRI+zb4Z/Qpa5TBEZZqqWrDCTd
	 XmEUoV3FDR3o6E8mK1Gm7ez45uip4gBfH6Klsa0m+c3u34/wuP6lBD4V6N9CYjgN61JHJ
	 LpVCFq4F1wk9A/CaX267epuRwfGyfKcPTIpxAmlmkUbOhJtlVN00DQ5R7xKd8a/2x7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630643;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=kz3uhonfZTp69f8P0+qQNV+NAJxiCFzGWLm+v57Uh+o=;
	b=fFSGt1cmx89eijLpi3n1lM9SfyfFyiOdHSioI72dlHIYcXLNGBJCsYNOfjjw9KscUGTv
	 H07D6ZeJM1zjp/LVU2phPtIgPfPV9gsIH6WQPT2o+xQDjmWGBHMZVndF5oT3YxcLupq5q
	 o5VPKkGm0ZAj5mmLuA0Iib7AQgqF6Rm81cYVoW8zYDNG7JFIuFsAk6bi2sFhmdmnP8ioP
	 0TiSjgujT8vObIn+qYkX4gJahlfuNHyrRfP28Gtft8y4ruNC/zqSQep2nYtEfb0WVgWaH
	 X1AKdBfg20y3bAcn5+tiybWh4LoK+FQDkcU7ODIGqU0GHAlggQt4GCPkVurSRvaVFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=g4ikUUqI;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MmDN7iFU;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5397A606A31D;
	Mon,  7 Dec 2026 08:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5397A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=g4ikUUqI;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MmDN7iFU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796630643;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Kj5aAqzDkomSwp61wnE6OMCCHYipGSVmrcsOz2dhR2o=;
	b=g4ikUUqIGeAQyG/DKZRJ0HQ+mlr7GjThck4EH6qSv5LykhSmmjlVIsheDqrjJ+sj
	RcMrP2l/iKfLAtc0qxPCDWc8VyePdeoYkv9w6aXvTvriac7nfie870u3s2RSKbglpgr
	nQjJWmxHqW0dLwWMiQEXMPWPH4wUuiw/+g9LyHSI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796630643;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Kj5aAqzDkomSwp61wnE6OMCCHYipGSVmrcsOz2dhR2o=;
	b=MmDN7iFU/Zr4msg8ty8Mb/HlSVSg2wxOiNu16faJTKfGIT2CMYciG3KcBLwGDLXe
	bJSNzjocFORyoAmCrRRLSbF3Nn8dLGnBjok4PUeHWF6mBjCixlNQT/S4wBIt4zO6LFJ
	YN0+3rPP7108ImaGD2DYQmIiqc+zETuJrlc0h7T0=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: andersson@kernel.org, konradybcio@kernel.org
Cc: daleyo@gmail.com, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add the Surface Laptop 7 X
 Plus
Message-ID: <010601a24f88001b-f0eb73dd-860d-4126-9f20-42ef26134a1f-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 7 Dec 2026 08:04:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.07-23.251.234.57

Document the 13.8-inch Surface Laptop 7 with the ten-core X1P64100.
Keep the Romulus13 board compatible as a fallback for drivers shared
by the X Plus and X Elite variants.

Signed-off-by: Jizhou Tong =
<fqwqf@fqwqf.xyz>
---
The two patches apply on top of Dale Whinham's =
X1P64100 v2:
https://lore.kernel.org/r/20261206-sp11-x1p-10core-v2-1-31a62d=
0eb508@gmail.com

I used OpenAI Codex to prepare the binding, DTS changes =
and commit
messages and to run the build and validation checks.

 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bin=
dings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce..1fd3740e6e 100644
--- a/Documentation/devicetree/bindings=
/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1245,6 +1245,12 @@ properties:
           - const: qcom,x1e78100
           - const: qcom,x1e80100
=20
+      - items:
+          - const: microsoft,romulus13-x1p64100
+          - const: =
microsoft,romulus13
+          - const: qcom,x1p64100
+          - const: qcom,x1e80100
+
       - items:
           - const: microsoft,denali-lcd
           - const: microsoft,=
denali

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
prerequisite-patch-id: 29cb2bf33ff7ddad0649d76b12313f126a213606
--=20
2.53.0

