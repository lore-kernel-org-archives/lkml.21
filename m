Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854046;
	b=fHsoCLirWK30wr/OXpaqo/8h9cSJkcdPFcSdg0AhHeuTwwE+YB5sN2U3WDPUm79fjF1u
	 5PVevdGaIvFg+P2gN3QwzD7JrX7T4mqSWwNXKDF3QwCW9kG1XvbUOkkH9f0aJiMkEx0+K
	 D6OCZ6qzDYskPZ6cuIrufWJ6IE5DnxERhhXiD4/nueiyEwR1z7OoUMD69gKZdaPecS0aq
	 ZGNRNo0a1tR0o5Teju8vsL9+/mRBOT23SK5mSEyjAhl+tTKwXnxL23VUYnAxYv+XTvExE
	 VSaw5j6oiR4sKsJugBrNXfPo6GhU9w9CyCpW0Rb9s87q/WkoTDFqDnUCHziAxqGHtWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
	b=jfWX4tByRgDLbKBsHNq81CRy7Rk1Aj5ZyXIYixqUBipOn9Lm2JlrsFvcjIZLfZcVSZ8F
	 ohuU09KuqNe6Xj+9eEBhc/Ao4H4rY/ZjjtFhzHHWPRwQObo+14aInV0qlQt5TB9PcefGW
	 a13ISfX4XMoKjwMwTKH7E+zqYRnRbnZ7SeRV5Zi4QtOf0b6Ltt43uM1LVoknu3jor+raZ
	 HBvubLpNV/npmqe7vecAvGIm7gVguEYNiAz909S+TGMVWCRQ72s5GZMpLCcl4Pwy8Pz1Z
	 C5V06BMRo/HPFkxmfX5KvbzJP1kCOS9zn6TMCl2cQzf7Xhnsb/SfZwuSUtdUA100Ipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oVV2DVOx;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B6B606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B6B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oVV2DVOx
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1245299a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797854044; x=1798458844; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=oVV2DVOxq8TI91Hc1T9CuHCK0M8s191pRVq2LrnqbfRXeVe5cJmFGDXOKWmes6HHem
         SqihF4Kly4p8geau8ZaWJbF/d7BcieEBvrAzT7tUqq0U5CFWhgsMH3UqV6VeicukNY4H
         MKu1S3ccEKq4pJmzr3mbjsLnDFK1Tya/9SXDq9A5qF1JvtIA9jHql9k2MdQrevXaqou0
         HAhq6L/8D7n81VwFBcr+U9qopDjkziy6hFsIfuMhZt09YEEn18yeuRz8z9j2juSwTIL6
         Gua4VzfZ78uZEYqA68UvzOdY3WBpL90nEqH8WvTSM5AeayZVISaK8JpJaJ3PA2X0qiPq
         T/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854044; x=1798458844;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=FUTMTmUxHAOs2p7XnW+62ciy/8aGhwldJpF04avu+ntTnpM7qNDBiF4fc3Lm9sgjkY
         EShtmSsoOxCs9xw8lVD7MpwUDhljLEqWkR/M6gJK+uvNMIsUqENrgAXq7fLVR/s+zZzu
         /KWqGD7HLu3YF5cnoNiYFVxYaqzpTcl67LrRNuIaBvXeyhJ17Exmqc0+bHDj9cn63G9D
         1fx2jZQkBq9c5+m3/24deAG5Q6HVCoLhLQUFIvrNAxwbzxp9ZE1GmblX69dBU5yghski
         amiY4veh32XWFERHonINLtD+XCc5JG9qsKMhGCh/JYfzh1Jxg201TjAlPqoVDUuxGx+k
         bcqA==
