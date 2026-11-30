Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045475;
	b=zJjL9V2oDk7pU7EOIxpdt9afxDZ+nJ7Fw81OtDp0JsesrMDIjrXRBRI+rM1Dac6/PgVU
	 zEsRFG2CiE6x4q9y8uFwCs0d1IMtMd9bdctDyMf21aWD9GQzLLReyHTbN/+EesZuH4phj
	 WqJsBfX7o+Xh3+3ELmnILgyQUoTe0aWiUdd0zvPe0ttdb7jMP8ni/Uo5vwnoVuSNmr9in
	 tqDtFwrsIIb1nvItAxOhwwfhzWpPI8Hq8J4mUFDqftDPn5no3izStQqt+pzhZ+FpU3QgR
	 whkAZ1w6X642qCEGj+LzFfXtQbGWyTaZgQbXqcvCMFZBZ5F3ImPXLisFisR8FvzM4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
	b=f/8pvdVjdEuh1RCVChiMrYUg8kEQknpx2JiHSSiyFV5mh/QD2lox8azwkX3vhwbxWzkh
	 33ARbbAGP/Kk7uzzhxzypPjdYlkD5FZJIwesgyp2kPtbEGMCJqB0u2zjJuYB2d1ywWu/s
	 Dr9q1CqGneaj/U5Ppy95leGJegindDK8V728MIgUp77oJWEpPaxuWscEzFYNkr79DI8TI
	 qV721EA7xxAzFo80lDIT2lyNoBbO73xXheAGpZlF8pyoGDHp1O1NsryBFUgQWvUNdupPx
	 RmpEPhvIZgHnIZ7MYf2RILEeSQ7Gf9kPs/5XnShx8kxQ2McNT4pmv+4DFDzwIVY7hqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C82606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Qc73501117
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=; b=cGxXiBqgUY5P+iei
	0yMU8OhidPZiHWZpTJ1kbwHcLwPtupiy+/retAHP6sSIsNDsei5ltTioBuWAexuR
	WUNf+Gdsz/YHM17F7qKLf7syxzQFpayu9iVXmASV2XmtKHiNNBPW45BUkQZoVZxZ
	XFh06SIuOAuHOAbL7SKW5wJu48MKbOemZ2jW+4DngozIeKiEpk3H6V5vVEVeo0u9
	OhZbajFyorbh9KVF6xbjZYzjxDoAL0GVRtxlCNAdEMWPHcDu4dZ37YxkMuK7ZGAd
	vzmrkSTwRwjEBLC5FxzZJVhl1m6ZtR2Ajn2M3ZPkAq8k+QFlXzrFMR9/1YznT91E
	iGAeLw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphvpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:13 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so6299644c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045473; x=1796650273; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=TfA5rp0I4OJzLj5IAw3/4kkyosCbdeeUtdExvt0H9VK8l6v2W0CK7EqrP/Bhit5iKy
         HinYIKyDUghpG2rH8tFNfYe3m8eR/yF8Wv7YoO60chCJtsoKvvHLJgCGVwdCIKdy2jPD
         NVq3ak4/VfhmGlKDj3PGsUHjfhCnfnQ7CoKlm9tVOY9qiBldyd0WmhUrFVr67FFSSiFp
         eIb4GO/aIzO7MKrYNTSzydaT3zJIIWmCePEqbiILmsVhLkiCmJwy/1WNdI+7PVQpIf+E
         m6SHtV3L69rBrEXiXfXglQ+cCJrzG8yV7UFN1wHpNNykWigRNQNyqDLxedWoeiv2MUxN
         q92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045473; x=1796650273;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=l0mKHBanbbsq0IyA1IhuWiWFMdO7F901emU7NrJ2gIj0Q+CCgdMVfOpZt95GyoXufX
         JcEdOmKZGL0g1ydrCqI7H0KvA/36D3/2e/NjGRdAzkCmfnG/PEJ/QXABBHsV30ACFe5q
         ZqXGmuqOgpzOoCaCFP+PUmLA1CaZof25VzWyohdmcg+kN7x5UBheWFchfopazGMqe8or
         9VJVRGBUi4QaAjntxXZkRTK3QrX06k+8JemsclBPR1rJdMMSkJU6R7v1kSsy3+Qzi4Y2
         3c+DOwXvN2Ii1Kh1nPgl4YdKOTBUiiU6ZOi5uoeOtzLPPdaotDonZy3i7oTz/FqRlUyj
         Bs4w==
