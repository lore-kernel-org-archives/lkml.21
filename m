Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251841;
	b=FnnPlyIeXCMLiRxk33xdpLEhu0jU0L1oBviFXHq+ku9YKE2OgmdK2KsqlrvCsBRGEZaV
	 RVFw+u7mo+MD9GWP1Xt/GWeIEokpQLdTpQSLxbkAvGsl611xaK8IR43NkFj9zd9gIPSC/
	 lJ7evgq3bHRTqcN5/lQlNV2VJTEzzRIAoEzESNuYi07+6s27u9yuKgkmAJLwzRpulezWO
	 GOh+d5o1Q81RfTYPmCS7y71UJWY26pC4d3pN69jux6Db8UpZnZ5fyC7giJNeSBdfTv4Po
	 bqNhzNRhjErfVNbl8qofbVCz7U5Ef/4oRXsWKLZLCeG4mg0X/JTUp0GwR5HOMc67WVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
	b=nEzj2kAghnb9KbREdCFE87VBX6wwtvbYZgkTCmziOwgl5xC6HKNGhR2n9eHE7iRMuNZY
	 1pKWDtDiCgPv2MgFV9faGmEyb8v3MvS41iV2qHavPPd3qkgycXno2iE7nxa4cyfCuS4/x
	 +H4/cXe19N61oBvLPYzlZebKr5VoQFz8kqwfolz8g75ybwkEiQG8X2kly1XCUKi3KsqAh
	 0QIU6FeIqLsD0QvPkQ3VQpIGRlNTQbJopWPImD20P9UZtFTNyLTq5/lj2mFg3bu2i3Sk9
	 0b8k4fvozLT9p8YMnHcY9jpEf7KtqwwDJ0zRw9SjUf4xILRTUxf4KxvF8BmLkZ3UAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cz/+ji6G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BR1/sNyt";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576DB606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576DB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz/+ji6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BR1/sNyt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK5T1587455
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=; b=cz/+ji6GiNn1BGs+
	VmpDPEsFpedMqRd1fjI0KqZRTx8gce2DncFuQsOTbqcz8goxt/aGVe75jJ0wmvoY
	fxy60cdMbJn2U8ejDuQIDMJtdOvSKrWBpno5+0vO/WDFfRJjbFYE4f7BvEb/5/KE
	L5bV85Y0rT28V14zqtdNRKWgOWkSxvNgUWgI68HYtEMhArViv9JMugCC89X0t+i6
	VyHOKZqgSFe2Tp3sDi35TsQobWi/Q+Ycl9cY34XudKsARomtT8HmTNSdrQbRZdGL
	eja/NjhLsH7SR5qCODPe3BSeI+ukEoNF0Tk1lXf5MmhpgWgr5rYT2H0t9Bp0sU+n
	wp/ymQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988hsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso10032391cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251839; x=1797856639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=BR1/sNyt17oA7broOGtW9G7NKFsCexaCFx1kegWhoes+8zwih6H39KWQxdvGqkah1+
         u4qv4wQUg0kaAjsynVxobSrwmra1/dNu9c4RqSy1gTfaQvMDZMZAMsCT/jelU7Io79Kk
         q7LpplE9BwPSKtFJrEn2a8K9PsGJA08T1BmPz1ZhPTGiBWdEs6rwm9oy0aHqdxXSqn/R
         k6qiKyUvEsYfIPmkzRgxuIyvXOrWuKM6rN3y9rfTUqkk1h1Z6viyAzLY+BbzfT76DQQ+
         IUJvjx8x7jnjflTabhvoFrBoCWWrlr4AgdQMeMj5idZLt9t3F64Xfecj01nUDjTJnxK1
         N2QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251839; x=1797856639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=v31jdI6+ngqSnNZSo+PyFKRHez+btqvhiVg1zIOQmep5gw2xzaqJ9yVvq1N0P1OfHR
         0xWKctE3gGLLspEOgBOD4JNMC3SwVG/c9y8nNmNf8SoXjic0bfrFPE+Pppz9r/IZO9Qb
         q1WsbJs+UmMznP2YIxmDH65UaEJsq8dOExhJLkMgIh4A+zT4ER/yo9Ht/uHeTBR/vaWd
         m9wNF+uXi4afEVw2CZyCw3wWuc9ETF66Tqx2VSpc3mPiR5qV6Aij2MFJR2CBb0JFi1+k
         //IAzm8St7xo/KJFH5m4J0gEdJXwYMfULZ6Pl5yxGpUP5Z6j05GXldU+Ig9C6EmkZxJp
         ZaHg==
