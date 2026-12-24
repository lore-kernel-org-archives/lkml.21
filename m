Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125113;
	b=0GsFaEzgSwVOEz9fSOHgwrxTxQ/xp6j6NIUAXqwYzUp5j1gbO9eb1vQKIHHbxIIiQGLh
	 XyV2WFgmHctdwG3FcNhQ/NcBhqBGzWQVfmwDCQ59APDTE77HMhgbd3wXqlABT6Evs9MXd
	 PudZwDXu7zYRAq2+/NOc02CVYu3kbiQ5EZAihyNLvj1uENQt+V/7p5UIQiSUbkh3hXcVE
	 EuubsP6BqjyVVtyRvmZQoCBCgeaSgMYdGexO6F/77Xu1a6U0aeBZtRIShxCTHm293Bm4d
	 sKc5Xzaws4gxStjC0F88ENabQEl2aT0t2s42af7/my/MscwgSstVo4KqE9ABuDRjHCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
	b=TvgU9cbBTHAfKRmCgdcbDiDUEjH5iFsHkNC6idc8wKxPnoKtN//Nrr2z2egiR8cj7q98
	 B+Niw/Bv1Ofd5Bm0/4zODBRxitrAdBnDuGU9VRs5JcB3eSn62/cl8hSsArC6uvNuNsYI9
	 xvdHkcvEG9gFXori8cYlyXKz07VmAA/aHS9Z8dRYtPek+yCVcwTbvAEWFrY9FsYzaItdu
	 IzFW54d+r6rAgCQwUHK/oUKLHB24lbvBbPt+e7bGgopq7A0wmrUZ03ikk6lks7La34VWt
	 VNz3cc/Jb2e5bnXaLDMnMauZDSiv3bVAv28HVInvcSgJO7FpizmSDQUVQQR0MgcN8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g8Spx/st";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511B5606A6A3
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511B5606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8Spx/st
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so2817708eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125112; x=1798729912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=g8Spx/stVnO//GC9h1QPJ+Bqa7pHbNGADXJSvAsfqRLH5Nhe9Ragy9Tp8zhE5so1qj
         wCGGT3lHsa16a2j0KRrO4MXd7sC1vrmInvrAC6AnrAqiSgUjaGzilBnLEevtAFujKczQ
         kxcSp7BW1bqAN7NiCKTgiC0ia9CBhvVQPAZipXWkiI6AgVfr7cIKIl9BiQnQBH4J6yo5
         zIxlm+hWUWFM5TTJr+4iaAuPZFk6EAdCvSNCWifkaz5/takMvXAb20q3RSq0xzMeYgow
         6zzs6F8zVFOo43+gCmtUHA/TzWJ9FeJFwIyaiwaNiB7nfW9nban50tVMcP4MYiTzaLFg
         tCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125112; x=1798729912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=o5CRyi11fwESi1KW0kIPhCNq3rDyTHlvlWS6LaCNEp35aVgPUjzfscT2JLcbYlfu6i
         WpQIQV9hY2YSpvoVz+fGTKO2FeTjDBNUUyT9DsmH8VPH4C6DztfQ+iUvQSQwHkVkcdpH
         Q3J/EE/aLogjTfQcd6Tdln4S3eddKwBiiE2SQrzlM105lzjM69k/6wt8MFUJiK5Xl74b
         1NRclI/8BhylW3nfyyeq1gG8uKnJFrZOI3S2FxXCDYWPINsVXA1t1yDxeIN8DyV7glnD
         tnYnH3hqJC9SUCCp+rLLEmEOf0DvomAttFX1UJ63XCq50M+uaLVVesVuLEQzzX4iu5My
         Dvvw==
X-Forwarded-Encrypted: i=1; AL+hErHr0y4Vf3X0HVqig5zHCpN5O1DuLYIL4KGjCYK6CpSW6k7tcwbdU62xYb6hziK9fQSNJ1OymFQxODEbzDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFev1F7xPbPi+8G5sjv5ABCtcXGvDmujrKRScYoiHd68TH7e+Ij
	DRcT807uT+QmXT7MI1IbvrDc/VeLq/G9LJofcKbd8X4C872ydN391ofiGy+gNNc9
