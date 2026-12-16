Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408227;
	b=C5DizeTthR/MBiUsad+5TmRefHdYrFz0ABkoDvdASUBx33y/tXbzp3vHFWEVeMuIcRuu
	 3uaDHn6lpUWx+Q33d0hrIcMQ4N279u9cVCEEJie6JPia31PbUfTe3/cxNfNsJVtyzThHF
	 mtSIccAEjVmpC8DADE5RsHO5sPdx9nYnKuEMXF/RmEbClfbueM84/TD3Asz7zf5yiHauw
	 NJmRH43+d3bVJqdhC1vu7kQl1mvChHroZ9jOGApKkwDlrslXLrNDLSIiV7duGTz+/ejvr
	 toOdXM39aP0BnbnHyZwJoleFdJ7kQ3PH6UnHymVC+HuXrLt8MIWg5C5dsdQtcgEbIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
	b=HBYKj8eqEjGZGaIFzptM/vGna5SYtuQIlKyYIpBY47OAb2BMe0+EtUy12VgIN24gvSej
	 HXj2HQOqTWGXKmc2EUzvmty7EX0YD2IvXDH6kxOlZVjrgy0iR4WBTVHXEgczYK6Eu6T4l
	 rMcISFztGvNs6ApNIk7ibzeAdu0hNWpSgzoY8zHE/FpBBfRLAjTTvbDbK2I5AdHOY0j2A
	 OaSG6cn6EWmMaDnqAOsf/VIsJByN7oKtGkSaC3p794aAS5FZmNHM/hiez3qAFIa67wem6
	 ZXq0Mn7CytwAHhdj8GkT7/Yl4/MHBHERg366y3kl/8uLaBR0pCdfT47xMcTfhC48zjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FE8606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7c9VC2148620
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cvoyFHCkQvO
	kxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=; b=O8nmFVQqQ9lcV2REZ8q1xmov+Ad
	MOu7zKs9se2D6Cx56QjuPmDYyGap/rhpIMd0btBXMdimRYLgtxSrJJFTcBqJk6T9
	yu9guIJfyx61k0Sdezt2e0+lWBj4crCJ5bsBsii5lydPrs9u5p4gRr+ncDXtB0IR
	eMDnIiXWPByz60EY+QHtSopCkGm2ugCScDnkDeHoE16OxaeOr40VSjWpsqwxWs4t
	Dfvd4ReP86pTDvadVw4o25WprHqshWRAb/FVj7T159AB3L+MbZ9jRMnALYa1flWn
	aghVBJ8U/h2paVCW1LXWG0sGVe4LhoRyyo4E5vpFfgmDP35bIVwhAwz4tNw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:45 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a184677cadso109655241.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408225; x=1798013025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=gBVrdXAfypziYGezOafJtVe4FyUPYfnW7pQI8AoxnrTR6CdTlb8WvHIHHLfYgY/W8n
         CIovrHskaA+XwUzI8nQYBaqT6hdhurHZ2yiPsJp15SYHn3Lc47ijYUlXlnJnH8koy6HD
         BPlJD6nlMh1EYm64EzUKS7Ye0Xst79tlb60WeN0k3mePQZMfSGSrJG/jrJTnnywQD8Q7
         gjren/G8PTVKIRToOiUkh8AW7KPb5X6R8pbU+aBgR01sasbjEwfWDthnSTbzsgVrD7z/
         L3/FvdJqqaWh9mH65Bz66IxW9BKZNCog/sCCuqOxh63t3ZT/dsIYU+9JsEbaUuoOsjHI
         x+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408225; x=1798013025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=WkrPJZHAMyC9QnwJu+m2rVfxnhtFWPxHeP/EJF+eF0WlhX9G3UuXb5f7p4hRtp//kH
         V7pf2vuwyKuWCyd3QfmD2GZXBS/yv6snQeGprzs7SNXeeBf86Zip0JvNE5FEgIwggk3+
         nr8ClhZSjxoTI53IOgnjqvrjQ+44s1bOr7hjE9kIwp1lhW+jzIZuJVjaIx0tUUF8fSD5
         7BXqyZN2BC+b9nPjH7XLzELR3kIA31BDAjKCWiJvhgq234e0nUMFMmfVZklddohWoHCs
         aFQyBXxuDKHRF8sk/V1O8EcHZYHz3sHvxNP86VkSI2czDW425lBaQn5Dk4kIpXADChee
         QF9g==
