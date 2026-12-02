Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205344;
	b=1oPKPkdn3kKkG6MTz3UMdPJfxET8tZOr6PKXo8cOL0PkQveHso32AqFCFrCsfr/Ym8iB
	 bEDStWfc9OP40lRA0UF1Dh6KzawJjyQWk1gvd+jECHnNZDvAJXVjyxbPT604oREUMu4CD
	 5oKsyjg1ENF9FOjrBidMZUihvn61FQbFoOMistQMFTilDVlybhukn0FCdHGc6+16LWUmV
	 lZx5R5d2YnS+BFz2he5Ogyq2MOsUA6A3OdjMYKVwPzM1VRyfOfNxTWf0eWsCyGSBK1nHO
	 UZlYJz39no+Xp+R6q9lrjcLtNdEE87jAtUp2G5Wl1LbHNpsFiZjN2Ds6Zc9+sYalWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
	b=AC9eIfLQB590ksJE6cj7o0ygsikxkcdai/7l+TWefj1JlR5KibVElTtLYVTcmUi4mkmc
	 VXu9hbI2pZwjLYVxBOrmj+7kQ3KcDCA9+YEMm3pVl7S4x7P0sfznkpKF02VUc1EZb5opj
	 60UGxUM9+MN4h61PP74rjKauXGAyq9BK51ykvgmuSz4Md3RdkDKRbrYexN6qs1ZFb/bvI
	 cvWI3BHQ86AITZ4uY9bvifP57rINgCELILb9SIo5uTGCKgm9cIP1sYvfNgxq+oyAu063z
	 SKGXP8WpgrIIHQS/IVnnrH+bS0OSHx3YCBmyunNTJqSik23Ona1qYDDSW2ZRmn2lsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wb/+KIJG";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5645F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5645F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb/+KIJG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6OF2382936
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:55:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=; b=KtwVo+R7ji5747RO
	N7la+51NWPO8Uod6nmkzRUptYmFMxP8N8qTxPkutQ/I8GFIKsLyoEN20MVl8ZkRd
	DoKqKpstg3PMR3lvyUY1YTRs0hydPpIoST2/iV1QDcrfJHK457eR4BMabMleBPKz
	Kjc1vUFwHntmovA9AzSF22Pzu5NzMmjo7eBtq8JmFjy+RVI9upO2/wdUEQ9UmlPt
	p8b8nHaCllzKhU+/JeAs5fFUsPDj3dRgdUfKrqTsXnyot1riUO8uDni9GTt9uRtk
	osS+Sxaw2SGBuqmBuYsyJcwO1mykKms5qD+pXvs5rpzNRVi6EnExb6c9SrtpkJOM
	RF1VoQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jq2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:55:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92108bbec59so15205996d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205342; x=1796810142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=Wb/+KIJG9K4dCwitkOB5vPQ+mW0BCEsCDVYUkawplKDoCCpJ3pwvgD1O6PdcV86DDL
         cC0lr+rgPo/DXTe97Ki50WhuUHlhSz9s4ziZ7doXJwYk4YxHBBjv8Jm/y3Gp1Zf740Wd
         NmqDkZzEbJTeiupNmzurQNqHaiSnsxQ6JPuwAKK0BpELyc54WSxfVjGaNKVcDrCmivnA
         BiCGvsganuQKwSmNDwaRK3Ta9IvnGVT40xslD/XPSWj5fOnUeZiMFuAtOpaG27vh6DxB
         i5fwIQky3cp1fpvHsYeak0COQW2zcBhDuA6/7h2FLD1DnFE3Q9MG5a8X2ZvUyJmJ/Vgv
         GifA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205342; x=1796810142;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=jgZQuL3C/lbz7KP5TpYQ0A4benf0uJOYOhQCmeiEjG3W1eDudgkHbp3vwktBNbE4Db
         ehDFCZvShfXbV4+6vGeD/FV5klbD5lrdslv8zkDaSkQz0Xe/NrhenjVZDOsNJ9b/XWY1
         yzrg5Jq5p1ykGTejT1CFoECbQXgNcMVzYUuuAwB8jjNbJvNN1/SIL+CTzD3+FzoNig1O
         AGjogmnrCtPdjtfCcO9SPV3+N/+jEBr+91gE9Y8s64wbBAPUokd26oqhrivMmTANXOoW
         Gy0fncFui7WLjD5iZsWVp3Fq6988jJygb585SmF53J5PfRnz7O2IVB1uYbB23Z6+kc6O
         Heug==
