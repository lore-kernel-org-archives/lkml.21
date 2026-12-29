Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540938;
	b=0TRzjG66m+0BKPIqGzNa3H4l7uXTc0hGhkkDWCdB+lxB92t1fgwv+YwOZYqVMmTCpMRG
	 a9QFbKLxY042fKzYl9r4Ggh27moxZVq62y6dLmx2n8ESwhEN71aPH/kUv8znZRuf13p2E
	 aYkGnJfg6XOnfsAYRYsrV2JbBfW7kQhNzZTlY2C2SHnCnNwaWhJgQYKoStDbvatnQejOc
	 QVYBZ5DPK2Zgpcz5KRs8u/lDoOyX1oisDcd/Sgi46ck5JPR9xJmrQH1QXoNReihc/R1OR
	 J700Mca1eoWLRCgGd/2J1G1E1ImkzEgp48uyow66YSagxKIRzWTI4j4bRbudC0fmgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
	b=4IbTmIqNDzPJJsgYkxM0XdKHw0KTedh7ZGEeJXlHrik5gMhawMYGV+yIT3T5U3qvuZ3f
	 nT/Ou2oDkhgHgoBXuu17tcyIVQ6e0PUZMVR8LgrPuU6YgxJ8U0OV53XG4PfFqJ0PEGo10
	 Gvbcr5N84EPT0CocKkZgiRe41ch0K0t/RXc0s8ko2tjT30V51d6TRJ3jgApBjasQyTir5
	 WzuZvajM3cy5NwScFuVIzh3PiKvC3hWeDTKSOHG49IneLGRSpTcsqbiFY8VIwf6yvtvM2
	 IXd0D8RvWDYupYjrCrXTorNNXME++cowAq8UBP2FJR5C3JOP4Mp13Pis+Fbrfxf1g9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtOUWRXY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87BC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtOUWRXY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7keBZ3492517
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=; b=TGsobSPhezKg2nOx
	YHpaG8YgWTGn709waIYyfm8k04lWvOAqFdnABSow/Ypzhl6mz9n+9OptzPmCtIou
	mjyXpNN/JKoxnCOtDfMV1hzAhHtoHjU6jZfEkcshlHBcR06Oxq9qVoVbQIlQmwZ4
	tZ5yGmOOqgJAWpnRKNZ/r4sUlUKmAugAZ+v/jgDl5taA1ycXPDVeKhqDEpjx1Q6c
	Gdtn5/K57xYGv7oiK0l652CtFxr9N7CEvWwxO507oPF17AkJTxlkzk4vL7jbVRb0
	La3h8JsTYPGzlYBN0hv/DMsOCsoIPfZ/gAsxi5BF9W2dMJ4pqzsE+YaQ29+H22Co
	+mEF4Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrb159-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:42:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eab13d75efso3574513b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798540936; x=1799145736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=EtOUWRXYOPEbhKG5cDbGrczQopaHwIFQ2qGckLa5jpe3WUTXNtFrbBGRN/ifW64dTO
         GdL3CUUcdGEoPP36qAS/dyXX041wFg6e7kcx4ptqcnDWZY3zopL3hZAcL4mrCrVwGYYe
         OHlM17492/E+d9uoDHSKOmgm9EnParTm1JbvNvVXEF0bMq54qt8p+Zo7HNRleMS7obTa
         1wIs7H9MJBEUmSUcPAf0ZIKEQbgHAXG/C50a3PEav26uQidrJM4U6NQmY0UstuDybNIp
         c0E6nbTavHDD/i1fJbXkNY2KbiMKkPYHCQIc7b5fznbesgQWJpEjcJcvLsq23fOPfGI1
         hMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540936; x=1799145736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=vPUogpl4a+KJIRCpv5dwaTXGtMyrVmXBqqQwF+S2YBb3fey/MjdrxwtSCNTr0GBp9Y
         YQmUxJlIuR4NPVWRQedUIie+YwRUvVP/Wj/W4w16hQWvBBGUOEO4xAdLw4pIMJZNjbSt
         fz8yZpsLE50MAafDVmDHjxRKD0xPdxZOCRYG28GblhT+QU8Krls6wwt5ZxfxDuIFRtZl
         +RSXBEAKsprJdikf6TqWhQwrvhHQFhU8FCubVyIN0pdBjo6qfISqc4rOHJyFyUEdUqs5
         8cSPqIeNO9SZGVBhODrDArVtMoPd32+ngVZW6MV9X1PsCq+FVBXd0ty4sx1aOOwOFLyV
         ViAA==
X-Forwarded-Encrypted: i=1; AL+hErFxBIMJ7nAZWsWnQmrppFcoN3SEsXqRLLZdTd0o0YXgYZt6Q6y/ThY5obPwa0sPZTENsMJ9S1drIEdVMvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrZRA+7ypKXstV56OsE2dx3TBJ+sjcu4vGKm6wGtssaNo7btod
	4Tlo38X5/EjozpaOVSUlRGwrPY+A1RuZ8CzonRjkma1439AmwIFdfi/uCLD6DBwrik4C4H2xV6o
	DNP8tL5VPeZkYvLwoo6Nh0szx6jzXo16mQUu/yRZWrTEltbZJ9T+ddFG0medbm861/GY=
