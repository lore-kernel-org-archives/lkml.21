Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483810;
	b=UMfyIYtGvW9WIwUgD5RT2AX22/dxN83jIuM+uQYGrRz/7WqJ1ZjMHY+Q1saJDTm07hox
	 MLJqi+NkHBJJSY1xfGscn98mlWd9DkTHkZ58hRwNxb7k47dVL7C6qg1hmaZ8vYITyRio0
	 SB1Sbgyvmt6OwVNKZPJX6+oMtlwY8M4ndSO4MPEs/1BhRGHhy2ewmjDxAqoBN5Yx6aPU8
	 YskoVcTAYNH3Bn9H4J7gg3JGzemi049Buhjaf7KZIjYSiqADnF8ijYnJ2NLkQQokGzEz+
	 uAR3PMquliWp34VprnFXoTo2G7aRtGwnrdeN5N6NneIHzOe753L9/Heev+9d1D63aMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
	b=QNIz0aAfq++SMRXQ+SXk3NOKs0Zubms8yw3xRYORRRpUogdh5dPfWVJ3UjqMfXaRizPU
	 sE27IzovkZGwJhYBIaiOxo+nQUQs8EikCoEe49aDeSWMKAVTo3zJ7JDg4ZxDSlLdDdPOS
	 xBeZWodOux6UghiBG/oUCrQC7wmmu+PSAxshsIcO7LqJf5tcgB8DyR3Q2N9E0x/8zx/K6
	 Lk9tf050k/OeRUdHNlV8tgI0ExBBKjTONSMfsph5jdKK3+YSIuUWMpkNLyMlvNafx6jLF
	 rQtTegt8yZgNBCXDDZ+qOukNepaZ4Ku6rMdphKlHoQcMdJAnqBwo7PjZuqAC8MaV3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F62606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F62606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b7839816d1so6950005c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483809; x=1799088609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=ui7xckeUbF+7eqlwr4A2y5i212KBXiPN8d9Mi408Xc/EcW0EP8I5QoJaUCzjLUihQZ
         bwciV1UEZfB6177JSi+MZAVOsw3Zm/0hypLYEPkFAUfdDe37+QHFRLNpTb2yO90NuNLC
         ZxQN1areBSocCuIjFHvX5mCXrtr8PkQyhjc2jr74v19WOH4Ro9d02/IO/JADI2/SJS8f
         nhvdbv3Y4ojSvpqWXCZLP/WjoTE0skOTp4LhVUFoGJMYjYQUEfzfah55iY6/KLpWmEbJ
         sCNVYD5e0t5rfAWThDbSSXtjcL60xDbKLoRKb3k7UrIJ7gxm/y8tyeCCqepFIbrRp0X6
         LQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483809; x=1799088609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=A/XtQ/oo8fT+u31hsd0jlfvb23PeeV1BTpv59YgSbBg4vltL+JxKwEhkWLxYoqeRdv
         a5JUjgERbk84JUwyTziZdSNVRVAnytVrlwiV5fVRspPNIoO6zp4ik8g9DCnJbjYDEreK
         CHFJ/5BmfCeeJnJbUnLVfQa1eAL4dUZm3lX3VNBJLITXqFkdjqzT6MxwO/tRI/SNOG2Z
         SEOYmYx8F85higLOpSjU97ge3aucDkBNQyTJlTpF7My3+j5g2b4Hh2JEIVJj7tOlCbYN
         xt+/9Np3PAeLWaqRKsTloMaM0GGJL93DHAYzlbtNcTTCZGB04YGWb7dg9v9KG1BChBgV
         1pIQ==
X-Forwarded-Encrypted: i=1; AL+hErFWhDqOguBs1ck2qgOUyhZfbMhq3ZtCFYMxNlliwCkSEBqNVcD+tcNFKVNvP1Q19xAkMaSeb6D4Xk28ddI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZH95FnXyZ4T34SR/4seRLpQdJJsT/oXyZdwNVR6LdvwBQ/bzh
	KYXBuKbFurE3zpjjwJRWuFDS+sbF3q1On6D/SEEDwoYQqkskx1QfKG29
