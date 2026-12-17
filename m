Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499720;
	b=ENLUCG2uO0/dTuG17VYvHRkbCD7O25ISZvI2PxH8iM1jIxNuFsLKiVxeTsMrPQOCW0ve
	 +RngIL57jnV3H7Qb2GphtOnmOlsSOYeXdmw7Nj0wt1XdFsCXyD9GQTtDhgnq9T3HJV+A+
	 aI86IkQbpLlT4dwt176dvVxPukAB/rMLIWLk4yU0GSaBIFDHnJd5nmenI1LFTe/psFHFm
	 RjAINYEM1kBweRXM+m4HfGa85/Gp1hAeTT5olK28mY6k7NAghWEjO+83rQzCuF3AqdMUD
	 1yEZzYqePekRbJA9haGkRvlM5yuoO8YdCpP711RlsYPDsPI7609LAnsF+BWMjvYvCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
	b=vXQUdtvxPSZTdpcXqPRe5gk8C//KXyC5d6gEmwEBMD7gBVvfaZ9WxXTxexu3JRRkbO5d
	 F8r9qJWnzbtHS2N5ucj9Zzl94VMP9+7qxH5qefu6P9ElO34APvabsiTXJqlFFw0z6Fwl1
	 8PDMiEkwvwpHFJaiBTRU62uo+iTS/y1sm7iEil5WWm7ghcFn+FCuyWL9KOtfHmy2f3RIw
	 u3FKoThqAsMPlxXXMjZ4sFfhhUaLpUY77SLceKkdWsY/3K6xeCzRuuyZvUmX6P37Q37KY
	 CPw7hVOOoyDgDHv/8jCK+aDJXS7HlnaUEClCuQfAPu5hhSOkKzcdBKxHecmPSS5eXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYYN6Jau;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2B2606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2B2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYYN6Jau
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cFEG2944122
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=; b=jvA9wZVIHzqA12lx
	nQDVqX7Vn7JnxS70mCTzf/pPbeubXx+6qK2DG0j7xW+VNAu80dAtG40R9e3zigbf
	fkmiAZTito8itmfjiIONUxgx/CxdqN2DA/JLW2WvzobbLyY4sY1eioIjwIsRCV4b
	OOAiZrkMWTG6wlE/y0pbsQLqkJ7Lf68mufRYtVqF2hwrg1Xu2Wm/MN+7DWK7oCF0
	ghskvHOWeD8SHjFhZxYgOM3698yvBpGXUMdgjuXszZtTSseOmqkcbDJNVs8USGX+
	BgjY2LuMNBVVH2793ovAgpGn0FYnD5S69VaekcnYFq7aJ+4qkY35MDUiOqmOrIKr
	IffcJA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghcjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1594071cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499717; x=1798104517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=TYYN6JauJ2+Sb9H5XOHbvc+L0E6vSue/eN7sFs5oS/uOmniqXevi7mvtcYJ4Z92vA7
         +v/l114MWvorHYuKfVUGUhQFvI8wM+qG8IPOXwHG31C35DjHqY0ITft22lSlnBSI+mDs
         gScxDVsn7Qa9yGmvAT6okP83v6wt3FBkA9T6H9OiUHnP7qjC+FoDivdgS6XWYkuxjfDr
         TSJ5rdcQSXXerebYDJ5biEqL4gIfPl2+Y7BWdL2kT0HMkXXtuuT3B+uivHLW/7tdMy6L
         qjLNvxqqKnoGkGyo4jnsuZvm5YoycqY6hX59ckjxhKqpCH1+JYKvi9xiybsEtuteYOPf
         CESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499717; x=1798104517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=Px1mZEyyJwaK7g+uNY0iWrkbdOqd3AfxUG1Lx7JJLBbXr65yLG03P2FBNbw+NoF0Ti
         ilxSEnZli/sfh5kS21Aio/2bVvSN/SyH9h8WGP7tUPdCZsL95EH5+u/WamreVCKmxtDH
         KQLwm86SzWcFa7SxeQVP6WNF/Wrk+z06ceTvlcEsI4V6nzCqgQZ1nx3v19Xmyak2mTcD
         dQVXghnNQvLTb+LxAmyRmCYpnOvaR4/ZBegM3sOcUUCg+MGmu5RS8YMbUOYf5hwTKzuw
         3G/ejeKmmszXhvzZduaHI0DhZjWgACKm5RlMch6rJ6tUkesYFhUgFZLz4DG0uZzx/4ev
         +TgQ==
