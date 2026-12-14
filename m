Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270237;
	b=Ex/m55GaG4wGHbIkzETFAAkmYc27kqznZH6eOeKuA49xIm5b5GclfpzBkfHgUbItOMvg
	 0ZAk3hYNdaWibcwArows2KcTXELIa7pIbmiZHNksRJj2p45WaKkbZP5LTYzeoKV3rZG/a
	 1A5uzvLAWp8+3dVXmySQB4+TCdHRaKlw6xgMNkPxf5zy1tO+VSm/VJ2O31bIiCulsB98/
	 D5dK1G8V8q1OLBX7s485yj5YBJ7s20gEiI4zd8nkCGEDZhV4tY4SS5DOR9eCfyO9jotU6
	 1tOFuEJre8lq3cC42pYzQ+4YFbRkscFoaugGKQ1bn1jbpEKRs/gGsV0GkoZWmRJJaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=jkDMIu/TpYIxSIw0IAMsgS1rAzGJRUvNVosVHJa5CPU=;
	b=lpxDPfktR5T0SSN4zld+Q9l6sZoeUddpsqd5Rt/KpTNmqAiexcQLQDX+W6K2pDmHhHuE
	 a/9ayEggZeeUnpYpKHSf9smYa5rWjkAMBJhkCLxe62TF2ZHofKjU93bXO6XvE3fKQXh7k
	 NB+ARNt0PCcfgIFzekI8sW2YuwTMPwmuVK3sjEry2RCBZzc2JA9fIZsSRXDxWKPVH6/Ow
	 htGzEEL6raZ55Ac2WgUUaMaZgb0aAmV5v1s93ioivXttEXaf/lY4Er+Ecvcct5MYaT218
	 GWdQp9X+4+lLW2BQI5fQyoUGPZzQUvh/PiEpwXw4TksS1RA+QnrJK+XDnTDxARN/7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RbuvO75d;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6781606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6781606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RbuvO75d
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9ZDF2909739
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:43:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jkDMIu/TpYIxSIw0IAMsgS1rAzGJRUvNVosVH
	Ja5CPU=; b=RbuvO75dWDf/mdqF9H2bU2EbMJdQ7/gwhjCjF4nC3z8YBcoCAfqe8
	HWNn6v3XydSiV9X8ktCOCWqy3b7hPpQMJOd1TJvRa+oylGvQ1zWlyEzBONA2ogz2
	Rvol/Jc8jc/jkvEwhV2TIMjt9E6K07ZN6kR+P934uWuTG8iKKzBtn7qJz9hpp3q7
	I0+gF9FnA9pmfK6Oubw8yS1Mq1AuwhToPBEg3Kma2/GVkPDj3VNs/K6+1gf/wnB3
	b16r/1csehixnwghrXFf6MYvGu71v6YeUHgHJwxpSuCKobN0szI6O1fo5pWTbnLP
	UD/ypln4OsoJ1NuerLL0UZiNbtrfS1lnA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh2f22t8a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:43:55 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:43:55 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id BDE6C30AA4AAA;
	Mon, 14 Dec 2026 08:33:47 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, Guixin Liu <kanie@linux.alibaba.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032427.8896-1-bugs@stellman-greene.com>
References: <20261212032427.8896-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: check Flush data length before skipping
 write-through flush
Message-ID: <179726602777.2108814.8883665517583194372.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:47 -0800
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
X-Proofpoint-ORIG-GUID: aNtJsNHHDNLDzuKqvGwVSRaXKLqvHkbl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX0cw1dl8lyfyA
 rffoXVCOkI7qBSU9Vw78TkRGiTsPZmG8lGdeTz3jW7EHSJ6Fyt7qkXfXQZoIqKM9hQ/uhCUVkot
 WAOuFZoESeZ4n7ye+0OD6ac4gWWHWHM=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b202adb cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=6j1U_tJzJ_zlZldcvqgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: aNtJsNHHDNLDzuKqvGwVSRaXKLqvHkbl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX565evS8oeW+e
 1YbV/UY7E8k+EmSertsp7DbKMvphLYU6NgN+USQnzVFy18Dy2mHD4XgTFBKD611MbB50Jx2ebfI
 dfm+1qabf46v5dvImifquhYZE4tZqYHksonW76EpcEOas540V4tL6O225mbCJVZLPz1W9WNx8BL
 h1ZntEDyIxvMtFxsdOC/qNDSgbKkLEf05ZzRb/72n6gghp21t3s/Qy/+sRGrLmF9EquljnmnnCW
 tZ/6Sp1aj9PbmIVseTQPYp42qxPd5A64bheLBrRotVQThEOFMU+PEJrNCw0/aidCc36vQOzPY1d
 ziaNlFca4uFZV6eiH6ZXDaS5SIsohQ1V0475lBMj4e/ODA0NXJSkyVx7qQ1zGiU3ihq+XofQ6it
 I4z9pIaMvwvF1FjZxhspdT5K+9WIlHmcecCkZo/YQyClD5UEc0ihAojM8WcmCsl780/pEqxrrsX
 uKWVi0TEo29NzEj8hsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 22:24:27 -0500, Andrew Stellman wrote:
> nvmet_bdev_execute_flush() returns success if the bdev doesn't have a
> write cache, skipping the call to nvmet_check_transfer_len(). In
> testing, the target returned 4 KiB of unexpected data to the host. Move
> the length check before the write cache check so the target rejects an
> invalid Flush regardless of whether the bdev has a write cache.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: check Flush data length before skipping write-through flush
      commit: 1a8e04f78021234d75d85f6688f96a1f0e74cf6b
--
Keith Busch <kbusch@kernel.org>