X-Gm-Gg: AZFdTZfo2EaLbkR0uL7UR2L6emrNv1eXoxFGJBg8WJ1S3Y63kJTnW3awcXb9A9WpO1W
	sZQu+n0q5sM5sbWub7hqWDUfwid45EpL2HxDEPF4iMX2WzDLL7zDKdLIYsnZV4DaT0Uqn6n8p/P
	zSa1lAD6Et5489Kq/cLS5820P9soHqgtbMFbOjFEfm6ZNznEWFEsl7aXtBabpmTBsDuNWJcyZgq
	t5jCIWGKHmFYXTeJNDovgWrBDKjx8tZvPb9iHIcO05WrrX/bsNhzfVjlQNIukLLaOWAC4nYL/zU
	Afdw5nn1tbtVbAckk0esvA7VNWMt/g7rUCXTJp2M7mU9qlMLmKdkg2dB+P5GpqdVUgI5CxTjszm
	j9e7Cfg5cGyn1zQMpuAGKWl1QrJRcpkzTzjDYPtjuk2WvHUKvwL5AWpTHk0FgX5EvfO0QtoYkAN
	zttDc7x6ku9G41NepkjZTZ77gD6sF0c30Hr3VRhuQ1DScIB0jXS2JWujmkmwVT5tmSTofVYsPb5
	EXHS3162fi+CQI30SOxX3eS473uqNPWE6ypj4jYKHK+rDVmS5mNGhMKjiWL9j+RQWuyNq41na8Q
	LuhAl89BRmsiuxh/BaQRW7KkOXwx+aMu8nbPBz7FhCIjftq2wdWR31puaYHYcg==
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr12750371eec.15.1798125112328;
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:38 -0300
Subject: [PATCH 2/2] arm64: dts: qcom: sdm630: Drop the bandwidth from the
 MDP OPP table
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-2-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1840;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=3sNwPbs8GAnd73vnSf9wwDPLfsDbgebTcrnu0eOHI3Y=;
 b=t65qb47F97kaH9qotpre07uaGJjKqHMJISAxXaOmfQ71JsUuFOWxNva3+arzBAaro1pq/Wdgp
 TAMA/iioa7BCuQlGelQ3w/WJtemR5x/NJ1hKsKChnGJzGF3ED635WIf
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate, which no other Qualcomm MDP or DPU OPP table does. The DPU
driver votes on the two memory paths itself, and the MDSS node now has
the third, to the registers, as cpu-cfg.

Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") the table's votes are not dropped when the
display is off. A Motorola Moto X4 with the display off still requests
6400000 kBps on each memory path and 160000 kBps on the register path.

Drop opp-peak-kBps from the table.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 517462eb7489..e863d40142ef 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1659,27 +1659,22 @@ mdp_opp_table: opp-table {
 
 					opp-150000000 {
 						opp-hz = /bits/ 64 <150000000>;
-						opp-peak-kBps = <320000 320000 76800>;
 						required-opps = <&rpmpd_opp_low_svs>;
 					};
 					opp-275000000 {
 						opp-hz = /bits/ 64 <275000000>;
-						opp-peak-kBps = <6400000 6400000 160000>;
 						required-opps = <&rpmpd_opp_svs>;
 					};
 					opp-300000000 {
 						opp-hz = /bits/ 64 <300000000>;
-						opp-peak-kBps = <6400000 6400000 190000>;
 						required-opps = <&rpmpd_opp_svs_plus>;
 					};
 					opp-330000000 {
 						opp-hz = /bits/ 64 <330000000>;
-						opp-peak-kBps = <6400000 6400000 240000>;
 						required-opps = <&rpmpd_opp_nom>;
 					};
 					opp-412500000 {
 						opp-hz = /bits/ 64 <412500000>;
-						opp-peak-kBps = <6400000 6400000 320000>;
 						required-opps = <&rpmpd_opp_turbo>;
 					};
 				};

-- 
2.56.1

