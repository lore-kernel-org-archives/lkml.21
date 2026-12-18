Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555280;
	b=n1sih9lF4kX0weREBm0ekpajSNOdl/Ozg9lyWKv8u3x1NC6PPUF8cKB9ZU9C+vs/H0+B
	 YuDPV65M7teaLOo5GJ0M9hDTdz/kzoQvfE1fKNhpgVmiC4kA8utRAKwfpAIZ4t6rPzImn
	 JLK4WowC6hv8KEVVXGEv19YzTW3GP4J9mPhC9AvPjYgr8jtd5hmi18pDETcayWgp5Vmyl
	 c0HUeAbqCmcSZ3tyWksLeegChC75I/LS6MvQwabsmA8Qa2frYMVCSisC6iFareeUUfmMi
	 RPxmmNstNTPFOKYlHzsmcmJU8S+WhiQWWMyVcmZSgikMCUik7TdAd6PWtnKvvJFxu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
	b=iK42UF/vu3vU+tSCoC9KE9O/M/eHkQjCDlDNcOc1HS4Br6z1KbGVa9PDEmcXnuPjJNUv
	 fSgdlBnTG/rkYhcDibaDR1HolcWzqiXedXEDtxnJljb84aCRFwW8eWyezFOHbPeW5NJY5
	 YI4GpKXxJbYTNvfmb/cGoI9Gs0Ru+6gGD+Sn8UPkDS9hvYLCmeOGWLL6LII69b0YnarGM
	 9YwLlM3/k6oQ5cABHJz5IzaufcUlcT3shuGiKbzm8PDDqJQBObvg9OLyGiKMIL/8djD82
	 Lg0aUCTt4Xb7ix4T4SGgpadKasbRLpfwdOpwRQ7uA9qmuzoziGYLS+XDseNElrkAEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF908606A323
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF908606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13206195e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555278; x=1798160078; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=BvE3e5zNKBo/j0uDEFZnbn3mEAIdJi7/Lr9egxYbhU5NKlRZrOk1MS1KcJZLyntDWx
         G41XvZYeTWZ9NLbAtKhCTkJ5hCvSECHcq5/9RRBW5wiybDN1wb9WStxXkTQT9n50UAqH
         vZvf0iBrzKa4LkPkc3diu0QlDz+ZVKp7aI9RRdosWUMx0PtEjRDfTl/87g5D6jJ3m3G+
         GCnDvPsGWGEJvB8QaCg9eXxUxRnGkUlf2PiVsOCDGMYEysTjXKMv6uRh9KbD/0whk41W
         S2ZFNtoCJbcmmj2Vrv2PFcS8uYgwsuPhd2YbqMQ7pzNFpJHTiK/8E0NB1MnOx7MIe841
         zKnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555278; x=1798160078;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=vU3u7USJLPStXpxP1XA+Ql4gy3xm4ZuV8KqtTmP9NGtroZ8ZcJpPO5xW9JFaobVBk1
         oXBTdwRHjQICycwfg1YqfUgghzdaGHQd4vJ20L224W9WT/c3IQuVeMomAzNSCmn4IWmx
         77j36RtoFczrPqRTF8tzuIU6PuK7FSoEOcmyKWASoHnHid5gr8SSN//Fk9gMZd63Pyvj
         URGmo8e7a4QRaKuJ+YVcvBQZ0xT/wUZAKPnKE4Gcc9/GxDYuMVZFh4UcOdiuBUc/kgjm
         27qlYzlCuM+ptws2rFZJJOvLcn8MoeN8b6lfT6YYjrAR2HAtbWNEKBS5KrwCwct8ZayF
         LhBQ==
X-Forwarded-Encrypted: i=1; AL+hErH4TvVYgFf9adhD1a/MIBfpxGyXwRZHc8ji9NOuUYUPcwfhqKqEuKeCcfAO9I5yQ4TXNis8RjTLZ4AOcgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUqOff8oDUxDO5H6DhkkTbfp9hCCAljyKInLheu6Os9h/C7u/E
	uRImH6vm0DdSa01fC34sPJVEjke1TFpHcxvk1pjFHPfyjEe98vtmyhjE4HyhQ6WE
