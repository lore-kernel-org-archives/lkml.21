Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975008;
	b=i8HVqWI7KL4i1ZEj65JU17FegOcq4zZdKxyDtXpW1ZM8OzFwZb2GPG+z4pma+XvLo1oh
	 wYJkpZld4S3iR7XjEN3bEjKkPlTlOqkRR/1E4GDFmTbS1yDcrrwBm/EoXrsxwqALDHA78
	 QNK6/NzOanjls0CBbGlfkQVjFb4VU9Iop3gguvsVZlcMUTbuNYaGmgPrcouxeCMbEXUXz
	 p9FdtUg7arNfBPvhs5NrKmk/X3CHcgu/iWHae3xWAmSgLSLjkWU1rcEZF1Nzj110Q5f7D
	 CPmDFhxvucR4tL3OivNxRfIa2Xn1ZuvQKAr0IHpJaxKgSoOIFhQtBUe6ZaJejMIb8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
	b=a4/TT2SweF3VxUwSxYGnGnHGWSjI1jR6TYqsIDWXg9RFqVEX4Dt+SgMK7wCZsQRyifkD
	 G/1TLzrMWZn3n15Skf0W59lgRqAwHLec2xJUgeCTo61XWb2+O7ro+jDAwQTt0QeJ7AFBC
	 FBNfvgYKCZCinHjxEbTiL/grFrHg3sRCA9I1aAXayONpMCbcoYz0SfNsQ9G3W0BJUNRGj
	 wlV2Go4zYiUQrihATtPBYz90tleVMRorE2wTsP+UY6vocOrg9qGb9/7jQNK0Bzmin9WVi
	 pAj0ejxE+YxRNsIQZhknM8zGvLXSRHVkZpu3l9q2hKPNzdIkcd+vb0xQx/KhbsERqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5A8606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5A8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1235662a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975006; x=1798579806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=mrqs8pAsfeE06rh110BSY0nBGoJlbApaHj3CXFuloWGxgl6cQbdUG+048+vpNdQEeO
         TplB7kQju46RP2hy4gMKzFxzHkKfA4SoUfajYMb8iBFr99RogkDBXC+Fi6OHK6N1hijH
         pYgO3j7qTMKvq7i+QnCwzYQWtfM7CmT6948QGcpMMRDBnp8n0uP6JWngfsfGf5fKtAUc
         g724wHncwHjyAV5oCCRuWCmPj/b8amSyCOZ3QqlpmdUjex4XHdAqtlChtLOk6Woc7o+n
         hq393+MNrdZgyecPVXtKwVLjyudMvI4KIMH78Mwj50McALEHDRGDRZ1vnI8X8J8eOqF+
         dwZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975006; x=1798579806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=tHTdJ9M5xVv/wI3lNx8hgHTa1aUUE7JcttqXHSD6EBH9tGVYCFUcTXvVE1T62huhy1
         cRxI3xKEghK1YrrE5VN4kV214r7CeQaBRBiPz5/x1MfSBQkYB8PlguYVYxchXn6ZcUwS
         xMckQeIv0e4k1E2kB/yfv89w+0biJ4IxT5bnvMhTZhdhRYdd0J21/Jq6RYH4t9TVys/u
         Et7FVKFOFtRFROTCLr8Qac1HE9g04xXHqcnWEYqOShKI5ws1B18NyP96ooEyaIuCcEis
         j58RpsyXRfHo7dESlxgu+zAy5PoDeJKr+1WrvjQM4+fL2UbetuXqImer3pGEMHFWsm5w
         Z6Sw==
X-Forwarded-Encrypted: i=1; AL+hErEMdRfdT2uZy1seSySrNqQVCRFtAAmeMTPC6rEX9PbeZwNXyl+y1+BJYf/op+6HdKwIzwfoMjeHwAS7iS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+xmdDT6nnNYMB/y4FxxnGxrV3vSj8QFPbGr+EWXOtXHh2jC9b
	NF3QijJ95OhKn7rYAlN1wrFHnvxRrwmC+NfSgAZBnybozEidnBx106Fg6bt+7hhBoQ==
X-Gm-Gg: AZFdTZfS8kVqDGuiawr/oCaaxsjpAcT4zOLnY5N3qnb8KgxtkWSPV6wkih2YqF7emc3
	E4yUMrGX0srv34N+pO+vR0ti/soQoVqML2HOklA0xqgnIaPcCtswVfW3iRZS8WoR4BBjDqTzhmq
	gwCuRJu2xnb+OKo+uyj8jQbyDmc8rdsCALMh8DaqBUN9WiuQ5XXEd7k6HXXsec3+hRIgHtYv1cb
	MXhIJpxQELQKTRteEVVxWLiuzHwcdqyZwqPQRG9D+5yJQMzMH33FFSd0QXJaHkHBf/1ZvNig/wF
	DGxqYYZ4YfCMgqsoCvG0Yt7NobsZNYH0H8xCSPdTQEZ1/ezd3b8K1vUTaurHB52usINw/MwFE63
	ACc2i6odCbmuTHkqPgHIRggKc78ir6o67MCdFl6D910OGZ9BAuO6/iIeZsr14FaHQ6pRkidClcS
	7cahnkPKOnSh8jIccspqxoDUW6ti7Urfn9XR5Q3pwZhzsUFqSDaLS0x5IAErYwEccCs7K7JETL9
	knV7HZyLm2ho6kxwVjrWgWluCpoitp5J7M5iGT/a5qcr/x8L91DGi77DkIv++cjPQy3r24a1H5y
	jzUTVhnP7tuhFFzJlSJO1uX6UQNd923b7kyVIMZy0Pw9cBS0DwBmYH2lc1RgNbYXNYlkqAKvpe8
	b1agYpFnB75Oo2toDp19yAk4yZkNtFwv4FZV8C+GHQLYk059iP2T3XHNpNuKI4XXFQFstmfGYUj
	UKU03MSW25EYc0plCy5awJgg1rBMsK6nxzZTUFsosdLCvMFDPfhAgkR4rzKuXrhs3whAuhOWpNm
	bl7HQBK95jeJhEm58GRItlnyZEcYRvt5ckRza4pG7TDdeccD3UJGdIzn4rLgHvXDXX9bdgtJxJb
	RXHYVKXmfL8ES+V7HIrsyS08DCS0NiQ=
X-Received: by 2002:a05:6402:f07:b0:6d0:fd2c:af60 with SMTP id 4fb4d7f45d1cf-6d2fa0cb5bamr1397621a12.0.1797975006207;
        Tue, 22 Dec 2026 13:30:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
Date: Tue, 22 Dec 2026 22:29:59 +0100
Message-ID: <20261222213001.1600696-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC,
like the two PCIe PHYs, but the binding does not list them. Add them as
optional inputs after the existing ones.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
index 1c9854a5c5720..75047c00af317 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
@@ -32,6 +32,8 @@ properties:
       - description: Gen2 QMP PCIe PHY PIPE clock
       - description: 300 MHz bias clock from CMN PLL
       - description: 461.5 MHz NSS NoC bias clock from CMN PLL
+      - description: first QMP USB3 PHY PIPE clock
+      - description: second QMP USB3 PHY PIPE clock
 
   clock-names:
     minItems: 4
@@ -42,6 +44,8 @@ properties:
       - const: pcie1_pipe
       - const: bias_pll_cc
       - const: bias_pll_nss_noc
+      - const: usb0_pipe
+      - const: usb1_pipe
 
 required:
   - compatible
-- 
2.53.0

