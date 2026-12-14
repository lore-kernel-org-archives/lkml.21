Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269349;
	b=Mvbg9ZHgclYizpl1WxlWowLx73ET4pHm3np+A8Z+3d2rIlmOSYd0XwvdzQ1B3kwt/sEL
	 ya5SFor6LkXsvQ1K4/j406Bwy5toGo4BHTG+8MlsvGqnJarQ0M7uykCMZ0q91Z+3ML/W/
	 FTxov75Nlj0CoZNk1YbybTAGi8RtqBdNOle4R8bnYce/N5TbnG2B9GIWcbtAHBM3BIqAX
	 h3kaJBg/ivCgfD+/MumrEzpRpwiTLmd/MFd14xXqFmbu5Xv0a01jE9x6BQlsXl/w7QFkW
	 RvuBDr2UEp7DC3IB/fbLKUaUJiiE6gbjAMfuvKoRQL81kLTyPDaWNzVI+fDEpHCFlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=lyvVJXSjPOpnWFZKEHuz+cpXLjmhznvA8lU3quYUhTg=;
	b=avh6HEmDaCF97y+QT+beF6miIC3VI7IAYwqKSJX5XBs7VyjGVawy4Lua3Y/y7k+dMIyY
	 WtQ0K/jsuO3MaL6qIi1SQ0x7fwv6Z4qbw0RFt3CP2GZM2bQeAAq4aFqgxGbhWUiFNL3sN
	 w4sSi/koPT7d3sBIjKC+QF/fMaHfrR2uKe+HWhBdfoJ0ZURy/DJpRXXzZZyigujkgOIj2
	 AcXrszp+lB7FsqR1OOyryahMsKfTBP3I62zbJgTQ0R2gWoddCYCA59rnl2Z811Ois+jAK
	 2iqfWmmvkMvptDh1fXkBuIOxkwfmGjaCNNmDdobcT1N5dP5d8dVui1LIu0gT1XAsDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Y5VP/HR+";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCEA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Y5VP/HR+
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAM6A939184
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:29:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=lyvVJXSjPOpnWFZKEHuz+cpXLjmhznvA8lU3q
	uYUhTg=; b=Y5VP/HR+qShB0baozMiIltEWrb9kOGmf6rZBaueRXUk6DxAJM6aFz
	rmYebsiGhfMQTXWKMkUtuVEG3I7kfNJ4DwYcS5UteMxYSDN8vBj3UCcjhd/ja2BN
	79y695QYiUJot2lefszfHanCYz9xKhHp54jbz4Sgg+NZ/ijRdO63MAzodPTTWVrs
	FQJSROWa1hyIDsD+WGDm7JNZ2vFa+vBPtxK1WhCHQUB7Su+8K3qZfJB+h/rkrDf8
	+RGWSeuG/xqJ53PoiPs97+PILklwwjCpc7N31LIbXvxRmnsB5uhfo198R8OjD+Hx
	NBWYc2fIWqFYqoSKS46LKufdYRVBG2yng==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jjd3ak4kf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:29:07 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:29:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 6333330AA4A9B;
	Mon, 14 Dec 2026 08:33:45 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Bin Luo <luob87709@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261211035746.500-1-luob87709@gmail.com>
References: <20261211035746.500-1-luob87709@gmail.com>
Subject: Re: [PATCH v4] nvmet: fix passthru reference lifecycle and locking
 races
Message-ID: <179726602503.2108814.10396548205087064785.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:45 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX/AWfZNSv3OGb
 BbvIAN3WLTYAd35SKjHnaG9V1d89VsbwrVQHbi8T6bNUWHOQRssZGRxMC5M8N/l35Lwm4REn5QT
 hHom4Fh2YrJrT32M1xeS8izh62G1fl/zwy4go88lqM6at9M5yE0awVkchDKNUmFtCkOlPChocDP
 zXi+51Zl3zEXt8dsxzwOeybsTo8BisOsM7a5vqfEvBIeYP9AewBmfyQo3rw0Z7XhcpxkQkZOEF0
 +mkiJCj6GKaFDT1h/JtaGcBYryhNaE2ju0ByTpQ4Y1UGJsOL/gAE4AseL7/wrSZMPnEjOSEXOyC
 Do/UZE6gr09fgTELS4jqpchqU5z5AETNxFnu3GqKDFEJftCoa59GT3UxY+VvlilkqWgUtYIRH8C
 tnUpWLyUz5iztm8WWmiXu+xV0Mz82Q6cz8yZFT2Vrjyth+j4ndw+PznfyIAvQequKzDnAdzMOk0
 3VwU3DkNUtCl8pBl3Pw==
X-Authority-Analysis: v=2.4 cv=DL8acCNb c=1 sm=1 tr=0 ts=6b202763 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=GhtkEJ9Mwr5xl_8FPrIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 8BjKf6GeYs9spl8kY_TQy8h4HMnRfgEE
X-Proofpoint-ORIG-GUID: 8BjKf6GeYs9spl8kY_TQy8h4HMnRfgEE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX67G3ziCWeIeS
 eETtik0mVDkr2GUfqulpmqEvy8SYBwOtCNIzn+VkJUpbiwa6MVf3M0CYfQbhSIboBW89uFE6Iaq
 2uoIHN0kfn3Z0k/tydzXdWuGBHXvRyg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 11:57:46 +0800, Bin Luo wrote:
> Commit 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> introduced a percpu_ref and NVMET_PASSTHRU_ENABLED flag to drain in-flight
> passthru I/Os during disable, but left three lifecycle and locking races:
> 
> 1. nvmet_get_passthru_ref() is deferred until req->execute runs in
>    nvmet_passthru_execute_cmd() or nvmet_passthru_set_host_behaviour(),
>    after nvmet_req_init() has already returned. If passthru is disabled
>    and re-enabled while a parsed request is still queued,
>    nvmet_passthru_ctrl_enable() calls percpu_ref_init(&passthru->ref)
>    before initializing passthru->ctrl, nvme_get_ctrl(), __module_get(),
>    or setting NVMET_PASSTHRU_ENABLED. A concurrent percpu_ref_tryget_live()
>    both violates the percpu_ref init/exit contract and can succeed while
>    passthru->ctrl is still NULL, leading to a NULL pointer dereference on
>    ctrl->admin_q.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: fix passthru reference lifecycle and locking races
      commit: d8a7d3ec4eee4c555bfe1e77802ad3ec6196f6dd
--
Keith Busch <kbusch@kernel.org>


