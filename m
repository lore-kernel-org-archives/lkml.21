Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489792;
	b=1hLnKVKPejk/QQxX8CeGWD6KaYgyShYt+sBg/WMBNpXtzpzXFHZzQPK1fNnHyhcm+rP4
	 vQlEDG3gWBAqn3DDIZzSXs6vPq5I44I9oVpqKFj47iYNQPzhK9CXE10Ma6mZ2XgEcpHeZ
	 D3Oi3lJivmbxGyBXj5NgfqBlBSWwF+/oGkB1Ybusrh67UPd0L/IWQafzsGs2LwbQV5+eV
	 d5MKhq+zIldsoEUgU8OrAuI4UwdPoC49z/46U6Al2E08Y5FDsTT5p5qMKuwS4dwH217e/
	 2ESaYoFnlM3gy+qNk7ZSUtHF1VKOB1DKfNR0i3vYzZHmxz9PB3DHXPyK3vbyAYgyh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
	b=jVplMtOH8H61Ptcj5Xq7eCW+rrG1U7vrreJthb8UjPohUGlqPooECOEodrsdx5pfZoXZ
	 N2JkNSFtj1gePutLNZszC13QVAyzvYnPKVQNkZPwTVVFNYN7Rmy24GqA208HUfamkdr6n
	 p6P4CwpuRvJqJKKg/SEoIXTxAL/NuuRc7RPC8bN1/JVWjmwpx8tdfcGu8yyGqbnEdQo3o
	 i2UwbNFe+P12kK/pa0i/U4P2Nx69Is0vmx3sBCXxfoOKE1Pvv/UmSQ24g5xcrIKD8bWqw
	 OfiyU8EfwxALbaVXkLhGM5OfVajsBfrYF5CR3ygj9gZ68mBpu5O18NiHXCpeT+nRvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E464606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E464606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso18297985e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=lP15iKSNjV9OiqyvMFGMNSqxOncvHMivmRrdgs9gu/wxXUmvFRzhyHGbaqhTyMyEWC
         jkOZT0SEWpdgKo9c+oSQcsK8egMQFqAKOWiyNHIWmjMN+87CrBDq5IuQ36qqhbWxiVgX
         RAucut5WxHMElk18kv+280doepC5nNOd+4YPf+zgnWHe1x6kWWrJa8yeJofbb0+felWa
         WvFdTLhNry0B7LZCdxSp0GoiwLJT1sd2Inw2oQpPz8+KlOCcF1jt7MfgUr/wJbqAja1X
         5MmeH74xxAJ/dYgzcnTXV/vPiz0zFko/UGGm4HrqAYj2BI5sLbrP8wawpGc2YoGuzO5i
         3Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=sHwRdE9fW1PpR7oi5wp7v3E3TgBi61sP51uEzaIaZmNcFhizJpF8ZEAzIH3WtE2Vs1
         yMPhpnedHGDzRbY6yX6+rkuJYAcM2J1rDPufMdGmhl2EPq0qosSlBpfs+1+fYe9Oc5Ab
         Rmt9VsYFYMojV7OmrW7IE0p8ZmTqjMuvxcZ9Vvi2y+uPjgIHoaWYpFIacENvmtDI8hoN
         T0G9G/Dac9W+CStBKMFda4SjyIDX9hTzPfSlC74Ghev6WGoHm46T5VGUvtZqlqMP3IHb
         4nVH51n2kDGgu+HFGYspqbY0236ShLPleSYHMaYg3Nmz0Q4OWpzPRq0V5y+5W5erN/Fu
         NhWg==
X-Gm-Message-State: APuU4Z9r3XkvQc9R9+ezzYU7bpU3twfOFZwkYgX22jQQArMefom2mZ0v
	lh+QYJph/Asz4zApXftNGv1l+jwTVSETNLmESOfBPb1BXzfOgR508PXa
X-Gm-Gg: AZFdTZcooLEdk5yU7lcV32RcOI0/FopEfuHbrmSZQ/Govm3uGvqyPI1UyhOQ7ZRUWRs
	TWXfqFyGtVRX48MnyriLY56M7L7SduMNtFrjVIhUAIV4k17Y9LDTvAA+jy4UgGTNoB6DE3sbv6r
	yAVEEkTrTNp56CS2LP6N4Ux3uWp1Zm5iPRr8njqsreqCdK7cSLD3H1fcfXYC6cU85hsBZ7zZeXu
	vYapfAcD70rHH1mgC9uCB5QI1KLuHmZShhwaCof5DpQdNE+/9J1/nopYMZ5tPj+oNnZilNn2sK9
	bQqCu4chtoG+JaYTLhL+muTpSmcEsja9NRGZz1Dtnahk4VdwUwlHndM5hsG+7fiBcr6XEILAWuo
	1rOLK5qzVT8YExsGhqshnTcB9RLbRFcAHaDtWv5Rf8LV9a8Y2D2g7E3SVRj67SH+aQ/+D7JWGEo
	F/MV4FThOnNysHvt2tIBxVOI0blcZzRmYv9pfsHXaFt3d7FtoASXLnQOKlHjtLyxpVX0Iqj312S
	+F/JyMYijtsZ+kiJWZlMsbp3u1N5T1P+maCU6S0M2Zn4ryMvNtI4fe5KQ0JCMMXZ9bXwyE/P7Xn
	NNd2l+90hFfs938jwz/DV/X33BbYNPRm9kA26y7Q9RKXvEbKnoJRvR5q+ryhmfVCNg==
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr102876975e9.35.1796489790645;
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/2] Add RSCI support for RZ/T2N
Date: Sat, 05 Dec 2026 16:56:28 +0000
Message-Id: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIADxCFGsC/32NQQqDMBBFryKzbiRJNZiueo8iMuqoA22UjEiLe
 PfGHqDL9+G9v4NQZBK4ZTtE2lh4DgnMJYNuwjCS4j4xWG2dsbpUqw3N6eCzaTn0HEZRztvWDRb
 LotKQzCXSwO9f9VEnnljWOX5+J5s51/+9zSittK/c1XhEj8W9XfJIgQQl7+YX1MdxfAHx/arIu
 wAAAA==
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1317;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=o2Lo1OsmpIBT4JZAmo8fDktSdJ+OHF4WSY6+AMFP4T4=;
 b=ur0JFgUrfaplKglecR2YOjxav7s3UgJiMP+BPnOPnUbYzSbexlnCy7G+/vWAxYTqFS3Kaa+40
 ku9ooJ/vZyUDttLP6wwO1yQTM4liUaCKKkkLsCVBRPuFCQ+HR8Z5ADj
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is that its serial clock
(SCK) is connected to a CPG mux that selects between the PLL1/PLL4
dividers and an external clock input.

Because of this clock topology, a separate compatible is added for RZ/T2N
rather than reusing the RZ/T2H one. The driver can tell from the clock
frequency whether the external clock is in use, so no additional DT
property is needed.

Patch 1 documents the RZ/T2N compatible and shares the RZ/T2H
clocks/interrupts constraints.
Patch 2 adds the OF match entry and earlycon declaration to the driver,
reusing the RZ/T2H RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (2):
      dt-bindings: serial: renesas,rsci: Document RZ/T2N support
      serial: sh-sci: Add support for RZ/T2N RSCI

 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 drivers/tty/serial/rsci.c                                  | 1 +
 drivers/tty/serial/sh-sci.c                                | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: aefb2932fc3869865e001ba6fe14e2781f5b23d6
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