X-Forwarded-Encrypted: i=1; AL+hErEwyXdKqWdAm7rQAElxZ/mV6LiTjejuB3ukgGJVhUpLuN+3Ua8gcVPfL7226Z11DhtVLJD8Vr16ZnXM8Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHebbdZxfMY4i8dNlJk929frtHWZCipGMl6YndCkcRpJw9SWAGW
	xmpBYAFdZWsnB8z58jV5dj/9KjthMZQuHKpvFjc1FJlYS6bMnhq9CsYttNlcmiGptPH+JmXIlir
	Li8UNb/o=
X-Gm-Gg: AZFdTZex9W/S/rHjUepQ9JGL6luAliHlWNpxZsn9ICTVK/FVNASuqsXA5X2zpPS7bJw
	Cwr3V/R6oVfo3Oe1XUpERYRYUlwfQrWkkqC2roU+uVbwemSDD5Tq7LFqGtdmwvIdGlBSAsI44KK
	eqTLSaFnvt/by1a/N/JUfNUZaK8nlwjy4U5UB1nGWGjSIPychOp1/K7/7WsJOvGG9OFrfW+ejWc
	+KgK0b/sQSiUljdwBIJWCG890n5572mAL0Jww+obnoFlCrRcvAxX8utGxpl/amMJiQFFZjztHDe
	OixBNhYuwxOypx6jswntC74HO0av5WmnQuc3cPKA9hlHqXsfZYzIg8A+t+k1jdeTPVjPPdKvppb
	Sl8d9oaYNSx33iqaBeCTCY/4YmFtdlk6BTtwob5Ym+M+myJxOleO2e4klUkYg3uoXe0hAtYQvXS
	EEtPvDblln6qotQYGl3NBMgz4D9AMgFrhYdLJ+mfQAB9YZlqziPW13tExE+UpX6KQQ9VLXBqsT4
	BDTI4O8ATGjqBH1YP6QNQ5vEqOfSlE5PLErlx1wKVZwpdLbEc/l64EwiFkTFT6z7+bv5B6/vpBP
	UTDqqlEL0QjKQwsEd5N6VBobSd1iG5CChXueIu4azq46bAwXNzUahhEb6UYbYj3QLQZq4W00iOh
	BQtIzVp1JB5NXaFZU+lsSiCdoeFzcXeXtIqAlFk7D8SY/Av25bsda7EhUdl4nA5I=
X-Received: by 2002:a05:6402:4613:b0:6cf:673b:a590 with SMTP id 4fb4d7f45d1cf-6cf673baa6amr2315021a12.31.1797854043886;
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
Received: from petegriffin.c.googlers.com (131.44.147.34.bc.googleusercontent.com. [34.147.44.131])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b09sm1813773a12.8.2026.12.21.03.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:53:47 +0000
Subject: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos and
 Google silicon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-B4-Tracking: v=1; b=H4sIAEoTKWsC/yXMQQ6CQAyF4auQrm3C1CDEqxgXA3SkRgfSDoaEc
 HcGWbzFt3j/CsYqbHAvVlD+ickYM9ylgG7w8cUofTZQSTdH5DBxtFHx6yWmPFZDmz6SsA5VE6h
 py766Qr5PykGWf/rxPG1z++YuHT3Yth2TLUs+fAAAAA==
