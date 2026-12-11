Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009398;
	b=lEDUOBVHrKmhUIFKkculONYldYTR+9NRmyvu2oj0miqK2ZmPu6yCamZ8vFTmlZ/QFjds
	 TnAT6D3VooR54+5/9sGhr66qgosqkyUq0xznezHFujF1V8ScyVcTA+KBJUsYIVF1q8qEc
	 PA03FxzXflaVFa3bYqnBctdsDEHvF+lgzB4nYlxhJkgn/G4FTNWC0jSZgqTb9QdPa4fjD
	 RCcQuG+qKQmZMIjrmK3ciinlgXBBexM+LoWP/KvFWq5pQxQP7Pm+xZo05PGUWqtJtn0Za
	 K4QSMQ9tQeTM12fAAAD7RB9z8wQOemLEXcDjiD11nTWo8S8qxDIokodKaF0hlRYQSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009398;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=VKOfR8HwM3r0lPkvtaKPAvx5xA0j96zlF2IMiFuYROotvlI1j2sw+Z52gm+TgdIJOsFD
	 CCwvefeI000MgykWI9sIV1ZMUWl6g6ZT0ehZTRp4nlmXYBXRrlVXgtD6K9wynwmHIvPBz
	 oUTLqyqjnfm93PNn9xnEzhlb6pUAjxWXoniOeJsVSwYhUWOt2A62IALDR+px83G1NlPyb
	 Uy35anYJCJwzMGHsU5GI3eUvbMozs4d5ecn4zgVJjvGm141LoY7PGKzC+n1tQwRCtQAGG
	 8QYBc5KEPJpFAUCefu/TdULCM8Q1psSh5FpLDZEwtTY4kDjtJkXgTEej7HEdpdL142Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yw6oB+AT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECF9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yw6oB+AT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797009397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=Yw6oB+ATCXEhzBk1WFkgs0ihOYiw16NpRzJ3noZP1yzr/oQOC/+IY1R/JxP88QVFcTBzT3
	DKtd3QwmOVlo11JfqKZSIKWgLqx19miAAAPgvL2ziA3L1X3e/1xL5yOevGBId8Z4ZK0rRF
	GiseKs+CAY7optwYDxyj1UJbLh5tpu8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-295-qm_-tTaQOei15TO-uAc9xQ-1; Fri, 11 Dec 2026 17:16:25 +0000
X-MC-Unique: qm_-tTaQOei15TO-uAc9xQ-1
X-Mimecast-MFC-AGG-ID: qm_-tTaQOei15TO-uAc9xQ_1797009384
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49d70f45b22so719120f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797009384; x=1797614184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=PXnHY6MbiESmJxM3DIqTCNMsWulexnGcwzJEZu2H/L6JpsnQn7BeFtqiE+tkdOOHtT
         bMaI232p4caGfWG6vXSdliOIUpxDG2QDNmTxUVeAwiC53DJvrlPDBdJKwFAa/AdmESGz
         jahQyQttNYbDymbmKZOx340QxSWPDzqMUo8UbhKCCc4qIbFYMRAsQEDJ5kfvgYnTCBRU
         TFSPVporrp960p9sKP/pDv8EgYQLWKjf1Q8cPAr5cKMlRrS1g1H+SZwqFHU1008T5IPB
         UmBIaqrx2Ze+ZtcKs7N081+zcL38QYAJCKKhX5b78pQjzuHAQGL0jbOwhtS6kDVLe8es
         KWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009384; x=1797614184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=GuKrT7VNNhpAvSsuqZ0O7SFwrUy7xyG2kuhF+p5AsoFyr6q4ngkBmIHnrEcXBF6KG2
         4HUFCh5jpL/wJMHf96bMjYW0vee79NvoAtV6PVYzUPry2jCK3qE7+JH+zY3oLuSkkpUp
         8/hpMksc51h/szUeIK1IuLL1EmOnw4ZnZCgQB4FcjgAht+YX+3dSM6KtMSZHlSyletTs
         ri8ER8WfIN7dynFR9GVmWUcfkEL0J35k4sCscCNQYX64UxRAVx0Lw0x6KfceZS+fF8L7
         eqxz86+By2blc1lB7FzGraWa8ovDnNj0YQ94tDjNHor30QcQ4cYRBtD9BLt5EvGEk7fW
         W55A==
