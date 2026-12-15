Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329956;
	b=p/+ZCYY0yprZeKO0bJHHCOBqwyLPV2mqIim5m2o7N0whrsC9TvPkHfRibhX6KSP50jkD
	 1bnCrXS7NWXS0UPtDQbH6N2YDDulRTvDRf/MKa+KBjLFMkUF7tNvCX6Z2mJdrTtVwrJ6u
	 5pMjI8ymg6D2uIw/bDrRZk0Z24wf6pZvqvuc2E4yKxZe8XaufI/BG9TCqjjIGXkjlwVn7
	 l9GKgS1tkaL4Yed3drPUt4X/v2VQdk0cdsxxr6oIAMmEbkiVwZWqmEh963VqmsvRIIYca
	 3THWzJpeYgDSoK0keIMZ8pQZ22O9YUbmJUzn2/A05h0DWqsEB2Yj0HM1w9MwcsXEzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
	b=W41PQTkobhUwZhd2/GDGbg7yfJieL+lRhRN+xeWfqladcmjn2RkJv95mqszl+H/9nE4Y
	 DefNJ73DUJJKq0HxF3lGqnZg35Z+w+c55O+Ez7hgCyovBDmuHj4XCE9vdSlO8+wVpIm/X
	 q73Qc2nOUaY/hhdm6GFvO8hryq8eCDlH0OWr59erdSomgY5rAZ78zaVT1H7PwpgwRPBVS
	 73/zGZaAU9vHI9uvl1LIExSfNrgYw/2mJ6TElrOmHaTJDXmsI2CacpQoKfdBq/HybpOXK
	 pQimocoJzGwO5EJECRfsibR708wRB/h3+jKtWbq+6AA+0kYASHxBCs15iTVtBUAyV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmn+fHm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1a0rWU1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E39E606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E39E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmn+fHm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1a0rWU1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cqT73917663
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=; b=Mmn+fHm3qOjGiKWO
	qeBqn6X7te/fsIoUhWpV8Cewy0yS2n/q5nBQ3HhB+9zSWNaa2cI8HVOqyUKDhc31
	DuHNy4QiEqwaHH9UB5yIn2Uv6w9y/ybL22Jft/Nj4SbjgzGFeIprjPvclA0pnZsf
	xda4YGANBSwslb8XMAWhItMXHqGp2OJvwdAstorTgBaFmuOgLaY75moqTfGplyIL
	4EguQXS1oubYfjgsEs6GzdGHEKQhjk5/DxGCzI2sPv6gziNy7jBcvZFR3sgDV6qL
	cq6pLCJw/yoz/xhvLwjEE8PPe5AKoo0mvdU7WJbnXa5jz3VuoE571hp5gdw+80zX
	/5+kzA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrrq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:19:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so9910321cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329954; x=1797934754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
        b=c1a0rWU1ArBuEdkKtwxFwMDrskTuXW3ouPsCgIuUDm2j1WYrJiGHdRcAvBVWUHuVMN
         inlc39CNXWGDfG4M6qnSmw6UZSwsvqWPgzMSiTUBy9xw4nKA9eQvHQiZFz4iaVGs8vZg
         jnV9JB0+C7I28a5l8QWoO1XTA8jv/EvZBB/8E413K9dx4g2XGHtrrG/OwLiB3LkOsi5O
         myYXSnbF2ou/PwBCtRQarnx9q4yiD85F1BEwnYppvmJoTV3ZFSAj39byrcmMzJBb/iqe
         eFZMAre8bzsnR/zJ1wBQ3BDS9T2kvfqs0Eum5OOR6JT/c2u+COCatu877pAdWWiyrOKO
         1vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329954; x=1797934754;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
        b=GHiKWZbvfgiLOel9m0E8e0K0El52vl5EF5x6bTQKs/AYfcVhQcV+gelJI2U2oLVOBs
         5z6MqESFzI6P8vT9I09JNzyZALUb0dng68uakzngj2OtW73qXf5vZeKXiDwJPnOaJ+9I
         hrXNf2GcKvDrQytIzOAsODEgdpNaFqjYn+r84+b/iodAwf6f1ozGMWSDLJLOII+LzVbi
         kwD25sDx9aLsol6WYy8gd5sziWhzg0JQkn/WyANfhP0rlHCeLP/n48GiQib9riDgIH7Z
         vW8iEzNVuVLV3vYvhMKG9xVwTleDDrd8LWz9oFkHQ60AIS938dsTSffmXHKf+GKAMagh
         W58w==
