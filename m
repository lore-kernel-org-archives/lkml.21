Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872269;
	b=tb5r/7+eV4lWs6q5+F8EgmFbqxKducVjKTAvAgbQGT620uDqUERP6PHhitTjBkc28Zo4
	 ljzAa6vqCUPA3r95VWMMuxAN2OwPuybzq0QtdMGMZx7v87DTAn8/T38UQgr2XVEFyDkk6
	 4JUZOiwsltsGZs58eR1bgHSy2GG8op6cSxb1dlL3woQ1dHXE67byY5mxBCd/PAVPRqzV6
	 UbbWKBn12wWjXQcOWDed+80vkN8Uub4TJCfSWQrFE4zOjCEMdzTH1Ls108uPSofXeFE5b
	 0ROt6a05OYHyOmwR57INMvn4K0FwcmsNNzxagOISGnEeAoIE27mbD0x+43E4LSE/fqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
	b=oruCe+nHibhBl4QHMRn64kmBUqRUzu23bToJTwwD5Lqi6LABguqwj6xlFUeOIw1TC7/+
	 ub5E4GfsWC41ggoMx0yA57a0yqQmz4OMDiPyGwIdSKKghm0LmTj4ucxFgBkFhsXmG8/q/
	 VAMxeEPPtrF55P5OVqPQE8nwHAzhGmw2T5+MoeYCJaQdZWzseY6wr8b77NGUjjnYJFU2r
	 F/kWL7dG++3VnCWunJVigRTrOwUFxk4mbMELF0IX5vR0c1vm87nP/Akn42VefnSGSFPD7
	 bgyLCjrL0o+w1R1v/a46/KRV4iz0oJekzDZI0VaRS89bAGg8OLaBhAkMmT8tj0cp6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VnLV/18v";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF776606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF776606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnLV/18v
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dfc4c7511so256410eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872268; x=1798477068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=VnLV/18v+5DsnATpTsdRjHHCGUnIcv3GedjvxC/VBehI5Dv5R662AU0AvsQ3BTaX8z
         c8Qa6FI9MF9S23aEEASHMYpY4Gxm4liXthxGHaGCjgyBA92pKop3PDgTSN+PHbMl+Bfz
         Cu8aCNNcH308xsXVw3uEQ6UVcUy5BF3uo3z84E8B10pFs1K9j3seoOoWFAm04VPDwefw
         mEpmLdfVejgAhjyNa1D5zOiTbNCdJCwFcm9QudkY4IjdEBLVU8mKZ+WL/1p31QNwDaPM
         cKlm8cN+vkXv1bOU0uCR4/1RLr5RkBP8EEw4eFvko3vCJw7glqXzZCc65k61NgspTHWm
         OyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872268; x=1798477068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=C9bepMzcg/VwF3QVgGgV9XjJmKoKtUSasZB0+NK9QHFzrc84DFvjra4hV7rFfEkwuA
         TDp2iJMVtceY85gWQ3kuUsmC7vwcp3YLBU33Zz6q78z3j2JSaaaWYRWgpFii2145TGzx
         ptL/7gV680hFVMyRIIUSAYcgziEy6SAkkmCgRVB0D8SBdaUwfJFI5kLEPoxN+qA/kz3P
         yQC+mhLldEqsT/mMCSBqxg3mDDBhw2hvqDqRRRilzKJxNilw+7YrXC+zhoBwcVdjerCx
         hCUqgqyuXXupmj2vCfOWsv4SIsqn6XxVyJb4ElYfA87NjaRloEIqLHzlZQXasV0cVblX
         Miyw==
X-Forwarded-Encrypted: i=1; AL+hErFc4mlNx6A/KCGlwcbnW4vzi6n68WNJCFIOfZQjWepnNy2bxKDPOr3v1LeZZg4yVq4ZMnHFBWMO3agOUn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqnWxmJEUS5rtFqO244LE2RM6qMfpZ9OSqEgDDyVvuWsOCwdd+
	yhZ3As4w3S7c9n13IzxZ5Nnef6qghQcS/7NXHghxUIVUngNWSOVLXhtC
