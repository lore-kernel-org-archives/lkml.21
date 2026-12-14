Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267039;
	b=ymX6pElIv+orollfy2wPZA3x0Kt6hG2HFTy/Q307TrmRIXerJanfL5UFqApyh+x+6HuC
	 7jNeOGRjOWuTKLspDPjCP6syr5vuGSXMB6UDynaomiTWZs4+pgsdaPYT/c2yNVheugyy9
	 oj745S53W6QikRoLx3FcJ4NSQkCsCa+3sCLMd3XYhdHVRgi7Nm7RPredMU1v/4B0ORXef
	 f4vnXm7a1RCG4nPIMXDgvLhBi6TLYevxtulUYuo7mmepzzeYsKR7cU8MRe/s88d1MV8KD
	 H1MafOxd1EJLe+P5gglvRwKhjHKVtr2Bgpm+pJ4zH5CJyYQzqgjpPL5Zi8PmeVyX1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=ttfDwUC5CQfBoMz00bGZgHqz/n3kDIqOPFeQj7xpSzk=;
	b=OJ8AcKhnxndnWUQC7LrFfXTY3VkU452wM1tMwHWiRNz4iCH/UMP352WE8Cc6XzKwjNmf
	 KDKSNMeHQv8jWbXgmzDS6vIcIyKxJ+WEGGrExarPRHHPUdPXIRD1EVd5I/XpIChDt/Q8j
	 CUu7Zfb4bR0Uo2Qsj9zmcLS2rM+ZBKgHoITx5vbczSNt4TUk1N+lml0UHYOKJCuZ8mux8
	 l7W+OhJ1kxS/1EphpXHz5OPLQyWmy4CM05DPuVni/HXK3q474mhgBNTmzRwjdcMSrRBkx
	 OHXalzK9++I7oOABArr4w+NiqEHv8HgDGC4SjRSI+wghh/DENo5RqFaUNggkZsrbXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=fTpxBx5i;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44B8606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44B8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=fTpxBx5i
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA3bj1287802
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:50:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ttfDwUC5CQfBoMz00bGZgHqz/n3kDIqOPFeQj
	7xpSzk=; b=fTpxBx5ifm1hwXZaX19z74EaQVNAJxN5V/pToNK2rPIv/OkPU6rPT
	ZPC9nzsr7o2QVyGQ5ABb8sp4n/N+L+WKiup6HCRRcVJ0nsv3Gcvp5nc+Hxb9PaRS
	Y4c/CrW43Pkojh5iltAXzUb9V7OdhehBsXSnYBlEzgfNhe1n8gGnuFhBjwh/HBdy
	iES6EaLEWL6rNNiSobPOFh0VBC0nGQZJLsQUv1IV2j3GtmQdlax4/pMW3UuQAKUb
	3B4C3F2+4HQ5SLzlgW57BS8y7fNA20FCzcVTWyeqGMnlxtUxjIy5rYnrrw+g292H
	AmpBCWfyKGxYNxjhVvS1KCrrFW0ZknE4w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh6ekhr15-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:50:38 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:50:27 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 06D0130AA4AB1;
	Mon, 14 Dec 2026 08:33:49 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew
 Stellman <bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032432.8938-1-bugs@stellman-greene.com>
References: <20261212032432.8938-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: require authentication before property get
Message-ID: <179726602902.2108814.9873354918319387292.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:49 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX2Vgkzwx/0ERb
 /1470slQ6iWR2swvQ9z04FP5czjxLNjNOBqZbcprEZSkwFChW9ky6URO7tfFEr1X359qI5pp8pk
 pW/hQn2GUVx6/p9T7vQeyZpV/6+KZXQ=
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b201e5e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=XoRy1S1M-DD-4sRHNmgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: tfXroCEvhMvBbce2dKMZJr0zC-p_bJZ3
X-Proofpoint-ORIG-GUID: tfXroCEvhMvBbce2dKMZJr0zC-p_bJZ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX8I8agK9WztSq
 ZxMXGNpKiXlvjE8ojw2wWSaxURXSenjNtlhKNC/9epKPkAjwOCGuKl4BybaONGW9+aUzLqmcLnT
 eK4zvNV4W7n9P5xHCJyhdUb/CljnNFs/UThlqvjdget2xmwuvzLLUZra7aTNbUn3C9IAyc3/93n
 XG0uj3ibekL807ejkp1jdD+F6o/0bPyRS0waZCZT51JrzK0YQnprYBaWs8tvuAZxrLUZ29gUqK9
 neJg4EhnMyDEZgBA7Z70loH8V1a66vbI2/mu+s95ldA5My97/7d/LrdnJ+ryLVKyVHXrWGu6yRP
 9Bkb2Bobd3JCvDdW4CIhzl/DQMrLN9GpoAHQUe5xRHGNRKOBQB96hSayHHN0aFXQ/0xoolFcsgT
 OO8qIFwKRXztzdfuFMEAxF9doLZVt0HUmvwd4HbF0WgWF398H565x17LoPajc6XWiGHr3xY5eTd
 PDB45PoOjJIxy9dnr9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 22:24:32 -0500, Andrew Stellman wrote:
> nvmet_execute_prop_set() checks whether the admin queue has
> authenticated, but nvmet_execute_prop_get() doesn't. In testing, a host
> was able to read CAP on a controller that required authentication
> without authenticating first. Add the same authentication check to
> nvmet_execute_prop_get().
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: require authentication before property get
      commit: 2164126fc569a1e2439e136abd73d329fd35002b
--
Keith Busch <kbusch@kernel.org>