X-Gm-Gg: AZFdTZeVZ5vsNx6nVe106Mg/uvus8L8tKHKuD/mm1n3v1YDQmOWGinv6dP99FtZ1rZO
	DqelKzS7HTHRSlXD3ezGXjH4bARP+67E2gHgRTY11IU0QKQMUNDaLNjloWwTVaT1lFn9CQgdZ7u
	5MrbQMGSLtUTu58bb1LJSD/fCsrCTgTq5mXnH8xpqOHxSIIgsWa8h0LOpcGmDafmNkiZ4ElCaJy
	VZQhjMfvE6T0nDiq1kN/JPezWJPopZj8dqWd39Y1Ql5MG2lX/YabXUobMcYebzcvk8+pDAHDIxJ
	8TtwbZPE/FnLWuCR1ZOjFqDAT1QJNRvhhaSEOAS7f85cvsWmUdu/5bzJH26Q35g9XJ1sbnYsmQL
	mX9CTOIzc+SPQ/FbX5e5AKJY3ispurJmzEuiC/EtJEpkVyHWdRYFnWXQCrUkVYeojcmRrNOFOoR
	gi8aDN+lJ6ICNDRktKolPEEuwiNEX9I4S/wPbf/rItQDTEiAGgD2XLcwOHXGYWGVKnd4SllpVm6
	N0yL/zEYKUIX376eMVf1uQ3tS5mb8iv0K/sIbghLdgEWItgNeUkV/COvc6UqHgO60KdVbLZmya9
	Mhxf1GpjK4IisK/NXMfYMJozBjVmMJb0wmRgdR45+ZUDa5piK0aA5MprhCLcmChjZOc8oreF7Py
	y+W/nfXh5ZZfK
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id a92af1059eb24-1c9adab7401mr20567233c88.0.1798483809154;
        Mon, 28 Dec 2026 10:50:09 -0800 (PST)
Received: from localhost.localdomain ([2402:8100:317b:9d36:1850:db3c:f557:e4ec])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm83138626c88.13.2026.12.28.10.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:50:08 -0800 (PST)
From: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Swati Agarwal <swati.agarwal@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
Subject: [PATCH] arm64: dts: qcom: lemans-evk: Fix swapped secondary USB QMP PHY supplies
Date: Tue, 29 Dec 2026 00:19:27 +0530
Message-ID: <20261228184927.7699-1-shubhamsuryawanshi646@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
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

The QMP PHY expects the vdda-phy supply to be the lower voltage (~0.8V)
and the vdda-pll supply to be the higher voltage (~1.2V). But these two
supplies are swapped for the secondary USB QMP PHY on this board, feeding
1.14V to vdda-phy and 0.72V to vdda-pll.

Commit 932113c3c778 ("arm64: dts: qcom: lemans: Fix swapped USB QMP PHY
vdda-phy/vdda-pll supplies") fixed the same mistake for the primary USB
QMP PHY on this board and for both USB QMP PHYs on the Lemans Ride
boards, but missed the secondary one on this board.

Fix it by swapping the two supplies back, so that both USB QMP PHYs use
the same regulators in the same order.

Found by SiliconScout, a tool I built that compares the QMP PHY supply
voltages of all Qualcomm boards.

Fixes: 224d718f2f6b ("arm64: dts: qcom: lemans-evk: Enable secondary USB controller in host mode")
Assisted-by: Claude:opus-5-6
Signed-off-by: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
---

Notes:
    Compile-tested only, with no new dtc warnings. Not tested on hardware,
    and dtbs_check was not run. In the compiled dtb only these two properties
    change, and they now match the primary USB QMP PHY on this board.

 arch/arm64/boot/dts/qcom/lemans-evk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18..f5fbed755 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -1253,8 +1253,8 @@
 };
 
 &usb_1_qmpphy {
-	vdda-phy-supply = <&vreg_l1c>;
-	vdda-pll-supply = <&vreg_l7a>;
+	vdda-phy-supply = <&vreg_l7a>;
+	vdda-pll-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.47.1.windows.1

