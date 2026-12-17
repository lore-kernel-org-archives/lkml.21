Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498966;
	b=BA/GB4dZlIm4F6Ifm4OYwDnAb0ogfd4dG82X1dqOvWu1bC/yeU19bzMZMLAj1Y+oa0GX
	 dBmeeQMi2pYuJOmiVThSTnKah3wtPzBFBjCRY1EleXF99d/5Gwywk6KlWJprt5R+EGx3a
	 1Xo1rWKuO/TTvbEkD+T1W4LqDPX5M22n6QfrPvpGk8mBQt+flcxdkqa5632qBXDxP/w5z
	 CDY28PgyN/h4bCotijAjnvTW2kOJ1fESkka3NLM4t1oMIseXl3z0LlO8CyCnPYlyXX6aB
	 Qh7cM86Cg5fFYQ7k+/I2wIEcpHNHPNe7W5Oelx2pTdxOSbmj9DQJGpLWjzmlcwC1gpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
	b=DEIYYx0S/puMXdBX6tguB97II7GHAwSyeF6uVvzODo793+tQGoGpookcyoC0xfH3V7Ps
	 FDUQc9cuS5N+I0hlyIW6wLRaM5ApA6AV1xZccUiVzOecQRgLGQAdOEWtX24+/6SKw5nsm
	 FrIjF/E2UpsPwQA9OUcwrIoOUOXx5WE4a928vaD5YjzUxUGxB5VYJZG2SwtIeBev6guYV
	 cs9p5E+taonjxMDkH1gQsAQ2OhDA8qAGSp4zo9Vf2psshP+TWNNXk5HGkoj0NGJzxxaZ1
	 sUNjRkrf/XtyA8FQGX5TaJ+yRxr5cQ/ZkVW/p0XE8SgXQDV4dG7gfVlFU1uf4ZU0vcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D53606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D53606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cKg61996891
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=; b=Xnn+ASKV+fF7AccL
	t7ybd5yAiJlpGnGqirMldRNh+JUElBSjhbMz2vQq8Wuz7pfy/cRkeIVplU2SKDd9
	fPw61Rklm7/I4qgfJAk3ceEhVDTw9X+aP9Rt3dNFMzYZf8I5546fyY0LwfDJpCtX
	Fv2nhT5P9R55ulE6dosRM9+UbwXZoOgrpJfikGGNsueRfRrriXtpb1bD48lARFu9
	FdohJFuIzeBnZ6wxCvIJE+wfcDhtu4ItngO7i+KgoLZOymskSW443lRiiYq9YBb6
	++lVF9gsEsTKIjJ1i7fmOLK7aSEkAAds15Bv7vIek7EHzgu2A9cI2X+9iHW+F8X3
	pR2qsg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbkfwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:16:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso17345685a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498964; x=1798103764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=K2dTXqhlYAQ2BWv3WjtKZAsdqVD/6Kmz0+gkSBD81zFnHcOIOUqrGnZzwVehkb64zT
         ZcPecdiWLcgONyGbbIWpuH7XZlDFkZ33afMfQH9PP6JGv0ezZaDnb5IImkp4OuOTtDnb
         0mPii+x3TiLN+DvJxfXW2y1eQPjRHAc3H1AfaMTX7GRipeplW/oFvjo57I+tGTScIfdy
         Ew08jePXtJcIz2BIHTKzJUU5AcOuw8cb1rBmR2TrLgfMRzm/JevTYADU/peKWhD+88gn
         5825WL7lQz8lKoJvhEAyt4iW4OsQcXmytaHGxNAGhyEH26bjC1o8Aw/HfclfN0P4Z4Fp
         YkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498964; x=1798103764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=nrJ7FHp7UmrxVHeKP56hxjjtNJ9c/c0492zTgBkdC/1u9fPOtPe8jd9II/tUWKJFVH
         Rp2f9sn7DQUugR9a1AlWDlc2LUbfrd6KErd087i7lPVKoBdDG5GpF61/UaBdEgJmZCNy
         R395YM046lzpfpC+Op1t8Y/8xR+6zFFFz601nsPYR/kC55oxl4v2Vq78uy5PzqoXv+B9
         +Mw+lxvxXViGonTLQ27XqHcZNTSY6bIt5PupstItTucW7bXNJaPcKlOeN5o1N9SgjKaS
         x/fSEei/Ue9O1bAUdU4eNprFrMINGUJQo8rIr8K5rbAzEUPPofdbYDIheO4vg07RLuoK
         Xs7Q==
