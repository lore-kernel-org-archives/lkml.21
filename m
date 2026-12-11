Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953576;
	b=etySUJySsa/NiWaZnOk8AlljbXhAsrHkj4yCw87Pw9wccNFAaH58nuBWOo5iUGf4oXs9
	 8NFuQib21ifBsCawrW5/+1QEr1htEP6tHqdrkv4BMKR0p1gJ7Grpksil0caiw750bN2M5
	 qOfo9vW2J3NTb0BiTVIlrK0sgBJ3hhukQJ36ZMCPgHKDf5NX67yjO5vqlJijEng/7M+31
	 TBBcy3J+/xG9wL0AO96sNo6BT76fUOh/2olGlbYLKWvPgVqoRnlhkpP9jO56KK5/CHYoA
	 gGc5jEVMfL3UdM8obHAhIX9zz9smB0wKdvu76hM1H81Qk2tnKPTKo4H9aMrBOLsqk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivRaKPUTg=;
	b=rhTZuRPwpbt36qrG/dddna/bso4/JK+iykIVMnEhT1pih+SO972UJ5HHWxYyxCSv18P1
	 EEv/TT6MPkgU+s5fXr29lbaOPDnyCENQZAfeEy+07vSVq1ARwfVcIPYnPOydeXy4jMIly
	 b4l7nWz8OdBtQgw5kwXgE6LRatTaXY21xVimOCwqptH+eCx2HAWE/3Y5oR/Plqe3VACaz
	 TngQEGRyWW6fjtVINIlNKcTukF5PrbiaMLCUh7YYF+fYMXR7b2xrQuvqYrxZJgwMyQniW
	 7S03HcY0ODuC9YdLQ9ybGUW7wpz1bz9K/mbfGbN0YzLzbQcNDosyNqPslnusRfTGIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E506C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E506C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnshw311742
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:46:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivR
	aKPUTg=; b=ktxHXm+eB2uaiXy6GKu0yqTOgaF7s1OvipmndrFWWwghqSMWZYDxM
	w+PqxYPGrc7F92dhKoSYjJxspbT1o3h0U5ciDxiMUg5RJd4lK9A0ddcHezD522a+
	juB7f3k9H6vToUfq/hKPd/hIeKwRM++U4Sl3F5S3z526B/oXmXZQdwk3aqOoIDex
	RZT5xwVjBd1khjfpq8x7L2R4tH/+x2TH60MIoQzoRLw+uvO3HoUs+TqdIROGjR+T
	86LQAe+eLKiuhmlR2j4d3dmMl5aCB4vRHmAr08a746m6ee7jF229DVv3ZzMp0VAU
	R2T57CWn8SgEXo/iLUc6lPqrahBJ2RjPw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq56707-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:46:14 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:46:13 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 0A00A3176920B; Thu, 10 Dec 2026 17:46:10 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Ian Bridges <icb@fastmail.org>
CC: <mike.michalo@gmail.com>, <linkinjeon@kernel.org>,
        <senozhatsky@chromium.org>, <tom@talpey.com>,
        <chenxiaosong@chenxiaosong.com>, <ematsumiya@suse.de>,
        <linux-cifs@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] ksmbd: add AES-GMAC signing support
Message-ID: <20261210155853.54c49c62af02@meta.com>
In-Reply-To: <20261103171742.18816-1-icb@fastmail.org>
References: <20261103111453.84804-1-mike.michalo@gmail.com>
	<20261103111453.84804-3-mike.michalo@gmail.com>
	<20261103171742.18816-1-icb@fastmail.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 17:46:10 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfXxAYrtgjrDdop
 bkhZQSxrXz1kMvVPt+KGd6RbIup8tJQCzVFXeVD09fFnt4XuM201X2lqK/cfeJ7amakHeUs7nFG
 l+IspDOfJNwjuJzJHLZi6StOf1D2rsU=
X-Proofpoint-GUID: mFkw8hmHDEEA0Zc7g-H94eKgjtoUJUTp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX5flkFE1Pbl7g
 dLL9qufeAtypEIJhQ5lcaDRrf2A489CePiIJxlEObVRE/TRb7iW04/yTghN2HgCg94UpLQATduv
 vROaC744hzC+qAMqEpuuWHEv+npD8TulZkSshYnD77+ohq6k1yio4yIvrGky87paKNMa7GA2rp7
 +m9P7gmOQeY8zK3OoNAjJpw0VOVY/y4PKaQRVe7O+S+99QszV5h3ahYRfpXrra80kJA4F98Kwq3
 U281qcBwByqv2B5EvGHUF+HEIXE46FRIcIQxgWlG2iW7AdUg9aLq8Zc0I4dlQJsCSE8aMnTq0N/
 jYJ0Zm7cfvVMI7nympyXATs/eJVUCWpRyigBreREX+uH0hsyvDJF40foA5vM+kI6JgTFjISJq3n
 fQs7kpWDPaRvwoMuUWIM0FWaCUskSqJjCorBHT+QHHVvk1iJ9wd4kdYChQwUZ9FXECVERu1sfg7
 +aX/ktv2E8wb/nJaoqw==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1b55e6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=hGzw-44bAAAA:8
 a=FMa-wb9QxI8EZPyzGBEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=HvKuF1_PTVFglORKqfwH:22
X-Proofpoint-ORIG-GUID: mFkw8hmHDEEA0Zc7g-H94eKgjtoUJUTp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Ian,

Samba's 10 December 2026 advisory for CVE-2026-126983,
https://www.samba.org/samba/security/CVE-2026-126983.html, describes
the same two problems: signed error responses to unverified binds, and
nonce reuse across multichannel binds because the bound connections
share one signing key and restart MessageIds. It states that the bind
case cannot be fixed without a protocol change, and Samba removed
AES-128-GMAC from both client and server. If ksmbd adds GMAC, it should
land only after the verify-before-sign series and with the bind-reuse
problem acknowledged, or not at all until the protocol gets a
per-channel nonce.

James

