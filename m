Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605062;
	b=ioQU3ngpubNDAShMgEB9W3hc10lvA9T9FPQHlaQbhxpfLk2sjzbvQcV3qOb5FXbazVyE
	 ND7E5CLTzgzzEw+urwO1Y8hvp7acsx17KFaB3VlU1uCG85OWUjPq6fwyDAD9zYWR3Qo0W
	 Dbx1Lm4HMFTpyDGZA2xz3SBQCn+z0EzToxZFHv28ry9aZN77oZevqNs8iAbd5MtNE7j9t
	 wrIP+KlK0so69Fcp7pwG2D7Ma3LBh/TldceKIY2c6A0fVlUgSVrVDuU+OQngMZaMgxAdm
	 n7q6lxDYZjz9xZ23KYoIr5mY/fMUva/cWWaPAYaOl9xv+LYcdpeoPG2KK33sBuFX+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605062;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=;
	b=d8xMxeq0BTk3HG/v9KFUIjZCJzEa/9tMZImBopoT155rWBMNnXeVeCN8eEJrwW1sh/vL
	 arEYoE/y6iGQNRRpSrx8fRAujzdT0B4UI2xmM49Simr00KsgMMLBxf+g9uzIA+aQ7wqAo
	 yoTIrxxbnxQWAaUR1tDF4//9Kz/n9gStZHC7nc0aUh8cAXEZ9GHER7cdwKCv4R+5Pd7jj
	 zQyALhC2heeV8K+US9UBkAjo6031EcPNBgiFEgfBkNbb301TWqvswMVifreMYXa1QxisT
	 k6qA6+L8x50ZfA48vDvZ/l2WV7Ph+cyH0MvASg7Fwl3gmS8ig/QXaEjGgC70GvL2irw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BE4606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BE4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 137537A0164
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:31:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 29 Dec 2026 23:31:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1798605058; x=1798691458; bh=IniCCPFl3o
	6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=; b=YXCkljAEu16dfp5kGR8q1bPgYx
	hFccJkJb/SxDp8+qEteSnLF7DgmVXc5p+S4sQ9M80wBG4swYjMcKYGjbfPrAEop6
	wdwmL545xFtLkli0nfljMOlgFH4hJmU70+FVLkwfA06r71MZJdcg2S2lkHqDNAoG
	ZEsfTikVF1y4qlFtLSnNZsHAGesyLzSOyCEXpQvJMoV2KOD7bfgr7dCyhGGW9SX7
	+G242pDXFWTHAyHo4VIPk7OGXiLaEXtk7ny7EuoXyHkgGxbVkjFQiPWhMPWf582N
	qmx/1nlEMN00iVrbLUkGiZ9hT4vvAXe5lWwbggo8KxPPTracyJ/B3r8i27AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798605058; x=1798691458; bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o
	7RhoZSek=; b=USkt9Pk9nh9cMjsd4t8H4FQsCEuLfdUvep5onskRuqNfmstjlpN
	yHoIntN5Gm2dy0btGoIpXtTZglj2jSgnirT1FCqvZ/tl/KNvugzs3LzkW3IlLw2v
	842DIbG88Ws6+5dVfpOl4QPTOxdZDcndHTsGkID0+4flKBIP/fohDRYjroaHadw4
	H7CtOF55ct/YhiWclXH3WSZKDFUlzp4C/AMpbo2rUJclIa7kQ0qsXaeyX4vVadEA
	TaJFVMgH+QLupdg8TczIAUf3CIdt9m8jrwDkrIh1zokE/teHfkuu7uARejWnlBTY
	6QFPN1JgAYzzbAel6bwbFrgGW/bsqhIggQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605058; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SBQfMBed0+XNlNtVaH9dDVOwpnLNaLgLeQeHb0QHD7vz78O
	H1E+rs7ZT8JCo1gvTidnuwe1gpSTXy0J3cqgbe1K88pXp4np2zp6hiLFVmMas5TO
	gtDaHHGOuuRUsdWK2apRWHDpUNxo68oNQ5MYrzzrcVOm5JOZqBYIYKWLP3pyGwHm
	Y7LVbZVa+TRqhIVGPFrgMLxGfAO1QagBfhaQcUzQ3x6vJlO8ZL7mfxH3ozOqqdYv
	dhTq5m86jJomhCVbYe1ia+Q1hp5j/Kjme6vi1CpQSluogpFAf3NqA1TumpHVpyE5
	BiFYdMSkPhXSWZzAKfC9coxIOl2ufLQbUwdKGog==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:q9+wycHyPPWPFvnVbLZ078TR8TL/BadoSi6AQv3Xcxw=:W60/GO3V67GmtKCccti+9PoXvPX8r8CjgEO7uph0tZM=;
