Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=sqpRt4ECkWLMujan/fDdYTBRV3O7+aycM8gc8NBfDEjuKTO/aw8kVHwOCaX3cpHbNYu9
	 ux/ENVuAWAzbm6YQ22TIY1D6EnxlPbd+j8+Z7awfdtNF6u4jMeSZqp6cSm5Dn4v6IEC5F
	 lNkpOvjrljYIEMumLRH3rWZxKbLkDh7YiZOnfUZSpbYdO5/g80vziGeGXLTkkI6RO7GUG
	 5ThBoQa2mGgGHPsCZvQxV3xBuPgVy1Vm1gRL5aawCPAESd/Keq/UAb/SqIlBhQfbY2bIP
	 Vbt5qv2rzIM5EdMAh8hGHVwBBccx4pXGYm877BaoZtuoI8KvJaN2fKIkZ5xL1IjXwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=pHH/8aDvYOJ/ov66W7EMX4mqT/PTmoJpB+sYpuBKDu2C3CP5AAcNwkTDWGuWlILamudr
	 orEdZJUN6zkCCakf+1FIlMDY5MDlx1gl4oVEq2cbppKxKB4JPiIxPyQUiOt4qwGBjbywX
	 MC+XxI/weRvxaaRckJAfH5063XAT6xETY/SO+jqG4iqNacJ48rNn3MWXAdKuuMVClbZh+
	 4nvqSAEMSo90Um23cvvaZHWieJOhb0etwL3+mjYo0khKM+kQP9cENocLg5Bpsr0wLZU8v
	 bmeBlUnke3b+8BkyMrtUfRNnf7ReqR0QJHMn6xMN2grDxoJgjI0kmBdfGG9A2vyiwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECFC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4147985e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=X4pIxQPXky2bY7qYF+hjOD78NdL1ELGF8FtxOxS9KyGGUBkY9w7QGQi/99oQTUMz4C
         6CaHUk/1BhGV60cahmyRkthys5fMIy/uJW8ScDhv/SXLWtmb2I/eNDOprwSDg8o4mvUH
         DxaPyH2YFVTecOJqbzoafS9Zkyt5Ggm+Y9ruOvXyexikjA41PRgP8XyPbdPFr/VSDduE
         XbZBk1uNLbMxXmUbZSbnoQV/z8eHaaCQF2mgHJVoRmVWynQx7hSWQzQSvvj9aaEx+WGY
         mLXivvr4LTxQnYhDTn/JmxgT9l1B7gXMT72bY4YOWsHfW76DvlxQLraCioHAI3qH+VUC
         ttNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=AyYDTBFYWjYhwVkYLTBJz4tq1rGHozk0Lg5/XhIXHfS9uXdJMtnVFs3rE30T7xha+c
         fKsyuYT+vNEHknHtlPXtaFmlmjtwwNvoqxvT4zfeBgxNOf4aaTQmXzbQCKVsPrA4X6nk
         r5J74WgiSvBEuQek1bfYayu7pvWju9O5O0RXquJxv3YxpZTPbZXv9AJhjx9fLkWeUC3a
         x742lWnyc1A/psfxwgUF5OIilIg8G9YyEBvsi6W2ajM0YZ3esGFC2Ng3fUgc4aZBH4Lt
         XAwZNUmXVT2zUxU8OX+VJpjhLWRWCpose8mBlkY8HcKJOMiOUN//3C1FD5WQpMKkEsRn
         WrIw==
X-Forwarded-Encrypted: i=1; AL+hErEeq6sNkjetoNB21nLMYHqgdnaUejyoIFbeEz4j2fPISdQ2Elew8n7wdH2HtYDuuRV0xusM07yUmIWIA6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z88ENfcPaKcwHm+vvQmfBvD47s+OUnS4dnl8mm/qqWJBe7+xWUs
	+DjTOqo7h4RggHs4XdsK/UQ0apQSaEN370vtwylQ8YErnmkJjkijiqfX
X-Gm-Gg: AZFdTZc3Ylh9ZnRIVvansQLBNDlZ+tHH51baGdqzHPSWHkrAsB6la0d9rpnFRdiW1g0
	HNFFxC02+0AXzgA6v/AIDFz5zzeeJFd7D0MpOyrsQexcUiMx5JU5dJCBRlWTxwhDDWHW8kz/JxM
	Z6H0yQY3a+Ucds+ek75nLk9A+zl1tuOvvxgs8OZqX2vDG17Yg0MPvOawURQ7soB9KgNMRjaeOoC
	v6uofYXCv2QOlybRfbfaJFtVt3O2Y7dhN4IC3RbMG17ynx6SyWiYmozGmSrpgjZrvE2JHqI5z5Z
	tegPUaoL2foNB+jayjccLtgCEWGCoWviC50YQjsZB3fRiUJXA3+eCa73+pKhYnxFaFeHwsMqfcQ
	aCwfz2Ht2ycBYMnRQgwA5QC7NInUKaOw32DKn8gUcrp/RytFgjWm9atqwxDfoVfmw/cD2PVNL62
	Og98ch0MuYAOkCp3NxcaLsSGPQpFJuWO+g4wGGPk+FzUfRnRlfbNvCG1lIb9a7MdNFgdU6zMHF+
	1uP+4fypHiPvz7RpkMAYPZv7LZnVhM2zdnC36NimLW38okQ679sGDVEvbGjKvqPZsBeoxlciIJv
	7TI5kNrApLesA4lNCVF2reHv0devJ6W/sonpYvbLhX++MAokaTVJI3HQcspYvWrV1SWf9fNaI6N
	h
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1