X-Forwarded-Encrypted: i=1; AL+hErEFO103fA7XWWsht/npyrNWc+PqXUntu4+vlZLG5GkSFVFyRCZhwUKj4IB4WYN927e9tXzyx8BrfO0KA1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrm7m7nonrqKt2Tu83rzAN3s2ZzWsWjtoIrTNp9vpCdk5HzwuO
	eqya/QcmMjozRR+U0LQomP3wDHNsU7A3J5NSvtk3W0DlnNKJ3Fmq4+i1VjueopV4HXY3Bet1vME
	6TPTD91Oj97mCxouQEqugU09GunbvymV6rZSe0NRfLvZ+ukpf+Gmrh2wCPXRKQ3GJ9w==
X-Gm-Gg: AZFdTZfDpLHEEFiF7MuIg+aNAutAkDDRvVZF9mhY6yEwHcWkOgKkXzkfVck5KgpWnug
	l0NQdXNA44Ffn6sY6GebGmKVyim3/n/7LrnJ/U0k5byxr4zrn629RXyUCD3jh0e4svXjTpihcug
	HEC6n7m9A+JNLOd07kg47f5NoYQOU1PL+F40Woyf7/eu+os9K3gFujBLZPwidX8vI3kT3pRxyFh
	24U7YfmNqjfG1y1GDEvtqvzgz57ANB4dQTIMy/I9RFu7KU5OuxzIBQP86XE45KWaPiC2No7jgxQ
	pg/lykMfeiLBGExjKMLAorMaINqIXdtlisBvsb3e/TCFi61NhWo1H/nz/0E8FMpfjc4R0MebZHQ
	k9cCJngu8DkV1UnFGZDePJv/qvcHpgyA9n70yz3/Vi9F8u6go7xYMvEOTtqz/wQbIn1ZTwE0e/z
	1uGB1x2RJFHxgsTNg078og1/Xz+6eAEyzgBQLyhy2R8jGx
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593157f8f.47.1797009384017;
        Fri, 11 Dec 2026 09:16:24 -0800 (PST)
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593090f8f.47.1797009383592;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm6033726f8f.40.2026.12.11.09.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Message-ID: <f841ff10-27cf-4e61-bd3d-24e66f40e8f4@redhat.com>
Date: Fri, 11 Dec 2026 18:16:21 +0100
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
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: patchwork-bot+netdevbpf@kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211103028.119482-1-antonio@mandelbit.com>
 <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 18:10, patchwork-bot+netdevbpf@kernel.org wrote:
> This patch was applied to netdev/net-next.git (main)
> by Paolo Abeni <pabeni@redhat.com>:
> 
> On Fri, 11 Dec 2026 11:30:28 +0100 you wrote:
>> Without cache injection (DDIO/SDCI), the first accesses to a received
>> packet's headers and skb_shared_info are DRAM misses, and the
>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>> them. This caps the packet rate of a queue.
>>
>> In the linear striding RQ path a packet takes one stride and the device
>> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
>> strides ahead is known without its CQE: prefetch its headers and page,
>> and the line its skb_shared_info will use if it has the length of the
>> current packet, as in bulk flows. That line matters when every packet
>> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
>> 4% without.
>>
>> [...]
> 
> Here is the summary with links:
>    - [net-next,v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
>      https://git.kernel.org/netdev/net-next/c/c8324f589658
> 
> You are awesome, thank you!

FTR, what really happened here is that I applied the v2, posted long ago
before noticing (the identical) v3 on the ML.

The bot got confused and assumed v3 has been applied (way too early).

Hopefully not a big issue in the end.

/P
