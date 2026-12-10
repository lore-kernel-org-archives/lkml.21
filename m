Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917203;
	b=qNE7/tobLV/PD+DLhp3Ll5IrH92h1gQNaEFctoOMUHr5TrmdcYAcNXUYg9xcJ6ISztpy
	 NbRk7oPXL4KpoiyElxpZA5OBDug4Wd2zCIOg7sZ/J5x1msZdTRbYJB3Z0M3ALKzwcmElE
	 QZZENdEeGjtoEV8mmFOGYu5qqYNct4AINMtdepWvUtVxfixEGuW0yh+2McraPid0suXUT
	 tcGPjx0kjNpM+nRHVOLx3cCuMow3+Llgx0WXdr2N9DVrVziOIIwSyxNAFQkZqXhUYt1Pb
	 KG1ih7zdMQHtCkz+yWZc26euP7hxprzMfmpAT8NLMdRVH9EhlXskfLkMJm6YqVWE1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=3EvWFcDeypqc2hNlrE5MmMDjjamlTekfPGpWE43QuSs=;
	b=ZyuT/g1zm2NGT8jU9WCwCgQhtRFa8sx5HsTeUoytL54dWf9ftR65GFYSW5jWa2MQ2GqX
	 2q0PaesVff5obrbPQcg9jn9wbpsV+dC3MT7oMk9GwcVtKBEUjMEq7ENCvz6bYUnNtZC0o
	 u6pMXtRjdWUlnxMSYY28lJoCfrUhjOcn5HxcTgD/wBc0iNqZ2wEN7DA1VuMEY/nPtd7J5
	 duT2X2LLEb1sGHE3F+/52AqsoRaZy4POTZOdspzY7nU7TqN8eEKMrp2A+RqxsPf0hp4Wt
	 Z3zBmK+NBAIrw9zXAfriZkdWj/9QEfBGaNcETlumoKGq6/5wBsO93F+2NJr9f0sGp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BtAY0ID6;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDC4606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BtAY0ID6
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7rk8Y4179860
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:40:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=3EvWFcDeypqc2hNlrE5MmMDjjamlTekfPGpWE
	43QuSs=; b=BtAY0ID6f10fENje0U280BeqE7RSdFc5xAyWTqfWuMuZoNBJ+k1py
	Pjl4qv9/qKtiZaj0aQTOrsW+wQmsnp1zbWG70E9qbe/Vld5I2w5YmgzbmTyBKWF/
	al+XkflGglkm7HCUC8r+dRbB7uiMZRHcHssNHZXGOxaWq533FA8XumRHcSyr+kne
	1LjSXfyOLjkwnJrZbqCPlcNxwhmuefca6bp7SO0/CY8K3TKYy5iqr9DzKzBZgBd9
	HoGGZ7QeIhl8pmPKXT7Ag4ERWp2SElCfFAP2oxRww8J7E4ExS23vjjMRkZKl5lXD
	sKuTZJMXXA+MOWcF0/mVe12eZ2XltOX3Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr37296j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:40:01 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:40:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CCAEB3078B592;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        Li Youhong <dayou5941@163.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Li
 Youhong <liyouhong@kylinos.cn>
In-Reply-To: <20261207094206.3060084-1-dayou5941@163.com>
References: <20261207094206.3060084-1-dayou5941@163.com>
Subject: Re: [PATCH v2] nvme: round physical block size down to a power of
 two
Message-ID: <179691719783.2441095.1093033024903587008.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:39:57 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX8IDMtRHD63ix
 W8HaoXF+YY4e6XfD6smHpuKsFg2XkJwLwBJ+hiu6uVV3thGYcJ0A+Yld1RKFbS4SfoI9GnqaA+q
 M9NxNuep7U2/oJoM2iNE46KYeiT9TkdodcJHrOejoLBBwHoz3XtkkZNpx1urTWrPJrfvtpLbNz0
 v0zEaol4fl3ubR72bBiMtIr6WgO5VfljFQn8L0y21X8eLlttT4JyDOuni7Cn1CA52bNEHu4qx2u
 88R0Fv7MyUh2BbihoNuiLdHmqqi9Uz9O0JJvRPE1e6iDVKrsZ/JHYuYJ4XdjbRXcL73TPVKVoo3
 7VQ7Cqhby0CD7bhw9/GVTXoFPx2qWxU9AB1xaQ6B2AS+lkhkl6bbn64oyWoFZcE9T7UPRTG9T3p
 5sx/AXS6REqB/yqGsVg9o0GRwiPQiJkhDj7b7v6SxpNxvriGzUEHOVvcBZtvW1JeMp2vJYAxHPv
 6Fj+/gxrxjYef1QTP9g==
X-Proofpoint-GUID: 0MAG4QWwCMFdL9UdAtEmoKxJs7rGWTlk
X-Proofpoint-ORIG-GUID: 0MAG4QWwCMFdL9UdAtEmoKxJs7rGWTlk
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1ac7d1 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=2ASepObq-0otufXe:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=ITt0sXajbyq42NLgGFYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX1Z9LfNCUu5KS
 4LCeN84PHsGoVINm8ZJu8c0vSUMaijWMfUf4U93zHwoeFOxyKQQa3IBW6fKrObjusWnXJtjm99v
 iQdBz+8GX6OOHGqITti/yKPzCB9h0+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Mon, 7 Dec 2026 17:42:06 +0800, Li Youhong wrote:
> NPWG is a preferred write granularity and is not required to produce a
> power-of-two byte size. Combined with Atomic Write Unit Power Fail,
> nvme_update_disk_info() can therefore set physical_block_size to a
> non-power-of-two value such as 1536 when LBA size is 512, NPWG is 2
> (3 LBAs) and the atomic unit is larger.
> 
> The block layer assumes physical_block_size is a power of two: stacking
> checks use bitmask arithmetic, and blk_validate_limits() rejects other
> values since commit 1da67b5b1754 ("block: Enforce power-of-2 physical
> block size").
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: round physical block size down to a power of two
      commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b
--
Keith Busch <kbusch@kernel.org>


