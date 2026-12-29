Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572205;
	b=EfrgRq3ifWurGBkAvOEAlmpxTmUP0fDVREqhZ249POVGVa6KIFbinICpoMQQawlqYhtM
	 q7X1J//Q1m6PiGYpOYoz3mrvu69F0PV18JatVrT46X3+Vf7VG/lddbA9QG2Sy0Nj8js4y
	 g36R4HZymFDt9qSIDY+V+5JzCtq3ZFxOZoidIanIS2BRkcuIwUZC+GFqrMerrmx8KItv/
	 cXivNZ5GobWZeKBpc5AbgxxqCWRC93hRt5DET0km7zqfWVH47J8Vfsql/CcxHP4u7t4tl
	 shNP0eUEHmc4Ng87ouweUiWFeGyG2hsLusvJ3qMxpxA2uoPOveTlFlLrsriKteXJTLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
	b=Yrvax664Gzie3qF0TMNmALRiIXIOQGr9buPgo7RKFExBeQDBBwgd7K9Fo6Cwcfex1xNy
	 Ako7pTpgjsA03hVRL6uS8ZwKI1282kQRgmeJc6RMP7xMDqTEII9uJH5U46SxX1uyMpyK5
	 iy4m1JNowpRsPInWXIp0UO7fapCO/ibD7zfJi6PNqEaVypcSNLmuZ+dY5JtWUTRt+GPET
	 lXbOIbn8SCZH8GSL+ZCMoZkmRywaHAAWhmzTYhKNzhduChYOfPAjdqS1+nRE4AHh60gxS
	 re6cwJKq4rgOaKvXQneUHiXlTVJBi3C7r5TVbYYm2euvTMfP9CoJyeB5H/nGqKya6ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5475B606A69D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5475B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71d6627acb3so3826614eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572204; x=1799177004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=rDKmVOZMdoSAtZ2ZrKKEOzJiMI+RcI26nfi6iM5oYDDdI7Dku0tsb3oS77BdqeC7Tg
         OjHQZVdUxLIIxKyO7EHYQXASFEwChHqdXVVBri92QKK+ZKlFRdwiqQXw2Otn44HwKj3Q
         RTgJ+vpoV+090h9FseePF41P/r+cK74QRlA6SoFhGFimvpWTNLRaz/CMcM4+vCheD7BN
         iC6+rEVE8NIzMUp+nC1Xjv03694PjwtefXFROrrae/wI2NB+7nY845cVKGvCT1Ik53sU
         LYplhGjKZ0evjca9ZPJUbWYn1J4cTp0PlQxyhSvMsW6M/vpfQ+8d9TZU24Mraqt0RUxA
         ZWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572204; x=1799177004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=dIG7Fvjp5w2H0Ah0eFqgOlisnMPChZ5rf24iEBin8a6BK8NEbUQh0WHQ4sXz4vIa5p
         ldpmIUFuKFqNRkQXLfPnGV7/0vLV3Ejb6CW8cB7i2aG0zSSuR+k4zJgb/9IvPDlNcgNm
         y0Jd2OZUIZ3PzgHID6ctmQFmqpJDahGPmL9f8Y0Ckv3T66jb114v0zBWcZMKRQ7qu0o/
         rjn4MRLabwTVoW55HXFQCrGvLkFPORX06wVB9VGIgw3GX4SWrQjM+qKWejKmA5vbtQlI
         gMNEYR6Cm/gFG8rqrUQhoYY2IuyR4ACDwPmnfhBer7q8P/9f3BfiKOKblxS0GGqKj+vF
         SyJg==
X-Forwarded-Encrypted: i=1; AL+hErHpv0kjsQ8e64//kmBMiOTHJl3DTcn+VYrOMHx38KF7aZyT2ucxOyIJVgyUryDZA039hjgNWyr026jNJUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkUNu6YNgOP7/rrmQnw96EamKOJDfX8wAjiMKQD12rw7ziM+HG
	Ho1vadNAU9kcYOx8/iOrBaA+Ji/IDDchNYbkf5pYw9k75AMUjjAhHV5B
X-Gm-Gg: AZFdTZfPcl/79PpChVSwEDOm/ec5uxlpZQlR+4LO1FRsu1rn44Ppok55+vT8R+xEAwF
	8XNyONAxDqx120B+l7P1hbd1oCa+ZN+AXTPWAY7seXOLA23bcJzffU0AzEBw0HVINjyUHUWtT1p
	Z3x1ERsjBGpM1hSCsjM0mu4QExAVyvntab7Hox7/QieMT6Ep/7Si1g/nxku6+JiJRTCLHNcq4wu
	60eQ3jh4Nef7onyKDnujjgWKstVhEgeNEZtCzy2enAc8HLsuAX/XfvXv983/avU6beO3Ou7udzL
	V2Rw6Rcj4y7g+0YYeyI/YgjdkucRiXIZf6YciyeAszpZosFw/9QcmqTIKWMSZ9fj+NNR+CVJcbq
	lm1Nw2t85uVVS245vXamQkisWGFgT7TCnfZ9obv+zfZr2AMoBe6o9EUcBJr/rptrso2ySRdPebv
	qogzndU7dULYkesQb1aXBcHpgPYFrzG1uKjvdfOL6V2anV7yNToTMIcVdxYXSr+jDPV0W/O9wRT
	UF1/IZCTCYKpsmH8EWoPITH/jDx3umSI9IpNhD61Wet7NzxM3HU5kcH12h8RFKqEv1icQw11WB3
	ERRO4gyMCsw0f+SJZYMXiDcjZdJaYJdqUml5H6yBnG40EWvfRlzVD9iD+vnHDQef30ZYKOFGSHJ
	ucXO1L3a+pJ7eZXKkPbdx8tgnxn510WuPSQL8H+0FFg==
X-Received: by 2002:a05:6820:c711:b0:71b:7fa1:c95e with SMTP id 006d021491bc7-73ac79c1a88mr13660395eaf.70.1798572203232;
        Tue, 29 Dec 2026 11:23:23 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:22 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 0/2] arm64: qcom: sc8280xp: Fix reset on first camera capture
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192320.30-1-jreilly1821@gmail.com>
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

On a ThinkPad X13s the first camera capture hard resets the machine.
Requiring the nominal level for the CAMSS power domains fixes it. The
binding patch comes first so that the DTS change passes dtbs_check.

Tested on next-20261229: without required-opps the machine resets on the
first capture, with it six captures with a full power off in between all
work. 7.3.11 was also tested, together with the separately posted patch
"clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled".

A fixed level is the simple fix. I do not have the levels needed for each
VFE clock rate (camcc_ife_0_clk ran at 1.2 GHz in these tests), so I have
not added an OPP table that scales with the rate. Please tell me if you
want that instead, or if nominal is too low for any rate.

This series was prepared with an AI assistant (OpenCode with Claude
Sonnet 5.6), which also ran the tests.

James Reilly (2):
  media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
  arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS

 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml       | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi                       | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.0