X-Forwarded-Encrypted: i=1; AL+hErE6AiJEqqtqXj6TR8hfp/Ip/URf354SbYIlV8zU3Vw9aKh1Dd8v5bVg8gJTproOwP6qRXnWVD3vrSOqFcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vk0/SmsJcCOBU+1eXHZYRQwZ+ViOUbglhNUBgW9mVNgVvTLY5
	8aaTuZPHjHhQMHXyPNNHdK6r0lGIQj9iy1ElXQjd3dBX+eCF+PhGK+0NZ5k18OEMkIkHhglUxNZ
	nhBOCY2edlD6yHj00aZtEiyLYSwcg1ULubL87kaELzJuRK7wGwPrmVNOpFdJlrF62g+8=
X-Gm-Gg: AZFdTZdKeSSW5PKuFLPgjX3IqZvbQ3jiCFzHAc+mWY/ddWDnV28Pk6Gz5nxqD7QmE9x
	SthrCp8vlsewrKDEoVL6IMG/nJMY3oibA37a1uR1yzzM/FPUPXyTaRUp5yYy67lItPkxQyawEpQ
	h2AD18yLIli72iXxwEJDjyeSZ9IxOk0nis0MQdj/wmbCyiS7jTtV+Uv43+G8d0Dgf8fik2ie4Rf
	ztTG05P5f3D0DJqlqBUEp7HGqRsfuU6f3PDXzOIpjhx67MExwcjcNIF+AgOD8a1Kv6H2FwIzgb1
	STdyUHt6jUmJdYCKeoQZ3sHLMW4oC+89Fa2oedmxxNjHGU8eGtk8XznWVOxukjMfvvdZ3HtgJRd
	A/dEt12sjIEHSev/3TZ4y0zn3YOUwMJAEWxAE0TfVh8Ykr+cUEInt7oaUvXOlcEHCnKinMs89Mc
	tt1Fn61F34qSgXybTj
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213281c88.40.1796045472604;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213249c88.40.1796045472085;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24603797eec.12.2026.11.30.05.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:31:11 -0800 (PST)
Date: Mon, 30 Nov 2026 21:31:06 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <aw16mqEn9dY5iDkn@QCOM-aGQu4IUr3Y>
References: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8AGmzVvw7gVFfCEPqefccOWHVG0xfudg
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d7aa1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=beWs7uoau_HqPHECEroA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX0hMQRCghSeF9
 GpD44VCLAcpzjpKbXWbNCLYxJ4ymQq3H0kwu+hkf3J8dD/IzwFd2u2bdtPFvOX5WbmcBH1qYcSX
 DvQGfjkFXAdLqUr14FqiECgpVG3tSgs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXznapxb8nqkmC
 2uq4XYwHqVgebNgfM8HQNyKlz5l59/34pCeu6jikizGsLrm2lD+bmug1fZSuYV+vaXoZyvmP9PE
 MdIb7OUNCv4PFdTKjbMdZqhuO8jjfzbsBFiOqNaVmnngvYVa3dBmJrrpJ2qqZMTBT/OBdgT/Au/
 GofA0MjCZ+3qkTNX/5xN5P1IT6HK0FpIt9PVH+NjF7aiTeExz9P48/DVoqh7+yCLyHhbYlYQEiJ
 at0ROUs53Pze6478h2WCzBbd1lRLqX6p3VeOUNrH29JeiX76N8Y4j7vl06JHgUQlgBSVWIlX4Jm
 NpdAthls1nGr9MVo4ytNQpxMn1TECy2OddIScOt/jYs1TorWH1qRCVv5QtcCAhCa4wbYqSt5oqQ
 hzJqGvnfZ6kvKiVvmxfXzzk4n0uFt7sZaPLekWJR/WBygpFPYT6UDXqIns37bhXcogqpaeei43a
 a8RNh4ET1dcWlCcTomQ==
X-Proofpoint-GUID: 8AGmzVvw7gVFfCEPqefccOWHVG0xfudg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Wed, Nov 11, 2026 at 12:19:38PM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes for v3:
> - Rebase on next-20261110
> - Drop RFC tag as dependencies are cleared
> - Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Ignore this version please. The dependent changes got dropped from
linux-next. I will have to send v4 as RFC again.

Shawn

> 
> Changes for v2:
> - Tag the series with RFC due to dependencies
> - Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
> - Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
> - Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/
> 
> Jie Gan (2):
>   dt-bindings: arm: qcom,coresight-ctcu: add Nord
>   arm64: dts: qcom: nord: add CoreSight debug nodes
> 
>  .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
>  arch/arm64/boot/dts/qcom/nord.dtsi            | 3088 +++++++++++++++++
>  2 files changed, 3089 insertions(+)
> 
> -- 
> 2.43.0
> 
