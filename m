Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543132;
	b=uYDl15mE/i10+Md9kJ8cpgfYbme5NTSgNxAo6oJccsjYF1Sl2OoFlmPVu7Ew9C44B5nj
	 6nWJ/O5BT+GTdQcrYBqCh4lNIZDOevt669YENrqU8VjIXcbTsSg64jLozrRirQVqmFC+p
	 SB4Tg7v5oN/G6uRszt2BDvKU9gMMi+o0i8o2tu1s5AZvPRLGzlMfsCJX7a+6Z521cBCCl
	 nivcNR28S53HVHEoEyNSU7LxtfYLCfROAomb8QMzV2WKWENm4YQP8mVZI+xJJt7/f6rpe
	 Kfc4hi7eT5czX3iNBriYPpyeIz1CLNeLg1bV/Hnrec1B6rRuObapPIQOH/AKHH0V0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
	b=IQKmkw4l3JPyRiFGhAgDIq5pGp4TPxmXnPlns7YSvuQqddsH5uf+w+/3BI+bu+NoAI+X
	 YfYc+h5OdsCFuBBTo1aecmGQaIrmZIbmZDguhzdYU01kuZXrK/pm/hhzHxvMyt9vFaf98
	 U+oSJ/n8/6x2IolAWtWhKoFZh2cNRq+EecF5FVkZ8o5BIDOrbPmxzGsAfHCz/kjt5wNEq
	 xoRdGWzWaLOmlnq7UALCzmv4gkhB/hbsUzIXNgVNitmmjhxcvMj99dKiwonwMICpMQymu
	 e8Mb4y5V/vDYp4yYuSq+5YLUfbkfpIs08s63WXynIGvIbu82FR3c5vCuy2Hb/VmCl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAE9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kn6w1025023
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=; b=It4nUOx6hondvsjs
	KXFTOhjorH/eSiqp+3X5AkXhSf/rrW334Ft9tVUKUCzXXjVJR0Cpmb0WlxLsN4du
	m1Vuz76a6YZvx3GMwc25Dtl/6LKwKV5o5wovdJtkvgJPMkSjSzPwF1O1kgcy/fVs
	4WlEJDf/arVq+TJqYgLhrt/tmv9ecaMl2jJRQHdO9SzvINmvS5iB3zbmNIgBtEJG
	ULOKm78+iGMhGSSqj1BI2Ympq396IJA+mLvuSmF5BNw56Lt0Su5+e6Lh6SI+4snN
	f6Xnquhc/xo/0Z1gSKcQyqcNF+uD1fp2ZXCBd6r+HbaOMlYBl4rbTnGpJTvGuSs7
	E9SQYw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttcjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71af31576so58870095ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543129; x=1799147929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=kndCjDcXTjVV2LsD5L2UzvJ0O/UyPcVRsYvTrgZfg+3cnq4BM55DsdcT5lBw4ApwFT
         FsfjqOVhxedacY2CIj8Ty9IGcgEdavKDAKG3Rc4f3stc7GA4EZblrYrBQRGHYRHJRYvd
         per5a6HDtXuIp6okTOzkbgcB7zNnC30XiZjv9Ie/kzMl9hSLg+AuPt9P1J9zvedvyzOF
         /YSIBh4aqFwL0Tqo/o9efHEIR088hf6mPBEf3knhr4y2oU/3r6u8388BQorZpw6DEzEv
         eJiZDaKgKxDnNhwslod5p9KMz/0pOJUqYQvXSjv/PGzx8NXyv2UuOtlJh9oYGlhKnFah
         c8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543129; x=1799147929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=XRQRyE2OUwSpKfpsSIxd6Ry579mGFrJJqV2Sylucj0KEyv/P9WZ1mzR3jQTEZDa/5j
         qLwERm6+SwlW8sZgu68/OSK6T6OKFj20YZPqxiEzc53XOEBho+j5TJm73sBauSf7uzRF
         yUNOnIfBINT+8eslhQwxPNZGxsy1KYnVLKtBor78XGN2a2uBpBW2uYz9/lLp+P1x9NR4
         ed+XzBWQ+0euILPs9FiZfYJNYXOkJznWBmS/cfgTLMJ7QXGCfbM+/ruH9Nwg5VnKA6bl
         N2+UaLjMrA8VlosoNws6LZAyPBk1co1qLFjP+ilAUfdW66fv9vW8mrfIlb2nSFrJooGU
         1AbA==
