Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345969;
	b=FzAUi3lswxbP3JvzMN+YkairZ45ctD2XEIxWQ/YGDUJX6SuyhvtHNhaSrw1ZdLmqv491
	 U/omGbiX4YCb2RW5/3/U2isFwlKLhxRvEeglQRB/r/24Qha5IXvR5u8GeT4qN3l50Vxe1
	 GFIjNP+csdHdDoHfIKdu8/WCyWwmFNtzN0SH8sHKx2rJAjSrpHhtJ2mbNJHbwZod3gpZ2
	 3CdpkGZRePoNlkd5O58g1g7PSuKFkSe2Idt4igsTPG8Sb8bSeoxzowlJlxSoJPlzKWX+j
	 MdcbUmmIUJpGfSAcI2jqW/vwwuU/7LCqk8VZs54ZsVuDLFpdrL5OwvpUuzFyplIPg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
	b=jbqsKzOtdPaBnN/MGed+1wczPLYje8S61OH6wewP9ov4Tf5I1zbli1uEU74g2m/VoVlf
	 RR6rd4rVma9wLPF1YgNX/dlDKMkYAt7/Dz6FIU+mww+MY8t0WSflnQgAISQXMSnYnoAAb
	 VL7xC1G6XOe6739Fqr58BYxr6gpU1bg3NC6R9uXucnIuiJcDIRDwj0X891EU21pyHvH+l
	 5/mpghQNaQL7sD2R+yIwZHmB7L9reKaZwg9t3QMbEP/WShxzYIO2W8UviwMWiplNy/Quq
	 SH3u5H3KWD1+l06HjQkrKMGFBIIv1wfT5DczdQOkV4sTH7zZeSJqVVaWFDGUiz/gu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C56606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02ee04378so4503025ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345968; x=1796950768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=aurYJr5d2rj71qF+O/dRvvHWT0C+KeCBVaSnZ2Ta0OO8a9buYwQFBsrtitviauqjiF
         2gfy5wJb38qpabQi4vegYg1fBsg+PytUUhrg2qq9p17P9d+XfLrynXMFzR+fdgf6NYW2
         42HQblZJdqUtC+J9kn6qgR1k+VwHV/hC0W/DTp0bA9saU5a7kaGaYjnBSOCubRq0hSCI
         G/ok8OCOT1W0CTRd74QPXC1mjFYxFUYmWFkpdBgf4UZ5IMi626H2KqZdFT8lpNXfkED8
         eg4Xg+FOKKo3UsLejwgPoIlkGKfNmJinDhlEHWn6gNW2c+lOCBfSAjEmy4hU41W9CGHu
         s6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345968; x=1796950768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=dP4a9yLfyncaxcFvUnjM0b+vPWFUaqgmEgx8oQuBy5Iy5K2ydJ8HO7Ld8Q91XENP6a
         xFZIwsGzZe0VJgzIrry86vXzPA7F+hp8sVnv6lIhCF08iDdiUaKmRnITfTB2Zt7b388I
         xFEjnRiTEPwVcYp+wQ2b2ct9e1Q867Mi3nGSyu66W9Kv6lgn0RBW4pA/MFGawTKh0Rih
         uvx8vzV1bTrRdyYifdte15VkEzw6NlCxgm9k7tF9HyfHKZav8HZs558/fHWR6XR/NWwB
         VhcpGkEx7afTN0eMvIf1y8MywR0SWMhh/0+IQpAhHkUoIf8nW0ubRmATazyN1ePFdxgO
         0eNg==
X-Forwarded-Encrypted: i=1; AL+hErHYJnCWN/IV0AJpFGWiObu1gbRpQ3nlgd1iWidgHEphqbwPtwbK5RgRUTnSj6l1xFws0fuoETomGBPW6H4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YO4z+0TwqPAlVkf6++Mw1cUt3VaucynriFt5Rp7Nb/eIj4fgS
	dfpe149cvORp1IL/qlcGlGw5GmPe+ZQTAsvna70bqGR+4dlptbSGCoYU
X-Gm-Gg: AZFdTZdgIlEG3T2RzOMGG3lLNzmX944JFO+Jyt1XF7khZIi30uAHneXSQqxM0IT4SsT
	rhp/vwUwhppRfhx3GYQ8lMjKuoP1sbhnHGiFA1+IPXVMtdc+s6HBmV0QUrWAXR8QNWn7ElBFhTV
	exjptdH/QFcbg2LNeAzuhTklrfhYNP2X1FJ8GMC4dW2ftM+bHmwDUzkP3o9W8AnV0bfuj4g5dg9
	GXhfm4WF2h065+yHdM0QCZ4QoEo179qFnFl9GofM/dONz+B5jDaqqiFEvLK35nb1QBU0rJIW0Hg
	rrca4pqspi+QyJhI8sTMl4E4QcvmIu7hzXmOA78hlkINjMNS66ANSETtD19vl5oB78PAPbq/F5l
	r8mr5YEZbfcJ5mi0FHERYsi34B045u7IdjKf1WsH7CRAeOKWmPo4hjqS2+rI32qr0yD6JCMvRyk
	MdQrNO2F+li7nK04rvJRe8LYU6/lu1GCEy7nG7ujomTpWdAlpNM7+LFDRcq3wBr+pS+acEG4Y9b
	V9Zy3H01U4M7budv75rqlTy7xDNkHckfv8MeIzeGJdKeiWvPwDk8EhiDkPk91lQ/mj8ZcmQ1gqF
	2kTvSWyNd4iooXsPVikfiaNQUnS5x932S7oBbQ==
X-Received: by 2002:a17:903:2ec8:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f1ba23c31amr2760695ad.57.1796345968356;
        Thu, 03 Dec 2026 16:59:28 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:27 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:58 +0800
Message-ID: <20261204005905.29740-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

