Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611152;
	b=UGw4DNh7ENWJFQn7aKjxH2HVbiF/veX8s5XAe/GkEgoucggEAWot4HgZbVBhJNGnxvtJ
	 BnfLv8gPRnDtrrdSfz/0f0ZjVQ4AuftxwQ7bbPEs853O1TTHa7zQ9rXgVjOAGhEG+eBfe
	 n5IlooLfvNkIQSmy6hXDemHG+DibiJAGnpLUauo6mE6pN9PcBtc9CPFm68xDXvgS4UXA5
	 VqUaqVbSJRuhsUYjXrYm/wWCDNVGqWWE2UxpSewZe/BC4+7YqvK1qlmHqlDNtCMInBBKO
	 TYWe3R61Wv+aEmGdiZNCk8v/L601oFzoYdPCzmfQ+Lmg5d6gzmbYro6CagZF8xUswLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
	b=zhrUiceDQhSftitQaQEic/zO/ljcoCQGYNJGPDOZS44OcPKzyJxYguNyurv/Mn9b+Y6j
	 IblBE6Prg3GxlCOvxb4Fzsl+qQaR5aypnttS761oiaY7+iW2dAcZATkQC+flrggo4PWlf
	 v6uMyZ4wBOQdjL2f0oyKXF19Lw3bTwGb7091zLvCooyd6Hr6T1jT4BoK5CdCXxybHbhv3
	 /ScmauRn6TeStsnhAXrbXn4gUhswQH8pAY6duHUa3gKnGFFD4IEAB0vyRdczW/kt0SkS0
	 Mi+HvK8MAu4YuGf74D7QzT569xWhSb22vnpejk79XKPUEE41Za0USbb8jfbdxeEcPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv76+Ifk;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FBC606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FBC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv76+Ifk
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so17693401fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611149; x=1798215949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
        b=wv76+Ifkk385fa4zFsq4SZfoqsTEbhMo55ttuJMUxIskLEljvNN1xeD5YAxtMPvFz6
         qoNZm7w8VjakuR+6zmOVL5LhJMcFhP6Sikk1qSVBQnqUDRBqF2DVSHfv+/4r2/y65I9d
         /jFk1Zrk6dQsLgd+Xarzzu46W6HqigVG3qZXDvtBmzEp6H86zYHEOdI1S6i2P5prG/YT
         wdulhEDcCMzQoedYCZvmgnlP0CPCD8DrLyWeAgPiuBHQXPLHH2VLjiNL1MRwHMT6ClCW
         pVtL8MqFJE4l5IwivsfNXUICOojV7rJ13KxGUP4VIY+CjYNtv1Ue8okpcc1uxyeceDz2
         sWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611149; x=1798215949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
        b=rMWjbS3CnZcD183DAzoe+dn2RsYEPLD49nD6queYwlHV/ZsAi5sQqjaLvOVYUHDaEv
         eCYKU7Dd2tGVN87r40zpU/z5c1PzEqzw0Eqwg4UXkNwCj2O3IAdnIolxAVSjG8Y8MdoG
         6m+riQxSyE4aGN5yVLTrIGGWI7ecxbNbWG+WutvVDrUrSaa/RNXUCnt+kEIweunh41FF
         pQNSfMGzKzV8VK3RAnYMGaV0wRp06CPDSe2o7ke59CxcJd7FgZjP7Mq6zsaLE/To9bGY
         RE6wadFQ4xIodBr2uaSC4vVgFyG4xtsI4l7fGb+bD4J9qRErZnJfuFuvrpLhJojZziKB
         TWnA==
X-Forwarded-Encrypted: i=1; AL+hErEsNIrCbrob++ccPPMZ+jMNBdHDcgkKn39Csm/dG8o8aMcLdOUl5yiUF7oJBPWSebSK22bACQNb5BfBsOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoeUZNPzRAaWOJhAaaCHy9/DADaXsFyMIRHpG/ur76F7aAf1U7
	V8KgmGDBeIzqpd9fSY21gTUykF9OWOWy4OhJHiAAegEMnESy8/a9UPpi
