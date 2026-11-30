Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038953;
	b=iTBnXkZD9SkmvFBAU6Sbv6jZlTqwO7la286Cblyk+83qsm8Vrk84E7j6qYw72ydAGAUC
	 aTRhWnXZTDzOp3ZXHNkZRxY6ZMDL9SMDqsVDDPbPM0o9GjMS0rccGrybRYoCIuA64PvXl
	 JXmorCpFGfosbgiEWREEGXZHZwXWBzp5xG5VEbWpOnv3cZHTzI9qJTNfux9xVcXQmnxe2
	 fddmxWcEGUrGDzlLt5w1lOGsjVSCtDb3NSsCOUpGdb5Ui81Sg7/IKa1Z2aMMTnU36JTqo
	 CwgxcSH8iupUEQRYzHr0V706ZUZFnpcPOibRvce66OcD0LfIIiA787C8gm5aVeoTDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
	b=wv6bqG3kIKIuMQa0TjT84LOgCpywSqC+54QqVDYrzknu4Pz5EULfXq0d3ItdgeDfASP+
	 9y/vA/D5EiM6Ajtf0D7ncf9mvyCH1wUQXVsxoqBsO9/BqhPokD3oop7X8uZ1njTDi/rUw
	 IBe7AQp9ZsoTuL3Me+FR1qqfzpbbvZFC/xZ5Nv+abqNE/uC0QSlEi2EuZUO6nsx3ICmKo
	 eB95QY0//u40jgVVl2ys6ul9W3rqZOFyYaSCe2H+nf6r2ZArnXxgGxk9OkEFdgEFVBWoy
	 gGqAgsLcFfIwL1Mrgrm02U3GVn4kpDzAnygt19a/4C4xuZCa2ffqUxh+7WxNFeQKaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2XD/TMo";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD09D60A2619
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD09D60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2XD/TMo
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4395d31228so1784042866b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038951; x=1796643751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=f2XD/TMoQBpoaZJyn7NnPTpuCw4WnyM9/Dg40TA6+GNtmeeqqvo5dvKinAce79zZS+
         o8f2XFMo8v56IcJ8YXeOE3MPr7vlWGs4dVDCYtPA+tJeoA7SOG5ROrqPLwC0reFKrPKn
         nKsXHpV0v6Koj4262RiphU7chI9SUSRVlEysarl6gnFoDCZcUvQKGkStu74baLoAfrqr
         Cks/Rvb1aDEIrhoeMyKcLJxfZipbFUcw/wwwjZUy0HhJGjjAIjIdUUPqKfrRj1jv/89/
         C11YlOkuNSAaoYeVbD9H0kk9xyvY4uSSoNDxxqLCVtRfHH3sYRG7fnCmd3NM5zfwREX9
         i7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038951; x=1796643751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=xCnoO311GrAIFJA40rO2FwCIHxPgoGrbZ/ksxnZuo8KQf1spE/9TBO/Dsu/k9rFtS7
         hp2i/H8F5Uky3vXGfKIT1EqScNbo7UhoqyfopfdGuBPDyMnRZciKDafvtyrWlltOjDUF
         C3VUtARDFQnmXcEQ5kQ16CeQM9oa00kRRPjNTM97OJCTsvJY1SOy2pphJCdSrjh1D21h
         l30hPszUJ2EFuoeUBecG/bi8YOJcUz0vF4yFthyeHlnnADcajve93w2Q9ra80OpomGbI
         3xumdCMihwA1YhAIf5JC24cgGjQmKchST5WgMRYQxou3OT1lSugiJMQ48IJjXiL3E9to
         4kcQ==
X-Forwarded-Encrypted: i=1; AL+hErEpTWNBsxDHJzN/0dZGLIqfaI9MQQ9MPABucIchrl13rg2gBNt09o6k6drN7KB5ml20SDke9xh5uMVHpo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BIcpeUm3Fv8JJ3nsuljoYuMWg2FzjVWKnMn687HmChZbR1+eZ
	9v3nC3EfGlMDwi3Ry6b2NLnzI+ZkwFDSFx0bi3epey3fGER5hniGhmlV
X-Gm-Gg: AZFdTZemzEuFjVvN+o2HRWHWvsDP8ujKqFh8bA5o4E1xkOmtAk3QWEJmNLkIU9cZiKT
	Y7ei96vKVkKwCldwlcY146CzJYpc8M1u7S9iAzM98U+SWlRDM+ydAPsJrGt1M3Avx5SVngHxWIB
	Y+UrB4qe3seHLHISWYGI8J2+U/rO9nYNwUou7cHTYgaPBlt5jg1TGAx2YFj62Ti+DgwPa50uW1h
	19hfUF9IUIRGraNsfDjusyQNoFEnkvVV6dkycNN5XQXZRb+n6QK8iZ79REyyygBf56+Y+DqwsXp
	rjwC75Vd23gsbZH0RMFz38xTQXYnqSU/Xjm59BlQPG3yda1pP9p6dMG9/8KN7z4SdvTYrc3aQYX
	YcP+mZex1ohL5t6gf/jMmYlPOm1jgN8ddHYkJjyZXcjwco8k1a5Uxeu8ziaYLH5aIPyPxXqcLcr
	WDisz7AeGqBjyHKSogcqWFMOVKGbIKBcDTBhY9jUrxzwVtzkvF7lJKKPWtjfPdfp9UsS/j/zUst
	stCtng7glo5096fmnvjh0lfDOdpXP9CPH4YcIbX4bAMij6Q0Wfwubm0OXKORC64lmDViF/1ukIw
	dX0gl6IRd0h07Tk/fQE7dSyF3yWmEZJtQSQsfAfn10zTc+e2mlKhoYXizaxV0V75+EreID5tkhR
	1kvgwROGrZA==
X-Received: by 2002:a17:906:365a:b0:c46:50c6:f737 with SMTP id a640c23a62f3a-c513a88d971mr2121266466b.31.1796038951192;
        Mon, 30 Nov 2026 03:42:31 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:30 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 10/13] dt-bindings: display: tegra: Document nvidia,contiguous-rgb-pins property
Date: Mon, 30 Nov 2026 13:41:51 +0200
Message-ID: <20261130114155.72920-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Document nvidia,contiguous-rgb-pins, which describes the type of panel
wiring used for RGB.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 69be95afd5627..4d14fae3d606a 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -127,6 +127,18 @@ allOf:
               $ref: /schemas/types.yaml#/definitions/phandle
               description: phandle of a display panel
 
+            nvidia,contiguous-rgb-pins:
+              type: boolean
+              description: |
+                Type of panel wiring used on the board.
+
+                Default is MSB, which corresponds to:
+                LD[23:0] = {R[1:0], G[1:0], B[1:0],
+                            R[7:2], G[7:2], B[7:2]}
+
+                If the property is set, corresponds to LSB:
+                LD[23:0] = {R[7:0], G[7:0], B[7:0]}
+
   - if:
       properties:
         compatible:
-- 
2.53.0

