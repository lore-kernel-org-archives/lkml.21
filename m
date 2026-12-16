Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425838;
	b=xGxrs+5HqeHyG2CxsbA2q1cWsL7xIeu2d/AHBmC1OecCNzTVhFSthIj8W9ilWl9VWK4P
	 CezwFFF8ikUUyTuaMz7ANcSYnj4lGtR/3F0YSkJj9TCBRX2ZG7sArFIsmBBkQnjP9x3zR
	 srv0N4bs0PY1mqlGWhrJy5zH3pfkTGg8GHV7uCwTTdt0srsZ26+Un90DmXeAGNEvWPVA5
	 IIkQCPVzEQdDt/NeInL6qLuKS/A1VpLdNFQfAhfPaNyHEzMNWmV1I5z8Umdo9l7VQvO9s
	 hXgkIComqcauvxJMFkXAmxIKks1BUVpx+1otU5B+s66E//w/+RAXqed7KSo6xFXc4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
	b=vt6X1EkKpojLGRMCJgkmWjufaCBCIiHDzrCDUjCjPlNHaGMmnOHxnm5PIKqv22IRDE6B
	 +Db31II8GJ3cHn2Yz4/FAydm5gKeHbu8ReVS1kDNe8Ldkl3VL5x/8d5QEcnL7nQzC8ZJ0
	 wEVB2Nlb+76h7tGbcPewMA6u1uxfCXTbHCAd5t3kjETOup7VAIDPNIiyPO4ygDL2xqShh
	 4phCiBkMyLVJa8u3dpJqnfp6VTMG9i5vNWdIJDhOxmpSBRXWYQcx7feJmNmf4672O4Qsl
	 2FM4HtHE2rNnpG7jETdraYCZu2M3ShGIDK1I5GQ8d82j96em4/3PzHZpxiXpU7oVHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EQf/6wQe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5D0epiW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D44606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D44606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQf/6wQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5D0epiW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgfj900176
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=; b=EQf/6wQeu9YzuThf
	WGSi+SthzWR11jb7jsxKr4Oqw2snzBgOFiMCQ7Z3fI4ooBkX4jb2J8OdEn9aGYby
	iIAQgyPBzfau8Y7zLubEzRaAAexM/0HstXuFUjZNzyMRaP94lWGEwEgqsNhncrMe
	zd+3ffL621U9kbdRu90h6lDGsYuXNCBKp4jZj7H3HLxBEqj434PzorhfA8/Qmj79
	Yw/71APS4lTn/Ixu4DaTavS+vHQI5khB4TEFtLZW9uR50rK6UKdB2ad/Y++EaENv
	OTfDAbHNUpqvi2pR+D3zc83tDpYVqF1JpGMw8euaYXt75x3yJ1v1aPaNNqRdEV2z
	1z0ZlQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sw5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so2431381cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425836; x=1798030636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=Z5D0epiWcmgkIsljrGlKj26gQBAoMvg2E9+RgETPC6ct0vrbMrgPQSf8Gnl1RPRCVG
         fPsK3uJNNYmo38fSNXNGJeVVG/Zb+RDV8Ai5D+dOEFzPiPPbgF0zE2I0auRvZ/ao4ujl
         X4UrO6T4MNTiNekmXHVNcBShFKhocVBgxRHAiNKQTS9JQqvLySFS0OEcQMoiJXDXwp8P
         agVmfUOm1YPgsbIZEes3if8J/3JbXudPHMC5AiPaum8/twgYpNtQRP8wc77M81NJ8gUR
         Ph5XiEpEJiIm+inxo5RflvpMOHjL8YcKDREe+Nl3w2F4f9/KvqEkhs8bvcJxFodBYmQR
         xwjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425836; x=1798030636;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=JYYcBiNz6F4F/TPbLVMR8Ibku/D4XO46UscV2fesy7IN7g/3ijylQBWZ2Kq4+khsWt
         M27xui62f9xn6Jm5AH5PCGQq2u+Ba90oNcaDsWw4ovqkMinCcdrwl3UOabjsdDrWF0Zo
         754tHtQhEs5dlljDVfGKmLgNDAlKXHFdh0TYeVxmfX2R9aG4BVeeolwjh+EyoaBDFTGG
         A2y1JJ6Hb6jVJxSvoMKoyHfEQLW3EHcW6N8JFcpn5D0Ad4q4bRDNMbHq0S5c3nHFIaHk
         vZtfFu5CBFcoH8+EaHZKWvO3M7ZCegpUCpunS+dozq3fF/RydzvbbeTR/7VdgVpWJJ/l
         MDYw==
