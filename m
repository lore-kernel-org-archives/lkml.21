Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648187;
	b=ayfefC2b1Fk4BaB5owhuOjTZELkRHCJzUhLOmOrUj4vF11QekUwQXQjyyPW/IuOZ5JTr
	 OqbMcZuYFEvM1PI4m9wh0dod9Ti12iU01kHURbSsG10wlzeubWxpiZpqadQSJ8A0K+5Nu
	 nd7cNmneX7/+t+bV9AzvDZ4u4xEGbxqHPXr6h8ebDk1zxKNSqlQGJ+IewwrSFo0zI5YVW
	 2ZsOMipkpdB1k3zcrkp2aUdrI20jgebcKXwfUdPM5+x9zc+uNIgFg5jepkbBbc3wLrlzq
	 nN8tjLn7GjsboexQghmHWorK7u1IBFD41x59Fy7dYTyfsNe/Cl8v9pWxRjIPoPaEGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
	b=XhfuByVl498rBM+7TK2kaD71sFugAKsKZB36RfCCflvwkYAKl/4WPU/kqz4y174ALSiv
	 tkIphoooTKon0l2Ged8F9x46bqx/X5iBlwlWPP9jBIBS/738tKo6NM7+A98Q4hDRI9HFr
	 cwCo2FDehjrkTNibdIaf2m/blmOfqP//WWROgrcgRKCEFjGaT9NEKn+0Ys9MSQKWWfQ6R
	 1dsujs0LaJM5PSZjXLtwSRl23Rcc5pHRfPjVpRBgTmKtqtUJmKmhSgXutJVSuo8iio0Wt
	 TmXdSLs062OPIT+xNX5soy+XasItp5pBY/ry66bfAs8uM0WEsOKRIWg2vcEyemjnlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciUqiuJ2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DBE606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DBE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciUqiuJ2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqwX1527211
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=; b=YfAiU7C2t7iDeaPq
	dSaZK3up+5VYc8Tr4UbtMiapcMp6bz+vmQOXbPud+VJmwYLxEbC6wrR9uVS8knIS
	HmL3Ctf9AIIvsyXSSD9hJXBH1WBMuflwgNrq6XObdbORSUZ36WNiAI+1Qtyc9rGI
	97Y5AOeit+SFcuSbz3d2jgEzsCCsOJ7ZuZayIzWK6nsM0xB1WHyqLQnntbw54OUl
	5JElm3fw9FwULnPAMBKmZ+/kvFSUBsukNuvbxu/NkSz2a+3nfct8zItVuF8LbmKM
	rz1ZwlqCbghzwDVX8gCtwisUvd9RTURHYbcd8riC5VBFrWCj96JZfPQppDNI5Z8u
	Es6L7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgk74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:56:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5336241cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648185; x=1797252985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=ciUqiuJ24fn1M1viUgN1rnGZueb39/GeE/H4oFN85Ycz6KLqxIFumW+/Fsqwm5IVEO
         82Zkrq0WrKMvNXmTQhs1jpiZnmYDH7/ozBwvKz0Mpm+i70BA8rH+tJ6tf9xVvZ5aQ6z5
         tL09K8mJ4rz0p4bqNBJnZxzn8Xp3n4PbeeahAP6zHnj1Oal286tfhFRoabM80AXItT+w
         C9q2XsTGLvGeSlOfUfRErGCV6rL1Ky4nD14K/z0chesQk8+YHjUj/omK0fOzWkdHHDjh
         UiaC2zf+IdkfU14PqGLMGe8MQimh3Y3xi/WBIXqQ42fSNdvhBo1w+tXIOdmaBpdXWLAb
         0o4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648185; x=1797252985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=x8w4dgFiCmfF8aqzQRcgg3ohozImS+2xgNq4+DZnte09E1jgMtnzdJYNTvRWP8sob+
         UdJojh9o/qvQKxkuMRIV4L+9EiriPWO0+wbYUqBqitQ8+IBGxJprtDfTCuLC8cK6Jdhu
         DaUVAnOrced690NpEv1xl6ehqj7Mr6vD3lrN31shLPyaM/Ph4uoDdK3YuAfgaXICdfq4
         iRthtr/WGOEDm/l80fO1CSsBPvH/ZmLekKmhEusdOFsG9LtE3Z1GFxKgFX3MUOi++x3U
         CDiqAGpECEMuZOv/WnS+m2SrqJSNjyS/TUmC2zNYiFJPPdnqYD7SU2zyu8wwD/XtXpe3
         zmjQ==
