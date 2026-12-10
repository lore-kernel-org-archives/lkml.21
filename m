Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892058;
	b=yMMAOmA8vICNhNQfs1PQ7qr46v8cYMEaFGQlT7XP6/FKq0nzTP1LF7tOI7ryTVoMuwP6
	 e2gTCBvgw8ftFaDEUX1bmDBEUOaFlbMEvAfwB2kCoY6INoM8cw5Zw0PhwKPiziio5emd5
	 jJCTcfPMpogbqLHJSFs7VER5cXHUp2C+sb/XvsDjc+ZHZA5eOuRuAtfiq6WBT39LkWelh
	 IcxwkA1u2uKyquGKTYBYkALKj1k9k+5+i1dcq51SR2GYsXP+YnMBy2plW62dFFrShi0di
	 3CHoq1xobX0OfndXLJOPNTBogJEWKJtRJp6Wi3BBmiAr2FtmW/JpDrvLHIBjZ30hVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WA562HXqtL7fYeunk9y+TYTY0E0COmyVyFmEp0NFKOk=;
	b=1LnT3HiFw4dI3GzvBavdz6OHiqBxnadsIJT0L42eD2xiNNDuDvS6hl28lwP4HuGOfSct
	 wt+mXZltvHdf1BNY2ufDpzJwIaSLcX3xoqyBAkspBEy59HlsV4180qMUJELK8u/pA4t5a
	 3FT1dUiH+YzyaKx8hYPg1J9dcx0W/oTUiWGWxTMFxE4Vvp0kuM8ayXVr0rIB3TJX8CmFg
	 VcPxF21/m6wRQFeI8/mHovGoc68rM4Cw4UzahJNjdhyojPvBY6kVY1AN/aoW9xLSPt48e
	 ZP5Ys01uiD5qUPZEQoKSUUjJOmoSNejukgOoT5ZD1CjSs9ejTY7ZyNuwOwB2zw0McJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kji4hVgt;
	arc=none smtp.remote-ip=91.218.175.98
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C86606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kji4hVgt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AeLPRw0hrsxWkK9ZI43udLCcaQyBxyWeoVkBNTSjFZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892055; v=1; x=1797496855;
 b=Kji4hVgtlNdE0FvcP0P92bmEyYqnLqic1IiCBXuPsMJYBxEjySwcQqlv7JEf6lwwBIAr6urS
 5/2OQAkcxT4Vh++HYBGaW4zjDlIncd2Itbvo5Ccigbnglp7kcKaqREaHio54cIefPGW4AUR0asj
 zrp5J18g6fyXdPRQe67bgM0c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9f778e30476a7733;
	Thu, 10 Dec 2026 08:40:55 +0000
X-Mizu-Trace-ID: 9f778e30476a7733
X-Migadu-Flow: FLOW_OUT
Message-ID: <a0f387ca-60a6-4c96-bdb3-7ce8fe368565@linux.dev>
Date: Thu, 10 Dec 2026 00:40:46 -0800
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
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver
 unbind/rebind
To: Yunhui Cui <cuiyunhui@bytedance.com>, anup@brainfault.org,
 will@kernel.org, mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/9/26 9:50 PM, Yunhui Cui wrote:
> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
>
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
>
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
>
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
>   drivers/perf/riscv_pmu_sbi.c | 1 +
>   1 file changed, 1 insertion(+)
>
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>   	.probe		= pmu_sbi_device_probe,
>   	.driver		= {
>   		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>   	},
>   };
>   

Reviewed-by: Atish Patra <atish.patra@linux.dev>
