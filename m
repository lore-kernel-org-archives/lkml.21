Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267827;
	b=0JToevlF2QVE4x/9VMOpiPLe1nYv/ghY5Qd48KXZibIMs05SiQMG4KCRU/YhnShEd8aS
	 BhqEAVrY2I9UAdAQ9lVzKXOzkSHudK9hC25T5gmiicsVjTVSXBExt8GoxIuiHOvVUYRTR
	 emvlsS3F0xtz9f9F9ZEtd6PaohI00UEqaZJZJJCpSM1zyS0eJNv1b1OahDBMow7bdBIPI
	 ujwakforHD/1PJgyD1nggMnMVP7znTJpqyh9y5Uy/54jIjM7pM9n58FpBzbLkeDTJkEy2
	 gGx38KQmKp/Nm6EE3o+9rUf+nodl6jAmO4LhTfBPUyUs/jumnseUXZSsR3tMOTLPlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=SsAbCiwIstQbPshtGVOhlda9irddm+h2RHCBtDSPrv8=;
	b=0Nzpp0KUz23L2jfm+P75Hs8Cui4j+lzu+I9znJbZUo0umtibIQ6RTpHV8u/lhEBGRXNe
	 hLnKXb4AHv1gs3/03Fl48q1t4UEQceDe3DJmts5jgQG0zUkoGfTQOu4gWCP6675JTVZYe
	 oNiWHFS7Uic9EikItMZ67XjYxEJxxWOAZURNaFZoOaszT7jQkpIT+6SCVQF8+pAvivDvk
	 k7wa4Uyy59LqVnsdB+HWXQZrj44QvtgRAlvnTB8khoxlgNZ/Qva58Nip+Tb8hvmA05lAC
	 Te/ok5x23GaOmC0GG7V/rg4g4oXgMhadBnZI8KhCYVhkgN87kJyqiNKdkfYxfLgXssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZvVqyTj;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B182606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B182606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZvVqyTj
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9vBd4141999
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SsAbCiwIstQbPshtGVOhlda9irddm+h2RHCBt
	DSPrv8=; b=NZvVqyTjSiohWKkyjQCW0U46tXyFI28x/uhhf/wJQnRG0qULgewgN
	tJ1/8g9JmP2Js1DZczH8SXHuSQqvDump2ITcjitYBfndFvO3khQ7vXYlSx7MKIhv
	HfC+7W06EN0HA2/YO0DsbbSP+NSzSTLd0kg51nMo7vcECZNeBncfdSeE1ERQ8pa6
	9b40Quvv+J/S61gy1ziB7sWI/oauG1eMTHI1PnCqVzrNTh8dgXX9M1e/LOEMbsr4
	JUve+NZEwW5VtTVbHvNOfq6rzHdPPPnWvVwa27b7+C8i2+QMbXyPyK1PnpnIgcfu
	eOPj0CdeJtC8L+im30Kmw4XxzlK/D3m7Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhurme8um-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:45 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:03:45 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 5988630AB3747;
	Mon, 14 Dec 2026 08:43:54 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <shao.mingyin@zte.com.cn>
CC: <linux-kernel@vger.kernel.org>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
Subject: Re: [PATCH v2 0/2] nvmet: harden persistent reservation command
 handling
Message-ID: <179726663435.2193180.4070204562160823489.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:43:54 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7VVRiYbdcDWg
 Yhz0gndAZ8m/a9OAnEtpjC3rbGbB2j/Ae648bWf7S8WAHpSX1fdW343SisBpIwbX1Hurp0BjcV+
 xosesJ5nxHW3+Q7cQt9TZ+PKa/Ag3u09/WaOa57hvAfyNvO6Soj2TSQH0KaHRqYpAbSk8nX8lYc
 ItjJZf4ZkX5beCsz1lgH0EMNoQuunaer+mIBxC5nkDOPf9DWzIk4OpqPhEdOfHSmcDT1rDmxLmM
 0OsDhu1t/2vSvPxdAf7JsONyW//oAo847N+XO+WPmpXBGtbjDGkJJRQlYtpOa0oOXeLt1BRkWoB
 xLOxpHS80rR7nHWvN/O8oUTlGLoNFStMahDbzCUUmPz+4ZCQyRacSZA89oKJTtsK9tii1+GIF0a
 JfORVKsXz0fqUY0jGjSCFkijFBimMoX5NquUK1/q3DUyi1RJ4ZAQYXVCTFYXATGE5qrXpV/lG79
 P/ElHJZWyG0QKxxPQiQ==
X-Proofpoint-ORIG-GUID: Nsc5Cv7CKt5YzbG4Y0EUZkDByOBnoFb0
X-Authority-Analysis: v=2.4 cv=FqCQbGrq c=1 sm=1 tr=0 ts=6b202171 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=4usSJx6wHeDS-RTgFEAA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXymNopHTcA4xu
 yODUoz3x2ok0c2/ynIfXHs4B8jFZDS8mxuF8Tcj6GY5zV88+tS93EVUiu9FG8CVoeR53wVAfHAe
 ovRdNvlOF+p+X81T4YKRDKC+mGI0d2Q=
X-Proofpoint-GUID: Nsc5Cv7CKt5YzbG4Y0EUZkDByOBnoFb0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Thu, 10 Dec 2026 20:04:50 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> This is v2 of the series.  Patch 1 uses nvmet_check_data_len_lte()
> before nvmet_zero_sgl(), so the status is selected by the helper for SGL
> and PRP commands and a rejected short read does not touch the host
> buffer.  Patch 2 also uses nvmet_check_data_len_lte(), so a report
> larger than the host buffer is rejected while a host buffer larger than
> the report remains valid: 781066 ("nvmet: zero the reservation report
> tail beyond NUMD") zeroes the tail, and v2 keeps that behavior.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/2] nvmet: reject a short PR log page read without consuming the entry
      commit: 66146fee68c54c54918721085a26c0c7dd4714e7
[2/2] nvmet: bound the reservation report to the host transfer length
      commit: a4d6dd02d79c9dbcbe7cfb93572726fdf38336f9
--
Keith Busch <kbusch@kernel.org>


