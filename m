Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267003;
	b=rIQDkEMZMdXDUZLhX/U5rBEe4MctrtX3D5J4VmKGp4pRKHIFRVvIu+R3FZtDKXKm6djF
	 sZnbhFaXBYuvGsqPNV9dVOPQRL6/aku/W+KKBg+zLoG/8uQZR5BG88sWhvPpqvOwfzoib
	 h2NNI1gHnQjn9UtOHpHNlrgd3yl6KwmKjmhYLv09JLM9jCEiNEOUQLljRBb6vWUFYGUaF
	 /IE+HzcBI/Yfd1bjo+gsmPsc4hJDRLO2Q7GvsZLL+1bB7Socruw6aAUEAiBQeZ55/QrXN
	 +D+RxXNg0Ko7eJJ61LCV2WJRdf7C7r4f6tkKkLDh3N3lgb60DHB32BD/iS28oiSHHBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=SXYnDomoMZh5REn8wN/zqIxXXjtMaUguwq1ZiAMuYkk=;
	b=odeLOUbD1oc6CtwqgQemSzpfOUIOaja3SRZlXPPstLEy6pioK/tFloT+/ny+Gd/Wiveu
	 7Jozdz1dM+NY1Vj0o0QwfrdejEHvIYcD49kDw+jeM3KHVQlsC1E8m3jn4uk5MrtVW3cF3
	 Zq9+sioK3wKqKLbx1+8+GALXRVJqqiEf1V82M4OWQobKC5MtAAMizTttpiWkYztqajWUY
	 /y8BbNSquqAzalcNrso/qM/QGM0BHs2ePj1FYrIHKgN56ANvadQepLZP2J61aD8Ql7QRv
	 7T+VNmCFygpjtvCuGeveDkaUQLb6kkCOQ+KQmckZ7skdkOPcDZUe293yn61D3ARZ3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MUORseVI;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B1A606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B1A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MUORseVI
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9xB41287617
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:50:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SXYnDomoMZh5REn8wN/zqIxXXjtMaUguwq1Zi
	AMuYkk=; b=MUORseVI8XlvJEZFkRuoMezAOApC1RPPFfzMMyat0OaeifmippzHe
	btupDsH9iXM6L+ZnAadUqWTnceMBgKAiXkWrL2FG1U3p/IaXUrHSJLnhEqnFfrhz
	kvPgqQeFJFd5wPcrrNWiWK48Hi2mLHwdgIWWhwAs57+FFHiB61dkCoN68JNrAw6b
	KH6Fv2jspJKW9sKUp/DgFBeU0ZVRYJUEOdsvYhdNRyBUuVwSp/yl5wDjs28idUTZ
	/m/w+Vk468NZyrSSFfM9nFQYqEo50uMB4Ny+z5BmXgj7l0gaXQrbQjuUsU4ILX4W
	9kHIERQ/sXM4lbRfPE/xLPEq0E15DUWmg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh6ekhqy0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:50:02 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:50:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 227FF30AA4A9F;
	Mon, 14 Dec 2026 08:33:46 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Weidong Wang <weidongw@illinois.edu>
CC: Jens Axboe <axboe@kernel.dk>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
References: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
Subject: Re: [PATCH] nvmet: read the subsystem pointer before dropping
 nvmet_config_sem
Message-ID: <179726602613.2108814.12975741725909121615.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:46 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX9iZoVeWdKV3G
 zp06CodEKPxwmWeK0m7U82NhdzIwYvCRDvN5BoE+Pm+XDYerCvxaQAjGlOBqRoMG0ltwP387w9N
 jHCAcGGbqZLo3LsZP4sf7khoL9BPFq4=
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b201e3a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=FZkZM2evt9gJDU4wo3UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: MotC06XzJeB1GvbGnBTuuQ2ai-3qzHVM
X-Proofpoint-ORIG-GUID: MotC06XzJeB1GvbGnBTuuQ2ai-3qzHVM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXziw5egcsNL+b
 6mcbKuYUqpubkfjDin+eHZBRUQJWUjn9MpuMHtgnCNGjViyG3O6msVzosccJOzp6ayQge8ye8pm
 thrT0ofDi06+XjrjTot2iKcW3DBcOTPx6FRLBuX9zqbJYwm+nx7I8wIp8Me7FIKpqbBpS4nvImO
 jyL4sxaEYdQFGScaokWUg300iJ+MxxCuK2Q6StC28EacJPPZRiV3sl0jwb24gJJYA683hANQiTg
 XCJlCnftDYb2E3NG9tQTE3HNeuFFNf5QYZolE0ofqt69zznh/cxZgnpceEN2EEzoAfgdcsIpPMF
 KFjATEuocqbFst4X4EjQSe2YOIr7/pkIJCx0qEnqUbRu9oT27BnhftCe+DHHUMiUq5Tx3G5sz8K
 xLjMMa1Qv30bqtgklFvQjmICVQ814e08wQy+LWtf5csXEEj3qYSnesJo4/brqYSVkS/7BBC3ZSG
 Ls6cacg0hB2xElGcuHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Thu, 10 Dec 2026 19:17:53 -0600, Weidong Wang wrote:
> nvmet_find_get_subsys() takes a reference on the subsystem, drops
> nvmet_config_sem and then returns p->subsys, which reads the
> nvmet_subsys_link again. nvmet_port_subsys_drop_link() can free that
> link as soon as the semaphore is released, so a host connect racing
> with removal of the port's subsystem link reads freed memory. Save the
> pointer while the semaphore is held.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: read the subsystem pointer before dropping nvmet_config_sem
      commit: 7adefb8156e8e3879e868c6c320070fd01c1fe50
--
Keith Busch <kbusch@kernel.org>


