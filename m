Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139047;
	b=ashMiu2tCBiOjkwFMGTeePY6p46lfkOXZDovPpAzTuKvPhd+orKIc4r4HHpZYE+m4hXd
	 y/cjc6cAjldF3KMxLaEJj9zS/AE4HX+Eoe8U+Ec1JrwKWEkbPNJ68VFpcgxqVSSAq9ty1
	 Si4VDuyNZXYFE3OFgBCpXbu9VoMM58xAwhJFxDDolDyiTjIsvXMaaRQ+evy4pi4gmP/SQ
	 wnY1qMrvvuoU4gbSSzTdozEuxKw8I4tSAsDSOXv074sulwmG9yZruikXRHUvy7neRfN02
	 mFNav5kpVQ3iU0vBvj9dXimwfGoDG1O2+AzgUWPbEFoG9rfItazTOIJFEzDOdtr289g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
	b=CJhYl8SHo1EQsg5PQPhXVa6s5E1rqnkxHRfV1FAUhouOJxrAMlPkJWAa3hf7snIyQ6Te
	 KajcdtDoQaUylpz4jgW61pXHsuoXibJbKrT6UQ3cCqagFUSx/ndPhaUYFvmP0Eze9lrLM
	 ZLCoetwlpDOl5yP2hv9ORmtiy9Lpgp2YrOCTjvrttE6u67O6/IJn5wPP5W1XHaDU2DLS3
	 EcpMeESIZffmb5ecZ1YGeFhAWzQcRq3UP+FHkO1m87j8t04j1ficNmYOVb74Oso8B4B8h
	 DSZvZrbHw7ckohD7oDOJcYdcdPT9v5tAWow1+Dh0awwqegx7bLCzGw0KFQsYlylTz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF94606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF94606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4024976eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139046; x=1798743846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=suab0PpMF0yhnfLUelnTjWqdokV++nb3yRvLz1HFU1JbGtlJ0IeBh8rtd34AwzgebB
         rgdy2DzC+D2bS31NdrEc7vn9PKnmDS4kBTu0Jw0KKzZs0dMz7KDCgRE377BV77oFaqIh
         A/RsgSWCHP9F1veSzWBLZUidVe1AxEr34atR8ZI9VI3FI8Sb8l/YZcYV0fIkfVNxjvRv
         XOfuSD+5aoLR7RQq/VGP+0QAybk1FbBwtxK5Qr+mcYGx0a0d5Q4qOwFmzMSC1iPohPNN
         wqsit1iMavC/wjqOL36GJfeI6qAaWLPrM4pk765D3qaGKiWUajQSHPF7e+Ktw+nt2A4V
         tZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139046; x=1798743846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=Ef8LW8e2mMcyUh7cZCvPtksHHAvYbUOyAUdSEzTWEtA0zx8soN8kM2umtENe0cnO/m
         SlOgokmHPZPCAI3ZbymGddKSSHKvGuAv09q5VUV8kUttDBPTZupnOOzGkmq367RHVpuN
         22/rBCyynCByp49Is1wjTrZGcOttrdNKEWacq6o6t5FEWyltjz3ou+0DFF/p5BnIPBvx
         KlUSyf3Ptu65KQQ1HQJOyTWbZVpYJ+sBHObAf1ubxya/KItw6OAnGsFr6K5hssFhiQp3
         5wd0vBzOM9RNunQ8IFlLLO/1+TAS+j/cJFDDpyYTXDB2nf+Th44+zHPJVmT+2VfPNB4u
         wwkA==
X-Forwarded-Encrypted: i=1; AL+hErEdoehuGOMqy+TwG1W+MiNeJBIk0UrQw6zM5ng8Nxn+BcjN3h7a6vnQ9zICsLaAGHse8tOcQAKFmc+XtMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTRdI/UJAMZQHMQdZa2Yjo1ulG3wHq2bhkxHnO9TUOLroj5dK
	j7dF1q5i7SJ7+Ztaq8hypWvp6jwk0JOTkqsIMoWGnLnC2E3R8T0s4Iih
X-Gm-Gg: AZFdTZfXEhWDKqzJMhQbugc0XEnirFtiQb0GghhMF9KFmdvFTYQ37VIdPCFx/bYt15G
	hJo9+aWtV91VDj5t0Ij033KcAKdhd6ZFj5xugGZgz9FXQIYKJzThWMD0E1pN73sMwgagLM3rlgR
	cBHvWPV/Xk1KaRiS4gVZgmLprtDkm9DgsVqJEwda6U1M0g+Bg8hpmrJI5QUvWdd/AnksVhYn70L
	nEBHXpM0XnzkBY48BQRmn8nSw5dfolhXt6flkFog1i0zgVi9elwmJbpKDElyAfJb1EOzKN/JnDV
	LQJab9QDbWJpJ46ubReX7jymrlKTSaFyZJW5g8vaDFbnIeLTrqzShnMsLDJaTfP/fJpb6zh/HSP
	1zQ6cFNdCTYrtL56WbaMtuz0oNunbYnGC/oiXZPmb94/R1qVZzQawZhv6LC95JtDiFXRgngyJGM
	4zl5Is5wgKs2G4ohWlTTrSqilRqttdn0KcMesWk2cv8RcU8BIoJta4NAANV9GcSj3XwsbDt4JS0
	zZaTSZtiRikHvM2t868q5kxc9E0tBozmwMFav7N8Fr5Kr+xE6uGGaS9LbK8Y+RK1isIl15XWG3t
	rqTFFvp9fCJ5oLoo4YbWc2+c3Pj4WmHnPp1WTUKfcO7vfa90vFcyxyI8DE2ekgagWEV08vYb
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr14367390eec.17.1798139046114;
        Thu, 24 Dec 2026 11:04:06 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:05 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:34 +0000
Message-ID: <20261224190336.1439-1-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds minimal Device Tree support for the OnePlus Nord CE 5G
(ebba / EB2101), based on the Qualcomm Snapdragon 750G (SM7225) SoC.

Working in this initial submission:
- RPMH regulators (PM6350 and PM6150L)
- UFS storage controller and PHY
- USB Type-C / DWC3 controller and PHYs (PM7250B)
- PMK8350 RTC and PM6350 volume-down key
- WCN3990 Wi-Fi (ath10k_snoc) and modem remoteproc (rmtfs 0x280000)

Intentionally omitted for future patches:
- Display panel (s6e3fc3 AMOLED command-mode driver not yet upstream)
- Battery charger and fuel gauge nodes (not yet in pm7250b.dtsi)

Testing note:
Hardware-tested on a OnePlus Nord CE 5G EB2101 (OxygenOS 13 F.64 firmware)
booting Linux 7.4.0 (569b416e5). For local boot-testing only, ABL
match IDs (qcom,msm-id, qcom,board-id, oplus,dtsi_no) and a
simple-framebuffer node were appended outside this patch series.

Tool-assisted-content disclosure (per generated-content.rst):
Drafted, audited, and validated with assistance from an AI coding
assistant across an interactive bring-up session. I have reviewed the
final patches and tested them on real hardware.

Bhushan B (2):
  dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
  arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/sm7225-oneplus-ebba.dts     | 312 ++++++++++++++++++
 3 files changed, 314 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts

-- 
2.53.0

