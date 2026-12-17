Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522649;
	b=Bt64cpidce5ivu/Rkg4wRkmy6tTKm8XOLPrPi/2yFUv3V/h/t+TJEh8fxFuzYihmASLN
	 W6MWrs8015d5y32urKc+/aW7ZlAtEQt+zw+ugBBUlwAF2/9FqifL52RNYtNwiYxFX1uoY
	 50QKcEm5LZuTe/D59S/Ss7CF7EQ/ca58PM90sTp5cxsiJv43EKXcYusDn40wGB6DDw6m4
	 yLXlQOmXBnaDDQDNQQJeEoNRHSE579mG1W1m4eV+dNfk8XWwgPc1Hh50mfs8RFop9v6sC
	 jVP165p998M44fjZjiIvyoEn7oPCZII/5L+O7mR+bzvtqHnzhT5ogOVS1xIBW07e/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY4rtKGI=;
	b=pbQuZ5Ehx2jkQBlegwWc7BbyBFnnbOfSfCVyH8fyAzk3ekoEp8ARV/jeUrfz16ahvJnI
	 zlT87KqmAkFQZMODHxjljdotbPTZvJRCcf89Dm3y+1Sss7cAsP0P87hoYS0DGIklKckdL
	 Wb3ZJNwTUdIComPCv7ahVfJOkftFTV/9vT0k26b+hAVBWvFY6Uf+MsOb0LzbkABc+x5Fs
	 JbphGur1mIwrh/jXZbKSHU4VoGXoriG/bu2OB6NWKnOWycLJ8MPgrrG+tbwmoFUE9d93w
	 I+SjO3QImkYoZbxFTBYL3KQkF1bXbHlsJcB6eNmi1EduYzitq0Qdx9ALCy1YodBPYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l4WKTqB1;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E134606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E134606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l4WKTqB1
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9MN23341538
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:50:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY
	4rtKGI=; b=l4WKTqB15h55QqPV7Dd9oHCE6EwaWh3lMC6CIS5+tRa7c+pJge9Y4
	RhxTOPEpR8snZ4tHQ4Qapk6Ve8jMgfMf/QfOVfIjx4Y2LREkDE8r7DzlQiNaT4CP
	7MXJ8roxZL+6+717aRRV7laSHXH7pCUebrrbV4u6xA9j5US+22mRKwkJn9B10ne8
	ENEwHFhFzUt9m98za7I97cqP40TG9gTyH46rdWlCcyRXTKcn1i6d7WhCVE9qWtR0
	8aSTFZcT9HOuB0lOeKu6+p3NnDrXuN1MUc1OEFgPJvEwQ90V1AqP2luw81Lv+lbm
	/Ydmbv6Ub+HSgg2VujyOZykofG+v6Wbhg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83kwux-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:50:47 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c08b:7f::3696) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 85A8330D6EDD3;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <hch@lst.de>, <shao.mingyin@zte.com.cn>
CC: <axboe@kernel.dk>, <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
References: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
Subject: Re: [PATCH v2 0/2] nvme: ZNS append limit and FDP feature decoding
Message-ID: <179752264453.3006236.161924078110868245.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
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
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b2404d7 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=1ac-sG6AmqdW19GXgkcA:9 a=QEXdDO2ut3YA:10
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-ORIG-GUID: 25T4trd4tXRfqkbm5Mnwb4NWznvT1DCB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX1x0J4AvwEL9T
 lxSXsM6Q5SETnHIuWcxk0onm/H6NImabARM9/wSS+qz9s0rpjKPyQgGPIka6fcvuRYF20L2AAIc
 lHp2ymeOnxCCUl/5uPSyrubxDssrkoa/9gxhrcSBeKqZlAfnn6DHuHoosIkZwjEIBIKr1pqr123
 VtNV1gxajezIXk2/x2pV5eDKreCvvihOvwEIbqqFATEC0fVibbvyj/RzRKioKwbL4Hk4iSZc8Vf
 +H6CYfu7ryVrlEd3NtBsZlt5Fjakxav0gQPhKdgMhKxPKHryWtYKSfChgmOVhnMEiWpESv34D/J
 0xEQIZsrj6I3R93K2ggE/RU51pqKRSHEwtnixKlg4q+FEnUM28N2e7Q69bI3/ZAJ7EabPxllX35
 hhCwC6s15uQBvq9Oee82QNx6pwGqVmda4cNWMFofVxueXSFoXdgjUlclq8jZWrAtQYIVHRTCNFm
 08Rq8xP1yY2z793BeAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX4wbSykA9n0g+
 3I4Wi3r8bu+0mFkaiNOzCHOkubEe/eKiL6uR+87cNbFI/c1xYJKut+Un5Nui8DDuGu+Gp4Q8KdJ
 gJ/1iA2zzWzbFJa1NnO2xuwpHnhhwgA=
X-Proofpoint-GUID: 25T4trd4tXRfqkbm5Mnwb4NWznvT1DCB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

On Sun, 22 Nov 2026 22:48:29 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> Two fixes from the [PATCH 0/5] nvme series posted on November 15 are
> resent as a second revision.  The other members of that series are
> settled: 3/5 "nvmet: validate the LBA format count of a passthrough
> namespace" was applied as e52b8562e2ad, 5/5 "nvme: bound the reservation
> report retry loop" as b80093c7d0aa, and 2/5 "nvme: map passthrough data
> when the length is nonzero" is withdrawn, because reusing a command
> structure for a no-data command regressed from success to EFAULT.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvme: zns: reject an out-of-range zone append size limit
      commit: 41a438fa984676871f70ddf1c68a1a455cf95758
[2/2] nvme: decode the FDP Get Features result as a dword
      commit: d1c259851eed852156fdae285e9157f0e9ac8148
--
Keith Busch <kbusch@kernel.org>


