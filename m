Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267790;
	b=Fst6BHuSMMYkWCjn1HPb9G6musDRXJJFtzu63X6KdYIsCNzHnM0VaRX4CkuMsQGOOm6C
	 e7hIVEPVCyxq3/JOcGXo+qvl6tmzKjxrsTpcLR9jSzqBNZ4AvI+48mpVMxua3J6WDy/Du
	 8okTtehgUBrabClpGPRjBWCGmGt59qXEYFlYM+fVY9TPu6McUor9k5G0sV/Xd40bHf9ix
	 XkTzh8JSLToLjIiLTjZVTAKOjaYHaLNTZ6fxKsU75EZnWm1IpRucYZZveA3e7oNHu9yZ/
	 HwrooJj7XscLlQ/1BO5hqvI88VdJOOmrPetwQSQdIpqEhoATRpSSs4tQKe4y2OnsfBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=8Gr5kb5qu/OocUAbiSzhgB2aoaNBKcvzMgeHlx9xD0s=;
	b=J19OkwsvtywcGF5lWQqfrawnhCOdhSqRmex6pxEFGc+etDceQa5P8NihiKloVwAqE5qZ
	 RpawhoMkQz0YxV3TLGpXs3HWx8ujTfIvgqM+ABuLK+Wj7W3VsyOM0tUEDJfhLBvoZNEpc
	 TZx+Ike5uJ7CvkZ3qE5nELuCTD6COkH/WxzSOnF/y26wWDPR0RkpTng+Vv0BBNl9s8yW4
	 GGFtFeHW3MiEa6SqXMJ5tPJo8k9PhYBelclf8QaymUbVO0D7hhOvJyLqbY1VJCttyM9ra
	 kyUfDzw40k6MUurvsBwDvZ0zCoykNj+7f75oSkKcaDzFHT2l62ABGeUSgEmRKKXIo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DLHO6aya;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2891606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2891606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DLHO6aya
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAgGO008675
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=8Gr5kb5qu/OocUAbiSzhgB2aoaNBKcvzMgeHl
	x9xD0s=; b=DLHO6aya6rcYy5h/5gZG4u1MxDGgnV02VDPz6/ou0f8wZ3M6NW9z2
	w/IkZNVkoptie1gFND37wKSnxckfyIK0oXpvk0kb2Cx0OJ4470uAaoCMGSmPZ1xk
	+brFQlwqgnNw8tFaHMMnWk3yrrNMlhClv0pA61kZqK5ebK356l40Yg5ZY+ZGPeyj
	hQheZj4RgX5fCmdO2/LDIvm5o/rQCEp5Ay/DMtMNWEqdnoV3oo3UotonKYqgmyZ7
	1eV2rGVl2q3s9t4DO3+xO+UMjrccTphLQrCfOGrRDMo7j88dJYK2Gn+y0UIDEB4h
	ilSbOLxDY3nlzmnp8JI4aJM9A8qQT21wg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrshptn8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:08 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c085:208::7cb7)
 by mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:03:07 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 13C6730AB374B;
	Mon, 14 Dec 2026 08:43:55 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <shao.mingyin@zte.com.cn>
CC: <linux-kernel@vger.kernel.org>, <stable@kernel.org>
In-Reply-To: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
References: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
Subject: Re: [PATCH v2] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
Message-ID: <179726663507.2193180.1135295808165637501.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:43:55 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX0q6qCZUgU3BE
 j6kxRfc6qg7IsoNLKCcIwd66f106gDYtnatm/Owdah8y2i6+efgftJtK7ud8PuSTeGHDw7caz1J
 cQLnyCBd/IMwihey/PROqA2JGhcHG/bb5lrGFX2RS1H02O0Hs8SGgU5oGMQzW63gDtFISDu4+Gq
 S6MzLatKWAW1kbsKlJFWW+aVCtOwcYNpD8NZsXqEKxFMLXZV5NTHmA+rzGZT2xT5Rr5qi/nfgR7
 5P277Kk2CvkAXoOgI+rAboP5l+w2v3oCfELcmXoBprVDjb2KrIsrN9H3d4e8R7PyVoiRnxRrUDF
 M7E/QBcxdxQ6H9w1BOqzL9u0O5UBQ20v2GK+4/YhMIv6UMqy+F6F0DG7F/5iLa2rM/Nm8GmzU8J
 45AjQGsrJwRU/D13eI4BPqIOv8agMzvHLD3Vt7OEfbu9Sk+OPOsNM7cp5+MNE7J+oE1OLWQighf
 5QIvhi4R6icCzss7Tnw==
X-Authority-Analysis: v=2.4 cv=OesNnRTY c=1 sm=1 tr=0 ts=6b20214c cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=1tkRl6oKvzbnGjXUr7AA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX39tlNnDkaFRl
 WPwjy07sTc6SoGxlhPO34eiJKITpZqiLgkto/sNOQylOVTNnFSNRmcn+gh9J9cRHLJyRtaEMdSs
 jBqEB4USO1K0u+LlZwKpr7Yx6gVLxGQ=
X-Proofpoint-GUID: hs0wFPwjifAOmClGjdwkIh5Vh4aBlEg9
X-Proofpoint-ORIG-GUID: hs0wFPwjifAOmClGjdwkIh5Vh4aBlEg9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Sat, 12 Dec 2026 16:03:21 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> nvmet_lba_to_sect() shifts the host supplied LBA into a 512-byte sector
> without checking that the shift fits.  For a 4 KiB block size an LBA of
> 2^61 wraps to sector 0, and the read, write, discard, write zeroes, zone
> append and zone management handlers then operate on LBA 0 instead of
> rejecting the command; the block layer sees a valid bio and the command
> completes with NVME_SC_SUCCESS.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvmet: reject an overflowing SLBA in the bdev I/O commands
      commit: 58c6010493582146636235dc9c555798601f6ec2
--
Keith Busch <kbusch@kernel.org>


