Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910357;
	b=uyi4lWIVLPGuBI0fPmxt38MKGmF4L1y/c6kQp2/3pvXTmYQBC0GomLiv/w+FaGohwWin
	 NIwbqvL8j0gjnQQAsJGDeqyuImlbLzCUj/GCCARxzNxJ4SO8spvJVUpgnJjJuoylIXbcG
	 gGIz+tKtq4kao6lGZ6eJFFxenoCIKskDX9OjEsMpKumbwRErp1y+NBDOWdFoany0n8pvs
	 7I7N3L03IRFgIP+3lkU5yOc8PJ8VS3uCxWBwsEE216TQSYcvmuVV4WBsi5D1q9vCEhjVD
	 sJElrBhIQtOtEOADE2dTVd0OfWbIKQWdVVmDKI1FGJQV7bHo5Nnlk9e4eD8cVAs3JPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
	b=y3Bhw1cx6SHgpD6yf7qKVVsPl8VuiRlA9ySG/WbXujxvufhwlLpQhJmSiKjS8QJ3pMh9
	 WPnhDn3o5EPqFnT46cU3DCYfsE1bz9UVuNkeW+YrC8q8jze+BCVqebWHQB2MEbJjErI5b
	 UV4bZjJ+iY6EOvTBspJtqNYy/97yynwap/tuQd7AgH9hnjVRC/dO/evG10rvvGzok1ZO1
	 J5dojRW8elwLRWRsebVUBvCch8Bp30Gj6jpKrjnh+kGH2vKUGyLtCrsvinN3bxbfDrZrA
	 WQyUiKBLBzAHlVLOtxIx7roHQk2nWS/RI90+A6kjmSJ6Lsv5YaABStI1L7VFjnDgIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA2F60A2602
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA2F60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so63990915e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910355; x=1796515155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=lucveq9jGrk5ELEL5AQrr2ZcrVIBeYN7Crwr1vT8yp4B9Z1V0VKX75vl4NBZVTcD3a
         9ZV9C8DvFMdnw5Yei5VREQN1oQixSVQ2HKo6j63hVDAOKdYJ0p8vEyn0kyDT2S3bDTl/
         AgGEoMhbh/sr+NqGx0hJaESHArVr66xCAgk6ZdZekDE5UEQcUrnu7IJQdr9TiPQaYBtq
         dC1DE/BdowLBuHX3XbRMAUIiXhOIkmo1GXCuahMTo/bVpXopvLjXbGdN4e2knnXk2LEU
         NtZrqBKL12GDKggLdUOEx0hj2JC/dYK4vJauqXimkco08xEWzHMzEq4BXPfF2u52f9PD
         p5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910355; x=1796515155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=x/+aPugAAeg+jrH3ckRjJ44L3soal2f/cCTsyykqJIcZRf1iJ05vWoBjGkIvuccpcp
         RAO2sOEG67edzFgJCgDB7DJq/XiRlLkCYmpKTfU0XvdSNfpSQFEBBxCjCEbSEU4pNoAe
         91OmdfsBNALnGZqWu0i8t4t0ksWt0IDwVSfa7AFP6YCDjhWJjz99htwwKynLcggJptrS
         feHb2WWthwFZMUzWZvm20wT5TAnL2l3cOVSCnGOWkn6rnbFuY/WBJ/vImsPsyL9T1ANH
         UNK27x+hDhI8zPx61DmCEoY2IWLhRM+jHnHWIqbJk2v7BiiC4/jecMuB1rw9KtvWaqyV
         Gd5g==
X-Forwarded-Encrypted: i=1; AL+hErEUucNbKxjZmJmHQdwBXgx4EZxV7dcYIq0ipvoLFpxzdiVww0tJ5CWvtZpAfxGVUp86SCby5KOqmnokm2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bta1ofJ5UlLNcnbbSKA8w6YuhIOIkiTkzpPPrRPWKVgCBkmbL
	IgCw2AvBZO3PtqSInZDdqaC9EUSNWsYNy/cjSAbnW7xzPROr1ht4iCzz
X-Gm-Gg: AZFdTZdrK7f1H7OpCidMChzAcCjCwelHXBj/G4/U8uMWUti5zgpKt3zBbjMAARkiD7m
	Y434SiZ72FbbEr+oI3ot6MIPw/lpJrj+AgUMKNGfnXtSXUvQSi7OmuDUzt9/dPgKZ0hG2gxVGXr
	+YnkTP1vXE3o8vBB9EJ0svaSTDys69CjLuryk1fLTGr4PuEalMNX8Wgsl649Aa6JGLx38xD7C6D
	tHG6xMWBjq16W2pJrEezLKgdIEEHqjB/jGBlU/XuYWt/KQBHMBm0Aadm5TurGWszl+s/4Ed86Q7
	J7yZkX2JQH0iLJOsAawex1EQPu4mk+LNhgX2qeysBNRQkXrUx9okKOM/0O3zK0bX0BsvWmQPqdP
	nkmzl+h1I/Xdw8kynYPUt5bwgGWiuSKutBm7MuO6J0eBrwi61Yu3maAwTkqnwCXYqmA34uPz9pO
	Ylxnx9/Jkkh0BWwzebmz9nQx4pCsrUaEsRbw3tYJnWz50Op5KTvI6UU36sRjKJnwiq093maLwMS
	4UQ0e1fgIXZCA36t944pqNz1XxX1rYji42in6a/99p9uKBKLiff9r20x7MgJU81XehfOkgpoVKF
	43k2upiqksEprIkahW72LFoT+VfmcrpSxuFc/Y9XBsjdmbikEFmsXQbg2g4QrhS0tTFOk/atomQ
	=
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr579695665e9.26.1795910354943;
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1125648955e9.13.2026.11.28.15.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Sun, 29 Nov 2026 02:59:12 +0300
Message-ID: <20261128235912.978710-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

MSM8916 already defines the bimc/snoc interconnect providers and the
qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
is missing the mdp0-mem interconnect path.

Without it, mdp5 logs "No interconnect support may cause display
underflows!" on boot and does not vote for memory bus bandwidth, leading
to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
timeouts, and subsequent IOMMU context faults under memory/I/O load.

Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916.dtsi
index e39743e22..c15d13f4b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916.dtsi
@@ -1588,6 +1588,9 @@
 					      "core",
 					      "vsync";
 
+				interconnects = <&snoc MASTER_MDP_PORT0 &bimc SLAVE_EBI_CH0>;
+				interconnect-names = "mdp0-mem";
+
 				iommus = <&apps_iommu 4>;
 
 				ports {

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

