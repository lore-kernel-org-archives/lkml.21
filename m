Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668320;
	b=4GIC8VXk0Fvj6kZzj6a2cNq8L0mRq4c4Q40rTl/mhBRcdO2s4WLFYf5U0Emz+6et2V83
	 ckDnlXUJuHgMgf5S3tFJHDfSYBcEDXZPIQFRSToZ1w5AZy4ES6pMxdqUiBuANVaZga8V5
	 8qIlRFMSXLyjxoyusH4u6nRzCGxyeyDrQG2kFWKpWuONP3pBZ/ohoIEzAU3E8XD205WfF
	 KKchACWeAfhSorn7/w2zyCnzJUVoLX6+gnh/k7dPKIf1tK9GiOOJEiigUku1nw1SAD2w6
	 hJgDcdQuCkSHZpccIJUxeRyCEZiop3ekV5t3rbQ/RCzPuChM0wFomsyXNVaTQcesCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
	b=kKpeQr1OUZQdQbudw9jpqCPfVh1Ym/BM3I08TEKHlOCvsNi5dXSHf8yTeo1oorpXvmG+
	 6kEhvryHQooR5N2zkM6adX1A2nIp0JdHHG4Cz4p68FLW6g969MmyN4E1Yxf94b1OLI1PB
	 zgrlkLwc8psXh0PIxEYObMStLawHPzpnhm3tjneUwVQhVHvxGX3G2nPZCEuGhmG7NZBb/
	 O+yTuUMme+7PwFspbTB/bqgfehPjMwPghB0GTeIedJwUAB27cdwaDRvDUlKoo2bURzWKl
	 TkhH7lg/f3cT8Bu0XlI7WF5yDGVL7yaDnPoy8vsTIzAXzAJKFGWrUiYW2Wttb/Fa7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1C5606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1C5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3100314f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668319; x=1797273119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=mVk25M5FJicejDC64SulbZMOmSdYL9KzNO6CLNHKuDJ97tAl+VxnMEExx4NcXnMBMv
         BQwSgfyGEJQP4Y9Gu/debrpvLSMkYntj2o0OKndA+RoBPsDxOO+Ewq6tt9rNCqfh+UuE
         rP40ybMGU9NbZdNjmjIGlbs0JP7nr2OszqA1DgGFrK59f6m9Xi/ssOh7pHayGp03/OUx
         VJ5MxU0Oahswt2uLCq1pAwSVgMp0Y1IXEJil/rmmtFHatRuMDHoQlinQPmt/X9DYYVI1
         TwjtcWgjBVTPRWgqTpRf21DLvGj1IKZRmTVQTRcgjKis5eSreRr13c4hFu6gT1SdPMt9
         M/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668319; x=1797273119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=zpP1S52Wxqjd/oJn71P+rzSo5Ft+S0Bw2WrK2UHHMkH2b7fmRNftinBGutKQmGoUGM
         KObvs2gdnetjeAf1VFiCaHrBQjYq9+Ifgi1Rb2CfwaubmQFtnXHrVtWXkD9s8JKLcw2d
         Sw2/CSXaYbHq3uA37oH0mkvSJRcsGS+tmjOvXPHAUw+tqoM8QL8zi9Xx8lj+I7IUOCCr
         kDjrxlmRFNz4gHTcLf9h0yrnHhvDRVEn2pr4VVVbaUwSn1PgcWMxswYIh+M9AVsRxpEU
         ZDcFfyuYoCsqEE0efGfnShLQR6IVBZy8EbE0aO9KpPtjB2y0V9BumcpgE9U/UE93adsE
         knTA==
X-Forwarded-Encrypted: i=1; AL+hErGRz5tfbACbcTvSLWZt2T7qQt17ZeqReV+5JComzFdBhuFEWLO+/XtbPsGfKesCqDgKuzdeubUlH8kw4GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQjzkxvUhqq88Vxt42muiuWOAOT/SX0KPeFozl5DWTumJUjOg4
	3FXgQtSKa+wd1e7/S4bDsVak8blgR5BqfwR77i+HUA6LQIeZlnz7l35SCalSdw==
X-Gm-Gg: AZFdTZesG8DsZ81Bv3zIbm9HTxe9M0hD6riK2cf4xRFx7K9pvJOOefXOlmojcwhHeDp
	QoYbxLpYImIGvkDFoNyULJo+kVfjOCgWteuie/7JwnjKsqFUt/lpv/K79H1EowyVjW/eRXsG79P
	qLPH4eeJvYHE5RJ6yNyTFNtsSi3fSnpU4pOFSyTgQ9oEZk8pA1jhhWKogYg6aAzAKJx59GW0cmm
	2WClXtHA2aUN76YJzCPdC4d342dXj/FftrdhpBU1JRV0TvDw2zNPgrchoh8mz/beWoKixHLvFTi
	VFL1Cio8QqHLR4Z4Sag/6Lk1zmu8RydLFxC6fLuwqs7/auvthhYijKVQKxDYXHwf49V6wj9rub8
	7Tngt6mEMdWMNjafodJu5hLpzid5Ubp5YZWOlEJOvwktS8mLJW7jL3uG20jYBnXIcp0Nndm01/P
	lioMjCzFfzcvveUlhbFtHMDgypx6Md6g5B+A+NA5NZDAKaWQs8+XLFNgX/+hps9jQbtmNP+2yF7
	HvKb44CPFvIUuUZqOD0ngdG/GjgBqRiYyxMgZXtXotlKE4EPqwFufiDtDBJwaQbfZqHBaDg5mWv
	0FmB+/crPn/uCL+45v4snSR/Z5UNrgUoIr1keFuBOjZpq9pZn36tnJR2ofXC979k
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr15038731f8f.4.1796668318736;
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:56 +0000
Subject: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076)
 SoC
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
Message-Id: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=1844;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=c64g6fYCJfZ5W4jpVg0SSMG7AyVFqGhfkIXgjD43Cq4=;
 b=elDl7u1shkuTuYopIR1uZHu62oULEwqArCrsIjjbGjGLqVmQ4ERTlHTt0e2FBPxfa2OpIuozR
 hn6CryZVsqQApK3aIt+PByk7IQrcV4mnFYQSvwZCdp/skdpvROWqCf+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
in documentation.

Board documentation link:
https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
index 1673005a3d93..06a89f1c3165 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
@@ -572,6 +572,20 @@ properties:
           - const: renesas,r9a07g054l2 # Dual Cortex-A55 RZ/V2L
           - const: renesas,r9a07g054
 
+      - description: RZ/T2N (R9A07G076)
+        items:
+          - enum:
+              - renesas,rzt2n-evk # RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
+          - enum:
+              - renesas,r9a07g076m30 # RZ/T2N with Single Cortex-A55 + Classical CAN
+              - renesas,r9a07g076m35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
+              - renesas,r9a07g076m45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Security
+          - const: renesas,r9a07g076
+
       - description: RZ/G3S (R9A08G045)
         items:
           - enum:

-- 
2.43.0