X-Gm-Gg: AZFdTZeJk5NMxj+wywiOZtx5JizwalYqQFHRoUg4HtqvR0hH4srbF8mV6wIegE7bhnr
	uLzPiOmNui5wyFDi77ZM02fKTrXOpl4O2m06aZTuqm0rI9rVyoc9tu3+QyJFqz6Ez3Evyy7YWoI
	xCr/1FrirtoOCr+LQa959OvXixHLEN2mlqkTAuZXmpShUCw9QcATRwen4QSoMAbEDMMz4Ch6XFG
	pILZp4RbmueksjvjhoHgweX3Dud3/coKCENvJOuh7mFGQ3L9bNMwPa6ZsblbxpKfIUh4CUjmFdi
	oZrQ5+mYQYXfkxCd5IqqpqK89C4MBDni92OC2cTmwUQgw1jdCqcwOwLjduk/072JnBorIhGqxX5
	q6YAxVcavgiNbayiUdCq35MmyW0WqVWNzApz9hZ59gqKCsqU9oO5TiIF+XKX5dGgCkwBnC2Yee3
	XAYBSHCKKR1q7HG2KI/4MJ7wf47mxZn0m4hMnltHVI+iw6qVaCh9FGWR2hCtpVE6pH9M8UD+KO
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626503b3a.52.1798540935786;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626486b3a.52.1798540935263;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm22438046b3a.36.2026.12.29.02.42.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:42:14 -0800 (PST)
Message-ID: <8bfa129a-1d8b-4dbb-a8a7-3d8ce2cb7e0d@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:12:09 +0530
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
Subject: Re: [PATCH v2] iommu/dma: restore flush queue use in
 dma_iova_destroy()
To: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org
Cc: Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Jason Gunthorpe <jgg@nvidia.com>, Honglei Huang <honghuan@amd.com>,
        prakash.gupta@oss.qualcomm.com, stable@vger.kernel.org
References: <CGME20261127171534eucas1p1adc65490fcfb09b573d27aaa834f2912@eucas1p1.samsung.com>
 <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXzEmp9OSbySiQ
 qIC5bjft0L2LuAeuKgwi2SHqei/nHIdyKNZ89f50FmTy2Ho5pu4LbOX+gjz6lcvWh7roAeyAZnL
 +PhVlDIFSrCAf6/+QLuS+U0oYATIing=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b338e88 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hD80L64hAAAA:8 a=uQM1mEoLSWCTNDJfc5wA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: iReFEjuw9f-Wul0skcw7Ci7JWUpy0cNM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX++G3y1MgZDqP
 f2yw0LgnHQCzs9FFnC/3XoyZG38Nm2kSo4KFEygBmOT1BKgOfBO3WGV+lk7FUfOskBTtGZSkqdm
 CFoDgS5QhKMH5+bF/iH6hkPsgaqcjXeZTKqZiYNr5A48d1ba+YkWl3BBZepnTa0wUbCQVxkXroN
 /ZKQl3Z4N+sKrMoFd4sKD/eg6ZFAtN9rklQcmguVHBnEyYsS/P4S1bqxYrSTuTj2Tn+nmrNX8NB
 Hre8sUo40Gyw5bBt9XyIatZRyJsmR/GD0tTGdxu6/ZqE1rpUoCE+5gj3W7mM1bRPl49jcQ7MMm4
 oVbeKAn9oTfMQrWE7aRLDZYJPCwIXRwGtIZKWQBwWqmZ82z+ylbeXxB4vSmss9IbKf02ElMvX5c
 0Lw3VeDTMNSUoJoAEIHG4umnW3cNCTACjUESdRgey33FWGojnR5kdO7fMruKoA/Yj1f+6D/Pl/E
 pYcNxaiuqVIS1RmRo9A==
X-Proofpoint-GUID: iReFEjuw9f-Wul0skcw7Ci7JWUpy0cNM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042



On 27/11/2026 22:45, Marek Szyprowski wrote:
> Commit 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop
> the free_iova helper") turned dma_iova_destroy() into dma_iova_unlink()
> followed by dma_iova_free(). Before it, the destroy path marked its
> IOTLB gather as queued for DMA-FQ domains, skipped iommu_iotlb_sync()
> and handed the IOVA over to the flush queue, exactly like
> __iommu_dma_unmap(). After it:
> 
...
> 
> Fixes: 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop the free_iova helper")
> Reported-by: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/20261125135120.1126571-1-sibi.sankar@oss.qualcomm.com/
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> The series has been developped with an aid of LLM, build tested on arm64
> and x86_64. Sibi, it would be great if you could rerun your fio test on
> top of it.

Hey Marek,

Thanks a lot for following up and landing this. The sequential 
reads/writes are back to similar numbers before the regression. Sorry 
for the
delay in getting back, was out of office most of December.


> 
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> 
> 
> Changelog:
> v2:
> - dma_iova_free() and dma_iova_destroy() with nothing mapped return the
>    IOVA directly to the allocator instead of the flush queue, as there is
>    no deferred invalidation to wait for (pointed out by Sashiko review)
> - dropped DMA_IOVA_USE_FQ flag and flags related rework (pointed out by
>    Jason)
> 
> v1: https://lore.kernel.org/all/20261127115849.2780625-1-m.szyprowski@samsung.com/

>   

