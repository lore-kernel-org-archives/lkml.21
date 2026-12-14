Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252201;
	b=MU3mr28F5C0kntnnSb778fDASTWLcmvv7cdwj0qbM8+3lt2Bi0e+fGcwk8/9beyB5Cgc
	 9JtPM7lnVMPEaXxRYEHwOKsGO2oyDj9eaV0cliK6X4FFTizoHK2MT1B9n/avTmYVRYRHi
	 e3b+mPQu+iUx7bQRxLudQ3esls2JplpuNLsiEWpKy1q6y/usRgc3tX6twHmGYEm2EPC+e
	 9ROc0MEN9oB78M2cHfNsOSEqfzQ8S86rrmdjaq/05p6qF77B43MX6VBLt5E6JCCqoyVOj
	 R/9hHAAbg2qIF+S1PQVrWsB41OIoT1Od2TC3vO1vP8nQgpHURhoVTp7CfbA1/c7SqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
	b=ZJUfKZhU/eR4d3EpIBGnRqoqx8V3kddg/W1KR9gIhDddFYsHf/LzJzM1DuNu0/w9mx+D
	 0QUPqrcxXtxM2TtTR0K15MW0iYoS+vJiPBR1vOKfaSbbK6nPxIF6A1BG8IVukLrf/rzez
	 l/524Y1YuewtqeuYhoMUyI4bdh0dVeJLRqXquYy264OlmA2nFudSifoJibmpnReKnuN8A
	 dC0uXDfny+YgTAwMpcgDhwQ4i5O57qBLQAOEA3GR+A06jlEG5NUWifRKNbogvOfL6LwO/
	 l9Ofo3r90bEZ2mHKcIkiHxhlVm1THiBdgoBdAoVJ1GQEPtEHu3Hg1yYi67kXPo8GOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snx4aIbh;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A14606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snx4aIbh
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495c633eb5so191867785a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252200; x=1797857000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=Snx4aIbhQXt/vUH35tBobuFCVxDLOm+JRxs7yAJwUvIzBPmwINWo2zg/UBMAj8bIe2
         rNRBKmStSWl41lG7d0XSayYM+0LEMcTh9WKlZc4WK4vQZOtlezNlp6phTLdvkCRC0akY
         zTnoG4qNf1+VqRL+aVE7o+/k7HfWJkonDvKEFZcl/MGsesiQ7HZICoFSOTf61jMehBkQ
         AunPQ25zvQtB7vNKwcdPg13GCTzmwhIC8bp0OLnsvIQTqEoCYaJ7OFymNEuME1xgg7Q+
         rePF9kGTn4jaU7SzrJVgFSPaksNnDe538pQD2TVWrDU3FmUDy1adKu47krhhda7X+AUw
         zwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252200; x=1797857000;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=zKvUvYCLrKCY65N9UVOfdDE/r0oFL8hkZ36BFYNWgAyIJ7RKC/5rVlkK5DJKNhdFZJ
         6Z1xEMqaVw+d6q7+j13ufULzvhyX8f2gJ10rAm2+iQHJLvr8ZJm0SJKeTaoTU1tNnNc8
         /YAiao2ZOp/SRZtzJmW4AS2jJgguyvXi5W8FYM/cQuFgnFPg9mf3p1ZxytHp/w3+Wmif
         /rk344VKlp6a+5exbS4Qoe2uSS27vGH+UpumwiEc2NAyS/cnn+qX7Cr/HzQX44HW5xzc
         m3rUctCKjAwO0Viek13Sdgxkb68FiBsjpsCjj63xmUeXD9r01OZ5tN0xG7fBm6OCetR8
         oGQA==
X-Forwarded-Encrypted: i=1; AL+hErHfAO9oGKBx6zm+LDAeOwmklBfNDjJiFV9BCGf4CfYU/I2Spso3BlramnVFAG6nk9KsOR4pQIvDfz5Ur0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v/pFc6sS3s7FDh41MrpnrpA8OJ/xX5LZTrm+jJ/W5Zf4OfzkA
	94Z8LYHrplen6vliGq6z0xw6Da7YIeoFa9Nx+VjCtL02vS4gW8vfe79Y
X-Gm-Gg: AZFdTZe18Q0Uk6J5q3It5G8DzCMc1CeH8srVp4usr6Ja1EuROASYjhoMInMf7Hi6Mdp
	r7YUWdxxhJyeXL/EPdp/MhgNACQ4/5AFae/U+ImfukKl6MQQsPMPimRYvEMizllLLBhLGEdcxv4
	NtOQKQGeMDw2IvDRu+yRctemGY66JuNVetQyxUnAVXrE3Q0TQ7xGSBH+gXX0ZYIcn0kO4f9Vc0D
	jpeIQT9cf+OqsvlUV98IZ/q02Tb8+siorEbRPPSYUjqxEHtDHQOSLq22a+MwFcOqpnDKntpAAZm
	Q7CR5POUZ9/bSZ9LgZzHnEtDCy3S8qgpG3+3D2CvKZ5uHbhN3VZ0cQJ7+BoaIlNzCiNxpzcTei+
	1YU+tPNb60kXYm9y5S8S6d8FXI7BiLv/xH0s6U7gQfdTIYG/GOL+/lpEFQac6DRXXJ/5ypKgXcQ
	MbWNh7fckYs5SSP7qmcAqIsLtAkbQ3dLg8LO+DinE846I+we9pVfbxFmz/sxqAk4RlGK4EMCEXv
	UC+GBDDSN+sg+ESj2u8To3EXOtU/rfD1OwxKPFjcnmCCIs3XFbOgqFcBxg4Pz7HI7Mk3fWZI5qW
	hpeWdQhK+DXpRxrufolmAfX6MgQKxyLsQ4gD4tpR3kwkEB1Lps3P4rjRtMGKDZbwyZocCKmssrf
	DWiM00g==
X-Received: by 2002:a05:620a:4406:b0:94c:92aa:f9c6 with SMTP id af79cd13be357-94c92aafefemr628043885a.52.1797252199940;
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0828sm386826885a.30.2026.12.14.04.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Mon, 14 Dec 2026 07:43:16 -0500
Message-ID: <20261214-0315Z-a733-dt-v7-alastair-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, 2026-12-12 at 10:53 +1100, Alastair D'Silva wrote:
> If you post a v8 of this series, could you please also add
> `r_i2c2_pl_pins`
> here? OrangePi 4 Pro uses R-I2C2 on PL10/PL11 for its HYM8563 RTC:
> [...]

Hi Alastair,

PL10 and PL11 are S-TWI2-SCK and S-TWI2-SDA at mux 3, respectively,
according to the A733 User Manual V1.00, Table 18-38 and PL_CFG1.
I checked the manual only and have not tested the group on hardware.

There won't be a v8 because Chen-Yu applied v7 to sunxi/dt-for-7.5
and included it in the sunxi-dt-for-7.5-2 pull request [1].

I saw your OrangePi v4 follow-up about moving the board-local group.
In your next OrangePi revision on top of sunxi/dt-for-7.5, could you
move r_i2c2_pl_pins into sun60i-a733.dtsi with /omit-if-no-ref/, next
to r_i2c1_pl_pins, and drop the board-local definition in the same
revision?

> Tested-by: Alastair D'Silva <alastair@d-silva.org>
> # OrangePi 4 Pro V1.3.2

Thanks for testing. Your V1.3.2 Tested-by arrived after Chen-Yu had
applied the commits.

[1] https://lore.kernel.org/r/ax5oW1ggS9xOpUb0@home.wens.tw

Enzo