X-Gm-Gg: AZFdTZfYbcg1eEthPn1so6RW9y6yzX0kh3srHAM6tgKeKd0oaKielcXcgkQ2YEKApiY
	IqifxWcTEltTf7TjUbd/EKo+3wp+ywJd84ScyWiskyRe8vfZzInoz1XsNZCVvMQqcEbFybWu0xd
	yYR+DKZnxYGLLreLqvGbYNn3V7Gzt1e0mfKselPoZkpx8HY5M4oZGd1pz4/0txBjTDvwvT2kkah
	kNWx+W37DqtAlbIJynEor6Qqzao7FU3fELd4NrkDeqZbGQAmrfb4cF+bZapGIk4cdCRsAG7ZTPP
	ycg+iGdWa54e5CuFKJM0xHtneuZBZs4d6foll8s21rXU4Ztz0v4eWjLQylVLDRcg046AfF0o15F
	IEv2dMV8nL3eUpHTf8G/FH76t2huMpDQrQS6laOQu/l5zOBRMDk7Ovw9G1ux2Y5TWpZrTPBgpU0
	fhAdTtsBwTMjP3mcDe51B0jY2mJXGOmbVPAxDJHT6VqrYwVI3z+5TS9uKzCEqxC0q+SWRIfHsQ/
	Kd4AvEvLaOFh4iT+5zi7wBO2jQ7k+3FZa/eSkOB3zSJq83kGRr72R7n5OlykEZTHgd4cZGSEfWh
	GVJknkeEyrtNdYGL+xJmwpXvW8AXOeud6kGSrUopGF5tOqA5+dzgi8Q6/z+HQBsWOeZ+VpEJRoH
	CiLevE3kibTAwXFkung027gdFbCDv/hk=
X-Received: by 2002:a05:6512:65c4:10b0:5c5:4c68:1372 with SMTP id 2adb3069b0e04-5c55ac81ccfmr1223396e87.8.1797611149367;
        Fri, 18 Dec 2026 08:25:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:47 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 06/13] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Fri, 18 Dec 2026 18:25:00 +0200
Message-ID: <20261218162507.144870-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Add DC register definitions with additional fields in preparation for
adding the 8-bit CPU interface (MIPI DBI). Perform some cleanups and
alignments within the scope of this change.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dc.h | 126 +++++++++++++++++++++++++++++++++----
 1 file changed, 115 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
index 0cb0515968b35..d22d96f316644 100644
--- a/drivers/gpu/drm/tegra/dc.h
+++ b/drivers/gpu/drm/tegra/dc.h
@@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  DC_COM_CRC_CONTROL_WAIT (1 << 1)
 #define  DC_COM_CRC_CONTROL_ENABLE (1 << 0)
 #define DC_COM_CRC_CHECKSUM			0x301
-#define DC_COM_PIN_OUTPUT_ENABLE(x) (0x302 + (x))
-#define DC_COM_PIN_OUTPUT_POLARITY(x) (0x306 + (x))
-#define LVS_OUTPUT_POLARITY_LOW (1 << 28)
-#define LHS_OUTPUT_POLARITY_LOW (1 << 30)
-#define DC_COM_PIN_OUTPUT_DATA(x) (0x30a + (x))
-#define DC_COM_PIN_INPUT_ENABLE(x) (0x30e + (x))
-#define DC_COM_PIN_INPUT_DATA(x) (0x312 + (x))
-#define DC_COM_PIN_OUTPUT_SELECT(x) (0x314 + (x))
+
+#define DC_COM_PIN_OUTPUT_ENABLE(x)		(0x302 + (x))
+#define DC_COM_PIN_OUTPUT_POLARITY(x)		(0x306 + (x))
+#define LVS_OUTPUT_POLARITY_LOW			BIT(28)
+#define LHS_OUTPUT_POLARITY_LOW			BIT(30)
+#define DC_COM_PIN_OUTPUT_DATA(x)		(0x30a + (x))
+#define DC_COM_PIN_INPUT_ENABLE(x)		(0x30e + (x))
+#define PIN_REGISTER_INDEX(pin)			((pin) / 16)
+#define PIN_SHIFT(pin)				(((pin) % 16) * 2)
+#define PIN_VALUE_BIT(pin)			BIT(PIN_SHIFT(pin))
+/* Pin unmask is 1 bit above position of the pin in the OUTPUT_DATA register */
+#define PIN_UNMASK_BIT(pin)			BIT(PIN_SHIFT(pin) + 1)
+
+#define DC_COM_PIN_INPUT_DATA(x)		(0x312 + (x))
+
+/*
+ * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow selecting
+ * one of 8 functions for each pin using 3 bits. Clearing all bits sets
+ * the pin to its primary function, while setting them to 1 configures it
+ * as a GPIO output. Other functions are unique to each pin. For details,
+ * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
+ */
+#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
+#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
+#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
+#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
+#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
+#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
+#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
+#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
+#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
+#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))
+
+#define PIN_SELECT_REGISTER_INDEX(pin)		((pin) / 8)
+#define PIN_SELECT_SHIFT(pin)			(((pin) % 8) * 4)
+
+#define PIN_LD0					0
+#define PIN_LD1					1
+#define PIN_LD2					2
+#define PIN_LD3					3
+#define PIN_LD4					4
+#define PIN_LD5					5
+#define PIN_LD6					6
+#define PIN_LD7					7
+#define PIN_LD8					8
+#define PIN_LD9					9
+#define PIN_LD10				10
+#define PIN_LD11				11
+#define PIN_LD12				12
+#define PIN_LD13				13
+#define PIN_LD14				14
+#define PIN_LD15				15
+#define PIN_LD16				16
+#define PIN_LD17				17
+#define PIN_LPW0				24
+#define PIN_LPW1				25
+#define PIN_LPW2				26
+#define PIN_LSC0				28
+#define PIN_LSC1				29
+#define PIN_LVS					30
+#define PIN_LHS					31
+#define PIN_LHP0				32
+#define PIN_LHP1				33
+#define PIN_LHP2				34
+#define PIN_LVP0				36
+#define PIN_LVP1				37
+#define PIN_LM0					40
+#define PIN_LM1					41
+#define PIN_LDI					42
+#define PIN_LPP					43
+#define PIN_LSCK				48
+#define PIN_LSDA				49
+#define PIN_LCSN				50
+#define PIN_LDC					51
+#define PIN_LSPI				52
+#define PIN_LSDI				53
 
 #define DC_COM_PIN_MISC_CONTROL			0x31b
 #define DC_COM_PIN_PM0_CONTROL			0x31c
