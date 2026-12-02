Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224565;
	b=ucv4uhWckcOIVbkJ2umepCT45HdF3iSKdFpuKpj8UYzalDOeyia92uLVSg49TXihUrcx
	 Zh99M6gdBXvUu1EoesOQH69WiFRCx6/XRnb0akXRFyMXn8ea1qDEDMu+LowTsOQdJZ/v+
	 eBGR6QA5OH/Xm06odWWf3xN2LfcW9xQknkcOUEPs8ECQ6ujn+8iuONn0GJd86CSySG+/e
	 9leek4VVDnnrXJnKLLhXUlhAUM+vMl419H2RLN81EveGIoYfe0RKYN6kVuNz5iMfAJaC1
	 X8IuEIJcO9NVwE13pV2PKcCn6kblnO+OQ3Ao8fydMJKflZejHqBA8BnGC+TA+fjoMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224565;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=VbRegQrXhppjhMrZSNYKi6KNc2uES7pK/2dbfGqCHZU=;
	b=jjIQx9c+xKM1wZ+zlMzNLAta91zBNpfCVEqpc4Au4sTeITIjUr8J7cEwPOemM0qbqUlX
	 XNqyZB/21ufZjqXo+GQWOjC4nHz34eDGtoPzHqMwfnZ4PmfHr/JPUiZPvdvvyj5y9fzcJ
	 3/QwelfomOthgukgusPWRfcrGW0Fjrr/LclR6MQaFSEUc6MlcZ23CRNJuQYB/uz/Yfsxh
	 UG9Im2H5BEYk2Hjv13h/B8uSAXeGpOFOBBuzo78OToJfJF9el3OvW+RTFPtJFYJquAdaM
	 d18GgMlQ8vTL095qTyz1i91EKYiWH3zQffYlQsc8X3MH8XZxS0xrRkMZ/tPaayHfVhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF40D606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF40D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEs2517283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:16:04 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-19
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:16:03 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 71D202FE84E89;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Lin Tzu Yang <rongh7426@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261201110448.893469-1-rongh7426@gmail.com>
References: <20261201110448.893469-1-rongh7426@gmail.com>
Subject: Re: [PATCH] nvmet: use scnprintf() in the passthru device_path
 show
Message-ID: <179622453646.3405999.15440461734450498295.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:36 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXwRlfiGpEI8MN
 DYlyt8ZLzA8GSLHIV4YEaWHa2gWa9BejZIDJdIH2klhumZJSvIitkBj8d5DZfS60b2qkPZqnhhl
 U0PHbWnaAGTEhQiXGsW2XWMs1V9AHNA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX8NJH79rUR1H6
 8rKIq5c/SBf//NriH20uFIBXpU9iGyOSr3CJTIm5kh+ODzzWzoJLS1dMe+Xvrsk+C6+HVAHBhK+
 Jct81xQcgEC+RwDa9nCy4Ue5Vd4IikyL3WHZflMygPEEn0BNwn29CojZMdm2XbQNVdMkmtjj8C8
 4XLxZ3jpqY1ySWAcro7buQyvw3ZMh1bNCAvhuDXxtXfNgwIqtkAOzKkFuaJ/YvOxAoFttAVk1xN
 OhfOLJKaI8//o1BTESUleJmsa5pRqdZYcAtR5rMHv3k1cty021+KGFovALmN7UbsfuqjAkYHU9T
 s8wTUI7V0UKiw8+SwRwXLK6u3kQKDf+lb9W3v5iVdrJhg8dem1U+Jaa0jyDWoPs5rxACx3oO2R+
 fgeRRiA7gfEv2BjY1KvMcb7qY4mMzPUliFRRf2NWTuylUxDeO4wd8F0opkXPBW1jzeoydCyVyLL
 oWh06u42Iep6emHz2Eg==
X-Proofpoint-GUID: oBerKGPUnYw-Cj8WLcUgL1GfeTtu1pl2
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b103634 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=lSuaH4r9i0iyJ3yqY1wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: oBerKGPUnYw-Cj8WLcUgL1GfeTtu1pl2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Tue, 1 Dec 2026 19:04:48 +0800, Lin Tzu Yang wrote:
> nvmet_passthru_device_path_show() returns the value of snprintf(),
> which is the length the output would have had. device_path keeps up
> to 4095 bytes, and for such a path the string plus newline does not
> fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
> configfs then hands all 4096 bytes to userspace, so the read ends
> with a NUL byte instead of the last character of the path.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: use scnprintf() in the passthru device_path show
      commit: 24ceb59772a29ae70b5f0f23c4835f00310d1b41
--
Keith Busch <kbusch@kernel.org>

