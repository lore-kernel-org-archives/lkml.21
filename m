Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331422;
	b=fQi5BPSjuhYHNxYMl0G9Y2Q+1LwNgQ6iVXLzmOOkXsm5yyNOGDafbdvdRsCgxZW+kaF1
	 yEiMUQdW+PcrgG003cVBznstVt6eBIGKe4dnpNCi+X1rbFN7L5z6g7yHp5sR+ow8KRrPH
	 C0UrnTFtQOkQQdM4G69BFZoaC9KraFJaqOaRfk2DVhecgHCx87uR9XYS5llRHsvxLRMWq
	 VpSwOsjW7wFRUQf4nLs2UnRuxzTXuacvc32ftfV4CcSb4Fz+k3wC5bcdqBuCZuUTGQ+/d
	 CYY4r3FoQWSUHct+jFqSk1Ezobwohm7J2vqpwUbb3dlp00lUUKyJ0mfYyJ4c9PXSELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
	b=esbv29C/ZO9oPKvh21N6cMciRNXaGcYZJVY5Qo0nD9bw3EkjA4dZMnLutZuLAk8ttx6e
	 oj7maL/BbjKvtksTBAvOSYDXAG5Kwn+Vhke5+dwk1U0yO6kv1SDTpixehKX8rAVcK4ulG
	 bUHskqH20v9BUfTinSr3MFOZqmBtYniRFcoqZyV2fLJhd9O5MZAULx6+5HcYoeIhaVBz+
	 rkBQ3J2FWPqf9oBuUlYsWVsgyFHOHKMHEA10fgqkO4XGqdP/UnrusV3OvSRg5K43rC77Z
	 +/W9Z1SMxChoZ8bzc9siHgI+GxXm7cClXKnshstX3iV8O0jiZNLHOVByNOEDqb5Hazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pZR9ct;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3C5606A6B0
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3C5606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pZR9ct
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so352627f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331418; x=1797936218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=r4pZR9ctdWJNkMqhwpUHJUr5DcE0XSRKvJ35bD98m/2GYfLZyjVJzPXuiSYzIZVt5A
         TUcr7XK6OnVQDACTYmm4WhNqgz46eSqfQYrTxeq1eBAGrvup+rpGrZlU2IO2tj96Ubyi
         Dl1OqCP0jUzQjEOWILlj+gN/X5O/IorEgcmX9Yi9z+dcjpIUZ+lX74s7b6xDIr2NQ0JB
         6FXmLaiI50gV/utc2WsH5iidhsaJzYtD3rCHsk+A0Fr2ucPtb0f8hJiIKnbrrpmgD9c3
         8gW0Y438CiPgGxCw6x69y9BjJCkz4ykrRHoQmaXqF8qqnQdumFlrMIZMYDxjcJxiQEzo
         fdaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331418; x=1797936218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=DVa82+EmRr0w3njDltdEPbzzwJG4HWH94ypZIVUCPbvmBP09CnV59LpndjmIKcBCNU
         mVZDM29dhEYFwlLj+Vib44KCMVKH8G2pJ4LEE8Vh7/9RJklRyh5oNw6qCOnFhhi6cmN/
         BZZz0PDZuY4MoIgObGSdXELxbiPPAFiX1++EILw0fT0MnORbJ/1SV2vwKvG7xk31hQH/
         UH2gAszot7OiTsWz1hb8bFDgGBB25uv+EtZp4wW3NVn4ZY7cbekMWrVhNmG375KImL0M
         oKscuw2JZ54lGu1dSQmFgtSSRcSB33+H6X95FQ43XnlQPEx/tt7JNP0P5IIvWnDtyofP
         3zvg==
X-Gm-Message-State: AB4q+uEpGdSM6qRjlRgq4/neTM3+z50EBD+emqX7yHcRWGm9oSUn90DP
	LHQeWwTFkrICCSNf/IDHO1+vfs0PGmr3MshnGGPJQXQ/4O2T80dxEI+eeIv6sa6o
X-Gm-Gg: AZFdTZd9/MSlJ6LKW35TwZ/KEgSYAAVBoJUOdmEPUZddiPk2FxJWvv/G7ZJurNgE2WV
	3wEF8pZdQk+/vQMeoMrlDMBmBcxeGzih93xsfBiHC4HtNLdB7ohGC64nT4KK9iwtplRyIexHWJG
	gn1ZyhCIYl7e5qSoxv257e0rGRQ6zj4ngo7W6ugU3myPVIhrWu4KCOMuFXDEkfm9+eeyuHVtPlR
	vNQRsgTasd0O0fgphdrPsYVd2LKcNI/CrfYunk3/ZNFFYMa75w/FAspSH5u4uMzYdOi3Dt7uDPM
	eT3+lIjbfmJtXHWF4GHNRnPtT0wOOlcuAYSP+QLxV+PbFofFlISnsIAOkrEYikfSLypMh0p0F4C
	eZCKl89PYKEpi1rYqlhUcBahFAmxAkL5/A72bqA9eyezUPsYKNGI4LyJMLrFCXYkiKZpXXVUYw/
	o5LzqMBQQJKo7MkLgAk5c4T8TgFQZLJlzBJKzg65XQQFkfg3Bg0pb4QqyhRpibxmQdk7zU/ydPx
	EEwbRBQr1SiPywt8UvPrG8lGIRlaarKzXTQygq5NOF2h0UqWNJh2AiqgOzFbiHhZJDuMY8csSNr
	z3U7O9kxIlyeNeRzG2qj8mQwj8vupEfSZfymwKQlgvRPNrHrbcYmKrx08v3CMKN/M1QKbNadD4s
	=
X-Received: by 2002:a05:6000:420e:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4e89fe2d036mr6357286f8f.37.1797331417872;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Date: Tue, 15 Dec 2026 11:43:23 +0100
Message-Id: <20261215104332.1959585-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 RK3568

The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
RK3588.  Add its compatible.

On RK3568 the NPU NOC bus-idle and power gating are controlled through the
system PMU rather than a dedicated register block, so add a rockchip,pmu
phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
sram-supply is required only on RK3588.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..fac807db6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -50,6 +51,13 @@ properties:
 
   npu-supply: true
 
+  rockchip,pmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
+      power gating are controlled through the PMU; this points to that
+      syscon so those registers can be reached.
+
   power-domains:
     maxItems: 1
 
@@ -75,7 +83,24 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      required:
+        - rockchip,pmu
 
 additionalProperties: false
 
-- 
2.39.5

