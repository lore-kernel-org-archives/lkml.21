Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532779;
	b=zzAv0adDxS9UNGUbpcU27uSavP5W25CJy+s1gtkxAV+hEnTEmi5DF5UBcpr9o6BIcq+I
	 SYs0FiY4WqioQYXS3MB48q4KlS31YrkdFHwyktRcpAG3WYjKrJeNSnr64JYoNeV4Eojw4
	 94GnbKuYw6DLwpBfg9c9IsjVtWJ9xa+BGE406+Ss6Ed5OmpqLM8pGdd24WocManiRecPh
	 F+DQaWms19kf3civ7CF0MhwIZ9ywFuhZLx2QscdLpTvPa940FUmwT1OO452jKCU56da7y
	 0a6ACPsUpNsLERxv5/FZxy8f6o5INlha3qgxEORnKuxsEzQ+V7Mi8CbBy0mJLFvrQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532779;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GwcHJhaiNdPPUPpypecUpa7pYTWbc0YD5pNg9774d8I=;
	b=DxltmUvbuRn4e8KXhKXJEr7O6kI0zwobOP2O8oX1tXHi2yxXiyecHq5JSIw7IOD4Toc5
	 uDx0K8l7ijX4M6jSzxoDCiI+U6q0wS1gs6vOfWNxc7gFn166Hhe+2oL8F9gy+XCjVbv9p
	 iorMLbAiC+hBQpBsV5vc41hfW2KZeycdzStvM54e6YClYnqtoR9XhMLKMxgpuLiRJPqia
	 Jh1z/YHJCAt16i9BUY7jN9vRx2B4aW2l8JUxBJhLaJi+UlJ6i4woLGsxbQUfntt+oNu/w
	 qEXcrIr/GPjCQaaGN0cm+5n83tVEp/dHAexc+jp/NCFgaVWTFn5TE+/S8tvCkRk1x0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EA6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.8744068|0.4389807;CH=green;DM=|SPAM|false|;DS=CONTINUE|ham_regular_dialog|0.109577-0.00665148-0.883771;FP=7591655669045236726|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=liaoxuan@open-hieco.net;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kYN9ox7_1798532764;
Received: from 172.25.20.248(mailfrom:liaoxuan@open-hieco.net fp:SMTPD_---.kYN9ox7_1798532764 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 16:26:07 +0800
Message-ID: <69550110-2b0c-42ad-85dc-4e55e4cab8b8@open-hieco.net>
Date: Tue, 29 Dec 2026 16:26:04 +0800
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
Subject: =?UTF-8?B?UmU6IOWbnuWkje+8mltQQVRDSCAxLzNdIG52bWU6IEFkZCBhZGFwdGl2?=
 =?UTF-8?Q?e_PCIe_link_rate_switching_function?=
To: Keith Busch <kbusch@kernel.org>
Cc: axboe <axboe@kernel.dk>, hch <hch@lst.de>, sagi <sagi@grimberg.me>,
 linux-nvme <linux-nvme@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>,
 default avatarZheng Tan <tanzheng@kylinos.cn>
References: <cover.1790134954.git.liaoxuan@open-hieco.net>
 <85a11a4085d04a2823c04059702630cf34abf6d4.1790134954.git.liaoxuan@open-hieco.net>
 <auoxH197kQfUJGaE@kbusch-mbp>
 <34801e0a-5d66-47c4-9844-7844363072fe.liaoxuan@open-hieco.net>
 <auzfs1qAOkXm8i2W@kbusch-mbp>
Content-Language: en-US
From: Xuan Liao <liaoxuan@open-hieco.net>
In-Reply-To: <auzfs1qAOkXm8i2W@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/6/2026 3:57 AM, Keith Busch wrote:
> On Thu, Nov 05, 2026 at 01:50:21PM +0800, 廖煊 wrote:
>> However, L1 is entered only when the link is completely idle (no
>> pending transactions). During active but low-utilization I/O, the link
>> cannot enter L1 and typically stays trained at its maximum rate. This
>> patch targets exactly that window: it dynamically downgrades the link
>> rate to the minimum sufficient for the current traffic, and upgrades
>> back to maximum when load rises.
> ASPM operates on microsecond idle periods, so a lightly used link spends
> most of its time detected as idle. Your threshold only selects the lower
> rate below roughly 1.5MB/s on a Gen4 x4 link, which is essentially idle
> where L1 would kick in more readily. Do you have shareable numbers that
> show a real power benefit beyond ASPM?
>
>> So the two mechanisms cover different link conditions and are
>> complementary rather than conflicting: ASPM L1 handles the idle link,
>> while this patch handles the active-but-underutilized link.
> I don't think this kind of policy belongs in the kernel, much less in
> the nvme driver. There are mechanisms for user space to control this,
> though: the bwctrl cooling device lets user space set the link speed,
> and diskstats provide utilization. A user space daemon can implement
> this without kernel changes.
>
> If you don't want to tie this to the PCIe thermal subsystem, maybe the
> current_link_speed attribute could add a writeable callback instead?
Thank you for the careful review and for pointing out the ASPM
interaction. It is a valid concern, so I did some measurements
to quantify the benefit beyond ASPM. Please find the summary below:

1. Server scenario
Many commercial U.2 NVMe drives do not support ASPM at all. On
such drives, switching four Gen5 x4 NVMe devices from Gen5 to
Gen1 saves more than 5 W, which addresses the power saving gap
for devices where ASPM cannot be enabled.

What's more, for drives that do support ASPM, enabling the rate switching on
top of ASPM saves an additional ~0.7 W.

2. Workstation / PC scenario
On desktop platforms with ASPM-capable NVMe drives, enabling the
rate switching on top of ASPM saves an additional ~1 W.

The measured power benefits are summarized below:

Scenario | ASPM Only | Rate Switching Only  | ASPM + Rate Switching
Server   |    6.74 W   |  5.59 W              |  7.50 W
PC       |  4.09 W   |  4.05 W              |  5.14 W

The data shows the feature provides a real power benefit beyond
ASPM, both for drives without ASPM support and as an additional
saving on top of ASPM.

Thanks,
Liao Xuan
