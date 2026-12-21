Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854241;
	b=vqSmDEulnUQQOZ0fzfGFXboBGe8FXeMpfwaRKc/JlKYhgKA2iMMeTSRq7DUhjWyl94Hi
	 NbIuDUpOWLnehGV0LaHwL2p/asqBopewe/IBeOj2wDXtGB3UPV+asFziHtjixvZD7qicD
	 R5+O4hsI5P2YxqoNGlWzuNz+++RABJRhjgt19o22jtL5b8OlS3hOV02j9SuzgYa0HPeNd
	 BL20T6awOoGuH7rO99sExKROHFERN9PjpKuops20XKdHOoPUtE3FLAaSFfb3e4NpYypo1
	 5Lb/F3579y6bnnS4dxXHMU/nu6wQBrdMc0mTWzdxB3m49NK3pYA3+DwJRL+m8xz10tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
	b=OWNZymXzCApYNpkkcWWVVYTqFvWYBdQL3HOdqxxTwY6tQ0ty52velfB0e42szrmcOqlz
	 3sbFMPf/RODn5we6oI73Wz2VjXXTJ03zXKSWnNpVtKHuotOiftN5KN63AIKJrtUfFZO9I
	 hiezX8Lfe7OpU9SEcszvPS7RlUExWuuj6LzHw3ic71bSrEfNNorvV+ZiNdeis8ILbNrje
	 d+O144SveQh+tX9OPbqGJEsJEctoFTbK+6IWRVSPnVUnDt+rgV7Ii5Ol51tPykHKmBoLg
	 svqmDK53Z93w+Uj1eEnsdYzol7QcVjepnwFnI6tS/AlmQl1Ww3ObMCFv3y6fcr8pC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDA161QW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E035606A6B1
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E035606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDA161QW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so36005565e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854239; x=1798459039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=PDA161QWUKo6g4qSQtXjC0ZlFssKYTSEyKr7SYOUeJ1V1+LNKZpr1qLszO2mmjdkdI
         Z1AdSIgZ3o4Bs/CPSGSFRhpxZe13YFT68OqjuF6txP7LH5SyA76ymN9stH/XUEIsolnr
         2SQDwB4SWGSsJxV3y+KQMFIsmltyxzsmxl2qHnRCPR3LUSktdUxytnYreg+fZOo7tt99
         wsLyL/hmg2+LHNFkl2lJ/jGkvsVTgxks87sOfnTIiySa+eaekUNNmPSvkZuVa+mOjZnL
         Zn5gdDFwEBKxSqUsMcTQBZNOdJwBiznjmg729pbpnVK01hHmT7qjpCayE2NIA/mDpuEc
         cq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854239; x=1798459039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=nCDUnC6bFIFWm7EWJqK2eguqt9e3M0cA47oOkY6QHKJCgu3tqLlDgbIl40Rya/kNhq
         +LR7bTFT6xoM2RVM9IKuA8eSiWcw2vh2+t818yRQ7+IKxQAa97MmNvNHDGN7q9qt6Yjn
         FTIajpXhV23Jo2LGK6pNnEb0zcjg+0gVvKfuwPk3YnbaYjBFOVZi6rrv4A4AFBQGzka+
         asL2T438ECCGmCepwfTljbp46r5tme1kBABW+J2+Kr9LK5LQsISr6nIIdKqNhnAdoCih
         x1i/847k+7mCye3OPymOqmkVmU0I5D5HccOUCKClxj3ybQdMWhEnTAjEc0YIwKqmkQGx
         7Npw==
X-Gm-Message-State: AB4q+uFihEK/R7j/aCrKmLoRRm/l0OC/j+2Qg908swPkVRQyWIUYlkAw
	J6VVa2DTpubPUXdKpwk/JbSTZkXc6SBi4RZy7JAmyJsc1sGmCDda+zuILnOhbjjc
X-Gm-Gg: AZFdTZc6rNt5pucwHcJcYatYwF2cj8YzqrvHB7FXhCczcyhJLhsD3LRJpmgm9XXtSNr
	fnAMjyTwy3rU3hAaVoWAZhQWPM/rdlKM8mRoV0BX3SkEf8E12ryipGyFVs4QzbIkPvjX+OngNvE
	KltMwOQIpqQKUFZfYz1gZ3I8jHJP/CpdVlyegEDK7ImVc1H92ke+U1kv0m8y5GimNCeYuh/1VM/
	3wb8zwxfFHRD/fOUrhlTsjp2AJyfCoY5wf41KkaMQzoi5snMX1NcAhW7E+T5gaybAUyJ+2evXbE
	keHPL1N2D5ZXhRViOWDXDHkiE+mx037ewL8GM2iCduUSDqFB3sZaT/m9hMXBKpaTh8MJnrAwqos
	QqyXl/2/OQkBig0FSVdO9lYO5ZzdfoRvDzvGEExSPUBVPOzNxZPuK58qQ95hli3gem1bsZk9gyz
	FaKpAjLKDR2DhIdEv2i+ruBf4v1epy4XncKqtJ6X2FFvc06/QKlIE1o+HY1v9773k0JZ0dI5y9k
	If4j2GHQY5AJGaAVzjsRg55NtUDWMH7kjXXpR73mukESVdftXMmY+KdixoMNwxfsxI+rYLerFdh
	3zvSE6VTUO0Y8iSozz5NPyNjz4dTC3/b3Ea9UWOnpYLyHxahPzR8KU94WWQm8bjYpTJNpii5Qm1
	4n9SbvopW7MOxuAMlUf+pUlWy4LDri8XoeO34qEn8cQ==
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr120999765e9.1.1797854239457;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 12:57:13 +0100
Message-Id: <20261221115714.99826-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5

