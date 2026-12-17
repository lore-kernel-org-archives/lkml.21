Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522650;
	b=2j6CoKlzhI5EEJc997d7rjQ6y0PLZ1f8uQRihRmaWLCuN8TY8gddvUtUnUot3kN0yiZs
	 rpI+d9NE2WWIUqRxXFrBmlrdWvlN3ZIDAFmNAkxnENKp42pAMtSka0yYGM/ICHgUTVzJa
	 i5PGedYXn8yf4vu4AT5z+lx1Gsu4LDsD7k96Cvc1+IKPzdrtxSa3QJnG074gM18PJVM+g
	 xkVQS/Ptr3NfseAieXg6Ta6Tao6UplPKqSgASNIvHqW3zeWmJDS+cTjt/Xo/bUXsVlxBD
	 Gt/wVDKJjS6Cjg8riNWJsQqkcvgBzvvV5eKbUGKVSqc3Co4iBzxa+1SNnKFu/yD4VDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPyZshYLw=;
	b=wtaItY+2QeHsmB3De7xx5Yo8EiqpHiYnr5+fhpFdUiwLFGhxAlY6TrrxTbPxmRT0bRFf
	 H2lP7Z1snkCnsMUqBxmmDehCWG1X/B2sE0oaHOxrVZMhaKqNhBhdWyDRY91uYp/q6Qd8D
	 NOzAE8KcUePEV+1oLnWxKpMEUQwcQtMJbwZ0icJmOJTCM6WMDWp0y7szdDlt5sQPIGaRN
	 I0BTFsaMjvsHpYfGuutcNJUBTS2ChsMkoVegLkijIqRmyMrfG1RvuWo115B8W4QQ5I39F
	 XKF9fY8lgIFNRD7LKKbPAWtIGwLxL7pltaCevIKAn5Q4Rqcp8+R42p3PT+RO9PfX1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VPk9H+JB;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5C5606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VPk9H+JB
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9XOv1416017
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:50:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPy
	ZshYLw=; b=VPk9H+JBn1LHwlnbqVC5svKLWU6NF7LJ20ljRi5uHVCGp0Ha+Cboq
	oHQ2g04VKMT86LzIEv4Vv5heSn75S5aJMcntmMSzqtiT828Qqb24Jv6sWEdS3EGc
	1XgAldI+y5Y7Dj9iL5yjC/QVTQ3JSh/XGUUoclN78XzP1ZmkmqZpUU4lK4RdR36l
	N4zbxioQTxvG4ITLNGXIlbjXeQ9C4/G1EicAI1SXIk0+S7zr5aZzeEDDlrs1Qnr9
	QV3KuPc4N7XQvRMqezg4NPAOHUE+EUxSxpRCM1llJ7EEKeqvMOaywryGq9wRWGLt
	2NqjrjbC6cO4U8VvVh6sAlheFWVQR3qFQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jkd55nx33-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:50:48 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a9:76::b5d3) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8C8DA30D6EDD4;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Moncef Mechri
	<moncef.mechri@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Mario
 Limonciello <mario.limonciello@amd.com>,
        <linux-pci@vger.kernel.org>
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13
 7390
Message-ID: <179752264457.3006236.872028993778927472.b4-ty@meta.com>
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
X-Proofpoint-GUID: 4UkMCkGJChKhhI-U1S5AVYm3XsD_Ry7M
X-Proofpoint-ORIG-GUID: 4UkMCkGJChKhhI-U1S5AVYm3XsD_Ry7M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX/nlKMxfn5gB/
 wUZ1vU72dw648OrRzCsl9IgzGDY23vLm3ZM49mfZVdgCctVmvEktKJSPfXHqFk7lQ5/IbGQQ2DB
 OamG2rx+xlCvnofTicvp3AS9ioWYd5k=
X-Authority-Analysis: v=2.4 cv=KaxHIgYD c=1 sm=1 tr=0 ts=6b2404d8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=OZUzch_xAECqYjzicYIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX6oGkb4ZHC9fK
 VbbcULnMem8WRmY39i1C9BS+tc2dkqGnVTg8ndkuJ8hJ3b6DvCHoNNZwvv9cA8ycjedQ2fJGsSd
 dFFwDFOC/P5KLvReZuozXK3vRcXQErrmFIqCx/BOzqvRvY3GesiBYyArpOMjy5MF/DcHyQWABVH
 H51umVZYoP06x4aVGf/V5nKoAUvjzsucm6MiCQBgiqPChlV4CmA1H6WeZxntu9plIhC9CtqNUEZ
 B9kSKtV6JyavG4xGz5Hk8U7Jrpx2RTwS2B2UUj+3lvuq41n3k/hZqYOVxJI1oF563aw0NLh4XUX
 qGiN0yTeMUa9g59d4lSZmC6hB62bknk+J31tMIWtSE/YfBGLZnox0Cp7BMzl45A6/AFby0mke63
 K1Su8Svj4tVpwHxCHSG+cTYwU+EUfXnM76gPfyeU7KiDIGne0LhXKAl7cqP/h5EjhSWKWKjD5je
 ICGt0nTng45sFUOfkSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

On Mon, 30 Nov 2026 11:21:03 -0300, Moncef Mechri wrote:
> The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
> NVMe slot. With an Intel 760p in that slot, honoring the hint selects
> simple suspend and puts the controller in D3hot during s2idle. The
> CPU package reaches C10, but the PCH SLP_S0 residency counter does
> not move. The laptop draws roughly 0.8 W in this state.
> 
> Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
> 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
> S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
> These measurements are from a 7390 with BIOS 1.29.0 and an Intel
> SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
      commit: b7c9c2391afe3e971840ce8adba1b0bbe8a34b40
--
Keith Busch <kbusch@kernel.org>


