Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=m1lNeOOpCxJ+/G1DW0F8gTwBYxqMcS7z8OHdyvTv2uInBMg+UPJccSSV1FQxhlmPcHWj
	 Xkc2hPc77LguDEZOTLOf79RX9T5eIu/ACIaYt/vW5++ZGt6IWLRZwM8FQt1VkzQ4Gif9g
	 TF788ZZ18/RDaHN9lrh4dWcuM6EILD+MNqkOfZhrUKh045nti2R3cRmrVzqSwbmA6X6Hl
	 RT5os9OoSOjiZrhmnR98Ev/HkFSPNO/qYL8UzO9YxNUmD1I9Ie9wFjl12Rj7PJ8f5yrRW
	 XhnjP63CzVrI6ULWmD5MnmWoMTXt7tBhgNFn/3mJhl4A9Ghf4uX1QOh+7aQqGqMyEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=sfndsPcAtImtPAr0BWM+2rvh1VUL8eAUZ4AXQ7xC0k4Odi6HJbsIt3GdVBiC4SzPe3Zw
	 XwwOlkPaR2IRNI3b/rij1doUV0nIAojt0S/nAhBJirpuabiqAM7LZkqRuEL3Q8Z1Cf9Uw
	 /mRMyorE1jjEAebyyuua/rPAOJYZFgLYJWW5FqlVea/0aIbpm6YrGvFbmDbeU2tE0esPz
	 UWAP7GTsY/7FsQZGmmEFDun/PdLZ2GgskmFaBu8MNP9gQN4nob5ZE1iegUr3NHCq6KQD4
	 6kIUpftYWn/XU/4TLu7tWNIboooJcUS0iR9i+nFgm2eYbhsEA1dJF+KXP5ZeKB4tntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCB3606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCB3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so102043215e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=2x20pjqK7Q7KybVdwjldHyJVRa5SgTCuUj6ym3noHYBdZe/UyXSh3jTMdlt41pujkF
         x8n+b4vhMMKBp6bPDrLv05TePlJuWEYGkq00z7Vo1ParE018W6LXUXTjTNzEyrX+qa+l
         k+PzfiI5XcRaFvn2wM37S/qozT3dE1HHGPHdzMAn7QdD5H9jrpIwNQoSjVERpdOAFQg7
         MbrK5tlVjdp9xH4OH3dOLQu3eWRunLSI7hZRB8IyKcLhNNkBA2qWWCuF1G9rBZlu0/5I
         /jENPmM0fSIC9yurl4sYEv5G36fYWWKYlkFaOllnW9NWp4hMzmZhYxMsDLbg4GEP+bRy
         hm9A==
X-Forwarded-Encrypted: i=1; AL+hErFvmKpLnL07iQuPgE+3MDaHxTLbIMC2h+Bh2guQJbNUvWP4sZ7RgfNc8MHwIbdmbffBVF1ezXKO6zgZRVM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ytBtrwQMKR5pMH7IM8z4SVPhY6XBgalGpOHIddvcepCbFdyWu
	LiEy3k/EWWzXWWOhbAtuV6eqFhOxUi23Uju0rKS8/uHbsufOkChAnu/W
X-Gm-Gg: AZFdTZdAfpN054hxpQ1kj02/7Ah/uTmUiGVmjVL224CviygbrN96PPMu6sA5hwwZYdu
	LV0coIEvjAKPiO1XebXgJywuRLWaKt+MsKmxePW/KKrzmDoDFSf3Qbxc1Y7cGfSZI51jJNB2xYl
	7mgDgFf6Ba2MG7OqJ7tDGGZL6UNhHI9X16xnF0hf87RpprIyJ7LfuMyi74rsDCD9htRnalKINS9
	RIaC5Svu1Q6cbyWj8LPM20o/R7saQPPcWo1Plc20cvGR05KCY+g9KI4cvPRGKwLd5pylhApuLfk
	XUqDf3Har+03Dsp0lV2qhmdZYoVrzbsG4KLyBB53POWLVh4XyBMAV6kqC4e4Rmdt44mnjp5ztcm
	STrZZtl67YVURN1dAKZtn3O8Xc+jyxX3NRfk1er4mGofjHgq7vI0IMJYu+m+byr1YwiId908ex2
	u0MYHhyHGC8d13YavG+BBzMLYcRx2GZH7fQdMZ5DIkMqRKTi5PHMeeJvTQ8HUL4BWzGwXcyAQCk
	cli2bwvkgaEtNQbPrrADdjtW6fkmOJ6YZ4HlhRtDT70vP5W1QC1c9F4yWQkJoBt4yXMMd4p5f3k
	RaS1lu2vXGazxxnmZrjaAHZxoTqin3wVn0rMZw==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

