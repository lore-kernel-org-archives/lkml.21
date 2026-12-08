Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757197;
	b=LXkSBFskzUgAhT2zizS8G3uT7DjD4pcYItIanvhRHfYHrxbaCCf4dOxPdmBR/sdAVgob
	 gYhNtKOJUuy0KDDR4nwwO7U+4kCLsdQAlGXzgS53aQsU5uaqk3YbkDHsDsva6IuOuI9mz
	 3pDENj40oP6Uifu8MajKfQ1I/RN8YfAGTY4N09lB12y8c+2Eg5gOG0Hddvc2lA+8eOj9J
	 thXBlajJR64MCAe22hbHLraF1DFC/X8zP9Kbbzk4FCvFOLJtNe3cISJuvQkNQYYS+UNup
	 VAkWH6YmvUJNo8Fvw0IAVP2i6afcBIU/ehKKWz9thAlpsoOfQqScSLbDe2wlPdNyEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757197;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QNDbrRzTe0FhYr4K8AzOc4Q3WoDE6KoO3N0MNpsF6pw=;
	b=md+mZ9sA0RW2u7ld6GCOVIayy5mjsG9z0ywb62D/DjNH40Y2iHYIUJtBpQ2VJZ4ODlqO
	 M9HDRmckS2mk8r5LheUPNnRXT3iP/jYinXl5Y4JKqA74CrAd+dW4UhBtUNizbcoPdvmQE
	 7c+SJzARR+c83B223da9QPzWMYheQRRBJvg2EUv8U8mv9Y5RvDtmR4hbH7A341dvdZb9v
	 jqDTbYNMtnba86iETV45qwcI6vtrn6sP3O/TcF1p3pJ54QjeEL+hMTIHnKq/HH2HNzz3D
	 SVAuzgBReWOodujDeZfLw6kfHUMd5zG6hbzMTNkyH8QRlIK0M6AAIX0PMtDPPalDRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uWeZsa4l;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37D38606A330;
	Tue,  8 Dec 2026 19:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D38606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uWeZsa4l
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CDE6E1477;
	Tue,  8 Dec 2026 11:13:12 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 898583F632;
	Tue,  8 Dec 2026 11:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757195; bh=G0aROZZfHUvgZo5/RAL4cKtE4+JSqoxPtB2hYsC366o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uWeZsa4lHKSmoy/OKB/YWaf8EjlOVSlaVxO3a8yATt+H3pZPY+pfnOGT1Mc3p/aNP
	 T/nRKRryd+jGsB/wXhj70P4qBvdCzjOUX22P9b3N22NKDkmJEvcI1nbiHtFYjrzXNQ
	 4EPPwOQ/0XqUJsXt/OUwf1R9Xq5Zw1bK2lb7aL0M=
Message-ID: <56b6dda3-e90b-42c3-a8a3-5e55e27ea84b@arm.com>
Date: Tue, 8 Dec 2026 19:13:12 +0000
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
Subject: Re: [PATCH v19 2/8] coresight: Move CoreSight management register
 defs to linux/coresight.h
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-3-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-3-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:32, Songwei Chai wrote:
> CORESIGHT_LAR and the CS_LOCK()/CS_UNLOCK() helpers implement the
> generic ARM CoreSight Software Lock Access Register sequence, which
> is also present on non-CoreSight-labelled components that follow the
> same architecture (e.g. the Qualcomm TGU). Keeping them private to
> coresight-priv.h forces such drivers to duplicate the exact same
> definitions instead of reusing them.
> 
> Move CORESIGHT_LAR, CS_LOCK() and CS_UNLOCK() into the public
> include/linux/coresight.h so they can be shared outside of
> drivers/hwtracing/coresight/ as well.
> 
> The remaining CoreSight management register offsets (CORESIGHT_ITCTRL,
> CORESIGHT_CLAIMSET, CORESIGHT_CLAIMCLR, CORESIGHT_LSR,
> CORESIGHT_DEVARCH, CORESIGHT_AUTHSTATUS, CORESIGHT_DEVID and
> CORESIGHT_DEVTYPE) were still defined in coresight-priv.h, splitting
> the 0xf00-0xfcc management register block across two headers for no
> good reason. Move them into linux/coresight.h too, next to
> CORESIGHT_LAR, so all of them live in one central place.
> 
> Also add CORESIGHT_DEVID2 (0xfc0), which is part of the same register
> block but was missing; it will be used by the upcoming Qualcomm TGU
> driver to discover the number of implemented timers/counters.
> 
> Suggested-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

