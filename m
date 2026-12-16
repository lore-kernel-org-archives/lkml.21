Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436233;
	b=mN+4HF5Vxv0tTu2exfhX4BdBrYnbyA49whRI0Ges1ukv3YPubcsooadMn4fx9bADruVf
	 CpGqp4sgviSb04DSeJGChYIyJNkUnb/Ow7mSFtAw810DeRHNj2vH8Epa4fIOQsWrS/Lvj
	 thrLid9z8UmdvjfEdruQ7LHCFA4pw3fOP+DCU5MCy/bg/jiYAznqrIgDUxLFjrly0lFif
	 ekEMha2bQMtad70ZPPyfPUpZ6n1Jibq8J/PKgIJGTFU3a/lcLwUPD9SF8ucf5rmqtJ40Y
	 h0CdrxvMCERKYtnrgfwbUcAfFejLD+dRKVgoKXmK7zhQ+QTdC+OQ5ha2KwKMtlETMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
	b=1oO/ClaO3awB1dZMj1Tfo/oKGSTfBj30mwZlxy1Bwg4J3M/GB3UQyQ0RPqscWUsXHEA6
	 sku/VIU7Ih0B7NrbBIEErtTqLGIAkVJY9agAu0/EB3FeSoGEnYKHTjNQgmsxNIteK6xDN
	 DsHtGHdvy3Pi7EpdOtTBvWiSqy5mBmzhVa4nkvzQmmMhYV3hnfQTS27EkhMSgJowvIvu3
	 6wEb9DlxGZU69+gUp+iHaN2r7n9BnKz/Ui+qofcsVqtVQtJP3FSSym1Cz0ST8P/wvGUgA
	 yZ+F9DgrA5JLBmcXswrPxlA8/pyLKkPKfRpMdbvQO37rXwNkdxgaNxSnCovt7zGMnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xcmzb2Zw;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F164C606A698
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F164C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xcmzb2Zw
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso20727401fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436231; x=1798041031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=Xcmzb2Zw56eIc5qeNO8jVZ58v1MsfyF4gn4M86F1Jusl5BPH0JkOoeIIuy1x1oMYu5
         9C8oyebXIrec1pDVuZTm+LjqG4daMyjIbtR4ykK//lp9PqLdtW+s5Z3TIoPu6V4QIsId
         QFc+Ly1OQbyeaTa1eXANv1iewwR451+oXPWSsKGdtio/ETcPwJ8XDWu6vEAz53T6EiNT
         Zs+Ismc4K9ztQ9HKYov+wvkQwNmm3NKL72J5kCZSnmM3h9CeGyqKOJ9xN7/Poi2m2J6F
         OfVkxwHEfvDzD0ps6GSsQJ5aa3bP60GW5oddgWFTF1k3YoQgzYtYDHY5NdF1ybb2HAY4
         xuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436231; x=1798041031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=tfsOkjoiTtn1kob+5nseOZoh63mD9/9882AfsB1kCrAKMd6X9LLjviJIWMkZvvO9GC
         IXD+Jm6tGMcqfAIZ4avsDM77lWHYwQC3+HLT1LtSwWxvZ0cy0Ez86tRUDdF3Sax6BnNI
         M9XS28A5Al9uas+nWLzs9vVtE2oxFLCF9avnGgOn89ZOd+6JYcUFqMUt6HgPJdD97waC
         gmpGguceayWx6Vv1UkLgSQgJYaELIjLCLhwUEYnxhJPMHEXvbAvfjat/PY7F6I0QouLY
         K6F7VmuEOb+sFxCFyym3l5DUavzVIg+XcfjvI9NrIeQikqj1OUp3crorbebKjEz6irIR
         Ccyg==
X-Forwarded-Encrypted: i=1; AL+hErE8DeAyDGADM76Ahku4kqEzb9SUFBKCNT9nUISQ4trrBmU9hvTMbHWEdadVbBuZIU3hjjaXs3XT6sl9CnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN3zfAXuivldAdtkxyJl/LwNhFyIMP7xNmd3hi7jnc3TGF5egs
	yPIgcl73HzDCD8YJO1MfSwwCSV7Uc248PndHTWh0FxUSSKNcXeMQink3
X-Gm-Gg: AZFdTZeiGZcERMHp+g+ihwRF+zVXSja8uraV0qt5bpZORBRmXrULBypOnsRn9c0ViG2
	VWje4iWrN9fHHxmKlEOguhqMM8hDsWqT2FK6fRXfmUO9QJM2NrsFx65lMlnkCj3cWqpY8i1CeIA
	+kQwf6CIHR1FbWyB3PYRFrjnDpPsARZWqLziFzQk1Cet2xjfnHE161WtGxgCVvsbfRkF8Rc11a8
	HrvM7xBvHXdbG3NGCcSoNQSbY+0b8pKd7cvnxNv++olHNvlcaG7C0axx7urKujxlM4diGBAXqmv
	japYe5p+YirUUAzKe6jOaxt/9XHpIhSt6VfOD2UYs44ZKwnq5Fqb2O7W9ixSLWxLvpAKfGqKv8d
	XNzIzIQ5sTwTYA0H+e9fMxGGvYkgT4vuDemxEhGJjv27lHsWb+MxwEyu+nxOjxPOADds/0ZOmSk
	7/6DTLctid9/pcZjFqdt19FMxy3gse+gMVB9f6c3my1thrTMFF/q6JhwYrFLWlEjTfVVgxtKqd1
	c1V1hpXyRdNcVm5axrWooGkDb2gxJNhlPYBIkYd1wCaP0zHE32SDdSB8YEXNvrAJ6yh5nwJVniE
	08jjCzgbKTLPiRzVezRXzrJD8KR3tnetljM6iFX352noFheHDOCNtyFrrxmSso7dzAJtg77Y4s5
	It2fYNYsnX73DvUZPipEc2KKIPv2OYGR9pfK68aqA4J9Q9TpeqXNb
X-Received: by 2002:a05:6512:3b8e:b0:5c1:4cd4:8bcf with SMTP id 2adb3069b0e04-5c54dd2c624mr941671e87.45.1797436231044;
        Wed, 16 Dec 2026 07:50:31 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:29 -0800 (PST)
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
Subject: [PATCH v11 06/13] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Wed, 16 Dec 2026 17:49:49 +0200
Message-ID: <20261216154956.405944-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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
index 0cb0515968b35..f6afa48e31b0b 100644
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
+ * one of 7 functions for each pin using 3 bits. Clearing all bits sets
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