X-ME-Sender: <xms:AYk0a5FXcf2u13WLn01X8VNHhFX-vBKYKu4Ng6DBd46d-9-Qb61M2A>
    <xme:AYk0a5BnQFgPmgszavvj0ki0tBXt_TKfrL1WXMEO2GmwAlILRLYKvHNbhBTkCBixa
    Dw3wnoX6J4YShTT4H2HH32sK7B0WfuLegYnD9Ut2utEEApdLJeVZp5S>
X-ME-Received: <xmr:AYk0axwr99V4X1pHtCmOV_AUgw_B2AdZrapJ-jXDZ8sBo3DCdMcHneQwx-P9i58p0jKl9LKS_oUa0fAlXB4LQxMkLSogFCib0M9d1BEiZA>
X-ME-Proxy-Cause: dmFkZTFsRD+6l39p1iHrc4mY77+Kay4yHfU1pnpkSIYjFay3qJt1ONiH6nGdn2FlHbTDWj
    kNPBrTVg2vOdlXvoetH56a8LWjdvtIjtQObXcH4Jk8HBnrc0eDpTz1Ki2EP+50mW2j4HwJ
    4OPrWQxlNL36NXdQk8GitqysvJrfkAPFNOsqY0VSR6AeIYk+MDNqksyRmSJitMSYiVXB1j
    6JJuU7fMpTPBcGMbLB/VNDJZpyzkp20AFZVE/lS40lauQb/BglUFryznmmwddUMke3clnK
    ljzhr0NUFexeaHnooAwQc1+TPVbWlp7IGxXZzdrOg4oYDFQ/T/pp7uTHsDxt4tguuU1jRm
    bWDdv1VXQFKM3kRlpmej0qmvjDjWu7MdjpA2fsz9mmD6ebzGaor3xQRoYGnG6Zm6h9PemM
    xE7SDSrePOndw5i0IRszjOK+1Q27DIOedSV3hdmE3vJKOzTXFdKmOxOXJRidGbXvIJCphI
    VHmMvtHi1JUtChfabrvCNkBqtwIQ2Rm4XTH9LPzY0Hrz9CTLElCTPdIMfryRY6l4XNw8MH
    pUeSiaU9hB+js6wtbQbwRRGrWFaHSSC+IexAHIjl5Mdt6OAcX94BLAtiq14HUpBxPYRBXz
    gs30JRRaG5NxHzy34G8ifMpcytBwsZ2csd8BMLmLv2yZ7iTVALq5k8LTvMjQ
X-ME-Proxy: <xmx:AYk0a6Ae8c2ubTeiVnuLWMju7-8-exHo3bi73suScCGoy7vvVO1zlA>
    <xmx:AYk0a6DpTJce_CpNNSThu0Wm9JYT1kqYMPIuPbo_2NtYEiP0_P3__A>
    <xmx:AYk0a17QPweJdAkuclTnSGvL5_N_jzJ6-YCQ85AcjV-eFW23Ake5Ug>
    <xmx:AYk0a23rvqGh9xoPUTs91kRKCK7YtVTQidYbnbUch3dw3d82xEyCXA>
    <xmx:Aok0a9xUlvHJMKkC7JL81sfjmPM5Q9mMXuScdhhvLHMh4Mic7cV8obJ->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:30:53 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Igor Velkov <iav@iav.lv>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on the RK3576
Date: Wed, 30 Dec 2026 17:30:29 +1300
Message-ID: <20261230043030.3150867-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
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

The IOMMU of the RK3576 video decoder needs a second bus clock,
ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
clocks, so make the third one optional.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
touches the same lines:
https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
I will rebase whichever of the two is applied later.

 .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..c8848650c5b0 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -42,14 +42,18 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Second bus clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_bak
 
   "#iommu-cells":
     const: 0
@@ -72,6 +76,20 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: rockchip,rk3576-iommu
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