X-Forwarded-Encrypted: i=1; AL+hErFnmbGe47/s0WGplb22Dg0ud8oG1fp1TtupxKONz+hl50N7dKBGDgPbz8FnUDuzJWjAruJDk+zYaKw4u5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qDOdxlvLUaqMznhDxuiKjxcaqOGr0N9AuBvozoZFkQcb/H5px
	ZVUEnv4oHHe7AqDAcbRgKl3qAi3oCaLBnf/GXRm/52MYFz2wmMcrOCEzYXnahT1QlZJQyxaQPyp
	+pavy/YCqGRx6L8KufPzOaWBD/oUKCUVowCqpzywyp+QgGN/O/mokV2jpHTRGSji8Zkw=
X-Gm-Gg: AZFdTZd0jMJHtYuNMlqbYkSVN2NTUasgZyeby44HpVuNibd7Iko7ZV53p5RCIrfy8ZU
	9++5T/JCxSD02YtRprvmEknujPVhajGyTAdI0gwlS2hjK+UO2vPNZjogKjSO5Wn3n+Ps+Y2cnE+
	as3bQnyHzNguJRubKL6uSpbhRCim3W1B6GprRTRbic6Xvso/vOj5GDEQcEqSg5XZ7ohxMGmv3j4
	5mzk6TPplQqIgCADvmu4qtCNw3nevUMAgsedG7+Y4DQo3gWD7IoBtWFkynnfXXg7/Mm8hi4u683
	uG4sLb59tv2PI094RVfR6Om3yLPv1vB72vl2cCMfvi95t0UEYMlqGsIEdjaVoJg8VT3uEt4ybXU
	tvBe/PUz8seEjhBuU2PowNn1Dd3etl7mtjoixKwRCfQ4+itOLyt9dqhbXkyRxCmlhAlakhg==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589675026d6.1.1796205342512;
        Wed, 02 Dec 2026 01:55:42 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589674476d6.1.1796205341969;
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1341791766b.22.2026.12.02.01.55.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Message-ID: <79588f4c-a1d2-4fe0-8c1e-19a059368051@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:39 +0100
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
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera
 PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0feb1f cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6kOuMYH3Tmgo
 7DRwWYFPM5DYI2z6wLR+XYBaNhHRFp8gMZ/2MtHZpr22FAYpZ8eVO9hlKJ55sde05v7V1ZlQajL
 2g1O2ZRhblpmYH0L0D9fQ8eRhjlu4mg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6VZDfQbDO11I
 4Jo/UoMjlO3l06g+nHB/DFlJ51JP8flloLkEAUnfsVzog3scrYS/BHKAWmPE6oytlWGMkt5N8qd
 rpenrjCfTjj2DCqo6xpvNNxhnl4sHfUBiOtYntSmphSievGC6aTGtcX74wGfnQXm+d4AlGnvi/G
 3tNrNN63FPWWpYvzbJlRUweZ+TdwlSCkAOnKBjCAIA5WHJD8fIT6j8qMMehESATPSSFFUgj841C
 /ITpNtA6MUxAwdkYKvPf1Wbq8eGf9/picHcbZwThXoWUcUv1uD3z++vsQJQhnqh0qctEgX9uSld
 1W5u/stlPmseJ9dElNpRy0oZ1Q2PoHxyRJyhANlM5bZeRu3Jz2ZLsUHJ6KYrPcwlFSYjS0Add9r
 eyEhH2/Ej22erSEVV1r2nrpqKqymQ7Ri0Dz8vpeqsoKioxlZHHBT1lvYQd3EiTODIbgqrH+7Rtj
 PAS+ohKTPCa4i8kaY4w==
X-Proofpoint-ORIG-GUID: FSUwY47LT5G_lX3FDQKQyy26LOzJeO6A
X-Proofpoint-GUID: FSUwY47LT5G_lX3FDQKQyy26LOzJeO6A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> 
> Add the PM8010 PMIC providing the following voltage rails:
> 
> - vreg_l1m_1p1 @ 1v1 camera core (DVDD)
> - vreg_l2m_1p15 @ 1v15 camera core (DVDD)
> - vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
> - vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
> - vreg_l5m_3p0 @ 3v0 camera VCM
> - vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
> - vreg_l7m_2p9 @ 2v9 camera analog (AVDD)
> 
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