X-Forwarded-Encrypted: i=1; AL+hErEywG2vV/qsznd5iCTJuB40StRzBoJ13UQ8W+f0f4owA/TgpS5hZYk5k5ip9zOfmiGkFzhq50iw9Ze1DMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRS8gQ2Ahzri5wUb/VYGHoEoYBI+X8neEN0mOUInU+BPHzf1Ge
	2Z+ZSCkEaZGDf/9QCHmCOdoSXDp5tY/yNSLv3tTQpAWBX/KEPbb9603ahKu0jIGsd17pDS6Wc/x
	MTKubGtNEJ4ewspsza4Un1XrrVxtjeW5xXe5BQLrr6gwo8VdIZDyCrsY18p/L7EWzyk0=
X-Gm-Gg: AZFdTZeA68OvfM1DMtkAUEtRw7uRfByRkYmBFXhuWNOSQ6pXs57i/DDabUyUUgfdvLc
	iUA5jOagnAJFT0kxX41iwE3St0KlqD3u52oyWBW4eMMYSUOyyGH1T/Ilf4ej3UhHgrKX9grYkN0
	p5aPyKhRxvvwusoJVFCTbQdIEWJLnEBfDHQMVxL0Pt/zPf5QhpEPMd82JayuHQ2smtQqEb4x1IQ
	cQlZ8zrc8w1bFGzt6DZrk7LX0arC46tkbpjDG7ePZM5l1oB815dkqvJyh4weVi0s0LYFuKyl3Q+
	flCn+D6gAYamfA0rlJrZ3A0/8O3WlccbeRGlBdcvks4NT3CQNVLE1wL+ea2+hhNDMnrZGfwgVTD
	BT6WAY9cR2bDv7GOOkRBAw8NkghxOHOkdobSH6BXWzyd+cdwlHCjtqLJbZFEx6D95rO7KJDR0Bn
	ZhiVTNNQ==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43909241cf.3.1797425836549;
        Wed, 16 Dec 2026 04:57:16 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43908751cf.3.1797425835924;
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm75544266b.36.2026.12.16.04.57.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Message-ID: <1f9b4fba-d815-4641-ac3e-8fcc0ad8ff6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX30dxTjoINTxG
 8HNyRL0FPoPqOJqVMiXJEC0i2c/U8ux3Dw5+nf71HHr/2icV50TKOaJCe2Piuxx5grXQ1Dln3x+
 Vf+QLihzL6pg9kT7YZW2vYGA7tEhQxzOoSr8XXdKYklxhYM5k4SYkVjReZxfdQTt2q6ZobGDq59
 bnIg+hyUufU+oA0CZrzrAOuvoLXsRCv2nremrKDv5ULA3knueDIUGqzRu47Myuk9qz5+SyDixxl
 SHeaKbobv+VdJaPrCuYjzQJ6GkuqOLIiyL4YfFb9Jg2F/EabZweiaEGiPTOfzzzBYNKdSeolxyJ
 ljTwVeaZ0lC3AofNCAQJHD4ymcLOrNS67myErqnwdJV5OxzpeIhALraoHcdOXoFU+XFETH3dtk3
 m7G0oWDceK5OkgLiSTqCPf2iaEKEVe37YtGnIqZOM8dAytaS8BQm2ds9sdtl/F9RZUExS3odnFe
 Ah9eYpBAaKdfgpTE/cw==
X-Proofpoint-ORIG-GUID: xA6vvMxpZwEMuVJeZxd25bUTiG6IuqrL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX+m/RZL96olX+
 tQ6g9fgghf0DIWong2lzi1dHYjpKbJCv1KIPP5SoxM/dZ1SbGqTAITX8C7EektMNJiTShIagEMC
 Mx80HWDohSpm9W/ONr05t91hjHWKjFI=
X-Proofpoint-GUID: xA6vvMxpZwEMuVJeZxd25bUTiG6IuqrL
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228aad cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=Knk3v0qlAAAA:8 a=dlmhaOwlAAAA:8 a=EUspDBNiAAAA:8
 a=QV5Qga-_acwlNs7XDmoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=L2g3GqtBoyQv0ocsUjqh:22 a=y4cfut4LVr_MrANMpYTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
> 
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.
> 
> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>
> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