X-Gm-Gg: AZFdTZcZl78rtPAJpv3lSxzYV7wVPU2yMx1N+7blM3uYK2BdL8U31SCNUgeq9nnQEZD
	rm3fBlZV86QCXryApO4D5QWuopv3ykuz/HNlRv4EExW/tD1lcE6d2golciy4kUD3Qa2yBiD3Phj
	JBfZ/Xm2v5pbVc4xLP6sNTOUJxtFXvAA/6esgKsK//Uhvsd9dd9OqifpIXWgwy9h6UdYM2EONgE
	lleL6oQoPdw81VeuCPlRII7tfZXN/XeEdRKQj5meLHiRMcVsbpD5jF+MhOEV+/rJCKKF1HQDIrf
	KuT8cG/c0f/DsLtifnQgrsb8PljWm+JbatEcBUf6Li+KYbdmTIkSZKAlg5/rizlXmpNCpTTJLDI
	N/Q1lat8zrb3GlWPY5PkLT5TeMn4K+AVuICbV21FaaIGFH6Mr/On4xUBb8TU4u8K9vVlCGsgI7p
	P+19HaJ4qVI4tw+Vt6LHRfR90mET/kGjT2uTFIVqY501YtJhBPeAuoxZo3G3L8pwObtqM9ZuGt/
	b2O4RFaeJmGNz8MJch9ka8otfcuLH7s1AN+kLfeXwdThJKmW0kWm23HPL3xlOJPB9cYcjlJr9CD
	TgyahznV4bw1am+rkp+NGHJQHu3wYFkIcXTA1k1YyetmTKMmtPv2ZiHCUFqKTMf45UQmtJ318HM
	lunUMfw==
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr63583935e9.5.1797555277965;
        Thu, 17 Dec 2026 16:54:37 -0800 (PST)
Received: from [192.168.1.7] ([148.252.128.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c673sm15075451f8f.26.2026.12.17.16.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:54:36 -0800 (PST)
From: Dale Whinham <daleyo@gmail.com>
Date: Fri, 18 Dec 2026 00:54:50 +0000
Subject: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
 cores removed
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
Message-Id: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBQFr0K6tqa/QCWuuIdxUdoP1AglLTYYw
 t1tcaGJcTnJm3kr8egMenLOVuIwGG/sGCE/ZET1cuyQGh2ZcMYFAAfqJwC6wESBKeuQosKcSVY
 IjSWJ1uSwNctevFzf7B/NDdWcMmnRGz9b99wvA6Td/3oACrRsUVcKq0KoU90N0tyPyg4k1QP/+
 JyJX59HPwcpuGbYlKz69rdtewFFDuYMAAEAAA==
X-Change-ID: 20261121-sp11-x1p-10core-ece30a046de5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>, 
 Haipeng Lin <jimmie.lin@gmail.com>, Dale Whinham <daleyo@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797555291; l=3209;
 i=daleyo@gmail.com; s=20251214; h=from:subject:message-id;
 bh=nKgRiJXTqkX/4v+Inrewkqu2N1ODFHnSgIfyCXGUmus=;
 b=3w0v29A3tVBWskTpDi0IR+A8c+YzwJ1ZgcUaKCoQtAQmtp2IL10q61PovwJBCkqmN5V1Fz/QP
 2PLBseuKHWpDJ+h5kmyyzvGJ+PiewfMkOsjpIv6udNepizivouTVnTY
X-Developer-Key: i=daleyo@gmail.com; a=ed25519;
 pk=M4mvgx1TB2TniKaedTDsO3PbLKgFosJuegXRXPbn2Ds=

The 10-core hamoa binnings (e.g. X1P64100) have the last core of
clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
them via PSCI fails:

  psci: failed to boot CPU7 (-22)
  psci: failed to boot CPU11 (-22)

They also show up in the cpufreq policies' related_cpus.

Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
their idle power domains and their cpu-map entries, and use it for the
Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
can be deleted by reference.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
Signed-off-by: Dale Whinham <daleyo@gmail.com>
---
Changes in v3:
- Rename x1p64100.dtsi to hamoa-10core.dtsi (Konrad)
- Collect Tested-by tags
- Link to v2: https://patch.msgid.link/20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com

Changes in v2:
- Label the cpu-map core nodes in hamoa.dtsi and delete them by
  reference instead of by path (Konrad)
- Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
---
 arch/arm64/boot/dts/qcom/hamoa-10core.dtsi             | 14 ++++++++++++++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
 arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
new file mode 100644
index 000000000000..106ba41c8ae1
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
+ */
+
+/* 10-core hamoa binning, the last core of clusters 1 and 2 is fused off */
+#include "hamoa.dtsi"
+
+/delete-node/ &cpu_map_cpu7;
+/delete-node/ &cpu_map_cpu11;
+/delete-node/ &cpu7;
+/delete-node/ &cpu11;
+/delete-node/ &cpu_pd7;
+/delete-node/ &cpu_pd11;
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..02e1e2c80c3d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -250,7 +250,7 @@ core2 {
 					cpu = <&cpu6>;
 				};
 
-				core3 {
+				cpu_map_cpu7: core3 {
 					cpu = <&cpu7>;
 				};
 			};
@@ -268,7 +268,7 @@ core2 {
 					cpu = <&cpu10>;
 				};
 
-				core3 {
+				cpu_map_cpu11: core3 {
 					cpu = <&cpu11>;
 				};
 			};
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
index d96202e2afc6..93bed167157f 100644
--- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "hamoa.dtsi"
+#include "hamoa-10core.dtsi"
 #include "x1-microsoft-denali.dtsi"
 
 / {

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261121-sp11-x1p-10core-ece30a046de5

Best regards,
--  
Dale Whinham <daleyo@gmail.com>

