Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141303;
	b=2J7bv7M/u7FtTbDXfXSer/PlUxEWYCamnC7TfzAPjQWjhgPihDEEfZ4ATrygYP0EysUh
	 8QhIgGMCrAhZBaDdf3XR58sxGRoDuEmLhWxsuAZPPyZZ+nuS11r45UiZfAzXN/hs/yx2d
	 if9Bwxl28xAk9N3riSr2jeUo5W3VmhOJZEtz3hLAGPtvBUsB+hFxtffUolsDp3OXbsRpl
	 eOySmLgZvMi12QYrDVu0vG72Z356PnywO8VKaQ9Ymi/6VEMcaVnFacMzFfIfuZiLO1Fkz
	 zjB2ibmV1gvxJ4sd6AC1eCAsKr4T3euZSQqWz/mEM92lS3Yf6r3EDjRG2G0baGBd5FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
	b=PpzKWBfNf8uCPA6arxvYr+EaFYEWzp0HXxK8JlYFH/YXEaubdcFVarETAwiFAsdu1Z4E
	 lxXsvC/fuprSsJfYBo9IpNM3NmMUXySm0GDXnz3h/Q1HNp1OJJZ2LrTes7aDw5yyp9iZ5
	 /ZqTLLRAkkF7m1/7PL1Q/07MwbVjkin5kq2Ro3gn+MFjh0skJs/hfUdVFHonOYGVIikgI
	 xV83JpbLUJ+RE10NHnUWFY+0N1v/V3V8WiFOA8L+0YIdSOBB5V5zAdzJGicmnshcOTLgS
	 q3owydzSHhuqKrsPp4WEgK3AP+6Cnomo3xqY9z7oBAtNeXWJXxcv0WaNmhhkpRnSJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FEE606A6B6
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FEE606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862df509ccbso5996332a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141302; x=1796746102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=3EWwgHq1SxN+O0Vz0eggF7Wvfc7BmUKOX1VHY1c4PgT8VlBZ7bOtj1cwmfBuZ5r7lU
         vI6hhIX8VzGfEU2d48sAfvpiPwPIcw6uwg0NJ7StTjuoASeAiMU07LdTQE/Tbe3jTHiG
         VdKzWPxMKR7N/3e0PMdMgPaFi5YHS350ABh30d2Yy+tolfHjJxrkJV8aThG9XRnYD1OL
         cLJpV1FAjTrJDHSB3XO0UeUXR7uFv4scEAm6q/aTZ4uAOYd8Gs0HKJHWkOw4H0+A7qUn
         ZAHwk52/8+hs4V+vZ62tgyyNRUoVlGTsi891JgekBgEOk4jNWbrGJj2PfI/NRXR6QKlM
         8WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141302; x=1796746102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=CGDSa5BVk1Tv2SYT459pUwsmMHaTk4SvcbKz/Q9WzzbtZAvwx9kjubYicliQcDupaP
         J+sF0lbdEA8b6cfmyobCHePT3xGHxSm+mCIyon4uaViTA3vzCFnrDJZjARenUZvCPk4e
         8K3GgVCC5RpKI0cGQbwjK2bZEWdDcT6wsBnSMYfrLJJeF4RAN08s0SiHF7tj7YWVrBds
         aQP6VXumlFYr8TleLCSxlOolPphXCg2DzroeBbdby4+k7BBip+rKF+imXby9yfdLJvvR
         CvbVZn/tDPJoq5hd0hul8J6Cupv3HQ/glWjmUWLjvMLZrbaMNcpXnUXBWL1+5w+DfLtf
         LIRg==
X-Forwarded-Encrypted: i=1; AL+hErG0O1PMDD+8A6Q41xbuk+Yz94bgmg1NcktMm8YB/B2UylQGnbElDQGwZuXv4HF9KtvD08evvBpC0Pg/rwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XjtaeONrCc3Ql5B7rzZgIg23HTvdpO9rSCrRFq24ErQqRV00Z
	biiUuLuOG9zc0dSXwJB1Fuc+JEZwBORF+Hc7bITMXoWd36tcDPaz2GJ/QeNSsGn6FKs=
X-Gm-Gg: AZFdTZciep/uHZrN868wYliNh9f0hyir1ZjvTqORx/JcmaAK2MyOKHszK9+KlkWCeUK
	7pCcICkY7V5TOHObgKRZc+Eqgn/ppwU31//wyQ6s5+gcQRjB+M1Nxc5IeIcqFp2SivPt3rqroYV
	4U8ig/FFGvGw3Ch359DulAfxwsUgz4uaCXj3BdR9f6+87cFgj3RqXB7WF39wa5l9hbbJGZ48t4Q
	uUD9jDLcWk3Ld6VxjPU1twcYpUoHP4lteVZFYmdJZa7oGLDeHwTMmROtSrcvl9saVGepYKXZJGq
	NwvvrK65sbGVZ2Tm6E3sx46NzaANoqyHkxpBPCxf+Z/gqZLDKkLZnWb7OVI4nPLYpCpycJ0DolS
	5TDu62MJrynPqGjglROplJmO1V0MkK1Lhq8OJDPQ8XvUE3wBbJcGPVPrsrFpULQid07SMpMPxAo
	+9vG52ALedu7f3mzlpN0kFVckj4lREQLppNhDi62f7L1dGWqqt2tKcGw1lPAU9lIdAjS1NWqsHg
	rK3N7F8ty8I6G4fu3QMYY/aa8dmaWjxjiaKwp/Ae4UrY7OI5ybdu30FapBV+9KRApktpc6VemgL
	VEal99CUUn3iEWeV887xczT/mam3TRta6QNBQA==
X-Received: by 2002:a05:6830:43a4:b0:862:9239:b5f4 with SMTP id 46e09a7af769-86315a0a4e1mr40582106a34.28.1796141301898;
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Tue,  1 Dec 2026 10:08:09 -0600
Message-ID: <20261201160810.2422466-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v4: - The 25 MHz clock node is no longer defined as inside the PCI switch
      within the TC9564.  It's a board-level oscillator.
    - Added Lorenzo's Reviewed-by tag.

 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

