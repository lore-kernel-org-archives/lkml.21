Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266045;
	b=tJrpogrjHT7p80mUOmjJ0Xzl8lsxB8DYR5VBqvoOhNZN5OcAsTK41hjduawM81IPOC09
	 DacZOgWy9o8ZGVwV23sOo9eXnm72H49O/8AWbAbV25qfRcuakTVGzSIWceefgh3W1MUwW
	 KKuXWdtpsvRMSyPVyRi7t+qhDaKAtAOVBriC1t4sW2S1aWpkFiCShpaOlJRTkZbFxYlLD
	 i995ybA8OHpCQNJgqY+f5XQTEe9TdVbUipMXUmh5BQIy7EAM5pNkv5wzeYg/92Z0wGZPf
	 P8rSmArNoTF8Yd6mlsmGR0RkTihC/ytenyw+OHw5P+QvxMqzxkLROVZKBQAv4vgUQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=tMo2iyzxrrJZeqsMbAm1XcgTN+JP+OIE0p1GPonfw4E=;
	b=iaJumNdRAvmqMA/2jbKb2xqlV62bbPqUIzbvMiy4L/aXPlqu9i2XENSa1YaPNEHcr9QT
	 rthT1X4vQUjPvxMlD1CC7SuEPq7fa54PecYINcxre4OaCyLrrfkWvRan48095I96KP27z
	 bK2HxMv59ed1NQbFCKylSb+EHo+cYD1s+Cb8+/NTmSEvRT/3C/OrQ//BKuvjH0mJpn50h
	 IFX5VNMJRJZGPEsyzGr+Dps8EgyDOraiEXzxBvvCNpTy0dQA1K1xq/reiqsslkzZVe68S
	 3zZmuAiHyRO7Clk/7mMWYfCFCv2wxvyV28TYIpAhcFhHgB7kEZ3lEQ/eTYYWvZitwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EdPWvImE;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDF9606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EdPWvImE
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA9lU938896
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=tMo2iyzxrrJZeqsMbAm1XcgTN+JP+OIE0p1GP
	onfw4E=; b=EdPWvImEpMXq83tx6W+eOU/q8tVX5m1vNVTmTZWXbyCEf+xv6i9aV
	EZzVpGSHmDh/9syVl9XIscZ9Ix0QHZdl9tSo2wS7a5vImRh0QC6l7ZUhIZuUT5n+
	q6umIVw8alFt7/E0ByyQup8jhlbghyFMsnsZVMyQmqmNokPQ7CchlD9snCwcqGzE
	2BIPBOpx+A2L6dW8/AJsv42BGoiwUg3wnuebfSkK51qQ90IE2v2OSDUZT+DEfCnv
	mDp0ripDf1BkzO3wPFNCK/Ln1OLxilFkLcAHMAkRdgXReby3pXYIeCGFfWATirI3
	V2Fsl59zaeXyXRhUSdVqTmd05jUfxv8ew==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jjd3ajndh-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:03 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3EE0730AA4AAC;
	Mon, 14 Dec 2026 08:33:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew
 Stellman <bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032430.8917-1-bugs@stellman-greene.com>
References: <20261212032430.8917-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
Message-ID: <179726602825.2108814.6822583615669096391.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:48 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8UgY6+APeocq
 nccxnZRuWSmjarzxukA57G2t9yCJAhvtdH23Oq/ocyVDh/GdKze6nDR6KPr9V1OMnvWqil6QWWm
 eSnbzfOZ1ax/9/aLyTSG5WUcRgIc+QvwlKN6SCmWGHO1QmoGesUlHCy/lmNTK1NIATcslGvhu3+
 3BsQYQbEKrAQSWGzqzEmJjzLX6KuobkCjrKHZxNoYKhJ43Uhc0LvQgWj4/A/VZAl8fM4xuX2Oi8
 sZOilLHWNFl/9IPGFYwg9hD3WArBuLhU0sm4JbBIm3wvDOlz5SGQVAUyCkUKVFB5K11e/H2ARxk
 x12iFMxKSOZ6UPC46DpldhfyWoS/9IIsTFiSzW1AKpEg8MMM2MMhiO+Tc7Zz8RPBfkQ/rmTMrCA
 2MHugga8mk61XsJ9Jru7cMd7d94IFDP+qmOPlxb72lDjkE9WK/j97wc3gkAjDjqF9dWRI6s6aEH
 Lu0gIutATcnnbgONOgg==
X-Authority-Analysis: v=2.4 cv=DL8acCNb c=1 sm=1 tr=0 ts=6b201a7b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=h3i8oSdMHau7j_2bn5QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: nIRfKjcASzs4j5SKqPD5c_LG2Az_vn97
X-Proofpoint-ORIG-GUID: nIRfKjcASzs4j5SKqPD5c_LG2Az_vn97
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1hg0r/yspJJ7
 h3cBdvy5IvWsV63Zz9JuBa2mli/UWPFnfY6ZNr27TduKSLSE9LkLbehry2eeYjyfozt/rZGnMIL
 3iy/BubU40rjziPLHY7WSTtJUNyg1Uc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 22:24:30 -0500, Andrew Stellman wrote:
> The DH-HMAC-CHAP spec requires the controller to fail authentication if
> the host sends back the same challenge it received from the controller.
> nvmet_auth_reply() doesn't check for this. Compare C2 with C1 and return
> NVME_AUTH_DHCHAP_FAILURE_FAILED if they match.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-auth: reject a reply whose C2 equals C1
      commit: fdf85c584c0a67b670b81d7c1ee98bfa36309def
--
Keith Busch <kbusch@kernel.org>