X-Gm-Gg: AZFdTZcAxF/jxpAGYT3l2+QVXJVCiE63MxOO06BoK58aFRZzgws5VVcr/LCgy5zupPA
	GpjD0KprKjtI7SdoEtn2G1wGOSHGQmkEqx/lBkeDpBhdVwKy/jxqlhH8PxhlAYdgzyeI7itnkmW
	MrM4+MS5LosF2qAPQ5Y/O43bP9lwA5tpom0trN2bfBmzw6Cvxd3iiZS8h/jSwUIV+fGTPb1EHoX
	sBPMrW/U6CPrQpp58doHPKUhXAXGtoqkfvSHl30mxVrBd6jYao2EQQS2qFRYFOLw0z1yPtsb3fc
	SRbfpp6hYkW2Jy1SM4jvzliicLMGWXDNXADA6l+eWmkr3M36Ws4G8hR9oYKqBQbYclRG5AAuf3L
	kqo2PgnI6UowoEjt0xCK4OF0QI+r9wjMwLC4BO7QJjzBfBwCV7R6I0qLL7QCB8mwvYeuFgS1+WC
	XLlS60vQgOINAZAXjIjlKGgrOkV9FsqbOCPDo2XQ/bNxkK2lb3E+9trndHSBze734UiRb9l3sHT
	QhPjs4FSeeeYidfQAmdFMkrEYQFiTlcHAPIYcCAg3pnCTA7P4lOT6EIFd8Q4/I+j37yalMLNIU2
	RF6Lq2AdeFDArNDRQrzb1+lBqXCIBiUXcOr8oNetnKw4qQszRLv0BsCAoKfHwjxQKdZzNtRIG3z
	ABFtKVxVgI3ZqcS/65uZlR4kM8p0l/HH6kQ==
X-Received: by 2002:a05:6820:3094:b0:71a:d047:6555 with SMTP id 006d021491bc7-73966109952mr370977eaf.23.1797872267804;
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 5/7] arm64: dts: allwinner: a523: Add message box and remoteproc nodes
Date: Mon, 21 Dec 2026 10:56:59 -0600
Message-ID: <20261221165702.2096171-6-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

Add the message box node, with its four register banks, bank clocks
and resets, bank interrupts, and the XuanTie E906 remoteproc node,
with the MCU CCU clocks and resets, the RISC-V and SRAM power domains
and message box channel 9.

The remoteproc node is disabled; a board enables it together with its
firmware name and reserved memory regions.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- None

Changes in v3:
- Message box: all four banks with their clocks and resets; the DSP and
  CPUS bank addresses were swapped in v2; remote bank interrupts
  corrected to SPI 181/174/205
- Message box: interrupt-names
- Remoteproc: debug reset, RISC-V and SRAM power domains, one message
  box channel; the message box clock and reset moved to the message box
  node; reg-names sram-a3-0 and sram-a3-1
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 78e16af38dff..d15349d739b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -603,6 +603,31 @@ dma: dma-controller@3002000 {
 			#dma-cells = <1>;
 		};
 
+		msgbox: mailbox@3003000 {
+			compatible = "allwinner,sun55i-a523-msgbox";
+			reg = <0x03003000 0x1000>,
+			      <0x07120000 0x1000>,
+			      <0x07094000 0x1000>,
+			      <0x07136000 0x1000>;
+			reg-names = "arm", "dsp", "cpus", "rv";
+			clocks = <&ccu CLK_BUS_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu CLK_BUS_R_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+			clock-names = "arm", "dsp", "cpus", "rv";
+			resets = <&ccu RST_BUS_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu RST_BUS_R_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+			reset-names = "arm", "dsp", "cpus", "rv";
+			interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "arm", "dsp", "cpus", "rv";
+			#mbox-cells = <1>;
+		};
+
 		sid: efuse@3006000 {
 			compatible = "allwinner,sun55i-a523-sid",
 				     "allwinner,sun50i-a64-sid";
@@ -1142,5 +1167,27 @@ npu: npu@7122000 {
 			resets = <&mcu_ccu RST_BUS_MCU_NPU>;
 			power-domains = <&ppu PD_NPU>;
 		};
+
+		rproc: remoteproc@7130000 {
+			compatible = "allwinner,sun55i-a523-rproc";
+			reg = <0x07130000 0x1000>,
+			      <0x07280000 0x40000>,
+			      <0x072c0000 0x40000>,
+			      <0x07010364 0x4>;
+			reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+			clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu CLK_MCU_RISCV>,
+				 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+			clock-names = "bus", "core", "sram";
+			resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+				 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+			reset-names = "cfg", "core", "sram", "debug";
+			power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+			power-domain-names = "riscv", "sram";
+			mboxes = <&msgbox 9>;
+			status = "disabled";
+		};
 	};
 };
-- 
2.53.0

