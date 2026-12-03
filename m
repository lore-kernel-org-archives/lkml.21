Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326035;
	b=kwUfwyhN+WGa3IcjxN4WWTjkUnipKZOlDxrAfZjjDOEQvdahbJGqfoO9/ukFhdEnAfPE
	 8ksxOCXY9HsWk5xTvfmWf44zEw4CqaSALaUmIPZqPdXi9X52oS7Xo8jHDdfpQfdM5PbYF
	 QWeTLLEzHcw6US5zPwZdnLAOc9fqH7AUYrxhVd/k67XZ6mjhDap/coZAJqHKZR7HX1lI/
	 LVTJ8RlQ52NLrFzsS8DXi44faI0aqEVgO2Zfw1VacZ6clsXbTfgSekpvhPoMLb1d9k1hL
	 gNRpwss0ykLO3NB3tMeM6X8bpOYl2hOsJcWjALzIBAu4Q5fDAxZlhcwNMNiwWzMtgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=xSTau+4TWbxbPJrfdxFVuimvA7rBE59/7dR/bwn050fa+d2AmXvsqiGcQNrHSbFMoyQ0
	 tBGI8tJ3fTAj7GFK6joIE3qQzGlVweqppmnpHCRe+n/5wYXhOt7s7L9rrG+bFwFl+PG9P
	 3A9PpZnJhvht//AmmW3OgOVlj9+cHdBtmvCAElpSxAaUr9HzTQIY51ARFC8XHvlLKWS5q
	 6sqxlcdu2DdLyJwdGCv5omEkozgO0V9I2S1lXBuIqAYQdMovq2kqQxhdBoPMHmVZzYXuD
	 SVWwaUz6GsSdeLXxYDN76FNAWxB/9HoXKhPXmxFQlnifxo/7pbpopJr5wuh1RtcrdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBSZZo/A";
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203DD606A69F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203DD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBSZZo/A
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57ed36fe509so128523b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326033; x=1796930833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=sBSZZo/A2xGyVNklEA+fYke7U8g5Sxjw3F7HvEQj4tocHZeQlmW249tWfUxHnOL7kE
         yFmno92fTUZ93CFJJihoyhuQm7WxqYaOhGRkZS+NibKGkBpJX2o0jHvp7/4RTn/eeG3D
         w8DGdO4hc8jyV7ec8IKg+T1vHWtEX2eiP5rdlqRaky4Rl3Hm5npBosAQ6CY1o1Ng8xqM
         bqZkK7n5+a4AwO4RCIlLiOgn9ns1NRax+CD7AsxxoYVJSoHBTAvzCyKhHpYsmNpKWAdH
         XkoS3Fp1GiB8qKp8zJFKyT6AChMBIlQYUF/AQKpKaVzNRBWTXuWifhhRbsGok/UjgCms
         v2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326033; x=1796930833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=lH3ZQDUH1fvsA14OnC8Bcns19QG07axf00h6TitcPn43dlJuGy4k373PPCVyKomwua
         3FCNbmGHn2oddLYy0ggj9/rjU5SJ6GNIGq/OH1q2DsVZsWvnOB27O/YzzWyfmdOpTdcQ
         CA6vU8FD7gIfa3vYtmZjk+myvg26EswTV3RwdZEP5NcdL+6PUQrWtdEBvwIff0I1ed7J
         xKHWZpcGNAxhByBhXKx3y/dLbjv6r6R+2TBYkzAi3W7p5T+KkSLdkDcC8Jusl3ste/9h
         CF7uFrqw5Z36dnuewpWn4aP3yUzEG+AV7IMdOTDIHZ08pVhbTCYDDeJgqzGzjkxiv0g4
         Zcow==
X-Forwarded-Encrypted: i=1; AL+hErHNm6mqYCcnjxOvOsqPplq//fvWnRIc7DBhjqr1KuUqfMLr5H3mlHwWuTzXQKKroEor4ymAAWY3oAQd1QQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iO8quIdau330UbGWo84nnzEbDiFuICUI0J4f118RJWYsdaIv9
	nSriqrVHfpC0Ol6G0I9+exC4YyNbg9QOUPx1mV46xo0vkHEyNjQx8Ydv
X-Gm-Gg: AZFdTZcv89hVTx66pyJASgj27mBsbcJiO8rIlx8epM0sl9lIvgR8Vi/AQiXo6pE0zbE
	5bijdGyQfi1+nREZqhv59AHG1NWVp/3OFQVqlYLZiR8Vn+eS8RIp019qkvQk4dZJL8ZPrFCfRdN
	KtS8zlg0L8hItWEbY+oU7lOuqTTJVoSrOzsPT1tLnsJkqDnxOLXXS6kyyjc2FjjFGCWifHrNOMn
	lvnaQe1y74IYfd7QUVxP3EwoWPplLqsA//EAwPu/7oBY7XndlRgQd/ieCKFwx40/nKJEah4zIOn
	K03j7Ay2Bvx7SI6rWn4K1WCynuNdSrQpQ6U1p8s0ZKlB8diTZ/mCkvvTBuvKZIweHF/FD2tCrHK
	7V6WhJNEPSStEBklgi/F6Bj4b4UqHVMVuMVRhC/Lfa68my2WpaZBRTliCsoW7blqk14O0kUt1iO
	5k7G+txDigIPjxWqKf3RP/idqeFerbS3PtJgzXBPbK/0Uu1n9mLPo0nLBzEwOcBS2uuuDuuDUgJ
	T6xM5waooOWilDrAQrhL2WNvLvwhTcEyGBkVmmLx4lrgeW+NmQ8fKsDT4/0PlSbLAs5L2HGLvLC
	z88WwpnAQ/7Ld1WTwAl/KduZFQ==
X-Received: by 2002:a05:6808:4f23:b0:4d6:9153:2965 with SMTP id 5614622812f47-57a0a50d421mr45850533b6e.54.1796326033155;
        Thu, 03 Dec 2026 11:27:13 -0800 (PST)
Received: from jeffmr ([173.31.177.155])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm33062828b6e.2.2026.12.03.11.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:27:12 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Thu,  3 Dec 2026 13:25:49 -0600
Message-ID: <20261203192550.1426401-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

