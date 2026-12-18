Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589494;
	b=NCSzA5A6PL8A2gJal3ikUl7mOeLFQ+SZMZDtr2G/QB/hx8A9CSgdqP21tf39b6z5QdED
	 j/dg7gm0hNvPEeyGJe1dPGvsmErjEHl665ISIahl3so7sAM97FlXsfMLjrMGmI+g+SEGS
	 Ej25B8X3dwpHPfRHN2OIGCBvVVWG/Sbq0nWHu8odOEV5JYhA4pjgfAo46Thg4zHmDGEWQ
	 6gzQk7NF3JNhYCbfESZzP47VBxTz8kPMgE5slUOp0idAcGylSuMooAM12JVDoc9pOBj7S
	 JCAkhQxX/BcH7wn5oTG4w5HKA0As0+DkIhmy1hYfH3yAbEFUVHspprRlDcmeBIoke7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
	b=sgxHREIRTA+paTvESXQ3Igz4sDcZO9u8EaN5tXLqPPpaHbe8vQ/CNwz/6/uZY9WM5ejx
	 oB5Amp5DWKnxpLKntUKBWV200IKDrS1R4wX6ZCyU/TfYXyZgcgqGdQVKOX5hsTiJ6vPCP
	 S3lJsr6uDfzB4M2Yrd064i3Pg2R8zfDoZvQ3yxQQCLCi874CTon8u0i/grOmc+KKnRNaS
	 /0bJHIve28VQJfFusy1Nl1fzFzFZ7QGfhtwvXcCQvDbFUYjbt50sQestvwZ3CnFrGl9hO
	 WRw7Mg2Sqc3ygPo+0lGjqUNqPz9Bw4+13JRqM3luwk1cwjdRN+qi4D/akV50TRUY/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FrT+XsLt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C4E606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C4E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FrT+XsLt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1443338f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589492; x=1798194292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
        b=FrT+XsLtj5COYQkV9SH5JI4+tIFYdeS2y/ynh6jsUWNGylMX9CN0U3E2ZN5LZSnkcB
         stqbocdT7gBwp6FVjtWfMFITtdjDqwG5LR+edT0WuVSTh6V/uHkeJJPbwqv3IN7o/qBR
         IRFeY9TL7keAr162poZhO5fF5asKo1fEVIUnx/IWvhfV1CVaoyqatuCZjE6efAPLz/1j
         9uIHAVyuSI/f0FDg7iIbyPptbB10RSK/qQIZkdhH9qblpHlyLMr9AvrwXeivdkyWyqg8
         BTLnN+jOHKV55UPG4CSRIAJYI2WSFsaHozDLXY0I33b+/t+aamDJ54KVqoVPK7UU/hfU
         LA2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589492; x=1798194292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
        b=MOCLuA8Gdi/g5mmFxjbUIz/gGPFNiPv0gmlFzgpUljhNTlwqu+VEYg3fIjF6hwqoYV
         +3iJ6x7uMp0zEvrED9RwVy4olznOCAIlN3klIKpC6CP1SR4A0B6XQ5A8JNGTG3lSnchE
         bk4XpZyXT9f1k9GD5tsd1JjHGQ9GZOib7CiyIZ09BzLBdE5kKif87HoJmlNAKluygROz
         sPQN+WV2T3OAmu6qsxLTXjEEUadOMxWEcPho6r+gxPMZW7C7KgB6Darbar0T6if5T9Gh
         3hfQFTi4+JMEaZ78FRZEoMLzgK1ElgAqdIug/1OErMN7TGwE2Lmz3LwcKgkBVZjscqJz
         x0jA==
X-Forwarded-Encrypted: i=1; AL+hErHe/+NHpbBHXIO4sIwpheD8SA7aDrFohEH1BfaXejlRZl5srN4kaQc53227KKe/gjFfZccw/iLH2mXihFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtT9aF+1ApYolF6XVj8XsZ0WxjO/Ux1XJBekEOuq0I/aK7DtMR
	6H5tRdbfDQXO/+uF1yjRUL74maraFWp5/eC95rJqLcxs89OmJHs2Bq7GiMwJ8aioKC0=
