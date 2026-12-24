Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125111;
	b=j3B2lQs49Dv64SsGRsLhQcjDOUjsPC1c1lFuZbX2fvucCLsG0KILp88nck+9JPp0KlpG
	 6rhPJ/ekNas5dUUmd/pT31Z6Sgb1gPK7wsutMfdn20WTJTsIdZVtz2ahRRrosCkv2s44y
	 2u3WxSY/84W0d8svSxMXqQSctkNEQWklXMpSiykjVJVv8m+JhXgzI2zU3OFJYT0EcBT42
	 fRcDLwDbb64XOi3g9wXjeex4aeH/ydL+Ora6iu6IewCcuo1ccqwH3MU/v2/4fIiaNDpDq
	 goGhYgaEvDGVMrucQGwCV/GdWJ7reCjfdfGAQ00hyLKpUzcoxHdVLNs+PUPkWzhiWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
	b=S2rHo2ovia9ok+VvNwgygIzAC4wvv9ngHAoSjf06Qi1eCxYCtMFYXPLfsoTKj4/dfz0c
	 TL76FcL+SRWtM98A6cRVlbfHooMTlJv4R5ufK4WnE263QGRByO53jEv58X/o1o/eH1k7Q
	 dn2L/zNEIWAEEWj/h8B+5JTP5ObZMMdqidFC2xJE4DVBGln1gBptmnaszSp7cLuEgMQvz
	 06M09FHfZO88mYoOws534AfCnvwwIobGsgYf/ZnAyEtSTD16ADPvIHykAarhbtI3q4rF3
	 lkYNu+WAk6XMkqlU8LkPKMuuhO8imuClpfl26W0r/bYX0lI+62aeS/BmfwRkrvNTofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E359A606A690
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E359A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3682755eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125104; x=1798729904; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=rgU8crIs2ICln3ytJtN1WpfLV9hX7kNv2ziVH/BwzziByQpb0PK1xAZ9rshe3FBa9a
         I27gn0x/hXX/QdjPkh8k5pXiXMpvsub6unFY/0hZBJJCznXw8vbOZg5folEW/IAtiymr
         JIrjmErHiQeJQ8UlpfN4rlU2x91+AzR1mJ9ZPQpoGyFP9dSV0L9QXk7bSxgC8wNTgCG3
         AluTtUiASLiMAcxYCvyUYUZgHtFbsPFQgvnQ/JKxOd4TLO5zUGrm2ka9+r/ffdUHWknn
         9ZHZfJllKBo4lYmLAZXpkvIqpFjck/V4iYbmCbpKeep19o13uG4p1GvSK7tkLg1FCvc7
         fOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125104; x=1798729904;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=OFaTuzzps4LcOeQAeIjWMIiQTZpG3zt+AS6oAliXJ38bKMuwrQ469YeCPcvJKLfkJF
         TkGRnNyB6zxNSKTy+KNvXdY52G0RzqY2tH+nQseT2GxFQ8K1w4ulNZ8xz2qPSR3BgUnO
         tZU4WP78KzJqgSBWuZ0oY18iTFkkZT+5lBszmPi0wZ4OlVtpB52JRH+IolpwcPvqN46x
         hEm7s4r3EeuaH2TtmS3uLTPl4NMdEwkXc2GM0VXT97ytKKakpBEnj7Ispq3/+tLXo6Nm
         P03OSd8x9gx/YHhQzNEhJuwD+/EoM06zmXHS/ccXntm2G+HisQ50rl0yz8hvavGIm0fA
         4rVg==
X-Forwarded-Encrypted: i=1; AL+hErHHsKrRp5DBM51sBxJre/lW/C8W2gYuN1ExzsicojM2IwknDqfS2WjHwZtPpVIsYl/KpDKuSrTFZm656YI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy7UqPUAC6enebZmHfyyje38VJh28FqMM7XcY41Hp23BQZ5Rbm
	vjWTrT059IL32r8lDKVl/SCdcLDASoi0wghyrGq9ARhnTD0EYNbZ0Bag
