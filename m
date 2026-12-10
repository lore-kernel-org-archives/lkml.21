Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=ZLCsKBo2X1TmgadqwXUsa9i/INjYh4mHW9AJ5fer7sW25+kr9FWkJemH/Iv8TVBOQZVR
	 fNzuj9U1ch6D6INB887w8zQag8TWMyJBUisRTyqoivkrqCdXxo9mcNl+eMhhGqbjH7HZJ
	 aYCONzsNhV+bx0nfWbRcu1lCtXT/hj1lTNSVMpubXUlC2119MqKmTZEyD/0PyWnejyhS3
	 dy+oBGexuEzEAPPLtzPwfHn5yUjWeKhs/YRlC3IVELZAR5cb8yh7SJNNWrcBVqyJmnLs+
	 05VomuOFk9RYxfv2HWB2KFMxR5k5LSi4Op97WYa9df6vD+gqxI8mXo+e28mFCpzTeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=R18jD/WjZ/hRTrlunk8lEZ/ArifsXkDEl163I7NZr92X1xdcEPnwt66SqZbJ9HMZQ3Hw
	 LUNYy0OkQHjmpQS9dX8L0Twfmd9JwzDJGrfTf5m4Sy2VBrq27qsEpktcOndg2ME5RKLXs
	 37OJOWJMJIq50mzxpB/oKR4qz6i74US7exqBwjFZtD/cJJa5MiO+Tsh+2uF5YKjKL1U0T
	 Gnr32sxnk2DZq9JGO5fs4jlL5uJlE5Kwcj0jdPkoBiVTE1QERogArgezN68ZdjUR6IagX
	 f2UPe1V1suZqaHVWhTZy8m1ojEf4VeKlT3DQFV+lJtOS9juM1NHw2BS0Ptdr2ZnNPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B17606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B17606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6827835e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=hEeiUApEoUafHMPDVbz6nwsq4lXVKy4tMuoQ7tDW/oenuIQWETqWeTmWoau/LjTt0b
         wd/wq+MEWvViEAgFl4K80mHyKM7fdOLYJO9gWdm05UR7ILePSeA1zh8KpxSHNYymb1Zt
         MoCT+uBCl0lSKXtWpyWhpOyo5HjX1JB4vH3h+AufsGReO9dRIETyU70nb8Vq819s/lcw
         ECTAahFAQjUfKjolsZGLsZDeAohHGkFbESJ9y+/V2uqqo3zjIm4FCKcV0ng6hKISVyS3
         YtvnWHQALtiIftwkuKUnMwVAXolyUp4WaH1Rv8EKoUYGH5tMhCQLR8xuRzlKjjI4WiBh
         Oenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=tW/jdWroUjnswP7kltquS7ZF7eqUwL0mJlRXt6u9IdBScM3qCxnbP163PXM4QOFleG
         28hLsX/+a2qVukxqrVZIwB1jQtTBGRyNG4EYXoibFv6WL2W4gpa4HnatAUSUMXhUeyYl
         AKRI0wldRxL3y/OX6jekQj7DNhJRxBO+LzsqJL5s1Xwam6ZU4dvsvxVsVKH+LGuaWiCJ
         /DRwcfnMF5vsaUdrSazLzbsqTsPharDYC3vRi7D2NJHr4ei6l3d/KZu24Q+1jbp1mc2n
         Va4xoV7iYRblajFeguDgs5f7mJlaLqsPnRW/bh1eNlfqbK4qnnaIvou4q20T1QrsRe2y
         +DtA==
X-Forwarded-Encrypted: i=1; AL+hErGZRngo9eg9hNsaGWdx7RTprT/94H4tLuWeTrpDahrJXC02IkYy0GFpzQtjTmV8nFg4u+g7fDv9nSH5PBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z82jaNIdCTI9y0eEye25sTPbifxUNgKABMjpuYqst/QStEvvfp7
	UtLef9S7LhJi5OkUfMgHMG9im2ih7TGkK6Y3/i9W7ZvFXpOm5yV/anim
X-Gm-Gg: AZFdTZfF556acyDsoLotGT9Krtb+kgfGEzu3qjJozSsuq17TF3JpDLvXJ0TMxmZL9FK
	WwZoAxA2qU4v6Z/+Hsv9ENut8nYeKNXeqoj3p6zynmIY5RU/EKlRYCxkwkY93GCexKd3q40isqS
	+NtpilrR5XVwUCSRFfCPxCzfvypfVaR2h5NLx0/GMzUPxiWFuZa/DCVqRfq2NPo3bCOGhNZrgL/
	JYLQzw65Zz/8XgOqDI16WD6vPYSu//55C2p2f4VpaapTHjEe0qb9C50D2KtU7qYugqf8e7SY2IU
	wD6si4BpAtI3QSEzA5RklyLJFXFz/XjZ0LrQWYVV7zxm546OVbRIGYG13gGhFb4Imk12GsZSssU
	xlZ1IGkjBbzkwdCE5fjbHRsHdG5sgsBHfRxc56v/d5tWbrywHMOnnCmp1oLPi6WdNf/DTG98bnI
	NzDqgTpsDMXrfYCc6dg29C53f/daQ84Yd34HKDKQcpHWZVwYyEU6QVSsjFU0DJnmWADBdAI2701
	nY5ktG5sumOapIvogJfpJmtXbHShlUjA++rSegvQVKq5QIaF2hp+gBbFx3PJEMQqkpwI2tYRV86
	4nhIZUgYAEjtVcOtNdIOZQZb/6zgvDHXTEMWD6AXdSr84D1Jb0UxSmxr+aSwnxfZarIqIa6nROw
	xBRJmkSRWB9Uf4yM56gxJpg==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

