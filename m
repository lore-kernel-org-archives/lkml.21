Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912506;
	b=o5QV1JjI7opqDPjYn1l713GaSEhISFtjVBLN5Lp+SK6/6mmWngnr/O/gYJcc5fLTFeK6
	 l3js41D0WfR9AXZPVntnAnyXI1zwaKhA69x6fQFmcehqNhm61UWS7FSFuc5s6QRJDoEfU
	 Mnf4vl/Pdcuh2l0Nk+I14v0lz4dh7//WQhQ17aekgdIg4N6r05krdNy0RaDuU5uEbLEn1
	 /XzZK+Lj0UXXi7S+MhcOLW4O0crY/7nnmjDhhQTzegc1/D9Kn/DtXDqSYWaYXAPGwrgRI
	 8tT9I0AO+6lZ1IbnvuPcTp4z7V1TmHxTY1EFTCphZwJH0KY4XhEE0LJ85gs79/eiXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
	b=n7pzSZXMzOMpqquUhtktLvKqgwCEZ8yTEOpgeOQknPDqiPBA10US8hQkNIYVl5D6V5aI
	 N5IYcU0Tc7bZRGEnqgHftf9RhzZx6t8JroW93ulmSc+jb11mF42wn6xV2OPCu2VT/fMe2
	 GAaudrEegnxg81mZ/Ar0wYA25SobwpwZLq6vv6+ra/Iru4tDjHDV3iz3s1IIiEPRvmBaq
	 DFuc1KTkeLJ0d6lZzpnSu2TcbkLQpg9dyDAUweoTL8MI3ooAaMifyiDQGVGL4o370QmXz
	 mRxjqeRjQJZv3R6VEgfHtzodwxe/iWem5D5+ilQ7fRibrvcXfnVW/3J9ajpdSWfSL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6C1606A6BF
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6C1606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4197195e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=b2Dt5ghxAbxhoPSQ4Lk7ZJldA7ZwFPE5tWX4HktIMT0QVF6lwEULIHQPIErnI1Y42g
         foSWNUIXUeF3VRZn8akQ0HpALHdY2I6Bj/RztjS95ZgJLVsMyaExEDb0Q5LQ7Zq2Gh0O
         wDFzyAVq3FAqV4AN3EiTIg6hIhtXG7kA6stA9Rjgbc6zZLbb6vHDx0MQPriW90Cbk9Gy
         ZBCPZJiW+hn2yiRyAnQAHaKRyw8zfbVZT2Om4ajf6Vg0XNyCqGMsY3PUarRJkmwjK2qO
         CVyvr7diwyaSSSqVn+c8gCwhiCmrVkx/pC1mAgRHHz1GEtUfG7m0Bt3eX0ctNz1ENOZo
         A+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=UbxpamBzsJb6JWcckzeI3riR6WtBiO7tMZ/JdNXKIJYcHyUAyWBvHJ0Zc2e2TaDWXu
         Xqz4WO8Dr+5cy9OTewUs3hRLoiIxOrJtwZmvqK4u3x6eAcFDB6Dii1SQkuYXDDrDlEFB
         Z/2eQlNFnx/N1pxG3kJHN3Nw4podILmwILWq/OPuAI863wwtj2l/CnBGv9zOzbSYBkuG
         6gM4/EWFsFwxq/BADjN2lcy370Nf4/P2ME7n/JIR1ghtgCOrHtEx5DAnipyywxUK//nA
         1y+c3YSDSRmMBbPxwI4344Vky8Z9AFreW3pNxktae3De68yOghpvb0QrOIbW70LnIhi+
         IWBw==
X-Forwarded-Encrypted: i=1; AL+hErGgsm3Tks2uYhSW0SgGQpvx2zqLUT3We/nmbbcsJe+yQ12m5S+8nYJa2ejjgKm0H7cObetiYlBf+my1OUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uC7TGNcw3Lcip6PbklzyAjk44YzLFZKc20BlLyaVf5KDr7RK8
	HGVaiS3Hu+VOLG+8IQyH2tAFKV6qIgQqYlSWN+itlydYQzIyTzSjVqCA
X-Gm-Gg: AZFdTZe4T8w4iXTNcikj/LPCWOKV21ok716iQXgzlk/dJrMxMvOVOXn+uFgShVxpFpa
	GLQW9Gzs6d8FKCXJPKPwmY85NVQexhr9qEuM9Ji3oxw85IGvHeJAXmMLMKcVuj7/AuUVN13VtSe
	3Bu+HW+N8bqR8kdd0uzZTWxxdOusUDLUfvUR007cQKoiNS+dZ4Dlk7r/+BdFr3VpVd0zn6fge4N
	9LzsHYrIu7wGZfFkRsKmMxma/ldN5EjY7jOL/Eh585pFYi+Cs/XGt6Q3joJ3WRzIN8L9+VXVgUT
	vyd8uRkD29BxTvxb0a6IYbLZZrwslxeK7yFE8czOUnDcVa7CT3ZwQeL0lv1/l0+QKKu8gfa0szb
	JuEFCRLG1ZuYASQjTF4MVCF7iqvj0kV8uq8qhO0XTsmQQ5v538kXEr/LXbFY32D6RjfOTuhFe1L
	8u/wocseUzzr+3AQ2+lnlvqeMbs3xKImiwMtVyudKbbJ8SZedl51bnxuMKzqGLr6kNv5menKbtF
	hO1PKQ1Pr40VSTi0lLmd0hh2RY6QWkeEXREL6l7qW+nAIEhogHpDW12UdUBdo58Uq2MCijknCzv
	2/wEUk0J/lFJ+PU6AX1aYs5ImLfyo2AqOXp9PM7xUaQ3ti5T8gmIxfbrHcn894GuJFLLRi9S2Rq
	J
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.56.1

