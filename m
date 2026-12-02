Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224558;
	b=c/oesowxUCYT7CswP2mpkamh390xCM5wkdSKfBnB9Kle7vgo0SxQFmxaAO99XFNVJexc
	 s0X9qPGJ7flKA2ZxdETJoUaqQj2DRQ5+uROOoBY7DX+OsxypngCiGvIYz7SmvDel43RyT
	 UtvQIGsaa0Lyzj8gFHZ0DYS5jnVI5sDHyTN8rNhasvzxruKvC5nps+RkL3ek+VHbqz5Oy
	 NYBR+0xlhtbqZinNEOxwoLVi1V76lut/paeXaA3/5ca2tSeoxnrzcPh+lO90rsHv6F8b7
	 pNWro1p1MdNNWT/qMPSvFp3E6Bv2c8qEG2J3sIpKIXBDn3noK00pwEmbLFXvQixs2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224558;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=xFJWjmv2BdBsnVr2KnOJKH6vdvjUcQR+nEcBOyNBGo8=;
	b=O8M2HObEF+6byKqQ0gpomCPt6ilg+CLAkD/B0qZEV0/GXvaQcz09NJorLWt3cwaLRFGP
	 hfZ4klCGV6+eClIOR0FRj5WU6CMOaS6zdkvpbck6ihOjtSY1kRWWTUS/NYI2paW++6LZI
	 lO8u96R78LHlLJvCSrBvZQ/MG4gH95/xdOGU5rSoGbCXjZ7/ECRWOy1+DkNO/uhqq6Yx7
	 CdQV6MsQhZMRipBHaGzDxNWs67DVugdLXU0Xo1Gc1To0jDjy7pEWtzS8wNYEIVGXpHuga
	 kFdbfQeexhKjC1SFs36obslzkwnBuoMymADqp4+O4eJ7qZxFUfFZBZkRu9PXFk0SOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DFC606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DFC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEh2517283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:15:57 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:15:57 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 7B8C52FE84E79;
	Wed,  2 Dec 2026 07:15:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Pavel Begunkov <asml.silence@gmail.com>,
        Bilal
 Hashim <AeeSec@126.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <179610715173.42980.4278125034253504647@126.com>
References: <179610715173.42980.4278125034253504647@126.com>
Subject: Re: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
Message-ID: <179622453550.3405999.12281382687707830304.b4-ty@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX8V1w3SFGCr+d
 Yf5yR7o3SFtJ3KByNgQqt3b8R/ep3k6IZgcenjwxFZwa+nNJKIcQOuEGTcHL6Nx/92M92DgGlsW
 8NAdlBwbAWnP9hDlRGcGU1GRh1EHiSA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX7X2DpgCRBi9+
 QX7iqEgQ4kENq0QWl+6MJpiA8KxNGUfzczcuurdvuim7GWnwNyXJgrQg4LzXE19WejHja58eyEd
 w5tI2SWcur2vSvvIpHWzc/60oiDusESXrU6iUeUmz9K7d7vmY5p0r8JqCRVKW3I/qX5JWHw6I6q
 XpiXlfidMw7kUAJiwpKh49csAPCv07fvUJwC/7/4m4N6BJpMU1tAeYTjryM/Sx4GcRK4kbEIFAM
 jKON/XXnjpHjEkAgZkj7Cap8FmJd3HGjkr2/FB/VNPA2jdi53MccyQzFLSh3htb3wiQpM/byx+d
 oAxtNZWIfTqRvOPJFEbJp7KHRA32RgkwAKu7AEje2L1EaDl4lbboM1ldioeE/GLDx7NMIdMtuDs
 78f+kwmJrcJc2rn2FbwJExr4Zwo55OyKcoy973UyyI6ennuphPHW0nuX5+rxJgYmPnUkuAWLk3Q
 /up6hzy/W+GK/Qt1fGQ==
X-Proofpoint-GUID: Xf9RL8dolAYQ5-ZSPoEwIzR7hXGbbMbL
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b10362d cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=TouHSowBs2959zuVbusA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Xf9RL8dolAYQ5-ZSPoEwIzR7hXGbbMbL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Tue, 01 Dec 2026 14:39:11 +0800, Bilal Hashim wrote:
> In nvme_dma_buf_io_map():
> 
> 1. ctx->dmabuf->size (size_t) is divided by NVME_CTRL_PAGE_SIZE and
>    stored into a 32-bit unsigned nr_entries without checking for zero or
>    overflow, and nvme_rq_setup_dmabuf_map() indexes the buffer via the
>    32-bit bio->bi_iter.bi_offset. Reject empty dma-bufs or dma-bufs
>    larger than UINT_MAX.
> 2. When populating map->dma_list[] from the scatter-gather table, there
>    is no bounds check against nr_entries. If the sg_table total DMA
>    length exceeds nr_entries * NVME_CTRL_PAGE_SIZE, map->dma_list[i++]
>    overflows the allocated buffer. Conversely, if the sg_table total DMA
>    length is smaller than nr_entries * NVME_CTRL_PAGE_SIZE, trailing
>    entries in map->dma_list[] remain uninitialized (kvmalloc_flex() does
>    not zero-initialize) and could be programmed as arbitrary NVMe DMA
>    addresses.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: validate dmabuf size and sg_table bounds in nvme_dma_buf_io_map()
      commit: 1ff946ecf80bcbc929ba5f80812b1f4646cf19c7
--
Keith Busch <kbusch@kernel.org>

