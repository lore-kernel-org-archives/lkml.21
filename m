Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046398;
	b=Sk+V3lVuqlEy2u9M2VhzEklu2zmnPKl2Z3AWHhhQVoNUiL+AyUdQ0CZ3lx2XPdP0pXK4
	 xbcms+VaM+kG6iL2jwLq9mE9zJ/ERJoHFpRUMa4Ngs2wj5eVUzlZC3LIBKvSnaR1JY+aL
	 OzTlcWTPr1yMGsNcsJPwtVVe5AfdMPYjeGPuEISG5RXpBM/lsUTFabV8JbCoImPmd+4rv
	 NQF0Qd8NZQsTQNcDzQ0/mvaTDE+UPjbnDssTgyCrCdyhlkX1bhvl2ilTk2/CagpYD2yNO
	 1ipfHjifd2bT568THmZmh+x5OV6zONYJfI3jykpQmE0+iDKFY4rCmtGtygyBHYjzVGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
	b=JW6VOpG5EmCsnJudb4olMrFedNlsaLG8vik3/h3Lvx29uLQ5f03z1jbMoHHR4hS/7pts
	 o4hg93Su9ayaQRaKrf7FlOmjsWIVDBKgw6IoLlti/m/kdVh7o7s2wtlKiL5JeOls45XGU
	 zKrpQBToFCrnNtAdiKLB0OGDPAnI9OxWYqj303scS3/iZDKs33ZCcgamRdRDv4XM7pJYb
	 1JsIfal6jXsT/u8K82Uw4Oo5vU7UpnRb1lY1sWSYuycQvsdC2qmyNVT5JfNV9ilBFYYZO
	 CSjuuDVdt3WfIz7JRgO2U8QzwzhoNqIUOSijBsSvL1ibPZ253usVhO5J44cC6bpmuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BB3606A681
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BB3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4841297f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=na2HDCPm8Z/WQgyR0fQKTy5GIMbOiDEkmfddaXAEw2letzklHGNEoWKiBk62rrPdzx
         fSuFR+okJfZxjdbBjUXriLisOTH7eTcyI5I8sFORIU+p/J1giwP0F7qsClo8Xxw9No7Z
         1xdnRMAQ9Ebjzrhb8MK/vkNMlSv2nBny6Ha6N+nhEFImvDJxK9pbSHwumjEnNGVCB7ig
         TWoLDgnJ0rL0/zcYvXexGpfkZfSuWIr9RR+Dn2uf/iNCvJH6uAXML1VhmU61wH6ZwBDP
         TDVLwiGJcGUJlSfWVrMwI7WLEXBVgIIIq8FOfqmidQZcSvi7yDU7rkE367gznvAsry+D
         oWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=lQqe1KlBzTaznGJ1a+gr6GMxgXIMMvuqHBVyIkeEwbvjAbX6T28nYAaSUzkRBz6Vet
         Dqf2yVQfEQxAlcX6lJoXsFxr/dIsaGWJi4tStooRyxjc1LKm+/s0sRczpyE0a/LAz0GP
         4a8S+A1/oyDCDB1e69tYvRbyRA2eh4Yz36Mv2fEFTrhMQ/6yUa5GNezlc3bNcDW9JKEC
         7FaGqkNKQE/e+4E7k5xyuDWGBC8txLnDAk8RuVm8B8jGAQhL64UrWpy1f8G2K4V1fhXf
         lOF38b/xqB4YlJPIRl8JTnrkLpj4y0b56DEIDk6kXkEgDYRegPhKYgC7fONy9ujdK6Rt
         p/og==
X-Forwarded-Encrypted: i=1; AL+hErFixtDrUVdpnuhZiHHlDO8FVk1u0ZpDxo1FGWO3kRCRbOlb6H6IIvxFag2LMOnwgZf4mYHi0IH0lpy15M8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gnUDbdiuiLLhMHpTu+sGqvc9sGjMcW1U4dyR3Su2fasv+9d6J
	d+UruIjoiAUCvOC5srrTaiSy6HQmZuxD1iUZOJPHCDhE3rbpYPQVOPsa
X-Gm-Gg: AZFdTZe0lmNzpl10riLMAqXnkqY4boKepnJivlYXaBKnW7c49MpptY3QrUGoqmJ6heT
	O0hQpkJt524bQU+pWTDs7yRuDdKvgSIAT/LphSnscXRmx3Ejrtc7XOjJkU9vdda+LGiPrnpSaxD
	2JeuukfAjuU803Qdbdu0W2RZSa1uIbxgp59g3xEkGFx6V56qsUd70qjhbSBbuXvx9AD8F1n/Kb+
	htWMmBBDi29OCaXd7zactLPK/p3fNRlZfgnN9uNdmKasz+l41agk9GmCyRp03Xgbi2MzNuzfIyC
	ehklw+E6YByUOAesVFs6kyKbj/kzd1OqNWmT9RS/ya3FUEG32EQhANOTkPOKHXLg3hE/qG9r948
	9XBjGVbXYQTjHg+yCXBTSlAnIjAyKxflrK17tR6VyMnWSbv8AcQ8qzdvb5jvEFqp1WzcN3PtqJ0
	A/7sPWBSwyYf6Dew+YGo7zIUIJ6fQHtfZtaL9bghaC1gzqTRkwb4vM6RPQQwy2fzNa9NuXmq0+j
	LUxlWACdjk8U3Kj95ZoQp2R7mf6VfuC3QP+xFVg+xF7mecgUietNla1pPCE8QOp9ltdrBJzUR9j
	djfF4BVeq/DafwipyncduJglZR6wSjep3h18JQ==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0