X-Gm-Gg: AZFdTZertIjLOLEzSzov0a5j203AVJMXplhPwvjXKgo32WXdxDgsW91VgobZ7tQTNDt
	PGb2PSFr67Vz13xNqOKkeGaz53fvezeGNu1QFsEyyNVuh05t00Vls9tq/HTvZAKX4D3CNIY+wKb
	drsNeBPywkGSts67aj2tBAC0dSSuglMV0E1Ln7HpDzscT1BMnVJlQa4iRsc+DtYTzlxBtTJsZLC
	juf8Kxx4zY/QNvGerS7Qn7gIOHWOdCHmyT1WM7njWofyPl0qQvxD6/+ltQY7hDES4BczBR9sQHT
	SgmEZoUfuS+y5WYluY1/+Bh6HU6SfGWXiwcB42z4YNA3auqV23/5roPtW8lOlRL1C9UuiWeo6cT
	U6DHxPgg8bu/wzigVgifRTuPCYri1IJXq3GibRrpxC3b8dXZRuLrlD38oKQGl6TGQ5yIXN4zwtG
	fIAhGP26yT4ZeTFPqVLS4xQ66MB63u8q3BXYPF+RFnU7bXrNKf+zg8unrcvXxVnguto4+2UDN5o
	IRWqi94HDeQsP+jk+N2ko/y5+6DIqBrD4DcBlDhHxr1N4FRnPVxE3HMlBFOKJAewK34fIF8GlOv
	/Jb8znYmA0jqZ1dn6DBc84PvZzb1UJ1hyPb1NJWMXXLJyXlTaIOK9Kl0JBcI
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr13052164eec.1.1798125103888;
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm630: Stop the MDP OPP table
 voting for bandwidth
Date: Thu, 24 Dec 2026 12:11:36 -0300
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJtLUxXsW4oJ1RxoTSdEBJC
 Hen6vIt/t9AuQgrXJsNCr9FZUoV3amBOPTpyShUDaY1vjPGodLobYsjZZxyxtAn+gjNA7rorL9
 QPFsKUPNc+CHrb327/61LeHGcvz/Y9wPrKtU0fAAAAA==
X-Change-ID: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1888;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AB+LxaFO3uQOSkZwQaeVWhMVNHc6VSbWw3q3OVOI/+Y=;
 b=sxVbBvnNtSkfIhrL17P0u4VvMPc2HwjHsRhWyATZjq2ja6eAYWvZU4asaP+Pa52/BxJ7f8gI/
 HROdQ6wvcBMAN/xOi7UMJesfkbNpQjOrRDdt2S4hV71ypDAXZjdkins
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate. Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") these votes are not dropped when the display is
off.

The DPU driver votes on the two memory paths itself, and drops those
votes. It does not vote on the third, which the MDP node names
rotator-mem but which goes from the CPU to the display's registers. The
vendor kernel votes on that path from its display driver [1].

Patch 1 adds this path to the MDSS node as cpu-cfg, with mdp0-mem, so
that the MDSS driver votes on it, as on msm8953. Patch 2 drops the
bandwidth from the table.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's 7.3 kernel. The highest peak the
display's devices request, in kBps, from interconnect_summary:

                        mas_mdp_p0   slv_display_cfg
  before, display on    6400000      160000
  before, blanked       6400000      160000
  after, display on     800000       153600
  after, blanked        0            0

The nodes' totals do not change yet: the SDM660 interconnect driver has
no sync_state, so the boot-time floor stays.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm630-mdss.dtsi#L184-L195

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (2):
      arm64: dts: qcom: sdm630: Add interconnects to the MDSS node
      arm64: dts: qcom: sdm630: Drop the bandwidth from the MDP OPP table

 arch/arm64/boot/dts/qcom/sdm630.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

