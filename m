Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063640;
	b=2cnEX8pher+vFDyb5NBy+1OC+xfmvNWdjCu9XUTa7np+yoRT3+qKCX6PGVya1KwWTGBk
	 AjhOZ3dXC5ikIynJIHqRtFVG8zwobc1/V+NRAtRyGIkyXCWHV4KJYKqD9/NOiH1BB8Fd7
	 r0H8kqtsh5jafrKI98ZKiyA/HwrsCYR4HV6eeSOAncN1VMywBXfPcu139wARgyVXBGI1m
	 Gdf8G0Rt4S5hUVvjNXMLGj1r/9P4/ztEI3WbGWa3gi7fUOVPKkzpeV86PYPU5C79/HThx
	 QItsPPrdblfJqGVGgKrZ9UNQyjqCFsocy8BMYyhhP2wD5pduFp+II9u7Q3ENws2l8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
	b=p76fKWR7JBkeLkukO0OHR98jlx55agelBw7/9XlZGsE2v+LtJG6v/yt5rns6GxVC7Di6
	 2sPRRG8ncjPp6wOUVobSuaZTPS5sAs0o0/hwDYUzNwZp4uS98ox3NHsUCNfsQyM5qBwbM
	 FJoDc8YAdugtlZdgQXrO8oW74FOJx5uCbHrXT7wgOoSAGzvTMAsppNSM5GmoONIoPo/S3
	 SDPZl1X9EMuxqYAqVnJTrpIxz7nz9+N7boiot/5xGtrjoUaty1AlePCuYFLEThX53Q3l/
	 luVua3yvYwBBRPJ40gRN7mXy7rnq0goQfwo5sZgmDdM7LYXfmSOG4j0QGxX80oAPCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE51606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1849523f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063638; x=1798668438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=qPQ9NWTQoUeWOAc0FRQWFh9YHyMPDWc3jtWhAOQz7hCke+ABgVyCT6QOTmscvAHe59
         RnO5Vj02RX/NqTbJomx/7wlkqcrnQw2BVJ+PWkrl+3+hX4RtaM8MnubJO/yGUNA2ejGU
         Od/0jRTPvRiQCbndhbElucvWl5p6o7rA/Q7QYQlK34UrnEEwhnSPEh2fHejixJBVyq1y
         kqB1/aCOBx6/i7eLVKBpiyMO95rJBZWuXK900UVXJNOytPvWclVeed3sBM01kMgCQvgx
         fVolu9SW94QRYZ7dAiywC2ols5dKHdOhOVDuqjN5nV6DNG4YK8DCi/W54wJBAPy08qGX
         e70Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063638; x=1798668438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=KaTdx/ZkZzTCNHn9q4/jRyhG9WffHd02W+2BS5VvVlneTgcOKcB2A/bcURczjBV7O8
         PzhLGB6a16zjOpCAOGeET+KP3vYNOP7APXDkmdJdxn89PhkTxfBIg/1bHpJMkm9xu2kA
         RLyU7wIZCOsfW1pPHrGzroC4BAlrUgJ+ail6RJMZfGJkfixOGiQHw2hINqTYADRH9EWW
         Lr0doGcRvzdFaY9nyygbsIIMrq5fQbDl/C9/C19jscUoLHCS+n/WXV/428g5AFniXYu0
         Mk/hHIImx8XSBEVFsXL68H0GSRIVwBiNtLztFX0LVIqpFwniA0oFDLtv+66scfB3XgBi
         JDqg==
X-Forwarded-Encrypted: i=1; AL+hErH1Chht5iLsGWAREJ+mrmgbh4mtcXxYD/ZftXEgjdUF/mnvD8qOxHlHrJoVehLwjd+dVLMnW0dr0nhl89k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1f5rNEJctfOooMxOwG/PFjydQy88ZimlNs7wC2qnqRW/3/r1X
	BnRRNamy+pea/P0wUqDUPZeMjFEK+JU1jS9q7SFU5gqCEa+HtIKtB29s
X-Gm-Gg: AZFdTZeECBukEb3vcV5wb/BQHNnsAsjTgEmEvfnutbslkLuK7EPGrOeLoWtBP/77ksb
	sNuUF2AIQchWgAtoH72cIo2VVYOR43DT4xnePTgfN3jzgDMuKLt2QuTd4lJ109ifmZUt1UNR4Bf
	Qv1HAAk/OmTpApdgsWjQ+itCHs3A0Chmb0a0/ukdz0eIlcGkq2QkxX0dsJK7Si0C5X3azaqIciI
	ali1GzLKt0BnH/hn70M9gxjuQrAKSRnuEnKBiDxgDT88VB587ziCwjyHIlEniw/Ania35RLXobt
	idhRVmb9+IUqsm5KVavanwGPEVcc2AldHUAShejN1W7WpfOJe7dIbLUmUmd4VMynopdFluxPcSo
	COE9YAg+FLBwZU1vxsxUBePfH2J+p0s++uyG2q9b8NzBDvWHAFYTDL8492INA0/V9R8pQ67IsMT
	4oEb8qPRyFCbMcGquY1Xc4AThYvTlKfQn4l4kfqzR3pnx2S4yZziCsdnpFJOk8zyC0Z8gXdU2ip
	Qnu48n263/RzdoQd1Jlmy0PMnkd3U+OWLB1E18N+FhNNjjnW4YEauoPRjAB8aDr2q4thWN9RBnR
	hHatnyZwj69BE3tlLpx4/KBUklUlLwIZouVe2oypCTd/fib7mVceQY5icmI+EsePBmw7i2b5wLU
	ueGtCygYs5T5KTqK73kgrdPvJlS2OXU+sEycE7jPWl6J15PnktQ0DKSXQbikIlkvjVrOdSm+Gmt
	Apzup7itLpDU4fghxpwUgpq3JRulEA6g==
X-Received: by 2002:a05:6000:61e:b0:4ef:d98b:c084 with SMTP id ffacd0b85a97d-4f00dc0148cmr14955002f8f.23.1798063637829;
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Wed, 23 Dec 2026 22:07:02 +0000
Message-ID: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi All,

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

Cheers,
Prabhakar

Lad Prabhakar (7):
  arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
  arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
  arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
  arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
  arm64: dts: renesas: r9a09g077: Add ETHSW node
  arm64: dts: renesas: r9a09g087: Add ETHSW node
  arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

 arch/arm64/boot/dts/renesas/Makefile          |  44 +++
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi    |  78 +++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 ++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 125 +-------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi    |  78 +++++
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 126 +-------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 293 ++++++++++++++----
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  89 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 28 files changed, 1300 insertions(+), 290 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

-- 
2.56.1

