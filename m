Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499899;
	b=e2MhpzMy6E69PNvY2UUwF2ppHygcLcoifKmwFBVhnv/J8uJyNOCaarxj2t5OAfjJaNj0
	 /WPxjokYIKIiSVoh3fylAHDEvwCWeLDBdrjlEGTYwlkjW2NzsbT0jfZeUHaUAjLTQlFo3
	 tVC5YIQ3swpcsU1yqdPuwZjdGMneFqA3k4XwXNnUAB2KT3dGmI8RJkEHfQnEou+i0wzhW
	 QwGFq7qMG3SXxtRq91ILQ82cTAWM9H5w/uUiIyLh6w9eLUNXWLV9V1MHfUMzgn3IbhWsx
	 3OiaEFevB4KsirIzLPJJKOci7lF3ZdvfiA64bHsQ/UbidZJRHatp77AcwZaFf8tWu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499899;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=mfc+AjjJHYKnwevVDw8ydbIbhaLzqZ7JJmiWHGjhV+4vzuvkv8w3D43/BDUAUYuqxi39
	 vzfm7MQhrJhWMobM4zUmiON61rioZwWMYZUTwfJyMf6QCBNRSOfZBnrszPmo8qsHGtm7+
	 6a5LtaQqYVTrrLpkK6shYTRJ2/ztDvBx+XLEfiEy1cDJrU8EyeARwdPeJS8OnFJ8hfBjl
	 /szHHw2CyguisTsGGN6DYxTPhueuNzjSHqDU3a0enoNBRJ1S+KRMT/mQQqqlqwLyv6ivR
	 9G/LCV6pStW6kntBbXahBVIpdb/2Xnp/h5fboRlOJDtIX8KXD0C/se+x2dUFRAOoZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AmlbCVPF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jUEuFs5G;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCA3606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AmlbCVPF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jUEuFs5G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=AmlbCVPFaGvIFruD9MBCEshj1ag8QBWfb+EmAQECL76ksVMEeYsPBaQebvqobJds0WMGC2
	rB+wdFN/fJzyd0K+n9Hz5k8YOGHbPxD+rj07Y2jv13+d1amdjnGW6Vxki8C5autxX0uArS
	UVm2S3vbctKx6ldcO3rcgvvG195ppF8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-345-Y1cMA8cUPaWTSxC7tQ_22Q-1; Thu, 17 Dec 2026 09:31:35 +0000
X-MC-Unique: Y1cMA8cUPaWTSxC7tQ_22Q-1
X-Mimecast-MFC-AGG-ID: Y1cMA8cUPaWTSxC7tQ_22Q_1797499894
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49337a224a8so288670f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797499894; x=1798104694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
        b=jUEuFs5GwUdlQUwlu9R545ViyHq7SIKS0/cZ0GOcy31z75AvVhq2G8F7zbPr+J3WD0
         7dGACCpD5YWPx0XxV96UbZkA6qpGTxY6rJHcP8H+c9m8uudxBVkfDIhOHmCOHHBY/1BX
         GuhbyQNz9n5PDYA/LWmZkOJq9ughnSkOIXiUUVBQ+KR5aOwu2dthdO28j8544iA21F5h
         h5QmyugiEZEMLrB16xMRQocTBRSC72hdhkT36xqpZDuZxDY9jf+kCiltBcxhICkU3JjS
         OEop9wu0707elVFSWCKuPEtnhYtOc5zGMF6jfLIkZ99hi2GYjUwOR43T1e/SaEpcVndX
         045Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499894; x=1798104694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
        b=OcuHYb6IBrgIpEH4LowRtBDo7ly0fLdq/MNACZ9PZBaw7mtV2O2GCmwBHf93FeTT4Z
         A8Mq9k/Z6s61LyNpbIiXnFYT3IJ0pPaTnjC+V4YLUOYt0hQ4S7jSuFReNe/nklknDEFR
         6EkEL7pE/Z/PlUHvSzX7JArnHRNjytxv+BACckAZaACsOd4VQBNzUvU2URlpnMAIBolk
         ZsPc6PWkNMv5KTO7lfzSpXDN3ycVYQhcRUwhd/mUTo4nm4r3KVf2FwZeEvaM4RDDiday
         mYLP6s8hunXpuaZk0/qvv4UQXmFzYF8ruNjnI1ZlM4mf3oH3jage8KRlz3EWfvZXxuOb
         7l5Q==
