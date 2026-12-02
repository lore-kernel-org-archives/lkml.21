Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245959;
	b=ashi2DjYTPVOWuWybyn6XUxmN1vS7stumk1YU8zrmSMuuGVoOlBed4ZG3BEUnuzCCiDc
	 DyjWPm7LECg2By13FEJedWYYU4gwGlw43tightGarC1k0rxIQpXzGAGuKrGoMwk7ex0/F
	 4YmO1BavMAdcK2ESUgbrhVwsGNNm8N+Z8lZeWtNo3G6At20GF8hJKYh/kT4oscSVeH+UO
	 U9JnGAyetapZPVhlUJG2/R9u3gk7nOLzZF3C+UHMTa2mZjmcSfx34CmkvhWQfPbdh3VYR
	 NLJz4Yw76BiRhI1saM4cfzwAP1fdPMG0zIJr6XlSzGijMAoKCCIiHVVBaPzmVG/mN/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
	b=NDSd/85LFA9eYw0JBP6svNz8l1BNIUdhUhJ9LWsHeva0BDS35Qq2vyEwvlGs7GZrcjKA
	 6aKs7CEUwfmRCNcMf9gtsfGfMO+kdt6SzkNRoYLRGbh5IgOrg5uzcG0jmtpuAkPKYsdRi
	 A66+RWCpfRr5FZM5caGCL0G5B+jWE62VwApKuDZGBQgdwXgYQvVSfPeR8Qn/VdHcipm+x
	 kgUyboxIDcm+zYM8yh1JNApIbA9AhccAuznmaIhRDEa0YNb4KMah/Lg5Zmxk+jQy1CqQh
	 3xC1gP0HyTmAF/mDmjllc/IffXkOn2vdTujoDNZ1LC63i9SjTt/UzEjaGp/HgDJe6+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HShVGv0Z;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC50606A688
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC50606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HShVGv0Z
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so113255475e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245957; x=1796850757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=HShVGv0ZAi66wsXXABlLG0Zz+MOA5zq41a+lOCXc8k4laVhRHzZHdPLYi2D2wMoLoA
         fF856R6FqxRv8Hu368AtajLAavvZBaSFKx1roMmW5BdAugW4uhzCKzGR/Cc99MVeClNW
         B86Yd0xv3BaFtIP2GTffQ0ByZ4+UNvtVBYEROhwiKg1i1aIp3bHMsQPpo3W6HUGH8Q3K
         6GfpFV14jGxZofzVNfS9UQrpeaupGiZtwZn7nX+YzNNcykDg5X0YMoE0ziX81LrdAruQ
         Dy4vSJZHDZvCfiA1VWca6u8SRfdy3HVXzSk5tqPn+No2WYFK0Bqd6b7TbX1mshTq5W6g
         aDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245957; x=1796850757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=C9iv08yTCuvl5Yj2yYjmEX8kg13VcWq+UKgsw3zWrOd6CtEkSEG/q7WX15euV92gkA
         Swd+ZL825cZwrhJl+KxRdQz5hfI3C74VAROQn9S5CpsHECJWLQklP/uzkH0OJZQ1Uq4o
         38yxZLU8ddy2z40qNVADLsHQD0xNb4ZABU1yByHqra7FmZMzLdszasdaIJBtyd0UmyB8
         n8p8HsnyJXjJ1k8oVxeY/scrRKHZVJaCK9AspomCQ77tsrQByo+dGBYbrntwmsePZJ80
         f653VfrPkRFh0v2pgUOArle76+Ylun09jBzaeWRmehvTus1qe33UyOTEs0v9aXUEuk86
         2vWg==
X-Forwarded-Encrypted: i=1; AL+hErGB3JHY4AsLR/YK7muhSSB7nZGDa+AlGiG4l5DIfJb816J55GVttRbo4peVkwqh75OliVS+p8z8fxJdlDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uiB+sUwpaxh9r/HFKzcyD9EWXEzOfPnMggXU036sP7y3qtSKs
	jcPOB+yFkbBuK1K5jVU9mj8RE7UJtCldbroozhcWX5uw621Y9H+Y79ur
X-Gm-Gg: AZFdTZctsFa5F3ng7G5n7YIfXlt50V1ouz2sFcyHyAMzrt/TUqGM6gCwB2PfzFw49wF
	5nPBSAdT3uI0xUi0q3Q45w6NpnsbAe1jflkMGM3jTVd0PGUCwZs2uZr7YxI1bLrBWSgScalxdKg
	tBgoYht3HJUROXBHN3vrw1/Nc7ieWUc4Bc9A0ZPpcI+yKvkPAi+H5viSCoRy6SPlfBTLuf60j3h
	KQkXCwR1wagk4Axq3s+VuF1fvMK/EAnzeg9PJOrg0zGuWJpB7nDf3bZD1eky9jAjatQTHgKBllv
	IYjdprfqkA0aeFmtPe0lx01k4zD+bvtiNeQOS76GE+k6wT4h+Rg6DuwywAMJD+oKLQa0rls1G/4
	jCNY3ks8XeW0rNvVeil8aT4ImiLv0NEhlTljIW+XSrGIyOdepdBnJyr7W3XhLqMyZbFTyRg9sP6
	VMh14cKHe341xIVDBKTH5l1H/RbGmq0o7xnPGO8uPXHJ+6lwaClAZdOyCQzBERhL5PWPxZrO+vm
	20v7kuMesChmxR1supq9domc8YYkxlXM96vsvkCchzKTnwJ7O6b5YwK94G5JhXHHw/ButQ3E3/v
	QVRe05ljmTVD0fVSqSQsjGK58jDuFvySrirevwWCvUD9p7/RtmCMZ3s3MQtIT9ayirszFcVuK2N
	R40XrkLIsi0wybKJnm7F3q5c4UcIf5LxefBRKmEB5+QN9GT/JHX3I94gNFC4ozGcBLS77YEj5DM
	h6rt8kIkjb6O8H
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr816202805e9.31.1796245957139;
        Wed, 02 Dec 2026 13:12:37 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 2/3] dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:32 +0100
Message-ID: <20261202211233.3024959-3-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
ILI9881C. The panel module part number is not known; name it after the
device, as other handheld panels are.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1..2f4f462433d8 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -21,6 +21,7 @@ properties:
           - bestar,bsd1218-a101kl68
           - dcltek,dt300249
           - feixin,k101-im2byl02
+          - gpd,xd-panel
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
-- 
2.43.0

