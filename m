Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=0NFt9PuHOFCexzMXqFcSZ8W59xH4za+6XZ7TmAatLC3oA1w09x31+b2hCUyE+dcf5UYW
	 hXoj9L+zxNSPkXvHn9Xj0CK++CNMypDJVV3XmKJVcFWo6y06Gemt7lMUf0cBSr3HTE5mt
	 gDdJC8cUyc1F8twHxcNqrVaJSZP+CS33YIieU/EDY8UUV1Tf5/JnmwCIQNVqPaSBV2TDP
	 gDxd2sZsTghvGK3CXmzKapTtOCIlkXLrhLcwJ4ArD+SgcRYvzXRvIEmH7OKVMRKPG0YaW
	 v/ayY4k+dPBz/WmrquH440a2Oyy4ztGYaqnbgxgT3lOE4bRHABIlCg2soWcys2hwYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=JXjRvvUrPYp3qsCZCtB+9K00ZhDLwkLnaUSshImIVVLwyYCmIvODfgLK+l97fkd7TElP
	 WyaHOJKZ5BTANR7BnORG6uZWqKtiCG/0Q8A2wpdilrMRSpptOWFbvWWIqxGc09YlqWzMh
	 aNXneHgk/5ZdXnMPDQDtGXMLH8TnnO4KTTePt30B/hyMFpXAFHAxlrhFW+m7ElxkPw8It
	 kO89IYx9zs1UiGdxsmgfTvYtQ0BVITiemS96INhrf23cG8BqD5OZJsVNY4ilMIp06es7F
	 nkCf9g/93x1Tqmi3/FPwajuabFLSaL/FxuRvwxLNoIwAIMIFdM1NHp52HcnNbMw7m9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC84606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC84606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3e9W145789
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhx9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f6e82993so14070876d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=KyY14D1FH3NCcudne7YO06aoQrpOhBOUnurFKC5989erMglGGP9gCGa4dJVe4Do5q5
         ZbnPu/jdbXVzgC1taqLNOsXhcKbLkv1AbavZQlqbjTOu7DUwiYIi3/rupEqHja5ob/yP
         vDgN7grz9ZNWK2kWsX33yE9jX3O9Kjuoqi/TGKj+lKhFP9oO1hU3p0vWWewfxCS7gBN5
         fWMRMtxgKeBFMLprPLyZibNNIPrHwvn/HRAA5X3131pbJTnicHjsA9dT7jGa2jxg4M/g
         sEl8vSEkb2l3NP2c8MWHhOfi+g2DF+EUfYpGnCokjgfBxj5pOFXyoQ8P8IjODMzxY6DM
         lbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=P059LOjJT8ULF1xlv+NCR2oymazjha9/LwV0QKxzbjmlfUGLe/0vwLG5ziEzXEcbwQ
         BTiQE4Xbtl/ZQQTXCkI9G2gM7/INzdmvi8OnZ7VW9FMGumGacHDvGt6AwsmuPzoQ+aER
         Cj8LOTYe0sFDp1LzkApyOVOtw0LdJQm0xras1PF3P4YGvMWSx/deaU4guJC2MqFFrwko
         cfzw+MncZFiSpK2rlqP4cepMWLhY47Y/1bGmCYbfTZqiRpLzzEOYsbOu5gkxehUDyPSq
         8xjPPzwz3qAkZjPOLjakrwQuwLqR8uUBKtth/tvNLhX0tmeFFltJFyTFtGuDeOw+3dZQ
         KeBA==
X-Forwarded-Encrypted: i=1; AL+hErGtyUE1Q98gfGtydwXzUgBoRpUAnWmeADeecGJQB/yvCUL+gKFiek/DW6+vsy4A2XRpKmqQJpQ2ld8c+4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJEUpwdFS/K8OlEUSKz7gESGxIxi8Wd5R9dkE6I9bcHUs6a0Ep
	rNU07mUzNRiRyvnpd9JX82c5K3QjvEt0u4cUsHvA/eY33AVzvkLZM1d6zltXTX3by9yZ3oqghV8
	IGuBYQtI8EDfwW4iLB8JBAK2R6EVk214ia5voh1OU1K4Y8N/jxrD4+qunbBeuJWL5My8=
X-Gm-Gg: AZFdTZfyvz5t705kos7prZVGNow+khsJR5CzvFzRq6jXSXfX4L+/Q8YMJIcqXgsCbfV
	oUe7fOVKS6aCv28es7vQPO81ds+zTkhK0F98ez8tEkbjpjccsDN6h5Mp8h/1BlmmuV/paBfFqE/
	SSguAgJXDsGMiIni7js6/SIyl2c9sPxwJaBqYhZ4ArD9R74ZRdSeZLYWj0GVzCRembCXVkzHb/J
	DRPsJE2vvRX5lNjuY3MPp84YI7cnv00IGE3tAWxRprzWrThmTK4c7Tgxru2TAa7qqphayw5BjlC
	aoRMCHS+2d4XVSdR+49FkgxR/bvlLR2KMMpf2l2zpNWiATcGsehb0FB8vqGekIBosvarqlAFw2v
	Fw0HesqEaVdLYZ6DlotyqPw6l7JwOlZUKIeXIbA7jfb+njNyfeQ6/FBZQfdaj4XvxBTP91o2Kpw
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484241cf.70.1797338124832;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: ySfba7liyAmTYfd4_XkpMRjaBXkPZjYC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1TNGyQZ92LcH
 BV1W7IIBobRCDVk/FbugzF4lO034OPnTnKmyn3vHx4c9NR79T8vPsycV+AMJ8P+u9kTW5nCkSAk
 YIzh7Xjk1ccIdFz1Ioy5DaoQf/OQfapOtnaPB135g+OYl8CvYKS7EUKuWTQijWiKTQhL3EStNCD
 V563AO6E6O32Tnlh2wATH9Ph2Hzqkr0tjyRVz0deNE1H1ceiobqgA8i8EFw3zILnQ46C507hWfa
 Yy16LXsd6Bmx8VYiGfCy4L2uh4EpyUxNHQT+ejf50TUWtXC7w81kiFYcjN/lfXiAeokGTrYhilO
 sjLVb0x40m/Ea8xWomgwI7j3ZJfFhh26fs5DNLJKleQEZDh0jEg2x1CaGz26BHVcsuXmHpcEYuN
 lISjT2gqb0pAu8ETaB6whmPqoE/RznxhtYw/P1k0EhW5sK/5KtBPWS6oQy8QFvKA8dKLdUAORgD
 p+B5L2Va51QFJW6PPug==
X-Proofpoint-ORIG-GUID: ySfba7liyAmTYfd4_XkpMRjaBXkPZjYC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1xkXgMlqxyGK
 /zfq4njqGZHWNkiGxQXVYhmBQL3K/FEpXbmlN5U2Z/wHr46jt60RY7eWrS9HwC/52e9hULiR9Ms
 qpO2zxUGoWDJms1s4+GlFBOUf+AOIa4=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
