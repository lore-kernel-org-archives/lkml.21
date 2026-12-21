Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865984;
	b=MmTZC02lab0IOf6XVgMvD8eTieyayHEk5KfNZShMXTr6QFvBNxBh57GBod2SBqySABsH
	 bX/ZO+btq214H8DSnPeIxBJSpbWIFXxW44WJOX1xMBA1RYjf8eZz7o83XsywVcXy+0t5f
	 3JGpiO0h+W3y2NpSxJNuejsWyK6xgeiCVuN9G3HFQPhu/K+NXWpuGEiwKX702wkUvX8L3
	 +uwLZIeu9QN9Nlfxlo91mjMCqZB0lgnTAGNY/LAUP3dR1U31uKRUd4OUe1m5OUfO/EVi7
	 epSRtB8X89zurqFO9NRbpKVJIsmDA3FVKzumbzd4aMLpEz3Nq6o2sK267Q5LAyi/+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
	b=DxwhVfiayiTNNWNCCOdNJ3DPZEoclqEVnxfsJuEntJ/d8HBNAjYoEABKxBwtIZzCT9BZ
	 SaqPHN0IX59arl7hIapurZxt3kVYowSSRhsDWknZ7xCL6SPb2dnuJxG0Os/WSAa04f1gA
	 n9nm36N9nP5jhzWiOUUJoopAOEztTrLIEVQWcYJvktq9I6AJJAKbFPXVu9cx6DStPRytC
	 Ua8tgJco3GdDruvkc3fDVs8QWqt1UFXy7ScXaepQ+aUK0x2fjWjKuwx5+z5SxoUCZl/17
	 MLP4NvPJRMKKVDgB9O8s6JQ5IezBLARq2QlKXDePRMPgW1h+P6UQwdOQmsp43twzi9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzKA5wis;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69303606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69303606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzKA5wis
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso3481230a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865984; x=1798470784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=uzKA5wiswMReO4Yjc0ryI5mKyWmrcudGrStPaoeYCr/AP6ebwH2ljf08nuhKOHL0wF
         KJ2vr7MIrOeDLTlFG8zuTljbVwcx/5sVkp1nUdtUij/MEF69jzvB5UToXoV5tezWe4bS
         hjyegFs8FTOf2iQ4V9AJiluO7d2Gs266rnsUj8GslLfP8Kxhlz6776RA6ug+46l3SMXq
         RGape9IkLqY/IbqmzSN/KldggEPLdFfs9Z0JwTL2VhiK+1HWutoA4xT+WJjVk/oynFVr
         QVuwxx9Y4tUmDCPHiLi3jxaI8pptzl5kRr8Nd703qJV0B4rYjh/N498cbm3KN3ySvl4p
         SYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865984; x=1798470784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=V4a6yTCSHyY5711T+VECJY27NzCqHNA899uqcJvPdBudHOSlja9NwcX02m9ewbtpG3
         qTtmBXzijE5Z1EKii8KAYWEHJL8EOFgo8/XjTwk568211MfOlbmKF0U4gDZVBCt+M+x1
         12lzRS7XTpI5w39qCMx4XXbPLYcDzIkdv6krBmpSGqsDzkuBCzEwQty1u20VfNGIOBQ5
         bUSswOfvk/DbLiAhSDaR/N9oEDxjsYOlwXkKUidcFk848H0Dv9aASJV/m2Df3fiP6N5x
         c/ksIVWghVmCaCJg+mvyzHRhxFBfSD2gK5XGGQ91JCqtuBGf3oDPMLJL24Ao9SikHPHy
         AJ/Q==
X-Forwarded-Encrypted: i=1; AL+hErFPDHNDYRfwb/H96ac4tCWPIo1GMNg7OgCRvIYvGugRS9ijadObfFCGH+H6TVHzcxAEftP+eOjm3ZgXX78=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr7PddM56OkkrCG8U3VvYjW27BEBXNsceop0I8haAWV+6bs9Sa
	+TxkuWSVokd0kGQ2X5Ddfgu3KDkAeRtDn3UtQZYMXMLChv9s/1nupdbI
X-Gm-Gg: AZFdTZcWuJz7AcLfaD86/oofQfdH25Kf2QgzTHs2s9G2AkTgin8Jj3Uz6Z/jOYRuW4n
	5Uyq97vg13vZbyPjV/T0rOZAquDpkXIl+e3tCUyWUtZ/IZ2SGLLzQPjphYjWbEcYt02haRJJA7q
	Ue7MKIg478iBKeMoymUdX9JMrnTEQ3EkyJaVP1Z05Y8znju4OIgki7TxkiqNg1KbwIHwl8CF0D+
	7O6EMW7/R88uISXvqK289Yyg6cQZnVKck53Q5Y6/31ZptKNQ9QbgGshTEI4LhRXdJYc+8SYp+5y
	n1Mm/Zk2FYUcce4vHpO8KEZZLSNmiTpQWBfLwO6KqUqJCU3w4TaYNcZ/tbtuCVnKADJyhJxB8CQ
	kFF888q5NbvMGEm1HjDWBC9Ie+EWsjdsFNPSlxZ+TbbTawwo4qWyYBUnuEvzgTCRTBmHaExZs4e
	+TjuS6E6o5ITVwaEb+zPzEXBKU6z10MyH5pIOhJIwW6XIGjc/th8+MPyI7rHRWuUJ0sMZSeLnvN
	5lxgzszm27YMJG43aIPAIARPZYXhyiG6CKesJyp2bqRm2H13gcNtQIrVLHRHHkBmpHKO0ZEONny
	8ikHc0rxbkGW/eoLd2FtcQiFtiN9RmUsGqITTbBtcQX0Ea4SrY1In/MqVhnQEEWb0330m93s8EI
	e/+zT4Gz/lNAsTNE63y5WsEHPRD9ZWhekzjZV/4myARYHtclzxpIB37xG0gWkgyS/PUAadqB6EX
	dmF9I=
X-Received: by 2002:a17:90b:4cca:b0:3bb:71fd:ccf7 with SMTP id 98e67ed59e1d1-3bb71fdd1a3mr3463579a91.12.1797865983648;
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:46 +0800
Message-ID: <20261221151247.245950-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