X-Forwarded-Encrypted: i=1; AL+hErHB3xJ8+hP7bCmcCvB2BrSj8oGclZfL3ZbzcnaHFhLb343sCXiSXCgP7cUWBJdE/RO8deu6bVNlAl+lok4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcVFSqnbA85g49ZQ5lOdgAKSOCDALe/Eh4q/vGlXvJBtfTzD3o
	PVzRFdqNiFXItGO53HMIzgeHz8oOk4jfNM7LAomUvWv9hUvmYS+LQy9GcaDAzC9vHHnfStleSla
	KgmrMhaST50ZrxiqRP+s2X7ANj8xTtytRFANus9nrXc0uKRz4YVoa/Mg5YFEpRxRIew==
X-Gm-Gg: AZFdTZduyh0CkXicXUQEmvkE6HtVOgct9Nlj/sQbn49X8g+pz2A5IMDrAw8SgAnMJgo
	Cqx5zITn++h6CB4IfJtSeAkLF7NExunegAeIOo7WPvuW7Z4Q4GDh/5VGJR2wZTa6SjdPykL6fyZ
	8JFAvzvrtg30wkv9LIHhnfsWL9ypo8XO5CcwKXehwKHdPvBB0i4l+1Yh1lQQtA/jNW7mZPgf7Da
	V4svdmCInR53tDOsiw2qevY0DjDeT1twNpLhzDvUl+GM5WXSDHGc6Bxispu8CTTBeC+Kdwtn/pq
	IsO8uNUeKF4F9jtCaw+BJeZ94gWYqkpTOlIMYOCIddymUCyIs4Yk812VbI58hYVwDHtxiZU88cB
	1t+wAJ/V7k4EXoQL62dFjNJ+8C7zhXy4xxP4gkGf9kFDDVSs5dOI5YygfwkAwhvGtPbg/fPnnOd
	l+xsQ5TP5gliL6go3a+Vnm8n7fgHNYMV6hwZg9FNb1DCLiuTJEUIh6ruU=
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431415f8f.5.1797499894208;
        Thu, 17 Dec 2026 01:31:34 -0800 (PST)
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431376f8f.5.1797499893744;
        Thu, 17 Dec 2026 01:31:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm11167866f8f.31.2026.12.17.01.31.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:31:32 -0800 (PST)
Message-ID: <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
Date: Thu, 17 Dec 2026 10:31:29 +0100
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
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
To: Willem de Bruijn <willemb@google.com>,
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Jiaming Fan <fan.jiaming@hotmail.com>,
 Yunjian Wang <wangyunjian@huawei.com>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
 <willemb.1b75332dc151b@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.1b75332dc151b@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 01:44, Willem de Bruijn wrote:
> Haishuang Yan wrote:
>> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
>> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
>> e.g. one with a bad virtio-net header, is then retried forever and the
>> TX queue stalls, while on the sendmsg() path tun rejects the same packet
>> and vhost drops it.
>>
>> Drop it in the batch path too. -ENOMEM still falls back to the single
>> packet path.
>>
>> Found by code review. Tested with a bad packet followed by a good one on
>> /dev/vhost-net: the queue stalled before, both packets complete after.
>>
>> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
>> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
>> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
>> ---
>> v2:
>> - Drop patch 1, the oversized frame is now rejected in tun [1].
>> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>>    vhost_tx_batch() call before the drop (Sashiko).
> 
> Michael (mst): opinion on v2?
According to v1 discussion:

https://lore.kernel.org/netdev/20261208044922-mutt-send-email-mst@kernel.org/#t

this looks like net-next material, am I correct?

Also sashiko noted a potential behavior change/regression:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com

which looks avoidable.

/P

  this looks