X-Forwarded-Encrypted: i=1; AL+hErE8Vb0ucQjgHmHQET1VdjCtCNfxjR9lV7/ncpRQxnBn1uJFiUR1WAcPY7PydQ3kcbs4YlGDqKEhQUzRoyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP3EvN30ueitJUzwSHto8A6BRDx/2ZQBXVhv4OPdHAvwoIF/T8
	MWmMmXnjaIli1FHk2GKICS0+mH6Da9FkLzrQZnyvV9ZKDh6D7fvbnO6VmYMI/+06D5DEAWWGtsD
	X1kYv8nr7TYtLdq0tiH113N+N+v3UYHMXQP+RFIjiWTAfd3ROO5CCZ0Dj5phwTpCLPLQ=
X-Gm-Gg: AZFdTZcc53hO5ze4qtC7hfhzA7qSyEhB8IyVOr4BIU0ncWtNxewjZmq6B7LmOI25AzE
	a20j66nfj9ikhScafQtXydS94Z+ZVZ3MCZVUvk88/a4lAI9sKCeBA9katQJRzXtGGBaIrfk23R9
	yO3PO95An+ZvSC0f5hr0Wd6vGMVbzhwX6HQv6zy6olrMaRv0C2YoxlPxu1+rpMFrqWilPXux8Cb
	XQYmVa7Uhe33IbD1Ssa9ijsz3gjS7cTWOQiKWAKJhtKsSJTDkJidy42TlQp/3ErFdwPuZaomtki
	M6EHUtbdTjggV98A7IGrqlfmO9NzjHn+FWnenm8nWfb1/gZjYfFXx8Qxgfxw6qjlnnyavd1MmL/
	6PjzPfgS7MsuT/c4UJZJUQXoTiUCltHw3GG9VtObZM+0FvolzPK/ApSlDkpqLCcXwLslkM2d06D
	gg249eiZ6eE+jCnoVrcdJ3e7bkqg==
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285275ad.34.1798543129392;
        Tue, 29 Dec 2026 03:18:49 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285005ad.34.1798543128904;
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Received: from [10.118.235.36] ([223.228.106.143])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm200593755ad.46.2026.12.29.03.18.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <81aceb1e-2327-42a8-9451-1f64161453da@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:48:40 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] ASoC: qcom: Add Shikra IQS LT9611UXD EVK audio
 support
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfXzRt4Jzu5dwiv
 s7PWq3clZNu8k1YMxsk/sRP32BkBLt2agnfFy4Ufxa1205buEo4VxBEROOy4uZpw6mksymz7REZ
 eK9W4rJREAPbmFbVLUJR93vy/X3lMlg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX1q+2IAkqu13K
 I4kmCswo6aDDNVPr03w8g3nsHd7foJlHIj7M4tEpLwpR48uKyQRbDekVlGuu2+cQFcVluSFD7qe
 LgoMA57crcBfbXNl0umG2HewGPyxZZR01VU4fAz2EASMy9b0iuYYMNcYiQyC5PKBtbRb8fDC/nk
 aJiijj9PVTn3EXs/7pS5QVPtWngKAWp92yFq5WdSaXyWIHJuN+NdqTporsyImDQcTiPkKUg+nLb
 DSo8Ltt0fVv4t6bZBTA2qW1bQhkKZo8kGdIO3nl/MRRsjUe/Qv2YSn8dcy+lhqhoBOcqxJSXdPr
 qhVb39cI6rBFCaS/3VRZ7CM/dVrfKiDRXkJLBEJ7HokjndOh+UXYnh2HEkNIlqWGul1lslcPZa8
 4beRui5e5WmNRowY+/N3KOZWm6VSKsZ3R81PyIeBn+F5IpGC3qh4VQJf2XbTnviLhffu6akCanT
 ECwErDMSfbj8RJHU8WQ==
