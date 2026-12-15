Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335913;
	b=lOEIn+EUBAnRI5r8VLVxoF2gY/2Z8+f06iJM/E82pC9sV2yMg+MP+lmMNV5KEj281Jri
	 AdoJFc2Wkc/2bpRLc0ncVMy79KoqxhwjYhDa17eW8hYwcNAR9PC2dG5vO6jTgzbnPuU8l
	 jNaFlB2ryQ9Qxbd9hA7srblXCeUvBchZATODlRwupq81+n4jYaC/RnOSJJimaqyqN9m4P
	 jxRSiqoy5h/Z0mxrfdLZssGK90k652zAqJUwiv2A4gZ9vw6g6fnheOtxwOoDThNrEpA12
	 42k+ZE64whGX/Aa86vtJMP9NI4ffhLSUgYSjJeRXI9wDu0hSeCM89yu42bsxsVHSygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
	b=WerbU/Pw9hN79onF29hqKMsuBVEuGjKafo+6YyeWyuEY5j2izPCe7Rk7irF1ubzkBoDv
	 PwieUieDSVBIEe7+kbo6j0EwUcEH0JxZAPODnjTrI2a2JS1N6DPhhPHNzEMpAOL29XK8S
	 wPmDGx1iVkk6e1MyeRgHVkxga5h/zkYwMFj7eOLKOlEfbkLGdRzqEbm3HTWvUEtmUcscD
	 LwKcgyK2RWcKd4TJAGti7vdTXc5bGH5kxPB5ZoDxXpuhUWH3mg2l/6Z3pzncUQAJexBZw
	 RTIl7kscBe2nXgYUob/xIjH4YGWw9/2H1u7iOYeGCoMKNgrW8/8dRwW+tnyoHNAsMyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CE4606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CE4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c52748f6330so103064166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335912; x=1797940712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=G75h4ICfJCkn5aYTyYiyiNsKclL1wH0F8b7nlxDse7pliYNP33KxyCC155sEd9Emk8
         sb5uF3pEfFJ94xi891aocaQp2KiRqXwOnkHcJ9jna/jrZXQRAiYQdk8YtCt5YvPTnLct
         2TJZeY+04gjG69VLITIVUha8SOTA2xy6bPnmlC6Vp9JrgwDx0am3hp4rYWFg6jvIK94n
         c3N4Pt7qdBOcdnIpa/F30w/nk4kw2d3dUrfqcXvuPMYrnCwvuRxxKZ0Efpj01RpS4ng2
         B/u5cyJYh+ZbPnw+vm/vO5xqsB41RVQKq7Ie9qYX1XBWXaEQWI9p/EWxe9KXar/TJ44E
         mlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335912; x=1797940712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=1aZ2mTTVmgkVfJv/zwHy3nT271TdoEIT0sv76GQCNYQv1ETEo4x6BK997aRGU7sM8e
         Ly9scZTD8RrE4LXM3iuXf/By/3oRs43cbIOitcMsoK8GuwlR4i7OutZqJU2Vql6ansjG
         vUkAblX4KGdnOxmF9je0nHLLDUFBwINLsf+Zmdtm6Mk/UmKa13ZoYVM1ScSZbju/PLJz
         ErHaHTn/BwALJ3eVUUAlgPPBBSn0QHp7YfxHUqdzv9tMTW9vBCS/7/9c0STcrVTV1J3J
         eRGmEfAzR4IyAJEpEuTTh0ghzKi6NeFC9nCI64MLBG221NwLngOAdpvGk9N/ROZyPTuM
         uBRw==
X-Forwarded-Encrypted: i=1; AL+hErGkAm6XbkTx0fmOvG2tWIxCaRGkaT38G3fUYOGmkURKAgUd5Jz0wb2TH/3NNBvGN24X5vxRbRK9E2PCLTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7QJj5eNkoGQxF6PpSL6PS1bAGfWtUA2ok/DjmwECeGHbQe3di
	WGJ7AY2K/alsa1Q9njG3I9me4OQUMmVcoHC2UMjmKc527O6D+piMN7LpNE46s43EMlM=
X-Gm-Gg: AZFdTZf0z9Xl8otzVR4uqopuN1p1PShI3TluWAgyqCB9OoKQozQgJJTvwkrLAt4HK1z
	nWkdGPfliCUU3q2dNLGr4awSOsEXL7jgbkz8XTuERuL2sla2V0/c2ew0R0vkWH/2DGpeLLJoNaO
	FF3edM8PkTWgGYP2/2HHYaAIPbiVMbDdMvyn9cRYo+z5OspEJvl5frKFpxXw/kkBut5kz51i+Ez
	OXgMW8bXjO7MDUkQaHi1U6v2qX3s6SSbNdZ3a7ZeyIE/ikxvn84COn6E1DavbTtMQ9+8nt8g68w
	OWGJImnNK/Gj87GSA3rJhF4N4xypktP0hMNC3CvnXgCrHdtjWmfM4LuOhtWuhqELY/MHsGt9Yyp
	o/GcZIQdPmlfSgYcQnPvLo4Vjn6sveyWyw8qdvJ7A6RTu9ij44bS7jzy4WYhk6wU7pY04l1EG4R
	XHO/yTSmSUy/mXa1PV9A3uqXgiV1lFwadkHi4T89YUJZ/UwInhYNZtiCFfMtH4KhAbb52zMJ/ZP
	GVCzLK7Oq4LEpnwf/QBa2qXMyvB1TRElYP4j/477+GPA44olr3F5ltBiJxKXlZ4gtqHvzvKQnh0
	kxXCRGtvQ8avnzYT
X-Received: by 2002:a17:907:940a:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c55f398184dmr544526266b.37.1797335911103;
        Tue, 15 Dec 2026 03:58:31 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:30 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Tue, 15 Dec 2026 14:58:25 +0300
Message-ID: <20261215115827.1302369-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

Changes in v2:
- Reword the DTS commit message to lead with the PHY revision.
- Move both AI disclosures below the commit message separators.
- No changes to either diff.

Link to v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

base-commit: 457855803966543b2fa0d6407e87df50820ec572
