Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950175;
	b=awj6HhBwmOslttv/0vmlfLrFoJV8VDG2bs1Zqb/q62OJmCwbIHuZOkzjRCzD/QJbJxjR
	 aBvQbYNUuJ0Q1U5gPIziravlgrp/mg6KtUjszSsGhMMVn4rl914hUlrLZGenoNvNSxRHi
	 I5WdjIyNXwrv4PIeOSKpcrkXRn3MuHSWfhkrGJWXOzZSQDv9jysYgbcGqBklSwH9T/8v3
	 nhxCvH3AS9SpAyZ3EpgvDcw7468G8u5i64tphsbQCynR/3YTCTk0aTJSUCSMOjgjA5NCn
	 jDyHdHPR1rMZzrvrfdGu4/hCY5R/7r7hT0rK199GsxlRzQWkVYavbJXRKQ/AbwZxIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
	b=29caOzGZ4VQI1L5yGPB/wBZulBjG0scJGOciPM83dygW5qAOB8ycL2bfPiblZ1knOaB0
	 7+sdZuGmuqkK38s4yB0w3Bhb3wHPStCVaN/d8Rt3NH7Ct0sqPp0oTJc5aL+D59ieeIqln
	 Sfl0FWmGkmGPn5cgRvHWqRVDbHhAWEOhntlH6VAKejDcNAki5Xfy6me55zHbGB7fpIqqT
	 YnIS++ABooHEL0lLmmHskPTiI4ITUSQk+oKomTJDi2Nb1GK7vfrei8zwlopK/0Lge8aFK
	 9h4yX1g1+bXgxh4KwNRjboxflr/guwgUZICeTfif/wlEAWYoeKSaOQRLOmrdfg9kBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70207606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70207606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so5991491f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950174; x=1796554974; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=zUppeI54lh++Ch4gTW0f7WKoQKlGu55ZHKCQ9ZVFR5dxAhX62PJdhw+KIc5pFDAXIa
         7DNk+rpWEAd2buj+CtX0dDCHNhV77pnkuwRuILPCwf9ySIZqqKAUt/yYLGtKxK1ebCEH
         6DILsI+FCgH5fa/c3+MYw4da5KyDRbdGTl5cBnUoKeScTN7axlFfBMS6pwJBYg/AbyH5
         K/qEIo/+MKS5VbQNZ+JQCck8teu8avq24utMFitpGLBnZaqZh9/D/ODHJSm0Ejnn8R1C
         cJa6kXqEpkX6gNdq5CIckch2WFzce4Ub3nzpHYHShR2r7YRRHQ1wcCtSU+UL+ZFbapZh
         jnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950174; x=1796554974;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=YeE5L9EmdKnVK+FV/CWamIX+QXuNoLnPwX9dM68G/H+eKpfzjo2MmOoqgbzCqkjHcu
         iKR5+pgYeA0eKYczu2zKx6MWa0wqWrpRXCAhtmMkb3f6rmMbBvZkHr4WyU3ZMeWnFBi6
         41hJ64qvjB2o6n6EY2oYn2j1R67rKlMDFHJrYv90cULLAiuyvG+vhnyELWsdk+vDNGtg
         TedZeP0LPyyUMcg1jBWoTJ68NKGBqtSiSQq9L8u1gQASW1xWnEDTc1dXJRUYpfHEUN50
         Azm1Xop1ELmVCcoGSFp0YSQY19ZYlaincMj3rWWiRNfkjB8RmW9boaLfjluEDs2w5V8Z
         CqAA==
X-Forwarded-Encrypted: i=1; AL+hErEo12nFlcwYsgtEGIdOo/MZ6rlG/SjUHACfjH0A1Du/2fJp1CWKFe194QQYehrjnwwNZSdP7r1UVAofLv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z//jdpNjvaBB47KUCeFxpKQdJN+5vahTcSqRv7LjHcCPmPwATw8
	f+32Tvi3x78imPBUHUX5axSbevFioPcXH9GOj5a/ACJSUDgywjGggyP/
