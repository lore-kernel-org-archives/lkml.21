Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160946;
	b=tSG3/5+horA7AKYzlOpjKxs5Bwhu9pch+PphZSAe/aK6+rXNfknjk2iOoTjBsCeNaYgH
	 okuwQoQEEfgTpu3Wu7KO9TrEBBeshBvn/stgRbYWGnjwivRMehMrGLeiVGEqA/U0IWfEE
	 E9WUXZqGYbLxPxNW1TxMJQfmY+fID5czJgFJKHwis3HfIwEK7V8MnCGq6+xcMPQXog3HS
	 xqMQ1WcWEUQnDAmnJ+hjpn4RK8UnYTHXAPGFzuQabrMjFynb6uTADkV6tNiZ2xll/niME
	 Wj+EeNLrS/XRx4Gt0Q78fswmjXufaeXgBrShrlBcU5lAw0KCcv80AMd3//+HPCC4VuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
	b=icStNB7WFv2+zMydTatgzyfI3ro+CidrmCmxzEYYSN9EQGcbENkd1u9SbsIEB1aX16vK
	 XSVJKOd0dANpfW7SFtYDViq1DBzb+O8WF0W5/aGXl4YZpKlQSyxMGOLE5Uag6T96SA49b
	 SjRKqAZG6TH3e4R341hWkE1UtYXvH89aaAB2cTbz6rlI/6h8r/inB+LN7tPC2cQbaG4oH
	 fyPQhMno+dijgXVsr2VuCmXBqJEXuU8+zmiLKoTCy0ZtSKXdn8+F9yeC+AEjC11oXBH2J
	 y1kIuAA5mgYVl1zJgx1n8L6VIUVhehOUw5t1Hj6sf4DzgVyyjX+yUVuojrQbDw5Ki3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FAD606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so115149045e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160945; x=1796765745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=mvfolFPNAuCyR7HBfpFTnR1J6t84qi4JwnLtygoFz7dvNMM6ih86L8LFvPIHmeMO1V
         NEXFyieck2QEPGczo6+ywAGwHXNJUS5eMhXaM9UY8wh6MZ0AdwVoPG5ho2l1lml+AF5W
         p0s0/+y5bnnua/dAtO1uliNlB8VREAdhBzRqt3JaC+HEEN4RBq6+1aBnf5vlz202B9CN
         AJaYnTvp/keaCpBqFBX0NG1NoIj8lVg41NRnW7C10DAiP9xuDgmHSyFEiNzdSrkbQQwa
         BV91xrlIomYMiRRe0NH833Lp26+uAJOpu8ys8Z3gmfLUgZlhA3AVCZJH87UAjTH6YJuE
         RgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160945; x=1796765745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=WAUdikEe0AdSRFxU2m2dcPz6rGt8bPXJwouyAcUt/9/fw8QoTUdHbrO221TA3KLObH
         Xa0FQ20KKuPhMpal6CXnzb1H1J218mlK9mGGAYukOElhIP+Pr/Cv/D/IVE61iUTRvRFc
         Sr+hHCeM0jJC9vyYoA2qwQPFdXxqdmbeX7FOoYfJjNkEmkQBLFVSRjb1FHj1fGaBFg7v
         g3Eb6KUqpOY2IzSzaxrHkNmkcwRFhimWtnIEQ+i9KcaOW8BkcCnyL5gfBfSC0kZGyQdm
         jhUjPnBnYu+H09wxYMQJgA7uvqMOCdJCFugLBiaOAWU9OVpoD/+c+azj93JpYZnYJdkt
         g39Q==
X-Forwarded-Encrypted: i=1; AL+hErHq/0BYFbvnm8Gwvm8BbSK2DoWa5KZAf4YoyyoHquciZp48Solp81nLQNoHGb7ZZQdSM8bz28MhHqW2NcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fR/veWxMtfdxcK4Xssyn+ZamK/yvBje5AmSfUFsH5wAkS20cJ
	p9/cedA0B6iIuqHudTMKUCu3O1AkfrzNnivC9SamfVAcjkqsMoaI9pytmSm8G9DyTKg=
X-Gm-Gg: AZFdTZe6xZpTjFCS4b3aBuAO4H8i4+j9W0tocxJS6NOdYhV4wnfa2/URqUGs89LMwdy
	SB3E8ohp8KcxDjpimVpBKhDXCjh0KPos2HrMx+7hmLt5CEZ2jAtd8yrDeYYy7ZApNjQxwNN7XTo
	84jpw/H0Vvc2SALOk1+mjmqz/aGEHM0+nm+Rxcf8/ji3nufDysc1cccluwmTzzMdvDlgmECKO6C
	2mvV0ZOJBFEqXS9HS49CGtgqzL+ERcGVmNzz7F3PJdBVPk1NUk8AMDyc+Wi4brc4Yk1PbpK7NlQ
	MjqJ+3RxWP3ErkRB1F5ziv1uvAHyxxv1mSolVDlHaTPx1cNSaRW2XbvVU5IyWzWsaVmm+ByLwbZ
	azfakCtur8Qh6MzMzvM0yNAstd6RLIMxOEQGaIfSmEQjZv+vPdX81Jtaqj3ikc+QtexwoOCIurZ
	GI2YMN+Lf2p0xvfOZChmjDMxIn+BZ+G6GpepoVJl1YksCXbWskStuOVH6a5Tx3XiloKA0QwyTM8
	I2lPJaDBE9+xZOQnEXbyzY//2PoU6u6KKu+zmQJJF1YPnp3aEe9YY0BGpf7u95LXVaRD+7+OiRu
	bv3ATu0Mq409Wdm1XKV/OpsoN9iYliSKcUr/hk8XvCG4s26/PBcjsoSHbrhRYj87+HeHCnxHjsA
	AiZf62nBikSs+lwhhFjgpLtHk8WLZB77B9KGAd5c915h0Z8luFIuC9yhVwebKOao1BPGxoKeBAU
	yfsrw5rQYsD5+2x4OMSjmIC0RDZjGvRMG0XQTPgXEM/+Epv4r1yIWfbg==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr802113795e9.31.1796160944658;
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 0/7] Add APSS CPRv4 support for IPQ8074
Date: Tue,  1 Dec 2026 22:34:13 +0100
Message-ID: <20261201213534.343361-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add Core Power Reduction v4 (CPRv4) support for the IPQ8074 APSS and
connect CPU frequency scaling to CPR voltage corners.

The first patches document the controller binding and add a CPRv4 power
domain driver based on the CPR3+ work by AngeloGioacchino Del Regno and
Konrad Dybcio. IPQ8074 support adds the calibration data, AC and HK
speed grade selection, and array power mux control.

The remaining patches attach the CPR domain to qcom-cpufreq-nvmem and
describe the fuse cells, CPU and CPR operating points, and controller
in the IPQ8074 device tree. The HK10 boards include the PMP8074 PMIC
that provides the CPR supply.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  pmdomain: qcom: cpr4: add IPQ8074 APSS support
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC

 .../bindings/power/avs/qcom,cpr4.yaml         |  127 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  219 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   22 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2314 +++++++++++++++++
 7 files changed, 2686 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c

-- 
2.56.1

