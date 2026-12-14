Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211242;
	b=YeCZWQvQocq0Ve24RWSyGhV3gsj/9zKSq+xyk39fArtxksAJykOKRFirJK7GzFsyjv2u
	 4BNTknatCgMQWqZoLG1eSEI/sp9zkHIIop1W4ich+bBZfRcxrQUE5UpFd20er2RUK181j
	 iLb2f5YeELI8l6EHe/aVDrHYNMKUMbIYrq2IpXIMByhzW/zc7mfRVYW2e1TncnSdi5rLA
	 W0oX/kGVfgzoaGUaTAwlohzsF67RfOCYcYo8zNIGnjrf9QxGbayTgRqs7YEROv7jT9rA3
	 MpEUfb+3aI/yAtPtCeY+UMVzVORhy8dUlOM5NRxNP/ujhR+npl83I5OsQWxrgYJgrzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211242;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=w42n5tgHya7bcNPQ6V4bs1IbNY8rYx+2aGqleqsCKV0=;
	b=bOh7Bq+2bbJIyQ4sNmLQ0EbTd5ZwF7q+Kbp/0k3n7u7zukrAkTxiOGktP9lsl2eUPaDs
	 rxGyGIeD8EN2ahB+J50Z+6Dq9DB5pfSZJ2tlNZjnOavYFrF6hZexNRmHSsNiTkLSGlP93
	 b9b/ddKphEBEIzpGv/v5MuYVtfIHkHEEONAGc6FxMuZA2yZziKbF4iloZblBXYIv2i7TE
	 GvM9xdpOEX9qUXIGrWzfRSa5V3VnSUJy3JdgRq2iSGXL254QPSic2y6YxiFYIr/UGw+d/
	 JovNAxfZEOCUPNaW797pQhIwp46AaSU8SOYdibXd5+I04Bo6yi8WaE6d79IUHxOvixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yf8ZBYUk;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E13606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yf8ZBYUk
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=w42n5tgHya7bcNPQ6V4bs1IbNY8rYx+2aGqleqsCKV0=;
	b=yf8ZBYUk5ryei37/RFMb4t0+INgdlVRulOgD1g/75YvcjmudHjOeBqQ14RNZRLvBRMxYWFH9z
	LX1w4SsG/mAaM0jJujp4z6Nz0r6wFcMuqMhMyw4jfeG1v5uVpu37Dggs81MAcm1IofuKN3Yi4mW
	axQSQD+uvUR5aNcqlUFa2l0=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jnj4g378Mz1prQK
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:59 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 65F9340579
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:20:30 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 09:20:29 +0800
Message-ID: <40cdf25c-8990-4530-b018-7678f77674e7@huawei.com>
Date: Mon, 14 Dec 2026 09:20:29 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: sdei: add sdei_nmi.disabled= to keep the GIC
 NMI path reachable
To: <linux-kernel@vger.kernel.org>
References: <20261125080812.1225194-1-ruanjinjie@huawei.com>
 <ax79IVtfs9Mt3UR8@willie-the-truck>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ax79IVtfs9Mt3UR8@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Will,

在 2026/12/14 4:16, Will Deacon 写道:
> On Wed, Nov 25, 2026 at 04:08:12PM +0800, Jinjie Ruan wrote:
>> While the SDEI cross-CPU NMI provider is active it claims every
>> cross-CPU backtrace, so on a platform whose firmware exposes SDEI
>> event 0 the irqchip NMI path can never be used.  There is no way to
>> opt out.
>>
>> Add a boot parameter "sdei_nmi.disabled".
> 
> Do we have to have a cmdline option for this?
> 
> The previous discussion that happened before we merged the SDEI backtrace
> support [1] indicated that FEAT_NMI is the better option here. So if we

I think so too.

> have FEAT_NMI, we should prefer that without relying on a cmdline option.
> 
> If you want a cmdline option, it would be about forcing SDEI backtracing
> even when FEAT_NMI is available.

There is no intention to forcibly enable SDEI NMI when FEAT_NMI is
available. The cmdline in this patch is used to work around unknown
issues with cross-CPU SDEI, such as below.

https://lore.kernel.org/all/20261124194707.1030653-1-kas@kernel.org/

Thanks,
Jinjie

> 
> Will
> 
> [1] https://lore.kernel.org/all/amiDoZdszC1pB6Z2@willie-the-truck/