X-Gm-Gg: AZFdTZewIP5ouaptC64fI4iB01YFYV1XG1MF7fgCtJwvYAUkPtCfJNRRkMyzXgQSlzd
	LnbHApnWvnJAJ0vhOcsmS4TkHtkeYZVgP/058qPFUhdpu48VEgI3Prb+WzLeP6+fvFK7XkHgkvd
	Lr3F+EDuzY/HubZWPv+4czy57PxMXjUzaShlThzN34A8+Ft5k42KkHRAlzXDW3emoJXM5QT/PGz
	55QrgeoPjtygs0+exmLLjuybXXhmmk/tyhIs/XSwcoFiYYwOqcC4m151zEwep7L8rbCuEwrB/ux
	5lYy+Wp55IEwJHcUB0Zwdys7054IY5KyhBHbsMWx5+A3XQxXPrb1b7krVC4sicFdGXwNRf+EH2o
	RXY+O8IYQSQZvjY/AKCdF8GKPGbCEmZSPekwnZkLcB2k21RsDq/tVxxdmlwjLheEECg6RBHpUkW
	0HtXFrJbEiCRMjexmlrxe/PrBgCbG4grM+Vui/MmplMDZlxVHHLLAfOGMFTHw6sZ04yrY/iOyH0
	9USGVanwLd4CJRmM4sF/wSPGjYXAJRuOGYIT7JTyIOqQ8pSKvY0cpF5TwgAIb90bLTgqDcVW4O+
	NgeBXn7NYkGovZJ+nYaXU4UtkEY1O3h5MaieyjOEUT4YOFjzd6JHkS/AXCT+vTwK
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4abab02d216mr57346993f8f.7.1795950173479;
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v10 0/4] Enable USB2.0 and TSU on RZ/G3L SMARC EVK
Date: Sun, 29 Nov 2026 11:02:50 +0000
Message-Id: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAFoGDGsC/22Myw6CMBBFf4V0bUlbHimu/A9jzLQdoIkC6WijE
 v7dwopEl/fknjMzwuCR2DGbWcDoyY9DGlIcMmZ7GDrk3iXAlFC1lKLkTzLX8OmKG5d1i5W1GrR
 yLP2ngK1/bbHzJe3e02MM760d9Ur/VaLmgoORorGlcVLok5nygAMSUG7HO1tTsdnpqtrrTdIRZ
 OkKMBqq4kdfluUL/AxtROcAAAA=
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=1811;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=2/jYRA4WPh+Em2dezFyFKSG3TAI34GYttJrfzXD2ZtM=;
 b=BTLgcrUKehS506b7NJvbN4e7CbIn9B8IqXN1dPUHcPMLK6hK82+z0cuxz2LcMPWa2iEI6qAYl
 yELBmZ+/oOFCF9Zj4m3UOjGFPBKBo1eoUuMbkl0bCUP5VJeq76g0Ff1
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

Hi all,

This patch series aims to enable USB2.0 Host/Function and
TSU on RZ/G3L SMARC EVK.

This patch series is based on top of [1]
[1] https://lore.kernel.org/all/20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com/T/#t

Patch#1(TSU) depend on [2]
[2] https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v10:
- Updated the IIO channel to map to the hardware channel
  specified in the TSU node.
- Link to v9: https://lore.kernel.org/r/20261125-usb_rzg3l-v9-0-ea14d3ab8a53@bp.renesas.com

Changes in v9:
- Restored usb1_pins to fix over-current condition during boot.
- Link to v8: https://lore.kernel.org/r/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.renesas.com

Changes in v8:
- Moved patches from [1] and [2]
- Replaced place holders.
- Updated commit header.
- Dropped redundant nodes from board dts as it is defined in common
  board dtsi
- Dropped usb1_pins.

[1] https://lore.kernel.org/all/20260812141940.246223-1-biju.das.jz@bp.renesas.com/
[2] https://lore.kernel.org/all/20260925061617.127349-1-biju.das.jz@bp.renesas.com/

---
Biju Das (4):
      arm64: dts: renesas: r9a08g046: Enable TSU
      arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
      arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
      arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support

 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 193 ++++++++++++++++++++-
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts |  49 +++---
 2 files changed, 217 insertions(+), 25 deletions(-)
---
base-commit: 208b67eb418aa4470514b6ee919aee529c2e2a4b
change-id: 20261104-usb_rzg3l-16fe5cc8a82d

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