X-Forwarded-Encrypted: i=1; AL+hErE36PRwcjZzrzo1w7I7iPjOSL8eaT7npK3Kr4IksZXC96L+dLp/HS/9cWSAy0HHje18fETVvEwEeWT9h/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESUPCBFd/DSxG3vrWkQRmxfrrtSkKOZi65SZp5uNcn9d++qWTB
	eDxRx81tdqvNj+7qhhO+SNUVgsMxvjwQ5PnIyN6bf229vPE9RyBdfS+q2TCe0ozjeV6rqrJ+DPf
	kS9vYMz8hAwcQ/4NUjCGewAtAxw0krIn3jkeDymu2SYWFbWLkvTA1z+LEog/yKsjWp48=
X-Gm-Gg: AZFdTZe6MkT1yLI3mjA4vil7+jAYtF3UcVr79JVAFAprwA37Xlk21dyKmsSsouxYqgz
	ufKLhxdcEqkLeYhBALIxUyT1pZxGQj02BsBngPize9UDkXwdpcItRNbtXDTbmsDPJw6h6ky5ElS
	nNL+GaZxcd7xTO3DjO3VKvi12oWD368lsvVdqruE1RzC3+2Q4TBmXurPh+Uzi1aGxxVrxG9q8Zh
	OTzTVL6tm5/iqxweaRkcgGwKAvbzwm4FEpnhf2La/espw/epXkB9lrlWp1dGjM7MAiW/etjOltv
	fowtcszyo2qJgGUWamS3Qbl+GbQ29GNxCuiGF3xh4Zup42YJLgHvEk0AO29YTbtx8wbLh35yhj2
	nKQG++5wmdxso8hiLFFm7FAxJ4sg2gBITT/yzezhjt3HgX3U4tPB0NkkiGDHMuBVenqzUPSRqQh
	k=
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989119137.29.1797408225260;
        Wed, 16 Dec 2026 00:03:45 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989092137.29.1797408224806;
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 01/25] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Wed, 16 Dec 2026 08:02:59 +0000
Message-ID: <20261216080323.19893-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX14DSmMg2LYG4
 qh4nG+kIfgqnGQNgo/+QmrDgpAOvQ+UosB3RKRUS7MXbhxw4zmqBOvRAocFAGrFtR6ceXDuG7ei
 zL0N3xy2bNJckDiwGz/Pf+lebcfhN/Gq92Ei8SBGqwrLAWezUui6jP/iAGk3/+1W/+cmzQXuTr3
 VX/HmFcf+EBsrOEfeFBnfTepJHcRKXUsTytJxNaUZsnb4q5QiWpw0Epk9/uVI0UKsb+9wXYT12Q
 /Bc2kv0hfOSYQ3/KI2mh14uACCYkFhbO38IZdF2IHhhab97HhUz/c1/oIZ3MrfLVhB/NKtTUZQp
 XfNhJVCo2nI/uYqfMr5eersiel7BiC52K81guTCLjSx5Q8AfUJBp5TewFey9X8PpKuLfOXNxGim
 vyaSbtCYrJeGdaJnQfL0XDHtQebfGxrD92iIUXa0ZMTkW59pb5r01lF7EzQrqW0PE+jIW7RNnSF
 7isGoHi3H4eb6tTyV9Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2245e1 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7+jib28xOShk
 hxmEAed3wUenYstwDm3SxkCGTMRsKI6gHCmDecWrfMpWJUALEitxEmcR4bwvC4WI6gK7RsmPmr8
 CzwmmuRhDCcWKQ+4lPFQ2DC/6S1eTHc=
X-Proofpoint-ORIG-GUID: tjfl8It1zg3A9MMDNme73D__HQRuXe6C
X-Proofpoint-GUID: tjfl8It1zg3A9MMDNme73D__HQRuXe6C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index f9223f74b001..4456dad17cc0 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