@@ -303,9 +371,15 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  UNDERFLOW_REPORT_ENABLE (1 << 0)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS0		0x400
-#define H_PULSE0_ENABLE (1 <<  8)
-#define H_PULSE1_ENABLE (1 << 10)
-#define H_PULSE2_ENABLE (1 << 12)
+#define H_PULSE0_ENABLE				BIT(8)
+#define H_PULSE1_ENABLE				BIT(10)
+#define H_PULSE2_ENABLE				BIT(12)
+#define V_PULSE0_ENABLE				BIT(16)
+#define V_PULSE1_ENABLE				BIT(18)
+#define V_PULSE2_ENABLE				BIT(19)
+#define V_PULSE3_ENABLE				BIT(20)
+#define M0_ENABLE				BIT(24)
+#define M1_ENABLE				BIT(26)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS1		0x401
 
@@ -456,6 +530,22 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_SHIFT_CLOCK_OPTIONS		0x431
 #define  SC1_H_QUALIFIER_NONE	(1 << 16)
 #define  SC0_H_QUALIFIER_NONE	(1 <<  0)
+#define  SC0_H_QUALIFIER(x)			(((x) & 0x7) <<  0)
+#define  SC1_H_QUALIFIER(x)			(((x) & 0x7) << 16)
+#define  SC_H_QUALIFIER_DISABLE			0
+#define  SC_H_QUALIFIER_NONE			1
+#define  SC_H_QUALIFIER_HACTIVE			2
+#define  SC_H_QUALIFIER_EXT_HACTIVE		3
+#define  SC_H_QUALIFIER_HPULSE			4
+#define  SC_H_QUALIFIER_EXT_HPULSE		5
+#define  SC0_V_QUALIFIER(x)			(((x) & 0x7) <<  3)
+#define  SC1_V_QUALIFIER(x)			(((x) & 0x7) <<  19)
+#define  SC_V_QUALIFIER_NONE			0
+#define  SC_V_QUALIFIER_RSVD			1
+#define  SC_V_QUALIFIER_VACTIVE			2
+#define  SC_V_QUALIFIER_EXT_VACTIVE		3
+#define  SC_V_QUALIFIER_VPULSE			4
+#define  SC_V_QUALIFIER_EXT_VPULSE		5
 
 #define DC_DISP_DATA_ENABLE_OPTIONS		0x432
 #define DE_SELECT_ACTIVE_BLANK  (0 << 0)
@@ -493,6 +583,20 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_CURSOR_POSITION_NS		0x441
 
 #define DC_DISP_INIT_SEQ_CONTROL		0x442
+#define SEND_INIT_SEQUENCE			BIT(0)
+#define INIT_SEQUENCE_MODE_SPI			BIT(1)
+#define INIT_SEQUENCE_MODE_PLCD			0
+#define INIT_SEQ_DC_SIGNAL_SHIFT		4
+#define INIT_SEQ_DC_SIGNAL_MASK			(0x7 << INIT_SEQ_DC_SIGNAL_SHIFT)
+#define NO_DC_SIGNAL				0
+#define DC_SIGNAL_VSYNC				1
+#define DC_SIGNAL_VPULSE0			2
+#define DC_SIGNAL_VPULSE1			3
+#define DC_SIGNAL_VPULSE2			4
+#define DC_SIGNAL_VPULSE3			5
+#define INIT_SEQ_DC_CONTROL_SHIFT		7
+#define FRAME_INIT_SEQ_CYCLES_SHIFT		8
+
 #define DC_DISP_SPI_INIT_SEQ_DATA_A		0x443
 #define DC_DISP_SPI_INIT_SEQ_DATA_B		0x444
 #define DC_DISP_SPI_INIT_SEQ_DATA_C		0x445
-- 
2.53.0