X-Forwarded-Encrypted: i=1; AL+hErEe57CpWIOpG3k2OKHBkU6SLFmrp27pjTcDWwd/BHHMI8lmfiwmxq45d4gyiT7WtUJtMIUCl3TPXh9tujA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Eqx4UY/osvzi82B7n6caicCz7MqBp8w2BAvrt36dZQFsTsGiv
	GiexhJ3gITGueNZ5bBxjn7emZj/qkBs6HvU06H8GkOC0gGDbKtHBidYnJzhdQMDRpq8L13Wifff
	aGGUoYfyecuYNBPWdtgoQYHzCVNJ+OyiDGPfrzt/WT+2LlQAB7nrc7HCmXixh7pjh26Qf+hPARh
	Q=
X-Gm-Gg: AZFdTZfu6zV5uY+knZyQ+8kbpK/SqCi7586nifs90VgimoQ8YfCMPRzJUoSx7viLcoX
	7Z05aqscgMXOAXTFZJgxTKG+6sZ/SuX/Sk3oDxcyVRq5wnTQesxYesui0M0RCvRDyalXoN02mlH
	KKb/AxE+66th6pHGomCPsZyQGM9EyGG0UOzdJLUdWFKfK2xIba37YuOox3vrJNnd6oAn292yzvh
	Z7zCVL2uOszJvQ8yD3ZrgBLElv0xaGuY9Nejrs2xKFPlDKXlYFNaq4nXm4x51UVW7UM1TGcwVza
	tJULbnF5t9wWwejIEgEWVLKpPTFksTLNLYUniMtH+PE6ZcMvpyzQ0++l3VfchvRVDku9m7e2VFo
	AvQ4nD+dEMyJGzQgTP4T+QS92ywv0f9cMgkAb6TiLvBZiGtKWqJp99Hi9D6FXmWtPbAf/bUZR8m
	4+TPRtT7bqGeyFs5oBq4B/lZxvZ500rbUbaEaNBPJ+/gkYmwxzXP2sb8gE/m26e8j6y0Cj+oh+
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr27827181cf.6.1797329953660;
        Tue, 15 Dec 2026 02:19:13 -0800 (PST)
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr27826941cf.6.1797329953211;
        Tue, 15 Dec 2026 02:19:13 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm382306595e9.1.2026.12.15.02.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:19:12 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@bgdev.pl>,
        ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] gpio: bound the gpiochip ID allocation
Date: Tue, 15 Dec 2026 11:19:10 +0100
Message-ID: <179732994870.29899.17758088843360664531.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
References: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: AHR2zxJ420vrXBxfGnjiK-IMebGiqYRW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7l/nr7pxX+iU
 lIhWlENeJsflivG5D9I/Fwowzt7I5hKTsSZa+HCysmnCFNZzEVqNWBX348yo1IyHZOS1czh/2uS
 i3ZLNbWXIlLDeIC49n/No8HWzVDXuOg=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211423 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HoQ9bStf2JT8j-z7U8gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX1xy47RTg5sNM
 /9obe6+bxrUDNlrHAs8dBXXEH3xnYtAavt4ok2zsxR18gkPeR5UoAU67FMj98kS55rwrS8kNKbh
 H75DyQi2/yMUDqIuhEGGYYHnrCYyilMIx/+o3IPguKPFgYQAWUrN2EKq76x/acTc8fAiyYODFKU
 hfoNJE1AZ3SR2I1XlxKT4YYo4qYuCp8hECA15M2xVlsKaSmKPIm1XbhVmp79oruwdgUTOk3xUXL
 aHmwe/ojEA3ueRh0lX3ge/UqkJ107jrdeLZcfFlWkKFhQQRFiH75DgMt/UpfnQHUcuxynbxYCIZ
 FCNwA5JGBBE/9EIxhHQDHyrwpiKa1RnIzt2Uhqf6jmOnJGUzxSprE+yhMFpgTIa47mI3SPRBrRL
 BZ3I9zWUvPKBlFGEUAsmlexqAz4HeOF7+mq39XwfuPSgrCZDY+iAHaIQtgomfAWzMyEmUPFjlHL
 CoqYszyNcq6qqutovbw==
X-Proofpoint-ORIG-GUID: AHR2zxJ420vrXBxfGnjiK-IMebGiqYRW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040


On Mon, 07 Dec 2026 23:01:15 +0800, ChunYuZhiQiang wrote:
> gpiochip_add_data() allocates gdev->id with ida_alloc(), but that ID is
> used as the minor of the GPIO character device and alloc_chrdev_region()
> only reserves GPIO_DEV_MAX (256) minors.  There is no upper bound on the
> IDA allocation, so the 257th concurrently registered chip receives a
> dev_t outside the reserved range.  Another driver can then register the
> same major/minor, and the resulting device node points at the wrong
> chardev.
> 
> [...]

Applied, thanks!

[1/1] gpio: bound the gpiochip ID allocation
      https://git.kernel.org/brgl/c/501d22d00db7762e8c80878100724622a0003d61

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
