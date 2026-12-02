Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224560;
	b=aykqpcE1zgZQvG5h8vaN2exPm6oJbpGmR2LIqa0afoj5XUYsDVJ7qjKNQvUirwTX/uj8
	 BzkXjUFZ7wVRooZbhcQaIPGVNVUTu4KkWUDpR4eHF9RssctV4RaSOdBdBg2XkC3NAPE6s
	 xzcdMXe7v63LML5sKbYTh8IldM4CNKmRzl64wUe+z+OtvQBtH/bJk2WpWF5uAqZKv6CCP
	 B/LRgsz95hKkCEl+YwvgAy7CRXuyTf9nWtUZe3L+kWxLmIegKjlkAqkYQ2ghHmOvheui6
	 t6lBRcN9uVnTbJhT1y61iTAo1/wdj3+iWCsVyvMsCvoBWJk3nj4KqBSp2qBM9f5uncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224560;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=bSFMc1TZrmMO8HVUSsOzhJxhDBbWv2Orwa55Csuupqg=;
	b=a2wcphjKrqsSYEQLO1WhwLCH4niIV9HstveyMp/qKthjZv/0oajkJ4KmnrVCo1nqPS4S
	 6DuB3YZr975ld7E7BHW/JhdqrNR6yoBl4SM0y+U/PMq6BB1ologSoT+WPJX7vGgl/mp2m
	 mDfnmXMCTQGgJ2WicVX1nnj6UqpWqE4e15y4mFzMDS4SXX3byXjgKD6ey+bvahmu9PPya
	 TqGf7k6sOwO3Y4eO4Dq3wnLx2jeLmhhusbZxNJi1+7pijvgeglFh5wIWe1PXUliBJ5oY/
	 BYCxhAvqxguDan21nmubqPzdXMN9kl9aHbgUB5rE8m7NUNLcDhVOQypRLq93j+Nh9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAD4606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAD4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEk2517283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:15:59 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:15:59 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 45E6E2FE84E86;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Artem Novak <artem122novak@gmail.com>
CC: <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261201090812.23236-1-artem122novak@gmail.com>
References: <20261201090812.23236-1-artem122novak@gmail.com>
Subject: Re: [PATCH] nvme-pci: add missing newline to pci-dmabuf.h
Message-ID: <179622453628.3405999.7374032602685160164.b4-ty@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX4YAQb/SclwUQ
 81Ejil9CGDuix+xRlpT15qLzdVmXlWlpGCDg57dTkIHheKiPmQyvzpwJmh5WGJ0SKm+FmgxLAho
 EMlRAuNFd5SrgE6Rq+BiTPfJRTy8vNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX2v/cqNa+q4Q+
 5/lObdJW/VgN+GdUL+5wV1pL07JtFQ67h4k6dWeN47wjAlhytpWcnnNiBh6ZY7u6xSS/lFiLs/s
 j+8dFwfCV8lxeRu8ldmBYaOQxEW7FXet2big7+LwMSzcCQ7xvyk4aIe3y0p2xgmMropabGJhm35
 wHhjWfi99sq6cRwj6A/SNFTqkDI9YeAxczrZybsfYNg/lR3uFQ0wo9I5vDSBCu07gtHJ4VwK8tx
 4evyW/ZLGZu3BCEEF2v1j/AHAJQ5Zi1YAic4UqLzLpaFuCRQxBbOIBl0UWWSHZtMgWmW1QaDS29
 qEi3dJfpnCITBZVYOn4Yr4IDaOnaARmQjs2Qp9obQG+xvk8sN+cFEeKvQNIRznoAuqZ8K0rvreg
 EXipIR52rVQlMUzZ93sFlRF46qW8lYz1QrcQD0DZj0CswV9F3hX32b35pW0+z3ZziwPs5TpQwjY
 w13odkBPhowkCMQRSSQ==
X-Proofpoint-GUID: BGFcukeenfHzDdEwWNVW4oLDltUvf-Uz
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b10362f cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=FDji5kylWK5x1L_wP0YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: BGFcukeenfHzDdEwWNVW4oLDltUvf-Uz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Tue, 1 Dec 2026 03:08:12 -0600, Artem Novak wrote:
> Ensure the header file ends with a newline, as required by
> the kernel's source code formatting conventions.
> 
> 

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add missing newline to pci-dmabuf.h
      commit: 1e59cd871761d0ae3fe2356a59a9bac75984bb5c
--
Keith Busch <kbusch@kernel.org>