X-Change-ID: 20261221-tensor-maintainers-split-7f58f28b0d53
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4145;
 i=peter.griffin@linaro.org; h=from:subject:message-id;
 bh=wyP7l0/5sI2D5HNERlTse4ymbIkPVJGcYyLyVcOQOXw=;
 b=owEBbQKS/ZANAwAKAc7ouNYCNHK6AcsmYgBrKRNax/mUWSVHF5oyYy9aFjE32zTIAjuD18Rxp
 0WSQRcM8GCJAjMEAAEKAB0WIQQO/I5vVXh1DVa1SfzO6LjWAjRyugUCaykTWgAKCRDO6LjWAjRy
 ulNbEACSTeupmzE+yZ1MADTbEvBEhCrNK7Uhf6vrYwKt7iLF6COec972CrZ+y9KsrMX1qzKm055
 wuVffYUfHwkTBp3bMXUOPlODuhxZn3b+P07DHbnmNgNTdPyBpiLfvtNtrmX8jBoMgL9F7u9fxq/
 bO8geqE+z40eN6T9ikCjAA4FTRnMU/AFUdc0561cxvzd0DN7I/51Y/41ZK92xO4XPaBc6jmIlmk
 EwPM1rtCLTrzc96tk4vGjnwh2nkzyFNbojejbw5bjkDzSiSKvxC61KCsULAXInNzupYwR7HARzo
 O8HFIJFdZQ0eCx+6MyrZsNd0impu8GuLF6dZNVPYlAURhATTjVUjnn4Gb1oSMBOyT20KfYkdRSg
 BkbHXgotiW3qqn4kSkZ5qUzC7/pAV5qrQJcYXG/RWsskQnYkGjpKx2dNz2hkxdmHibGAvBh/Zi1
 NWYz2cqtSjbZXhLUHI62Lv/vvzCILJOasQsKNHIMVgCT1VRh1u0Nr8Cu49FZx6RxlNu2pw9w97c
 m4owjpH7FQCd7F88hEAzW4y9H6DGL6MkmST7PztI5p6V1n/53IDdxGHLzaoybC8Y6lBKcz4nr4I
 IHwMkAu78qRxqOikrIraBPYm+sTa5Lxl6faubo3XnWMcUgywnYvkm1lH8OlwWvzu5jsE2jXGJRN
 JLFES4BW1Pi4Udw==
X-Developer-Key: i=peter.griffin@linaro.org; a=openpgp;
 fpr=0EFC8E6F5578750D56B549FCCEE8B8D6023472BA

The first four Google Tensor SoC generations (G1-G4, such as gs101) are
derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
linux-samsung-soc@vger.kernel.org.

Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
Keeping both families under a single entry causes Laguna patches to be
CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.

Split the entry into two sections:
- GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
  SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
  channel, and narrowing its keyword match to (?i:gs101).
- GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
  Laguna), routing patches to google-soc@lists.linux.dev instead of
  linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
  match alongside [gG]oogle.?[tT]ensor.

While at it, add the previously unlisted arm/google.yaml binding to
both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
fix the C:/P: and F: entry ordering.

Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
---
Hi folks,

Now that we have a dedicated google-soc mailing list, split out the
entries for Tensor SoCs into Exynos-based and Google-based. This is a
follow up to André's patch [1].

@Krzysztof Can you take this patch via the Samsung SoC tree?

[1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
---
 MAINTAINERS | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..edf82c16944c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11594,28 +11594,42 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
 F:	drivers/net/ethernet/google
 
-GOOGLE TENSOR SoC SUPPORT
+GOOGLE TENSOR (EXYNOS) SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
-P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
-F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
-F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
-F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
-F:	drivers/phy/phy-google-usb.c
-F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
-F:	drivers/usb/dwc3/dwc3-google.c
+F:	drivers/soc/samsung/gs101-pmu.c
 F:	include/dt-bindings/clock/google,gs101*
+K:	(?i:gs101)
+
+GOOGLE TENSOR SoC SUPPORT
+M:	Peter Griffin <peter.griffin@linaro.org>
+R:	André Draszik <andre.draszik@linaro.org>
+R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+L:	google-soc@lists.linux.dev
+S:	Maintained
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
+F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
+F:	arch/arm64/boot/dts/google/
+F:	drivers/phy/phy-google-usb.c
+F:	drivers/usb/dwc3/dwc3-google.c
 K:	[gG]oogle.?[tT]ensor
+K:	google,lga
 
 GPD FAN DRIVER
 M:	Cryolitia PukNgae <cryolitia@uniontech.com>

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-tensor-maintainers-split-7f58f28b0d53

Best regards,
--  
Peter Griffin <peter.griffin@linaro.org>

