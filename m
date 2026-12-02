Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224557;
	b=moEt8A9lA1GMnm4bJfb9TE0cx8yuKA/CwpdZO+T5RnZ1e33IvQZbV1BjzhDdEvwHBs86
	 fUWkJDoaCgOWSuQt0Dj5QrIriuUrNgoqEl/k0HT1He8ZTv7lKlWUd5K+kk47k+mhDciRY
	 +UpapXroWAiRRyLNfoUZZ06FXYtoZmjfQ4BWg4KbnzlqqfsuAX/VL7xZ4YhOzMpqP5qfU
	 1n3H/c0oDuYUc1e/TGQexQKcYYewVfssSgj+ZZB+Gtj+bhhjAn0jVimwIIBSnDd/3ozgl
	 bsbn1uksgG3il3CpiiWxm8PbLz4sv+F2NYHfhzFMEAVNsi6H2DCDGDqnw8pgXZ25B1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224557;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=jcSfgmWkG52j5SzWsBAm7wxU2wRrkjSvmw+p1W9atVU=;
	b=Y9ijKZhvuX2uo0I8rqR/sRf8QT/nRJ8iu73tfF4YFBTuzuh91YEf5bC8vBmS9CEOAcAH
	 dXXEb74Js5vGoTr0HDgLN0AwtZ5fn/xc6eDedWJ05bKPT07g8OvIWWUN+8bAqf/RQ55DQ
	 QXFsTzh6Tptq5u/iaugPgfR/kRUJd3Gxr/JBA7CSJJh8+QdTDKuXu5pWp9P8aRp8EiW2w
	 mxTxFIijn6gdrC5m3Nux9asoMui6WJJixpeSQ3hncgdvG8TEzzsaqpfs+H9h8GYb8ynY8
	 lsRt0fA3SpHmkRLnRMdOQ8aBmGx4NjVX14VTqorF714FMBCVzJDqOhOPpcwF68qHRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A80606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEf2517283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:15:56 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-7
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:15:56 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:51 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 30B3C2FE84E77;
	Wed,  2 Dec 2026 07:15:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        Luke Macken
	<luke@phorex.org>
CC: <linux-nvme@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130181315.1552287-1-luke@phorex.org>
References: <20261130181315.1552287-1-luke@phorex.org>
Subject: Re: [PATCH v2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 AM6B0
Message-ID: <179622453519.3405999.1728853102045167883.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:35 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX6SIZTOadbeSr
 um3Y/dEOJXFA5k0dIy0MAC1py2POf9kvMYHZmNn5nQ++OcFv7ICDAZtuWR8f+ZZVvI4tgCUER/3
 hXpBOUxkKM/ag2tHXxJ3fxV1LOhgYmM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX1rftiBDPxERb
 bfFitzrseqHGZ3MeeTsz5vkO5YYPsrLI6POuP6ZD6Df2SpFMaxkVvNvj+Fc//V1bAd8UOx5J5CL
 hhOvUqwDPbqwvqD7T1S0+7oT9ksB0ypAfeDfO7G6yBUfEGRjYSrHXzpFndKVz72SXiMeDIMYj97
 9My7sVwr2qcx+XkiqiXfXHxvhcKXKBRcfihNR/AboK7rKE3DUi0MIGyb2Xjfe6FlHdnyBOB5AHT
 QxxDuIPwX2qwIPsK51qSAvc/9Rc0Uzk0VCxj0/4evyWrY8YDoYXFLEeS+d3Ju4edSyJip8uQPdE
 iMZmOEha7/3JID41jVTO13Gsbf9xZYvjWQfjSqmH8XfmqPM5JEKUsTapH/9UpzU5KNOUVc0+Gpr
 xibpOeGqhYGCzrbkYQqLei//Vg6PJ4iRLeBT4m7OMxXXfNN1nT8JdP8ins91a+nSCbzS7nIR3I/
 thNhbRoUUNA0Mr2decw==
X-Proofpoint-GUID: qLwVeEYUJSissGRlaE8HVlvyQ1hXlXMh
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b10362c cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=a663Vskrfw-mP6g9EhIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: qLwVeEYUJSissGRlaE8HVlvyQ1hXlXMh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Mon, 30 Nov 2026 11:13:15 -0700, Luke Macken wrote:
> The UMIS AM6B0 accesses memory past the end of a PRP list that
> completely fills a 256 byte small pool block. When that block is the
> last one in its dmapool page, the access lands on the next page. If that
> page isn't mapped, no IOMMU fault is logged and my ThinkPad T14s Gen 7
> (arm-smmu-v3) hangs:
> 
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   rcu:  2-...0: (1 GPs behind) idle=e86c/1/0x4000000000000000 softirq=36187/36189 fqs=12506
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0
      commit: ddd65481541673361b23ea7efd7981f2f2242cd0
--
Keith Busch <kbusch@kernel.org>

