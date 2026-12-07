Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662569;
	b=XmcBb6J7rJP94GAR4DN0KtEcR+b2ruWwCpCJDZhYlBsZ1mjbILf8OPur8g5k5z+1ObA6
	 SNe8HHcSAOd4hnS+F44zozHv4OFF0ULsGPPIlCr9dJjEaHMT0sVGhpZyDSniqFCX3S1mA
	 ataAHg+Y4iePEuUh+Lo6CzMOlnOezaX5MUNtlE3gVC/lPNcUnKpQgfulxoWR/d5AUDz8O
	 c/LIrRfUSwxUnHXiVVNzrKRgrNWvaqV8uaDGYOHSCsbkVpI0l6DSdSU0EWrlFHXGLRH4R
	 MvJvSay+Sv9YGsg+3YlmV57wS+qn9/uQyvn02gOReMJKKrCHgsDf/68FlgqOz/J3AXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
	b=deTK6PsTav5lVKjHq89wxzocGFWl76FPlWwsKmEb5H8KuAJpIoSS7/lQ0QigDCb3I+Ak
	 MlTQA0wUZntolXUs8b+RLY8dQ0VeFYPgcWbVI2bVXl8qubISYcwTDDd0wpW+pC2lPKkv8
	 LeLLkPyd6w5PL7Xg2LAcoKxrOJ13BfG1sAWmH4d42Jiuzd1hSzYrbgTqeH9/6O5vtFyMF
	 Nio00DB6q1jKTRj/RsenGeIU9RgaYtOi8QbwfhOyW4yiXwoe5nvnWGFp5jiiPlojooBTR
	 a1aGZT0HL0XiE3OD1z1pKSk47ZKQQUNVd7mn9onq0Kxc5w0fHF5hDRpHmBufP5JLhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96246606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96246606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24330335e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=cOIClGZfzjeP9Bhf+/688WQfTCO5cBX5JNLeA2c7pzH9iZMk0zLWJ0HkhS4Xtj72Zd
         63JrMWPT+5MwXISLc4OiXBMt/wJ0enUNO5z0bGyohVHzneqpT1qNbjpuwnzRYoqj+khm
         86zdI4C4N7LhVVnOue0XRQwWkl1m0UQ4y4mAR+gvgBry+1hgNxD7X/n4np5BPjg/Zjsl
         fNQUK/ZO9ZwWoM8pNFt8sMZf2Uaj3TrZjNi6sr/pJRB4xzUSPCOhBs1t87XQTEbisiUY
         oUXRNCuWv860lyXkai7/+AsLT1BswY+xSGNoBu0VszGJH0OhyDGpCQV5mvWfAuV8CCBN
         PMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=PIoj4FmvGjkUZu9HrsWDeSWisHU1nQolrkYI81BXpqVNdxrp85QCl7uMCy3I/eNLJO
         XNpFlQdYUWnO3ddE0U9TQhw7btpeYKG1QNZxYgkIx+vRgYyynJc0ecvS5ngOZWeR6w3w
         aHSVWSHEeELQ5xMZTjwSfgl5hgcoJHSWQ4mM9u61GPGusOsR7jR3n7JEMFX/lNrcQC/m
         w8/bWikiFZlMBMTJECQihI3nNaFMTVboJBz0MpCw8I8FV6ZOrhxRPuwYF9GQZZgMKu0h
         fjrrqQrFc4LjVeWQx9SG7nZ/NNUcPSau450Nk3Rc2MSTkLLpqu0nz1tcsH4HnBSZ7TEP
         cMyg==
X-Forwarded-Encrypted: i=1; AL+hErFykywq7IiU1dEg/3YP/MQcS8ghHhH4t7XwzRaQ3Er9VnqLY/IEgX62EEuzJbqWQChh0QVFU3ePC7BA6Bg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5Ka0Z5j9OjJW2Ou6gcMlXW/6/C19eGCEGlyOFQJCCxtAx5+pm
	0BNnBuC2vkqe30YMrGG1zycLa/+87fJ/kZLh+XVAczSWwuNTQbYZhbRv
X-Gm-Gg: AZFdTZdzRMMzaLXEZRIZ0lEScD7lHiOgxZz4cF7+4ooCTgtIEQmzEC4K2eZqWfy/ktW
	5JIaha0P7SSYE94PzrjwLwMGfX6zau2dbsffv0X030CcD9C3oSh6gcdeWIsxLU6tuXv3PtsnJzk
	6gtCTwKStqevpaCrNFMfsFX+MVnnOzKxMFfa5SCgKNM77YC227pX4EDD91Fj4oJxCDt9UzTfrCE
	z4E4tvZHoDYETAM1Vq2dEvaGGRZ6T74w1nHFPh5cg0TWS0LBg+hIsk0Ei+V6+ONxOOZ9RQjYWx9
	tl5Skb1AxmhpVpAsBTxWwWhYZBMW6k8Bqi7UwTtl8uSqMROAdc/DhQBAY08sj97Khq6Yl+Rwov4
	eMmsP8PUte6vnKHBNWbaepV+J7jL/MOOvNflDaXoB5QfJBnkhuCIIBTvbEP2uhQsvGr+dCM5LNr
	uTeavuTQsvNrkGpz+14yiF+/09QZlXHy4bbPh0qdfTWRYHktqfmzSSH1Yqu6aDQLzR2M/07QC3D
	eD9XRpiYapnoXnQvHRqmeTZfWBn+vrxKcTk2wnDe30pB6IthZdDMPD2J0n1+J++bEyuIjuyxPFF
	PVZhHRQ/Y+a1chN84eDMcFG/9K6/7711BvsBviNCacOmY0N6Ftsy2mFoQdmy1w8HtyxL9ZIB6Ap
	Qhho5k3tZZyqnAQAtfg==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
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
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1

