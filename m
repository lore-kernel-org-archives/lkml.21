Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054233;
	b=FYSpWgRqUSmO7s9W6M+uvPUSIXglOTbU77DHe0K9YymWHmAyy+k5JdaMgXyxQykYcx3Y
	 Wa2aXj0jyCRCjhcqJWWBquj4aNo4MOouDyKtIzakEtoqlTJvSL68QaM/VrlvC+IhGnVjV
	 wRI3ngDDHqyycEqIevDupGYMbEMhZmjaNml3vqMvQaQuV0g8uNCweHuFICLm0DcgWH71P
	 GA/SRdmEtzOcVpNd10aUMn6HQq+LwBBObMWiTOq20flnAi1U7K7oi1UOfgqGfspAdZK+2
	 hodglJhBTU4TFCc2Toj28+hSzJa4PP652EI6wEbdtY6wPj3gOLLG7jVZcF/dGwCXV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054233;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=8qHf5kGp5++CO0wcN8prtHIhwK6+3IMP4DcxDUUAuDU=;
	b=3SxAoubmFLXxXsyMU1vEOTy+8HwKbx7q0MQrjoz4L2ShkQkIbe3v2JfTpqmHxrNxptZB
	 UX7LAwUZkjf1BcsEFN47xTgb3E4qZefdJ3tzL8VB8x+SvdhxjVtjALEGqVCuTZQ/KElBS
	 91SJ07FHAyX3Fjf9XjQnUTkwwasqDl/610D9bA+9HhG0YUAKf/rCbcmDp3cGm5XfnUf7I
	 nOavpCc6DaNYNMgyTEnMYjJSS4Zp7Y7flyeT2vBLvI6Xudkzu7xnuDqkl4ctuyH7rGTmy
	 HIuP2Ihu6Csw7SHfyfQENBvEqvz32UUKJQhsG3ttGAhxhJrZ2sjE62e0ggH+EjBoxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F208606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F208606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjUcr2528988
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:13 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498ey-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:57:12 -0800 (PST)
Received: from twshared24494.03.snb2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:06 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id ACA8A2FCE29CF;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <hch@lst.de>, <sagi@grimberg.me>, Yehyeong Lee <yhlee@isslab.korea.ac.kr>
CC: <kamaljit.singh@opensource.wdc.com>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261125145902.254297-1-yhlee@isslab.korea.ac.kr>
References: <20261124133122.4167640-1-yhlee@isslab.korea.ac.kr>
 <20261125145902.254297-1-yhlee@isslab.korea.ac.kr>
Subject: Re: [PATCH v2] nvme: reject a controller type change on
 reinitialization
Message-ID: <179605421270.2842583.5733543961157295218.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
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
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=SEAYA8jo_hs9BEwNnyAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CCEignZqNXAKPVWwXwbBvrsbaYXZqz4_
X-Proofpoint-ORIG-GUID: CCEignZqNXAKPVWwXwbBvrsbaYXZqz4_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXzN/OZHJ/r7+e
 eQTPzzvHd059BCuri9CzSkVCkCPnwjVxFJCSEA01SS0/keWHkDFKFwXTOLX3vYDv/EZKDt4ch1B
 39u3V5eQJZt2PpgZrpbLGI2Ut1dl/BHOk5K14ROtttnFpFZ0He3Vqi92zl1a2bmSJZOWU+q5ZWb
 p4xUdYVZA0InKpb+sYp3uBeI5sljlRzdyD4HJA9WGIq5FPvg/RA0YRE/N70x9nTHGsS/flPcunS
 A1lB9VcNobq8K+i7KdT2NGL+oNo+HCY6n4EkcMcxYfYiSFO9f7gmMitl5gNbMNdqcRYbXrZ0+uo
 ZIPzwgGY4edURGsKOFijzQG8ROuYf+kSutLB/X96lwVM0lz2L9I8PmczyB472/rRlf3WCsUjVlS
 IGc8HAkOfQ1jQIJIZgk2j+dIpTmsio5fD0OYmaRcvmeJbPEPqwKyqXnoTyJwEcSpbGk9rPXdTGz
 VytNVQY0gD3r0iX34lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX1h1YrWl8NqXx
 gVEOkHq+YOZk7tDlUavJMyyYUiOmhgtGNVOcW9OgvmShF/TwcV0nHCAgMXJlsY4e/+TQohWz8Fo
 jrxrYg60d04400qLXCOM0uhk/b40q+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01

On Wed, 25 Nov 2026 23:59:02 +0900, Yehyeong Lee wrote:
> nvme_init_identify() caches id->cntrltype on every initialization, and the
> Identify Controller data is read again on every reconnect.  A fabrics
> controller that reported itself as an I/O controller on the first connect
> can therefore report itself as an administrative controller on a reconnect,
> after its namespaces are in use.
> 
> nvme_init_ctrl_finish() then overrides queue_count to 1, so the transport
> skips I/O queue setup and the queues that error recovery freed are never
> reallocated, leaving queue->sock NULL.  The controller is switched to LIVE
> anyway with the namespaces still present, and nvme_check_ready() lets any
> request through once the state is LIVE, so blk-mq dispatches to the freed
> queue:
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme: reject a controller type change on reinitialization
      commit: b7fa6736fdffd4a04ba18f4c96d926b4e96b66a5
--
Keith Busch <kbusch@kernel.org>

