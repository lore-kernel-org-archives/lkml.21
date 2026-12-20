Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808392;
	b=MpwknnnQf/by+9pOSpKJ+BnJx4+/Q2KAdQns1olBOVPdq5rkB87ZlxWQraEKhy/QQb6x
	 bnR0dAu1eXOBjh7cVb/wjuWsNbP1j25y7HvnHkCg2m3iV1awOB9e4gAvGTe5wt408N4Ra
	 XFNnnt1VSLeKkWEgosyR8C9T4KXNk31q+Phd03l7MsD+6RcAElg9qd8OHrm9Bx9aZwAfI
	 bppfLQVx9LcNjiipMnE6WNa7+w7fHP5aO0ZdxBTT14dpHgiNbDOR82rKkBMTLucgbVWrQ
	 tC85mnJCj1Cl8tm21t1xG+gVAloek6+GgDuNxhPAFSuNsXl31rfltiY5u5aJk+iqAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=o8+5JICgZFl4ectnDwHbktJ1zVeOsdb5ziJz1L1aEDpjmTjFBi/2W0Fp+60BAQADMCgN
	 0i2oSDkIpaio3KPKurTgaSYlKRZvU49Th7QnPcrmMlCaLMzaBypKzt2J3h2ehWPQ0Hsnk
	 fSJWwjDJeueOpRGM1A3G7vhY2zN0E5dHRM7XzmRtSC0env0s/cHOCpZg8w+r5HY1KkQZn
	 GOqp9LhZ0chB9guRNG/T2ZTEV62Tj61H6e1t0j8q2hD4tfiBTgiQqnJvESQKg127G3a9z
	 07+0qxCVOfma87eB0eES4mtUnpma1n/QB74WEPVHVC8OEHAeah62eizkccpobsjvxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG3rEK+Q;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B063606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B063606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG3rEK+Q
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so274181f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=qG3rEK+QKX6YewfFdR3hB1Pcd+V7Vkjs1zqL4v3PFZWsl7FuPIW+/zceY7hP0BP/Pb
         BoqgGgr+kNQukaulu+gOx4UyxpbS3g9s0ah2p4zWNlsVDNrQIjSCY74ulBa/mn7jzMlk
         0TFRNvbxAkfMhpBgnrUq0SnlCL1CCXIVxpZ2kbHlAazbQMpQqNXWFFiMHPivxmTaTXml
         lnsJaDgTOx8P0KaqIDiP8tq2duuDQPHnMuoTiyS2ko8UqGyXlgdeJz9IaIHJVcfsYO/w
         tgfKo0tncUVxBGsXKXIFbAr6Oejqtp31N0HPuH/ymfdoybWITnFk/QD0nh7E8XwIqghx
         xFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=IbnMu1FiT9QyM/P/0CG8HS87yCaBXQLdBZxwDOy7SA9pfO05g9TiorkLZXr8lRAujA
         GTmNM82a6rOdG7Xp9w94r7v2/L29ZmJL8LHz4S9ckG3eCrAcxBfkydWrxKPK0lUh8iIk
         1uPd9K/ZaFzkBQMUI5DDwpwP30FjVYgFxk1oF8QsIpT9j1F7loqoi8ZowZTvpdGBvNM4
         epil+xEfp6EZb6LjLGQ+3BckJVztYsPTkhwF3bmslLFWbisNcClAqI7xukimFL7nVaj5
         Dk/NDbynoJsdTyr8vEOJl9KusPj+a5wX51/2lkDtQRxhRHXdJhpEDWT8VEsvB86uDat0
         ErKA==
X-Gm-Message-State: AB4q+uFA2xbSBV511MlWa9n7c+lxMEkVuagYlm2M8DlzWXs241Mn2aoY
	nIqgrTsrwnsf5UG//c0ODVD74EjspMtfL8rB2H6hJnV8G92eV69/+q8dgDbSdr/3
X-Gm-Gg: AZFdTZdnyld0W2NGPUI/N1WaYgfWeHC4FgIswTOK5gD4F0dPBqW+EzXx/8b3kX/9BMl
	6El0JuAIkjRmR+SsFjM0pcxJvjOifhAj9EkyvSBxIu0H2nVOyPVO+7uo3YZcR7I+arD+67wCUyx
	CDMVU+hAVruEk/X46XNM0IxShqom1z1cSB0G+ATYY/abg0DIhGjZ0yx1mgjruJc5I0sYhGXwdjt
	lfSUCjctdBfGopdzKtYWuwebykoST1BcrbySce1QxI1BQ3t/vFYf6i+iGaNo4EbOoU8+REIoQMT
	OpKaHsAh4qShYTgJdIlWRJQqUtbbEEPH6giAWQ4k0lO5nI3aMLtQ90zfx3ffMGeL12n2Pjtrbkz
	fnsNLHWGkdH0c4Wj6q/nCVebNgp+Hexi0ycwg3LsErpr4MaxrANA2ltktsFLXLivyrXreFnEYay
	Du+MA1GWmY52VJzbF7eCkrEZIMAfVfypzBs+roYuXVUVm5yDJ13AwUJO1+zvZM5eCndBgR/rmIT
	14kdHuYsXqeTtr7xSoUva95hU6wYJZgJkqDjfApr2/DEBE8NEgmmz8WLH4syOw9/JWD0595Ok+G
	LQmLN0HN0hZr6+CE583wYBUSx7pIFsaoUgkMGYAC6svymj9LokrYIj38p5nNYT0yEpB6amwNy5H
	bjCEto2AcW3RQJdbKMld4ftoYXMFEeSNF9Zrsx6lLJx2ptg==
X-Received: by 2002:a05:6000:4519:10b0:4ef:83b3:fc0f with SMTP id ffacd0b85a97d-4ef83b401e6mr4271165f8f.47.1797808390545;
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 00:12:56 +0100
Message-Id: <20261220231308.40951-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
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
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