X-Gm-Gg: AZFdTZfweNbYDGdE1feBpDUbqtzXyoN3YuKDpfyVd1cgsp2p0jYhI6oHxEk0wijOQG3
	ftOZuELQ7I/Rwbjc5ReelnUvTgzy/Nz+UEIwu00tFrakHLPzp1LvdvCLzEWVdjIoNuFNrKqcBKm
	+JFSJk6stdzK0wWLVg/nQABXdsdRsz9ZpvgthDN+lBqUMTiznIuBb8A3c3jGNw+hFaxIDbwym5I
	mfUIu7JNv1/t7LvaPyEM+dzdddMLni/D+0uAqS3WfKrhNlTpzeD++PtZEWw8vMGWIOlmCohkSLD
	AZnk2MfuXKuET4HDMLVmk5c8JGH4lIx7EmQ8A8DCIY7cfHeNlkSXPchMBYKULBBFGK+2rHqRpCE
	YG6K4F7OVwZwOf1e+nVOEZyLOdW83GgS58nOPieGJqRkhPWkharG6yAlybrNmTKZdAqCK/bTDIb
	OE+bUtbYLpku7Z04W/a53yESYSZZqvuh1hYaTzO/y3zbVlTwnLLgsMsP7R1TxlrZZKOTj+0ij7a
	dRbiKbfU19RvzfNbDIvbwxHThSrbqRBuGO0XeaHy+BtUHBcboYC0zw2vjqUE0UBTpVEN/lSfkU8
	Fvw24hLlCqe3hv7PuZbGmACeg6dHPJt8gvjQIKuLTZoYWJOvmwqru+3JqmpkNOhnHWr/BEc=
X-Received: by 2002:a05:6000:4a0f:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4ed71577e74mr2643759f8f.40.1797589492231;
        Fri, 18 Dec 2026 02:24:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:46 +0100
Subject: [PATCH 2/5] arm64: dts: qcom: sm8650: add the I2S2 LPI pinctrl
 definition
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-2-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yBaZSZONABFxeMAGAwsTcP33qjdaaOXAc2qWut61iDU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnw6beJ9aBzhnGjI7rq6xdsyryvuWwg91KcDjrF
 qK6jXJ2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8AAKCRB33NvayMhJ0T6VEA
 DAfde4+4J0LfJFPoUduM0lUSqWU62/nR6lWQaUrOXbYiTOJwTPDKzPaTOOICcOA+dh0vR/ANuCJix7
 QYcfhl46L66vjtjomGprYbOtUVsvaCGRFY5JHwjs3MLMCyrISM3Y5w8Tk9IAiCWHreTclEtqtE22/M
 hCcIHMTX61JGqiH245cPhc9yEDyBAoxVsvn6bJzNXZyh/lQvNFbW0ZNi3gW4arsK6SStNqJtQbrIpB
 02h9Gf/eHcnuPZwtQw+3CEe84d/PCV8qdmI7vvfSXcQWOzagSduWj9AtG2Q8+sVSC5UJmqAfSzxesc
 qUtyHI/SHcFroirUsFQGKNr/gY3RbIv8RN+c5KRxn4l6XDHUHbxNFs4Dh+91irfvzqnisqiF06bhO9
 6X58zH5vMKE0HFrbhpnXO3m74qo5BpCpRso+hG6x0AXQ/2EPS84kdtshplUmMMdRXi4q8jPW4Sb90T
 LT39TmEnbI+E1SgJv4JknKe0XOH4QI9BLDBoN/kIQ8AfF+pmT2wPudeqRVNzefc+Mtbhk0frS66rsh
 cwYLdUn7BLMENjr4Ux6D93WVFyInvaiPGceZ2dLpYoAJ8pozYjJOOnSW4N/o01IXyZvDn6AoEtNclN
 foQyoO2R6Rnuhl5qo+PMwsqEjtg1jpssDrnCITHpE8HTV12lto52Mqmhab6Q==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPI I2S2 pins are used on the Valve Deckard headset to play sound.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 316c942de785..ad4d2d3cf482 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5019,6 +5019,31 @@ data-pins {
 					bias-bus-hold;
 				};
 			};
+
+			i2s2_active: i2s2-active-state {
+				clk-pins {
+					pins = "gpio10";
+					function = "i2s2_clk";
+					drive-strength = <8>;
+					bias-disable;
+					output-high;
+				};
+
+				ws-pins {
+					pins = "gpio11";
+					function = "i2s2_ws";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio15", "gpio16";
+					function = "i2s2_data";
+					drive-strength = <8>;
+					bias-disable;
+					output-high;
+				};
+			};
 		};
 
 		lpass_lpiaon_noc: interconnect@7400000 {

-- 
2.34.1

