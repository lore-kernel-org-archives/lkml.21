Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133888;
	b=waTN/bbEXUjRSWtqU7D1uSGBqWuxePIlbid8rTeF3u1INNsYV6oG7cbUsOH+Cs8SVl32
	 E0mpvmBXeJBLw9wOpkx86iHZN/7XoxeZxZzQPJdhuWZn/nbWuuhOqWx9Sr/X67XE9wILN
	 eoLCqR0zeJ+W2S+bZRaPs7Hi1fnyeybjHgrE0wWqOPK9YuvOVbJpOqOP9PTUan+5ciCSz
	 FSR7j7gFn5M17dc4E/iC3q5l2BLD2z8kjl9McMCMl7Mysd7BtT6CpwUsBsQFg4CfEsSVT
	 o2oiZSFYUcv3V0wToaVCHWJgzuIUl8f2ZytRp9FbowdQ5Wr9x6/C1hzapEZ9S/bf3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
	b=Hcln034f/oK/JZd0EuHltcZOkwFf3zx4ux1cV3rXbZuZiScnxNXtgt8BrWlD2bUPB/pY
	 aZNKXXfXujDIh2omtR3wLgqMIF/qV15Ebz8cqPAQ6VyG8dh+3a049oDJ+nzXbumnB2Z9T
	 9wBR0NX5KKlKK/S1en86wTsRvggk4H6uYfcVFxfPqMFYDlRYQ/1eJlxG8GrBfZOH7Eg9e
	 hPT6xlACKcjzKenwHNaqG/0uqm4BOWDQZWdnN1MDjokyEgfwFcgr/XdIc45GPgjpmhu7e
	 /uiaFRxqFPbDbxhdpUV8CzrrNd7LXwX1B1Fch/gp2B1uq265RjDek4h8d9FSoTMrJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C047606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C047606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so2809831c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133887; x=1798738687; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=tiDBAagzstFHT4fK5txzMRnGVrU/uTMsYmkYCZs9yrtZnqN4Okl51pX6r1j8uKO8cU
         X7tV2j4OghCE6Wlp261R2HrixJTx4/x6w/1cFJ2+aP7CKC8H5CCGVAU7wevMat5ESVI1
         ZLBzTUvCkRXRML//PaSYPSjge5qGVX4erbto6lFfnnSp9VRV6d9zTI26winIsAnteDnl
         xXle3YB5Er9cDVpVvt3T1KCv3edJ7UTv/nJwzlmYpTg92R+GuOBanvpM9Hwewam69GlT
         2JdGZ03YpsCajw1nShg6sOMHfMIVMD4uoOrechC7HZWMIxLKngeU7Cg1IaKGNHxtHTcX
         Jvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133887; x=1798738687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=NvcVsTTMq0LHtU5N5rYmS5ZMhBN8yf9F43R0mLEAntp2XEXIAtyXs0UNm7RBtTh/bD
         fAJppCSh6glK7rbhBVxv7DCGS7psSTUjL6SPwGUJkMeAz4o5OHSboU9Y2TUp0xgl6oOF
         mRHA0XHDhzwvqjbyW7VxZByLpd1wXaDYoiJxn8h34Jrfoh5PLpPNpLTXY8QGQeyGEQCk
         x5yGKvl0hECk4XxzT0A5j/EsVPaYvQPtCJa14e//JqSdAtga19vJJgpEqOeO4vCD2IuK
         ftPXjGP0/CsXsUcRhElGtRTA/JeugGjiqBRBmxh2TCjIvgkRccjgJrBpyfUivPXXDrF3
         sCHg==
X-Forwarded-Encrypted: i=1; AL+hErFfQteXOB6SjAkRqwe9PpW3npMoq6hECWCCHyN1ijfW2tvKFCLXCt36jqD3zgEu2S1WVCOgGxcEpF07ojk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG6MVEgGmnKLqsuPd+x80W9kgfNui2M8i/wSdQ6uJfTeDapT+j
	JWLyI9UXkluk53BA7ZehF3bNtizmBYkfbBcypG7yuh+2G/I4PBCxCTDj
