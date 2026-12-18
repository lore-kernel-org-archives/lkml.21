Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=gZOA9VKk/Q3ntfe13aRiME5qn6hsmOj/DB+nh2h/7IG4vrgmRyozyG9imE5VupuzF936
	 lgZPLiHH1IOsGXKJgORX0wpmOdyUml+M3mmrT9Ar1bfycxblMjGM7hiYHKS31Fx8CWWPw
	 XLH1JADMp7LAGZs5eJlIyn4tYDwXv/0LKgDmX0wWwSG2UixYD38zqQAhwGrwVMTFXUf/t
	 xZpNuxTV99SfMVZJeIJZyhdkatjl/T6FXVlOAHNUnm/lx8TTsz0cUfPO3iW4xBTJTNCpK
	 i3iDFGA+2y7kgCOhNSRWMX/u02Okb+atzUY9LKAIDhU/MZTX/2FkUwDKXLUXx440aMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=mD7qp+a/HNkve/CsAFfA5+yxU8DJszp4UUUEQT8arnVRat7/KgcouaOQi+LHDSj6H5rj
	 CLURv2bn2wbqw6feoIxgpe34UuOPpNOpElm0RQeyq6SrPlBOlDXG9ZoHlGs//nqKZa1wx
	 J5jPkbTOaZH3dv+SFimJJBscmuyLqQ4aeKjbBIcsTGO05iiyL3K17gURCWYS7gbaFuUku
	 H1OrgATebPrKoklQR1yFF+0pctLA8qCLhdulrA7lgMnkJVinGvQsNvvHImkFJdUpdrcdZ
	 fgoJ5PEF/f/tNniAjkWkrGUy1aHDzUgoGhKZuaUUVFGcsdbR8TBb9UtpsTpdUsgtZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CCE606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CCE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtmCb1053226
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpb6d3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so2300357eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=aEj1Wj9GwfhZ8Kirv36r8UgMf4Mhn7Bgey5EpPxpnz0rrkz3AL3LJqJjQYD/QYVVD/
         xqhpxx2S0ylVHuIPFcWCb3zpMDqCzPM1Y3snZE1Ds636wZICkgncxN+zE44kN+ZUl1CC
         CNrFjlvUKBU4csvQqESlRjS6oM99UUzev46Ybz2NyJ2+sC06b9phX+F0/KEUU9DUryKg
         AKs3xr+DW/23M7135U2pyMD9JLoUyZooWUQtXEwBTyYMtAJCAIUJieW2Rl3EMZE8IZf3
         CQ2hY6zsY215wqOEdxR9IIXBQCW2MRIr5JKLWmUiQZVjFkGrmRaf3++ddjQVJObSS81j
         CGMQ==
X-Forwarded-Encrypted: i=1; AL+hErFKyUDGLmec53p9zTbSI91c4mHvEwJ4DmrVWYcr9+EId3DZ297LPGDYhhlYCFfT0llr5gZxgm4X9FIOrE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ1liGvE16148NCTZYuLWb2s1Fetg8JXv3qftdu3YhHRQNot4+
	eq7Zcy82V/mhcN1N/8qJ5sM1W+hwAZiUSEXT+v/l1j51zGWFtTjZcLC/ixCqr5Mmg+QFRFJWmnh
	tJBqtXj6YGWT8niQ4R1+hNZhPuvAE0Ikt88F+edUYvTw9Zwp1G2LKLkmbmLe43p+B4qM=
X-Gm-Gg: AZFdTZcevg4ojP6yU6i3JzYVJrq7u907RZQj49a2aE6kvFXS61LSLbkG8sDF3FANEga
	WHIYrG6OltBweVfsZj9hrXzUtHXgmfgbRkr61uQVYtYTx1ugvXrIaNqNd+55+uxtPiG6l764a8o
	7JgCy+joRpNXefooIkmvQyzKmVxvQzAOa1m9gyJuLC10pj+DLXYukqF0WgIyS5jLjeXPiywzeZG
	b2tF5Lg3bU3lrAbnodSOm3kupM0uZ2/lfNDBq+FNafGbKZ5qbWNVy1yN5822RBqBeG3B64noLHN
	ou8YGaUKTHJNj77xoSRM4jVKJ4PIoUhC1pnX0jMFsOa9dorF2KimyAtSPQs6i1tdaacXS3rJ2fI
	Kk5TpZNLS2PK9gUwOjqauVflrQTrwvdlH5cut7i6oP/F5Nb+d5KRcGcva+ndUz6UtWeazPToDjC
	CYTGDuxtV5Md7VBvATwF8BNfMbkNCUZcQIwg==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010670eec.28.1797616175950;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX1MZvi/s2rCox
 nKGEwdowt+YkxzGzoECBdfHqgL6ijXXt6mstiUyTuWCEy7o9V2XxMEMLM3AjKqlaK9IoSXhnsk2
 ozXoDhIQYpmOUdx5h6cqEADKn4Hu2JA=
X-Proofpoint-GUID: zm27ZU4CdRf_hS3v5SeekafuNJ4uiPlr
X-Proofpoint-ORIG-GUID: zm27ZU4CdRf_hS3v5SeekafuNJ4uiPlr
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX4pAe67vRshqq
 a+WrkNYX5rIzpRa7wU1XimDXMifCDzhBXOtSwt2IrXM+rOuBF/VrTxbSrir6yjo5ZwAqK+tUa7E
 br2nsrZfQhk41G9aRXUR/jpOlVjjOLEUiZ5gCIm17NSyDTsoHhk8I+E2gUehkObiXSh2CV2Qd5b
 Ik+FFbB/3dYfshBdm5y331R4vhnk1bIgnoxKsRjHH8Eu8G3m8m14+lxIrDnUpiJel5n3JFU+Cy2
 +6VHa6mXhmD4wi+mT+VJ6rLmpACwvTnUzS/IP+yulalP0qzl04FPmdIW4XplNntjmSyS724ancu
 L4WVgDeb+m/kh0DDfZ5eUU7FXfOiKehjwJ1MA3F0sLwCtyxiL8iCR4dCG7jN8xzYo3dGn8WEo2a
 66zk9rjmVOUy7gOOXNaMriP1tHi3V7IG59CwozStssVEy7TtpVNAUM8I4mtH6jiGhnVLY+N6UnZ
 ZWGPwjcZMMOj27kOE4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