X-Forwarded-Encrypted: i=1; AL+hErGgWSBhdqIYLLlX9rPyU2yCcoHZAnY8+H3HiufUCoR1s2erwKfDpF5rrvVYsDfFT5sGAMIeqjELBocR8+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xp53p0wILNiMXZdYYuyoKPifxrVECNfs2llYxRd/hFRki1oy9
	KJ3jAcQXYCRGFI8DbD0Gm468PfyKmaOM5aco9ZR2Qg9dIz8/CSL5ltK6ZQFSPMnAZ/CdDPzSSJv
	vyDCx7RAOI9A/fUoIwqdcMyBjyJypw4mgxaaO7nCGiBDCDsitVmj252WzF4gtPcIYZ/0=
X-Gm-Gg: AZFdTZeWqKcTTz+bO5SSuiQ/xoQ46CDv8uujiAjxS/fBke9yUnBqD13cka9XvnleTWW
	W5RQH401dCCx/cQRciil5EiUbIw1b4MKu1yHeY8V7mYWA9/N0W0+hj/pn8LpuSCb9x6LL2tUaBE
	Ty59Olw+6X3zdFklkUGauIDVQMwqat3eHqglowvkh+2Sz7cbC0PRL6ulcvkVeysufOydRbxdjCJ
	UVhlc3UB8QjpytWVSM/R6HZjkKUqj61wPgM1N/FEATVwX12F+3A+Kf4UvEVaSKnln+gwr8L2qF6
	lpw3FdpnAVWLOElFP4EGzM5GqoGODrjTpKgFdFpwKbCW8Cs2P+cs104o8hY0dKd4HOOXjIfcZkJ
	5TNdMQMv0SL9rWkXx+o5GXCQ40S5kYL65gDmz7Po5Nb1PCRmx06/0GcLK/8WIkLoJXohFNA==
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121311471cf.4.1796648185173;
        Mon, 07 Dec 2026 04:56:25 -0800 (PST)
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121310961cf.4.1796648184609;
        Mon, 07 Dec 2026 04:56:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9296sm422927366b.9.2026.12.07.04.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:56:23 -0800 (PST)
Message-ID: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:56:21 +0100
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
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: naidu nama <naidu.nama@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX4nVmDuX4csVA
 EprM5xiWMLqmX4q4gv+4zcxklspL2OlRkOICfKjSeaEFZa+39P+mTM4raG/SVkPQasIBR8O+BLY
 pPRqQajMfR0KqZe3tytQGDC3Q4qJIYw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16acfa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aZkOd-TwYzpFp2WAMfEA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: oKQ5vib9idedAi8CZbLE8gxwyj_BanLM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX4eItXrxkxM4O
 VU4lv6x5phz6f5pekvTKd66L2M9cvrJDuHCLsQ9G4sUzx3A8VY4qA2mHiFrI5kxDhLgd1iL5T7i
 p5jo9ZxtlLc7nSc9AFcNdXI8X5GMDrxljZpcismj7fzenbSCvtqS3ZDDTMg8c3EXyywrS4xCsnx
 2Eyj5UswHCcm1crosRO3Wyv74cKlgjkXLNzbepPT0YRahsF5XnsdI8ty/sJ053pODJhkYh7miEh
 IXPiiuq0/wDjzFMpjWvHyU55LIzkLeZTJFUe7WcRVYe6xtZFcA01fvechqmSuJvGPELHF7AcORZ
 vlNp35qrdXHg3MCSkvlVopZFwx0ff2Wk1hiOLZKQba0wkBI60u6aKGvexnng6dU1eJMy2dv0I+5
 JQvTszVLPiZZGxlXQ5/DCjeRQozaY30rGo0EUiFulXTALd5gL7BikMg50259zh0A8bg9uHy89Z2
 tSsMQM1GHTeVPpUDWUQ==
X-Proofpoint-GUID: oKQ5vib9idedAi8CZbLE8gxwyj_BanLM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

On 11/27/26 8:20 AM, naidu nama wrote:
> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
> state, In this case avoid runtime-resuming the controller and
> attempting AUX access for an already-plugged, while the
> PHY is uninitialized state.

I'm having trouble parsing this. I think I understand what you
mean, but I think the message can use some more clarity.

Also, sashiko has a number of concerns

https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

Konrad
