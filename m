Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398591;
	b=LDdLo5FDuoMYp9PT8P2Txad2UWzund6Cm8SU55y/D51wc5YO2MnnYSLa24LMJnEZiDBw
	 fSfR+QZnqa6juJpQh+ajeve9prWmOyy0oN8iJQtRJhhvNK+CFQBT9FeY8vDRdjGupY4zM
	 LlupuIO2LDdzhjP2FT8jHK8dnPfZOfnRvt5irYmMnyu7sa1DUNfgMUMSNKslKve1Xhylt
	 33MDSMUBuuzg58gJfVyHAuqaG9+kmv22pRLBJi4U6PiSDUsfK9AVWQ+93FwIf3ro8zfvh
	 s6PNQPYF5w64U2hdfH/VuPsPC/XzQIxsd+sXq0JxBkeeXWXPyC3cRkNURE8CxRZtjBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398591;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=T8C4kVrYCcP6Oss1YMeSzuYjaer/KT1AeLr6moWmp4E=;
	b=tU4q9dZe3DKGERWWPBJIoHUpcdDgTE8gA8N9BBA5WL4ZGklGoQ/0bqhqpMYVwm8zapoW
	 UStZiVTpj0HmDtqHJc4YSD6H8e6Na95uTACga3+9vLM5AI1SX5d+qYp2q3cAI/IoDaOXZ
	 5j0QRWN2SW7XVBHNWA5gw5Zsn8QiWZp/f2+v82dgkA1i2Q6zcpBw+OEgh//L5wsvofE/I
	 0gmTlj1Ekye1tQix0Z2awxCKQfwwAThgJNKQzeLQtQEf1i0JyHqrRe2sLYV99NksuY5k+
	 sMDnXnsYObJUwPI/dlqQwyjPgwaj65zCDoR/odHe5XptRoV4e7HEDaF7cwS4OcMqd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189DC606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVZOE1049202
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:36:30 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7gu0bk-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:36:30 -0800 (PST)
Received: from twshared9449.02.snb2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 15:36:26 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 51F9B300D15B9;
	Fri,  4 Dec 2026 07:36:04 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Pengpeng Hou <hppiscas@163.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <179635028452.74470.12081064276340771080@163.com>
References: <179635028452.74470.12081064276340771080@163.com>
Subject: Re: [PATCH] nvme: handle the compat submit-I/O command without
 copying tail padding
Message-ID: <179639856433.1243276.15120418978643974450.b4-ty@kernel.org>
Date: Fri, 4 Dec 2026 07:36:04 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX+ED0Rg35cf6d
 xoBm7xOmyLWESGgUwf7C/q7/mC9VOzjd+owRny+b7qL7TiwqFYcp7R0Abqyejxa9sjxwTTzidde
 HbjqZf3Dndwr//CnLg5LJwU15I4bXymtZ0omHUlqN0uG7fpBHHV86qpHeaY/Ks67SeLkObSwyhv
 17B113h7J0AkncDU/fZsaTzaeDy7YIiU8+KBeV8ZvCh57aTWcEAUWDglwRnBrDvqzt2oD7sJIkB
 T362yj4ZTM4c/t+xpaWNmW+SdvbtNEUpQgX7onijhccV04I/A7WyQhLwiXNep6HgCVPADEtEZoY
 W9f7Q2mC2xH9afSJZqaiuNjnh/ojSOsdlxxUCgYSVkgapHTUjIlm34PbsGU5PjgkemcHdw04JXp
 sa1XlwyFEZeowfd4VrGo/+QoTFlsiPi0I8hVBB6X7n0zyCQgZRQ6DINo0SD8ADrMyVdPm+mDP6W
 uLcq2qAbVfy59zTtdUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX3WDGB3rlI6cv
 vSR11X8G9bNrwYOMfLm3K8aHnevmx7/8eVmugLOy38zdFojRNbXeu/ABfqTmW26noExqMw2/3bu
 oXqrUHNpGDVeKBo3KGwP2moJOxmrKLg=
X-Proofpoint-ORIG-GUID: A92IlzQuvpTuke-dbv407KiAJTw6vqvN
X-Proofpoint-GUID: A92IlzQuvpTuke-dbv407KiAJTw6vqvN
X-Authority-Analysis: v=2.4 cv=AYUkjHXG c=1 sm=1 tr=0 ts=6b12ddfe cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=lFzLRiqfNha0hBEpJn4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01

On Fri, 4 Dec 2026 10:11:24 +0800, Pengpeng Hou wrote:
> On ABIs with less trailing padding in the compat submit-I/O request,
> the encoded command number differs from the native one. The old compat
> translation handled that command separately. Commit 89b3d6e60550
> ("nvme: simplify the compat ioctl handling") folded the paths together
> but guarded the compat case with the bare COMPAT_FOR_U64_ALIGNMENT
> name, so dispatch misses the request on those ABIs.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: handle the compat submit-I/O command without copying tail padding
      commit: 9355a9275ffd32eb8a445b1c4741950563d0cbf2
--
Keith Busch <kbusch@kernel.org>