X-Forwarded-Encrypted: i=1; AL+hErFwo3G5OQl2sLXM7zSf1pa5kMgW3OJtY7hCnbd+hBUJGpOplUddky+UAwHkGl3AvlTQjVpMXGxpV+ligSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z99OWV/668NUMUqOxQ3dWZeCwhYAhpbcAOjlpffC8PcWibErFeS
	qVB/lcLmvepUlHGxs7q1fr1CeX6uhZUOdaEZbuDs7awsAJVBR3sshcfcD/mCk7hpDokpcF9/Z9E
	PqxZdquNplafjqvlPfz6OGLDkmLICBp+INJWe3aYWG+NT5Giud7KVDsXJgjJNJK1fqgY=
X-Gm-Gg: AZFdTZcyVuYy3aEX/6eLJ4D9rZ+NKlX1DDPat3MLj3u/mx7WDIrsAtaOdxPV0O0DdFK
	Ch3rtloRp+6KpUVIW5OfHHaQzRh2oUBo2ZG2s9p1dBdiq6/2F+QPuevPC5azdvsxAfnDhhXtBrl
	R+2k5LMHyIkQQXmUyGQU9/F+Ut+jvWwPLNwgRLgchISA9hqFZCGEzpx051dUs6YeYSwAqN8Wwm0
	P1MI2iiZFBxn7XxZXHTslaV+x8WdkKoAqwyX/5gwG5cWlg63e+SPlfArhLLgEkpel/16hgf2IYA
	GM1MceIaJW8YjuLT17Dfe+Srg9i+ChW+/zw7ryZzRzuVRYvLCNA5WOzAm4c3PosyHrSIdizfPOD
	+sJaVx6f8H/edLBipcdaAxyoQEnf3CUCDpmZcWq1X9vPuDV6GYEcCAuT5K2oMWhdkBt9quPE=
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141091641cf.5.1797251839320;
        Mon, 14 Dec 2026 04:37:19 -0800 (PST)
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141090951cf.5.1797251838603;
        Mon, 14 Dec 2026 04:37:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1272565e87.78.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
Message-ID: <5d8b0543-9de8-41cf-97b5-430a4d2697f8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:37:13 +0100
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
Subject: Re: [PATCH 00/14] arm64: dts: qcom: Fix fastrpc compute-cb unit
 addresses and reg values
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe300 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=rBYm7k62hI4qCaZNjh4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: lWE9ARk6vPZDrwqvBYiMGtQ5GVoUgABP
X-Proofpoint-ORIG-GUID: lWE9ARk6vPZDrwqvBYiMGtQ5GVoUgABP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXx7AT6mcC/USQ
 rzLDSg5aaVjF1QBE4ke1zLmPpvIW1kgMxkv7lFeCE7iIx9fQ7zgrReTQ0rgL4ePN/WR1d88fsw7
 FR9M7eZmrQOCsi4/M4dB6oXeD0VJGLE4lw5zV4907JyT2ZBxOVxXoxEb8DLy5ah3Di1LUHSzPU6
 iQf1fJb6DzqFHKyUROdwNy9aBeeUHA/2AZsDN3US93U3/RFXoKaWNd86TL5PYkFiDIBNYmZSZhf
 aZ3LFQozzpdsPAAarzR1X/hucqt8/ISJaWidgxwfKiiKzqxyqafn0NKk84Y413i/JCxTW1mRcga
 plUupUsmQFMi/CMyXjcUcFIkaNARH03YdDiutdFbLSYHGqITinoZ3Pfl4gTbZdFU99l880AhDRW
 vVdYMTvR1nox4gc/rrlZd8sg4LEjLYI3aoX3KO91WPTrEQMzgXJEAk3uOdbDWDV8dMn0UjVuXr4
 q+WgQbeWBcD1vAON2Hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9XF/T27Hp6IA
 TwlA4tgGtAHutvsjpT4Qm6zZqLIowYNNYW1CnP3JgKFdTm5A4dRuJCt25/NuhiUTpzsjnfS5yvk
 Xzaqs/9PJa5isg1Y8nE9vWsevFwZe8c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 12/13/26 8:54 AM, Shawn Guo wrote:
> The fastrpc driver uses the reg value of a compute-cb node as the session
> SID. That value must match the context bank encoded in the low bits of the
> node's IOMMU stream ID. Devicetree unit addresses are hexadecimal, so they
> must also match reg written in hex. Many Qualcomm SoC dtsi files get this
> wrong for context banks 10 and above, as Ekansh pointed out in review of the
> Nord ADSP1/2 series [1].

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

thanks!

Konrad