X-Proofpoint-ORIG-GUID: DaxQrj6p9NdvfYt37TC-eV7wz_1lRA9f
X-Proofpoint-GUID: DaxQrj6p9NdvfYt37TC-eV7wz_1lRA9f
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33971a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=kYfRgSH/P5CaX43v1mT7cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W6Ls1-ZkBdldvQA-jRMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290044



On 12/22/2026 5:52 PM, Karthik S wrote:
> This series adds audio support for the Shikra IQS EVK board variant
> that uses the LT9611UXD HDMI bridge as an I2S audio codec instead of
> the MAX98091 codec used on the base Shikra IQS EVK.
> 
> The Shikra IQS platform uses modem-DSP based audio processing. The
> base IQS variant uses a third-party MAX98091 codec. This series adds
> support for a board subtype where the LT9611UXD HDMI bridge takes the
> place of the MAX98091 on the primary I2S bus, allowing HDMI audio
> output without the on-board codec.
> 
> Changes included in this series:
> - Patch 1/5: Add the shikra-iqs-lt9611uxd-sndcard compatible to the
>    DT binding
> - Patch 2/5: Add the DT overlay for the LT9611UXD EVK variant, with a
>    label fix to shikra-iqs-evk.dts and Makefile entry
> - Patch 3/5: Extend q6apm frontend DAI to support 32-bit sample format
> - Patch 4/5: Conditionally skip S16_LE fixup for MI2S, AIF, and
>    DisplayPort DAIs so they can negotiate format freely
> - Patch 5/5: Add shikra-iqs-lt9611uxd-evk compatible to the sc8280xp
>    machine driver
> 
> Dependencies:
> - https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
>    Shikra IQS base machine driver support (precon)

Drop the ASoC dependencies that have already been applied.

Best Regards,
Rafi.

> - https://lore.kernel.org/all/20260910231642.1794948-9-mohammad.rafi.shaik@oss.qualcomm.com/
>    LT9611UXD DAI/codec driver support
> 
> Changes since v1 (https://lore.kernel.org/all/20261022094313.1074873-1-karthik.s@oss.qualcomm.com/):
> - Drop redundant example from dt-binding (patch 1)
> - Move &lt9611uxd #sound-dai-cells to base DT; sort nodes in overlay
>    (patch 2)
> - Extend S16_LE format fixup exemption to AIF MI2S interfaces (patch 4)
> - Sort compatible entry alphabetically; drop codec_dai_fmt from
>    shikra_iqs_lt9611uxd_priv_data (patch 5)
> 
> Karthik S (5):
>    ASoC: dt-bindings: qcom,sm8250: Add shikra-iqs-lt9611uxd-evk sound
>      card
>    arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI audio overlay
>    ASoC: qcom: q6apm-dai: Add 32-bit sample format support
>    ASoC: qcom: sc8280xp: Conditionally set S16_LE format in hw_params
>      fixup
>    ASoC: qcom: sc8280xp: Add shikra-iqs-lt9611uxd-evk compatible support
> 
>   .../bindings/sound/qcom,sm8250.yaml           |  1 +
>   arch/arm64/boot/dts/qcom/Makefile             |  4 +++
>   arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
>   .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
>   sound/soc/qcom/qdsp6/q6apm-dai.c              |  9 ++++--
>   sound/soc/qcom/sc8280xp.c                     | 19 +++++++++++-
>   6 files changed, 65 insertions(+), 4 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> 