X-Forwarded-Encrypted: i=1; AL+hErFc5h0+O+9nYoTvKXz5BhVvcNsmpXc/279B6jP2b1l18DD7DtSUSf4+4geJV/BSTwTzaA50Y1zOLRHWEsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWtIKSicqkNXEY2lhWz3EHfQibXlmrPCY1EBN8HylkUus76ndw
	6VPHBn61GWnQG3tTNLTAStHKTCamj1gZRw/aviy/Qx0DJOjQxfnVOQTZ6UYQrIl+0aAAgmF6Zy+
	/1xnVMnMbHUrIBSd5xKQWUu6UpZG1TO4PWC4dAVn7PurNmI9gArr2VJiuOZRsTu+zpHY=
X-Gm-Gg: AZFdTZds2rIkBiHfh/kIVeeBaSTwifblgiA6S57buXpragrZ75MUmwO23FK57+vfWbd
	AU9QXyyfGtqgkvWBcutcRCIJ2fyuRGm6tNd9arn5wXnHJvgVOSkntTElR0Rr2cKzacy9BnnLKcS
	+pqjvwTLQ9E6SbzM+jPOeDs/0GNoBHTI0U+YPjfBbV3Pz92ALq9DSqFAqR2sdoFuP43b+cYwpwa
	/0oIX6ctght93VF4zbRlXyj7P6EsJG20WcWs9ncqTkN+mgdwU8VsZfpGNdJTo/SYQxxWL109yiH
	TXa1S1CtXMUeLX9Hp9Z0Ua+IfjADN6dAp5ntQzluYRURTNWCDAlPJXwQf5wxF8O5htjqscM4yUp
	7bMnq+Y5iE9ZSTn3EVi97eKM7X2PN3ew2nVF6bg8gMy9PrYIZhZRlx0PHNnpz+DCUTp4K9gXbLP
	50znblHw==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204677085a.0.1797498963812;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204672685a.0.1797498963336;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm158138866b.42.2026.12.17.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <315cf618-b544-4cfa-96e1-9426141514be@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:15:58 +0100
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
Subject: Re: [PATCH v5 2/5] drm/msm/a6xx: Read the PDC resource addresses from
 cmd-db
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CgoBAiE9CEhcnItOLxOXj68kBBKkbsD8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX+sa/Y2LUChFD
 7gUUcCj9t8DrW9TZeftAax7FTD1O67LpYOuVLkZf0lZWZJtOGt1+RY/R1QANcELBNO8aIDLedCP
 ig1cWlNmooKdR9inb/yrrHsVH4mH/Rs=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23a854 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VU_ZnAhXrbLeQt2rDNYA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: CgoBAiE9CEhcnItOLxOXj68kBBKkbsD8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX1EVMX+l8QMDs
 XJDX7oRuHPKZsfeVMhiHCragbRpdDefaFPvMA8Dgh4u/b04gFC07BG/HdrN+IZ87K3gMKtuMR8/
 kmYZ6/AkBSxOCxmN5ue9Jj/gGbx1sHzxZ4ezkvPLWdWX5byAZCzHxxHDHVHN61G4dTEwi0hnXHS
 0rVqbWmRz45C+NvpsBKHDqjSSgWLusFtTgMgHd7iBzYMPvSfgIOw1ncAGk8c5CZDVccyeuOWdSY
 WZ3vCe3kGcrgw1Q0K/0OoNn3di81SB+f2hXXHHU0IVTzY84vO8QGr8AFZaVwALn5uL7ZJshj6h0
 P7NEpej2KPm/PjN9dWX7CE+Ilk7i3EqkzElfdsbC2qp14KItyVrorlby4c/kFpyl7SWX5Lj1CyF
 Y7UetarNop++rn+fH/sgwURMt28zy996VdKcFSBaBnnl7mSEMrrl5dXmZdfOfeMY/djfS9atc9F
 woa0ZIWKj4rNBoKOpUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170036

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The GMU PDC sequence is programmed with the RPMh addresses of the xo, mx
> and cx resources, which are hardcoded per platform. Read them from
> cmd-db by name instead, as the downstream kgsl driver does. The PDC is
> not programmed (an error is printed) if cmd-db lacks any of them, and
> the GMU bind is deferred until cmd-db is ready.
> 
> No functional change is intended: cmd-db holds the same addresses as
> the hardcoded values.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # SC8280XP CRD
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
