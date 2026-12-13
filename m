Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180180;
	b=j7jVjxJNpMxVSPACW62k9dLVaiHIZFasRzwteWWA3jwfKGZT329CcEIagaFBWfL4A/fn
	 OpdXQ1/+Xhx64oUsmCilqk9+bHG3dbQouFCKyedCYM+gUlZJ20txoSucig81SYuALEVyg
	 s6g6g2bp1HutLeQr3s9CqlWATTceIc5SU+3zbLLu6fMqLPod4oGh2vSzVDx0jRzyr37fz
	 6UwxZOHP6t+fhuImZDWzrWjfDonsRAyvC1WtpAhzzMb/8O54wOQxg930TbL8rHdDfXfU9
	 KNcdWx3kXvsMoYMglhSi1f+Y8lsHD1cDuzmIKEV8kKHYOHtQhmm8xKQXUsejCnAA6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xXbToIqVwzEAk5P4vRMNTgqOZ1BNgxW8CMvnSSY50Ko=;
	b=xlvv2CFfjX+cT7dKHPbiM4211CAcf69ICAEa4jPtS9JF4Dq/l3UDLNcsqyxL99bFDXI5
	 sTNkagXRzqDjl9izUA4pY0ppg0wydOgSfuLHYBVv6jydxQivIA/nlK642f7FMERhqHXVk
	 hNFBdnUULrQ+Pr+rc1skZEGIEpJkQxOhtLUp7gW4A0KLto1+vo1AMK/+60sf7Pe7eQl5O
	 iK5u0oXmnZQTLrkWeFmkYO413ah/avcKjxcDK8avd7wlSKIShkxtg9vLaNVHUmiL282Xx
	 vp5BFFp1JGBbpIKIbA/abbVVklceX0RvFhvYJ1oktjMg5nQU3UgchZvEYfz0e4g8/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0W0QaU1;
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF99606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF99606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0W0QaU1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PpYa/vGGqdsx3DrnrJ0lel5ASN+thJbTsCCMHqHUfqU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797180178; v=1; x=1797784978;
 b=I0W0QaU1SUiNcsdCeraoRV8foeHsdGCLX36HhMBBo1YOFzQsFCsQOIqkPy4ATx6+gzrttCNr
 wD43dXxSnmkDgzd9CmoAy/QqNAsbHTmQyKLQ1IC2s41/s9oySjhEfjX1/h5MT/tbMp/h9gIMe27
 3CI5/QD6FVgIWz4QE/RS2x1I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 46ca80eed22ec3e4;
	Sun, 13 Dec 2026 16:42:57 +0000
X-Mizu-Trace-ID: 46ca80eed22ec3e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
Date: Sun, 13 Dec 2026 16:42:57 +0000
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
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 "Martin K. Petersen" <mkp@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Gomez <da.gomez@kernel.org>, linux-kernel@vger.kernel.org
References: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 12:10, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
> controller AWUPF, and said it would "log an info message per NS" to
> help users. The message uses dev_info_once(), so it is printed once
> per boot, for whichever controller is probed first.
> 
> On a host with several AWUPF-only controllers, only one of them shows
> up in the log. Under QEMU, with two such controllers, the message
> named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
> trace.

Sure, but I think that in this case the user now knows this restriction 
and so can manually check for other controllers.

> 
> Print the message once per controller instead. A new bit in
> ctrl->flags records that it was printed, so more namespaces, rescans
> and controller resets do not repeat it. Once per namespace would
> repeat for every namespace on every rescan, and AWUPF is a controller
> field.
> 
> Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
> controllers: two report only AWUPF (one of them has two namespaces),
> one reports NAWUPF.
> 
>    Before: one message, for nvme1.
>    After:  one message each for nvme0 and nvme1, none for nvme2.
>            A reset and a rescan of nvme0 print nothing new.
> 
> Not tested on real drives.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) found the
> mismatch between the commit message and the code, and wrote this
> change, this changelog and the QEMU test. I reviewed the change, ran
> the test and checked the results.

Please note that you are not supposed to be telling a story in the 
commit message.

> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> Applies to nvme-7.5.
> 
> Daniel Gomez's "Support for Multiple Atomicity Mode" series [1] edits
> the lines just above this change. Whichever of the two goes in second
> fails a plain git am, but applies with git am -3. Both orders give the
> same tree.
> 
> [1] https://lore.kernel.org/r/20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com
> 
>   drivers/nvme/host/core.c | 7 ++++---
>   drivers/nvme/host/nvme.h | 1 +
>   2 files changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 1b6ca9fadbca..53a29f3db5b5 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -2077,9 +2077,10 @@ static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
>   		if (id->nabspf)
>   			boundary = (le16_to_cpu(id->nabspf) + 1) * bs;
>   	} else {
> -		if (ns->ctrl->awupf)
> -			dev_info_once(ns->ctrl->device,
> -				"AWUPF ignored, only NAWUPF accepted\n");
> +		if (ns->ctrl->awupf &&
> +		    !test_and_set_bit(NVME_CTRL_AWUPF_IGNORED, &ns->ctrl->flags))
> +			dev_info(ns->ctrl->device,
> +				 "AWUPF ignored, only NAWUPF accepted\n");
>   		atomic_bs = bs;
>   	}
>   
> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 3d24cd414714..131553226afe 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -345,6 +345,7 @@ enum nvme_ctrl_flags {
>   	NVME_CTRL_SKIP_ID_CNS_CS	= 4,
>   	NVME_CTRL_DIRTY_CAPABILITY	= 5,
>   	NVME_CTRL_FROZEN		= 6,
> +	NVME_CTRL_AWUPF_IGNORED		= 7,

It is convenient, but using one of these bits for just remembering that 
a message has been printed seems a bit overkill. I'd just use a new bool 
and use cmpxchg

>   };
>   
>   /* event bits in nvme_ctrl::events */
> 
> base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b

Anyway, I don't have too strong an opinion on this, so - as always - it 
comes down to the opinion of the maintainers.

Thanks,
John


