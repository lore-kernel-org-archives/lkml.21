Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594488;
	b=aYfICVz3Gjhr3VnF+5ApA1d/vplWOsKEHffLP/Nlz5k4oMD4zrY8OnxIFzQF/ZzXNt3y
	 YhRDS2j1CYou+UJLZVCYoElH9CsC1R98wazVo3D0WDf+9ixQHpPEsPU3CryqtYCemm1nz
	 sRfjqVkOpkFUP+cAdjenLCk83ynsJ0nQaBKQWbEeS26IpVgJov/oTK9y+oK8yCHHKjLdA
	 rRNx9azE3ETODQg8OkE/Z4gq3qdh6bhln8vHxEiDb5eAjlurGkPfMn7xwbrX1CUjCuEj3
	 D0uKrP6zszTPPiAIJ5wyEezC91KcxnnyfN65DRgrM0XqQnX7NOlQtgpuJLXpFddMdvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=h9CBde07hpOU+dfGFAcsTzyGRsX2+Q3dSHPPdp+jxl67AYn5qgVwZCuyLl72rjgHbucF
	 8pbscL0zq7JQ2/ZW/ngI+sVzCru3PO/bOIz9hfVInDwVUw61LuwcDIdjta9GMpCQzp9G9
	 VOQBAllj6T0CftU2vy+w+X3W6nFvRBGZwvlFMRTiOlsTEy+y4Hln4U1ChHyMDBM+5EG9A
	 o+S2ZJxx5QVBx0PTMAl/AslqIFJ9waagjoA2UUejh0/+m1jySjT1D3ruMQPsC4gsPTF0y
	 RGuLGsP5n9CpcPQIBChv9Op9/bKlGoDNou6QoicTOor6iSl5oqPq9ga7Ex9rwGhFw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23341606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23341606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso328366866b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594486; x=1798199286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=cb1bEDAs9/YoCVdxTgndZmK5MC3yN9adyuDRYLDnJTn85+gFBEVxehPnSeg1ggg9QT
         gP1QwsuQEEe7FzyCmGVtf5yUxp3yZp02UZ3cwvB4ldxxk10GVk1bltNPYJ8+ZYUaunx9
         z4qWBp1g8w+yQ/74Dngj40O9zY4tjGPKtuTavb91RhYMl1wZSLdaHHKudtBMSDbi2Oxu
         dgOGtq9z6XFm3eWv8rRqBBLgK5PIC5IRgFcQa6L1SelGiGGkDbWYpGr+vuSrHEyMC4MX
         wjDO4hb4cgdZJmgibccIG2X+F/7IFLYd8faeSuLr27lhq2wZQ0170SOL2f0EtfOQhQxb
         Jm0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594486; x=1798199286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=l6qCVI4NRMoFbmepNr1B/KVLHIw5ABgk8QzuEY7SBkl7pPSMTQtyKxgnqSd3C8ANdF
         AAihtS76QwggwugDIDG0TfX2q3z0Zo8lprpAzD2Qnl7Xcyn7ReOc+FIOYPwm2SWl1i+I
         Ng7IcbiGPPK5DVkkfRYvucWzdO1ac1B+TYlqV5I1P8lfeYA6HhYnDA7J11xprFdUdvZY
         AXlS+c2enl0YiAN/8RmymF8YfeaRbMObUst2ADS1Z3LBb4oH399NFYB0xD0v0HpAqG1w
         WCsi32GqfAX5uHfzDriUy3HoGRyt8lT4h5bJw1h4Ixpw/p4q2/aI0aKq///WB8S9jEPq
         6Fsg==
X-Forwarded-Encrypted: i=1; AL+hErHnoFFOBpTE9zXxoU1haBB0vifTaXys4SMKqs6q8yRC+75BOHQYYhmHMS+V12D82/qj+8RU5XgmhLK6Ln4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBMCTJK/9ZxFiaGU0k3UEkMupvWX2Ku8fXvtV3zmN15wohaxlM
	saTt8kJ/bhmOGnJnvz9HPTjgKVmm2AkCOKnhjBWZNEbuOMHLr5Z2fhVAkj9f5NoqJw==
X-Gm-Gg: AZFdTZc7MfF1mbvRDfGXfX3gL31SYPxTgR07z/KMxPywEBc26nVczAZCadKAN4Uoz8+
	il7UBtXOmZCldK1rgGb1me1/S7SeP4Byi+KDtBlslLcgObCSXcjJqSoq0S2ie2gzGDzhPTm2q0r
	2cZmbO97+/o9fX8gKmb/qR/O5MemY3f5fVo2uC+h00jjqvNy/t91JCKBMk0TeUVHsUiMxKG9nea
	V8bNY0h1GBH55VMl0d4SSLBQ6tEzMfIaERgo0PXU10u5Aq5HuE+ZbqpcZv3pDUykU3c8eVLSdBw
	GyMV7FqIPYkQBTIoF5e3rk65yYqvjAtMqE9CgVgmUhH7RqZSOC0Di/DjDht/lORShaqa0SGY4oz
	skVb8VyZ+ENeOl6hi5k+iNF7asq+b5YbsqCuzV9BiqBNdCs6zR4c685g1lR6pKA+/Mfgk5xECGO
	eoI/ZCfHQyaO21prM7ROShz8b3H0dytYCYMMj5Idu6iIkm3fD6nMWjuPbhKdUAwHpL84INGsKim
	TyDz1YmZu5eGFKg/pemj8RHK59iStzz3wEnYrDimu3+rvUDToaANxcK0lJl71dlI0YVBqzPg1FV
	URgwZLIE8GoHs9ycuC3SPg1kGQXRZK2JbDgbATj3lyAff1WNVheV9LpTMaDOUeAj5rCCgz6SAyS
	AdRbLNWX+xAXZefnZfwByoM3TIBhXAVmnKYaeQ5sT4RqwOQKlXUjoMSAhHxeZ9R4B2YDu16koBn
	lWPdDoD6nEX1DXFMpiKgxj9//yC4D9hboi7KZ6TWPu5aIK2AqfUSFRMTJvIziASefruPAuYD+hm
	Wt2slS19A4exhfrafa4/AYAyOJvnSly3OoZ+52V4EcYM6HGYfVCesqJu5di3Yw4Xcrtmc0cII8U
	cOdnt/XCzdNref4SShOTW1QBiNKnb9fAkrVNz8ew/EmUQUU31nulOXsH
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr3159062a12.7.1797594485696;
        Fri, 18 Dec 2026 03:48:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3814084a12.7.2026.12.18.03.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:48:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Fri, 18 Dec 2026 12:48:05 +0100
Message-ID: <20261218114805.1395321-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