X-Gm-Gg: AZFdTZf70ad3uPDJ3zver73Ce3P4ruDRG2HszmCuN6p0cEpWRPBDowjod1TqTHelg3B
	h/oWxIrjgdcs3Z7T9oCF7aKZl7BnaBpub3IGW/GGHAAkEfQo8nwuCx10uMqceSLRaJx6rwu+SRh
	AjPoAvlrsh1cGOGfX2CambIi3bp8HxPgZZtGoJ3VzQTj0kj8zsPFxi1DIpHSVxQMkFZ2gHVQ+Zl
	0/Psg5v6PAO3KVzt2QEjv73ljTlKXa/3FJB/Qs0nH0mzwdfOIaQPEPlWpiTNg283yuMXbEne2MH
	CotdSDl77AujM/dC6nKeusLxEJ+ZjGji607dC93OtRB5AWRhawsHEwbQ6RUioCEBFAJIh18RK+d
	MIJkrsarYHJpxltEAJGsQmhgxwW8Jb7PYzqFVfVheFIiLr1koyA8097W/GOxHfitN59Vznwk+hh
	huSBjt8ng9pXDp70lkHpL55Pp8JD7zKhkNX8UcLuBvCxULpwtjHKT1m42WAd2Dp3a/qeuIXLSj8
	IlodiEnkX4vN3FRem6gEkbuxezRM2EtsuJLotYLYhKveyWd17Fiav0EK1KaY8UtygAGKgo1YX86
	Aj1paVnqjEEzRF5uKWOvwGYwNcIbzXhCXkriXHLMZCghL4blFTCP7ZYpqJkieTlV4oINQefC+Oz
	ZmPTKhQ==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr8070641c88.1.1798133886452;
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/4] iommu/arm-smmu-qcom: Vote for the MMSS SMMU's bus on
 SDM630
Date: Thu, 24 Dec 2026 14:37:55 -0300
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oy2rDMBBFf8Vo3QnWw4+YUvofJQt5NGpUKjnRy
 KEQ8u+V42wGDty599wFUw7EYmruItMtcFhSBfnWCDzb9E0QXGWhWtVLpQywi71uIUZm4BhXuNh
 yhmPbjtY6ZaTXov5eMvnw9+z9Ou3M6/xDWLayVyLTda2DZY+J2TIBLjGGMjWDUTN2s5colTNox
 96RdqbzqLUZhlFqrZzrzFYVidk+Tafm/SWqYTa7X0iFMi4p1XGoUnCTIMF67cirI444fC7Mh+t
 qf7fxQz0f4vR4/AP54RgvGwEAAA==
X-Change-ID: 20261224-sdm630-mmss-smmu-path-9008aad241f3
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2846;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AeXPuIUC+fY4tXXz8rAJBNjrgoI1hm85judL70Oy7n0=;
 b=9GVtwNtOr0dsQUTxmkwJ+BasndeEF0VNl7Vk7DXfzdYakLkYxNwmeZuA1ZBqWaOFGJ0+FQzZj
 cHfpJ8Y5kC9CYXiC3rgkvyDckG1zLUu+Jl4hZzIWT8Kut7AINRMvngB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

On SDM630 and SDM660 the MMSS SMMU sits behind the multimedia NoC and
needs that NoC's bus clock: the vendor kernel lists it,
MMSSNOC_AXI_CLK, among the SMMU's clocks [1]. In mainline the
interconnect driver manages that clock, and the SMMU has no path to
request it with.

With no other vote on that NoC, a Motorola Moto X4 (SDM630) hangs in
system resume when the SMMU's clocks are enabled again.

Give the SMMU its interconnect path, and vote on it with the helpers
the driver has for the Adreno SMMU-500. Patch 1 allows the property in
the binding, patch 2 renames the helpers, patch 3 uses them for
Qualcomm's non-Adreno SMMU-v2 and patch 4 adds the path.

Tested on the Moto X4, whose board file is not in mainline yet, on
sdm660-mainline's 7.3 kernel with the helpers backported. To leave the
NoC with no other vote, the test kernel releases the boot-time votes
and has no bandwidth in the MDP's OPP table. It resumes from 3 of 3
suspends; without patch 4 it does not come back from the first. No
other SMMU-v2 platform was tested; a node without the property gets no
path and no vote.

Relation to other patches:

- Mainline does not show the hang today: the SDM660 interconnect driver
  never releases the boot-time votes. [2] proposes to, with a floor kept
  on this NoC; the SMMU is the consumer that needs it.
- The series applies on top of [3], which moves two lines that patch 2
  changes. Without [3], patch 2 applies to the wrong struct with no
  error.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/msm-arm-smmu-660.dtsi#L131
[2] https://lore.kernel.org/r/20261009-sdm660-icc-sync-state-v1-1-77b8d2501cb2@gmail.com
[3] https://lore.kernel.org/r/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (4):
      dt-bindings: iommu: arm,smmu: Allow interconnects on non-Adreno SDM630 SMMUs
      iommu/arm-smmu-qcom: Rename the interconnect voting helpers
      iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2
      arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path

 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 arch/arm64/boot/dts/qcom/sdm630.dtsi                 |  4 ++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c           | 15 +++++++++------
 3 files changed, 26 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mmss-smmu-path-9008aad241f3
prerequisite-message-id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
prerequisite-patch-id: 0396387d2b7662f98e51e6b6ab954be97a4c7717

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

