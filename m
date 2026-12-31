Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678572;
	b=LEatY4avOyhfsLcw0dIyLsnaxmfgmrnzY3MnvbZQWlDs9OVYFTnKUEySxjUjUQy4fSxm
	 O9Pl2i6wciHmeeqY+o16vcVmgOrqJ5KNFVwITpUZjoVaZoOXI3u6TZ0d8AypPukTNdDl3
	 v5ZWIAvEGnGemhET7b8IILUIVj/at9LZMA3K7y5jCPKrONCL8dQJVUzchbqK8nhOba/Qw
	 QYHCIC0FOK3PRyuvQYMPPGyn5J1YVnCJcSoBch3eJn/XMwv9RRML367BqzOowggzNs1hq
	 k68K6Kigic21lsiya0rIKzQu/SYFYLSp+Z6P45qCdYGq9gCS/CDYW/tB5HaE/nvCNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678572;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:From:User-Agent:MIME-Version:To:CC:Subject:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=G+md4gbKZUiawMMzOOIIB0vqCBb47A7L4VlaJQrrWDw=;
	b=Rj+uELMCY2Pu6fzmM4273oVj4aoUDHL248yejK+oTE91aIR1RkjuVMKpHqMOt/nKUoyj
	 cuAwvSDb0uQB0ImCtUUTu0wBjPr3bwvC3sg8SlvNAFxwCSxgNCVqC/XCIimCyX4VTNyEy
	 lLosBevArEr53XVwqxtzQLweCO2ukzd2FBPlaTGOPiI/EbceFlbxXjDhASFHgQl38wM/A
	 i8wv0DNXgN/o011Z4Hq3d5Ep0dJx8M82YlG3+mfBsz2/C4cjUQhu2ZxBcSQjW5cPHHN22
	 uFfRxCfzRBGcXI37Lolb9c4ToUuclbw/ReawHoGPYxGz2vk8M/51IY/4lkAyHOubA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=hisilicon.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=skw+Jy5H;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFE7606A683;
	Thu, 31 Dec 2026 00:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFE7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=skw+Jy5H
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=G+md4gbKZUiawMMzOOIIB0vqCBb47A7L4VlaJQrrWDw=;
	b=skw+Jy5HIEcArlR6AbSnlmT5GsoUF0l+MumD9yyD1h8fdxQOUkdyH9/iH4YYs3YJa51W1TqYB
	2mSUU+78D+ccOt4h82s++k1j9CFCT9nXE80gh5AslchRWqQIrBqo5R/xM4vyT4EVcUSucgDvXPJ
	M7uhGiDVBmRAu2qGVFAtxpg=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4k07kD0pQMzmV86;
	Thu, 31 Dec 2026 08:54:12 +0800 (CST)
Received: from kwepemk200006.china.huawei.com (unknown [7.202.194.72])
	by mail.maildlp.com (Postfix) with ESMTPS id 6990E40596;
	Thu, 31 Dec 2026 08:56:00 +0800 (CST)
Received: from [10.67.112.178] (10.67.112.178) by
 kwepemk200006.china.huawei.com (7.202.194.72) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 08:55:59 +0800
Message-ID: <6B35A81F.3070906@hisilicon.com>
Date: Thu, 31 Dec 2026 08:55:59 +0800
From: Wei Xu <xuwei5@hisilicon.com>
User-Agent: Mozilla/5.0 (Windows NT 6.3; WOW64; rv:24.0) Gecko/20100101 Thunderbird/24.2.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
CC: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Guodong Xu
	<guodong.xu@linux.dev>, <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org>	<6B0934D3.3020302@hisilicon.com> <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
In-Reply-To: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200006.china.huawei.com (7.202.194.72)

Hi Rob,

On 2026/12/31 3:41, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 1:44 AM Wei Xu <xuwei5@hisilicon.com> wrote:
>>
>> Hi Rob,
>>
>> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
>>> Another batch of DT schema warning fixes for HiSilicon platforms. This
>>> fixes most of the remaining warnings on HiSilicon platforms.
>>>
>>> It's best if the whole series is taken together.
>>>
>>> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>>
>> Thanks!
>> Series applied except the patch 02.
>> Maybe I will send the PR in the next cycle since the patch 03 depends on patch 02.
> 
> Sigh. This should have gone into 7.5. Without patch 2 it just causes
> some warnings, but it's still far fewer than without the series. And
> IIRC, Lee picked up #2, so when everything is merged there aren't new
> warnings.

Yes, sorry I did not include it this cycle.
I'll send the PR after the rc1 release.

Best Regards,
Wei

> 
> Rob
> 
> .
> 