X-Forwarded-Encrypted: i=1; AL+hErEpllWhHtN6xnzOj1u5QdncPW4ANtIe/AhOKoqeTSOg8BCQOamgSroX2TwyGraXKsX6OHXNSe/yfk5Q+aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZq2PNJ9xPa7An3HDLXDmN7ICUi3+Nt4e/HUjgya3d0wQoQC9P
	Om44vt9So1xPPhy/6fkA67s6bm1rr1YjkcK/bYx5Recu6wayKmHh+lOFtOC5rxZzQug9fdnQSUR
	teGDhZU+xCkFFL8aKtuAqXxTi2VYgTujtC9UR5Jrap7wbG2eXnoCocKc0/14wRcVlFfYp9u3vUd
	o=
X-Gm-Gg: AZFdTZcVlAaVWdLqw7v9G+uJ833jh+R8CyDTN3FiS2Bw1pDTaCBjBLvWIUVVvThJTAW
	2Q+5GQv+cGCurxMn128hdf0a/9RU6BYuU9QeajZrc59b1cuT8Bra4P5U8A1UbREvktNAhq6BT4f
	/fTynSalvlev54Ieko0PInphhBnV21Om+EinKymG8lwtTuUVdOA8dLqpvy/zjkEg4IQ2h8eC1H6
	gz5p1m0zG1Q9WRn9v/8r51cJTmOucY4sUaRgE0TdTv6mYkzMGrvGDyEz30nW6GAtlpclWyIq9Lt
	if13HJwCriVRieJu+QbphEqzR6uG5/SWRwELbimALXvymrz3JZ0lMCs55i2TniHWVigimaBTlCd
	EMf2RxiKmMXl9DHZThYcKdpM0Nv/+e6JIIYpgntw8CLfF88p8LgvqZdv+7SeeV8tEyBOHgbVgdx
	QyvBBCEA==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064691cf.3.1797499717583;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064341cf.3.1797499717098;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm1407693a12.23.2026.12.17.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <c8bab8b9-c20b-46c3-a388-0b678c2aa2af@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:33 +0100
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
Subject: Re: [PATCH v5 4/5] drm/msm/a6xx: Factor out the common BCM list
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
 <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xhSy7YtWCTSFqpngASFIq50d4coGuKIE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX2FTXk5t9M4tD
 XsmFGiow3HMGETPvddpbbbOWif8RXQ7CYn16vzXS1DLA3gXE6wOtegbZ8cOCRB66IQGD002HO4e
 EcfO1YqtNhe+MIm5FD1nFzCTLmMM7v4bmY4BB2+09y4LTfLXNMhcqBrcOmGenSS1q1jBcveVnP5
 /6w02BXUqGGXtyrdU15tqRzA3QRO/6ZTCKOckpZAB1vUn9PcyuAAWdcD2GvN4Zw+nCjXh4Uh71b
 crhlFIqqgFVUUL4UgU+wfjATKTCB9VGXisN5dIFNYDQ+lICb1hJ+H4EtranHr4xJCb9KTnvnmQ3
 8ODMH+vJP+GENv6IpcNFHG5kIPSO1YdQBPBLAqS+KnuAIHUsJoRjQBvvN15cbFabQ86vhLNz4Mh
 okgjanKZElsZe4Z0tsinyccBCIk4k09P+nM+KB3LLoWv1s9tbDeQ6NeSjyvK2phiIrEQYOUcgOJ
 VEqjwuFFysxJ9K4VNGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX3juLo9swbAOw
 7rA+pXzYcY1PkR1GJzd89oAZNkmob4SB8RIGOIg2whIxWHcvZ7UENXyiPx+LXfX8xJQV+1g/pS+
 DrFSpgUCF9mA8QiHeK00LMlwL5pJGj8=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=PGLkrGL7x6EnqILGgB4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: xhSy7YtWCTSFqpngASFIq50d4coGuKIE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The A623 entry carries a list of the Bus Clock Managers it votes for
> (SH0, MC0 and ACV) which is the same for other A6xx GPUs. Move it to a
> shared array so that more entries can refer to it instead of repeating
> it.
> 
> No functional change.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
