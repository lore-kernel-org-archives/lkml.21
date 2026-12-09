Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=45wSUqSK2IYn0Bbvm5fI1T+v2vt0zt5TzyozF0mwrVzhxXI11tQh6FFlCpvhe5KZ6Nvy
	 3oTwOMRuc75DDJG6uhKkNzVyb2zQVv1vAaUiPDl4g0ltaBRY/iw8BeJ9qPhVC+aqzFyJD
	 7YGPiFHDaHg/OCW3cNb8TShtRm8B8NUhh6NiuRsLn4OHNwfUDvFNNGk+DafVlqlUkh3Yh
	 yFeQYPbIX5cJ2prhq4tV1Htq9HgEZHGYN9vwqUJRFyOp/o+q782OLCdtRx+V/1pZk3aqR
	 sHfpo4h4lCff/Hiwuz1l2bXCIj4j3d6Cf6kMEau3BQd86BU2KH2a45EKsyzcd3QqXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
	b=zouB9l0PFXbWeEtlbmiO6oMBdW3ai1hVEDy5Tp8r+5caR6KFNoYfhLZ2bf+yRCdvU72M
	 YWXyz81ve9G511m+KVIMLxVwmjo3sPKTTOCH9T7pPywB/GlOlJKHGLL3WHzGoM/N7+eg0
	 XFfpGMmNXPneB/86FrLnpQ9D7b9vGjilq/t4VBgUFxSG3w2/8F2g/QkWH7toupK+E3aeZ
	 hnPE79bbWsypC3FS8dJVIDo2rzsm0evFu/eXl20oxVscV12iBOZp+qEQr21aLBSVjdzRl
	 L4V2PE7HBQRKRUNmZR67zUuxtPY5UuBX1o7D6kcwbu3JYVjrDx9pwbSNyV8o3P4Augw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FEA606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FEA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6ddef424972so748251eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822412; x=1797427212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=NbgV8b0Q5OEsAgB3Sxj+BEpKR9lTqAkDohYtB4PngKK4MM78Mww4ENP14GeBbUCkff
         XowXJ61WDqO+nmF5K9inHo5Jvna2TWGF2L7bvSaLdo4iyWr9GyYm5LE9uzbsvr5ECCU2
         uWgdKTzsnjCmHQ/e0nIUrJ9JK2zy9AR9wrORm+UBzm+ADwwXHkWYe3FKQEW8s0Lx0K0N
         wDd0mHRQ2lmnsULxOSwH88QtcLU+B2YP/+h+cmCZouBVVxgsRsw0L7NTqNWizyZCagpv
         4I6o96c6Vrpy/f/aYz0CF/QMD1GzJm6/9dESof1xVWPx/DJxN5lYoOOJZVuuR4Pn+TdO
         N3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822412; x=1797427212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=ASLToXEIbK8YRBTRmlvdrndCz5lVPyD5X6SbJ5pqlR+8Toz8/XSs6nMhlznFPUxoMi
         OYjIkzP68+XFuqHGCidMMsrtkGXdqwNOn24lbzGvypfhOOdsd3FV9KUiOHYChk8frvD4
         rPjJtrKMki3KvrZ0sa9F40eiS6fEhNIc0pBn/uPwOplI11Ew1kt0vxxYQGm56dR/MTey
         CrjLoo+fw3dg2GJ1vEMVe8XGB1/+D62qvprtfW7qdNl3VKVJ+/nFla1V0hFgvtFDjOFl
         94Kwt/agND7rwZW8ebBNIXdM7zyvItZhTIGvIM14TG571YLHhPQVB/RmW/F+tiYRU+dL
         1xgA==
X-Forwarded-Encrypted: i=1; AL+hErFWVLgLKcJQYwJ6KZY26+FPnjMBX3ctOmzsU51aDW2nChHmCqTX/HrMn+G0pVDHfJ5EsuTDj3B90OdPGlU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TWCkkxFKUROlVa7AgtJ88SNG1nudmns45Oot61bhB+d9Pbcbp
	lTqrNjJN2SO4LWNJqVxAdHNZ6kx3SLEf8g14DT/32MNWreadOPkWuvZHry1/7Bud6aY=
X-Gm-Gg: AZFdTZfYHL3ycbze5B2nY4wibLNU2MYSj+VPIsQ+bx6nPhXOmu3fZNsZKT5l5wzWJLT
	28KIefxkVm7su/CW4sQXpi7mkDR6bOXQS9at4Scz+zO5W7Cn+N9SGigvr30fJkaq1SVgIO2wIOZ
	Ffe8lzmTDj6f+d/rVnBJk48558ujYsZgk4bAZTttmv/VK7mf9Rx3Fl8fxLFM6iAUpahrWiv9xWE
	WbtWZsZbfYPS+50xQzhQhzeOgmHZX88bB6M8EokXCtq7FAivMezYClwBdT7i+MvvIi8lRqfdJEX
	QHTaI3nTSVy8MHmTSVVipnsCoXFbJoGmjQTVljVwQU/tIHLg5qs/bZJqKRLOuA3qoiyllwWafKG
	jjXFgf5E9G37kemYzZBrm3zaC5+KAhtCAOhzMihL9QqgSNPdUvhMfge1xTqswo/Fr1ceb+ZkT5P
	/1//MhAu9nNWUgvw9gEp4RnZxi/ofKN+GllrtOh2xOR+XVaFJGd0buWjCLlhGR51fjFS8Un+fTN
	QpgGs9ChL7z6Oexrn1EYXOtauIHDDb5r4sp5Vh4R6T/zuaboUFzVmHnJFxcIue5eTT+C808c6FV
	9xJfugqWptLbuY0DiAkEYlQVywXnUGO2PM9V
X-Received: by 2002:a05:6820:a70a:10b0:71b:87ac:6ec8 with SMTP id 006d021491bc7-71c2959368bmr1310031eaf.6.1796822411960;
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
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
Subject: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 07:20:01 -0600
Message-ID: <20261209132001.1163105-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
v6: - No change, but Sashiko might warn again about an address mapping
      issue that is resolved by a series currently out for review.

 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d235461..dc62fc487645d 100644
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
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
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

