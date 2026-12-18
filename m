Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582427;
	b=STv/y4m2sNKAUw0WsG8ztUgfjOwydrnGqWG4vILmYbLnKa2vRAT9DnzDakCnOHUrl+JQ
	 mx3oCRVCTIcAESqiVQ573lZ3/pMvErXZgJTmJsXuueZWN+oODuaWm7KzDisCZB6IKDpnF
	 UvHIvjZ1RzxdoBVNeJajkPoVH2A9JyW5yX+L9JMbGWHlyStDRAitHlT5O83wRXJbs9IdG
	 apmm8c51+NS7uLTxHdTyGsnLf0JiSESQ/dqmZ26WJcT1YNgHpS5cx8A/x/2yQx1RdhmCd
	 tl9Y/vpE3NkwqvOaGJj3WG4h3ImGjcUVd/ZhC3DEIE/QrKQiDvwP/WTTrybg+Kfi6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582427;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=LI7xnZ9/OBkFbsZ+GVDOo0kvT3nLzAUDGRhEdZKieu0=;
	b=poxEzY8AGCSxVsz+vTmOSriF8ftaxuy3sCO0Mgbrpz9jSGdbrEK8kco/5Dd+jelZPAnn
	 4PQadP6xv28QJ8dv9nGoSYYz4uL8Po4CViwNTxYME2pRO83vky1W/SugO/sVpsL4v9NSG
	 Q2k1l28tan7J2HgvPL67Cvyjf1Z1iRzJz4O13be+mQ7z0KZh2JKRsiJUhmIyOCP+WPcEp
	 C9eur/SqX//+KQqM+gyqgfnA7gGbsrHLo0o69BOG1qrl9/6NrsXyspj+sZGM6AZV0S5/x
	 7eoKOOVpcE1YsrGfqLzW1+Yq8JYv99mxKBrd+WX0waH8aAJlfAGh3Ni87OkWzfxEfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=y9EcfZwk;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B672606A32E;
	Fri, 18 Dec 2026 08:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B672606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=y9EcfZwk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=LI7xnZ9/OBkFbsZ+GVDOo0kvT3nLzAUDGRhEdZKieu0=; b=y9EcfZwknnMTsvJUTGSUDxkdq4
	LBIZzN+8zhOqndyci3jp0wPphesjknRrfQrsbBuxSyEzi8wQlL6PUcCHqJRFPVXuHib4SVToW/f3t
	eDhEkWNWv5hs0seBYpmRiMEnDuf3LMvgNKzrLaxDC9zOzH9/OxV4aaBQSS5gwzl8OqIk=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeTIk-00000000xt4-1e2P;
	Fri, 18 Dec 2026 11:26:55 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Fri, 18 Dec 2026 11:24:59 +0300
Subject: [PATCH 1/3] regulator: dt-bindings: qcom,pm8150l-lcdb: Add PM660L
 compatible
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
Message-Id: <20261218-lcdb-pm660l-v1-1-8c4a50f55cc3@minlexx.ru>
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
In-Reply-To: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

PM660L contains the first generation of the LCDB block. Its boost
converter is programmed in 50 mV steps, while the newer blocks found on
PMI632, PM6150L and PM8150L use 25 mV steps, so PM660L cannot use the
pm8150l-lcdb fallback.

Add a standalone qcom,pm660l-lcdb compatible and document the boost
programming difference. Also list PM660L among the PMICs in the binding
description.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 .../bindings/regulator/qcom,pm8150l-lcdb.yaml          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,pm8150l-lcdb.yaml b/Documentation/devicetree/bindings/regulator/qcom,pm8150l-lcdb.yaml
index d3cba1aa0c2e..406a0dc92403 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,pm8150l-lcdb.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,pm8150l-lcdb.yaml
@@ -10,16 +10,22 @@ maintainers:
   - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
 
 description:
-  LCDB is the LCD panel bias supply found on Qualcomm PMICs such as PMI632,
-  PM6150L and PM8150L. It consists of a boost converter feeding an LDO, which
-  provides the positive bias rail, and an inverting charge pump (NCP), which
-  provides the negative one. Both rails are switched together by a single
-  module enable.
+  LCDB is the LCD panel bias supply found on Qualcomm PMICs such as PM660L,
+  PMI632, PM6150L and PM8150L. It consists of a boost converter feeding an
+  LDO, which provides the positive bias rail, and an inverting charge pump
+  (NCP), which provides the negative one. Both rails are switched together by
+  a single module enable.
+
+  PM660L uses the first generation of the LCDB block, whose boost converter is
+  programmed in 50 mV steps. The newer PMICs use 25 mV steps and are not
+  register compatible with it.
 
 properties:
   compatible:
     oneOf:
-      - const: qcom,pm8150l-lcdb
+      - enum:
+          - qcom,pm660l-lcdb
+          - qcom,pm8150l-lcdb
       - items:
           - enum:
               - qcom,pm6150l-lcdb

-- 
2.56.1

