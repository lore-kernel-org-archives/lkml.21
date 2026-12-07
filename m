Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651952;
	b=Y6EXzkGPtPLHxw7N2S0slnHfgA/g3xgIYY5nvRy7fIlHbqV4jpDRDRszmnDN6ptwwzVS
	 KhDJujw79La6aYVtFbuNUtojQJWoleLmH7EQSTYwQ/2TBeFewTSsPFT7B/yhsq+AdWpnZ
	 BIk/APEbDTcjRBmMKvaJCLC7rG5Uchiu4KI5N/7sx22R7wPfv2gwZZoQexbOH7Aguj53a
	 JZmsCE7jbBqM3iU0yobynAcCmpJJcIOrWCSx8eXG6DbmL6XeLZk0zmjoLZVBrxGapZgz+
	 1DkR3i7FwVKL6MIZuxcyeL1dtZhlA813HpH7+fRHWC1SHNmUOif5R9TqkLgW1Yz8K9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651952;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=c2UllErE5CpP/11hIpFy53H/ipD0VmmnRh7LHrQWB3UvWcSyFE5yZWamawZ7rekmmUkm
	 ZnPkpTfG4xTtMmy/W2bE8mcLnq+oLhEk/TduyAlHJ8Y7I/ehwOmRX1V0UmiYfmmmDqV/F
	 l0NfeJTtWMBQ5xQRVOR7b0cXjqt7pY2JcR7+HLBjN2jD8jYSFo4DjlgetuAlt1X9bxbt/
	 aaVPIVkwwC+/C9TXzNw6y+LDT7CYyLgzK357CJeCt/Cd+DMF0o+XNaxnXyzPfF4ARydz9
	 kYrgN4SfZgh0+Dj7qlBCG1T7HQZO+xqz4CGA+XlK6h5fChO+m+jExwOPzhytOwWd7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30CF606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=QGT9Uxfn61bA8tZLLgHQbO/lUmff5w8VPPkYXIcACWbAVIWoEf03ojV0e9N72N0LiCL/Pm
	y0+tOuGuSYXQIT5OcomFAWZh3lHLtMKxYTdNzMu+d9gCD+550Lr4GcoVCquRd1Z/UxipMk
	5v7P19ylwbuq+f6OLst5ShK5sGJPYVg=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-8q0hXqaRMcSXkAHuiAC_Ag-1; Mon, 7 Dec 2026 13:59:09 +0000
X-MC-Unique: 8q0hXqaRMcSXkAHuiAC_Ag-1
X-Mimecast-MFC-AGG-ID: 8q0hXqaRMcSXkAHuiAC_Ag_1796651948
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48df02b91f9so2918729f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651948; x=1797256748; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=Gvy6SR+B2YDd1fHfCB6OJl/D4zKMIq8hERoHldw9wWdUw4nLM1jOi1V+WvSQN4aOe9
         hRma1iYlLGasdA16rsnv/Upx+vFZA7vkaDBCWec7v0+t3FMNwl8tnvkPh2cgyNmZiMnU
         GPUlANIr8LWXyjG9un9Vn2MRlemIpEVfE1aBBsjMImpyZA3pA+N4bP1d/AENec3bRhCg
         5aeQkfDbf0mGK7KElpqt6LQhnDrsljVRem8ciC2cKDEKdW2LgImSbxdyqW6zFHblSH/N
         2oI8q7qQAiuNTw/qwBKyDCQF85mqyPX4KUN1WFDjroB/byjlHXSgu5qwAqw6ZPc/G4we
         ZedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651948; x=1797256748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=cGQ9twCf3+w1yGU3UK2YeQHi9pDUwgH2clPxgPtSRqxcs66xo0SZU6oFFuuPZlVCPY
         njm0ZAJz2GcuJXLUZhfdv6cC7YQZyrMPfZb5Q1I0eQSc2qTb4R0o7aXC2bOj1lHUEcF0
         AAavPTaqQR8C2tAaC9VHRnWmtdPUz511rFqcGd6RO3eiM+G32pcp1DP+sq8Y2Mhtd0qK
         hAlqZu9Rx+MAEZs22Mnwk8zcxCCoij07cSrm4DlCWU3arPvoJDFMXYf+toNVM6w6dWf3
         Pir6KxZLIy7Zg/vHu+1MEV2JCKM3izGiKFLRUuOcta5BOz7sARCTBOAWxyRSMZEgr2E+
         jVdg==
X-Forwarded-Encrypted: i=1; AL+hErE/jAbUb4RfxlCpGtdNYWnEBDVQ1l556Qt981Mg3UyXbJ0dDoEBaO7+loLBKIh2qyq1T7+/3D8sqD9aRl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdHgGMJ9t6paSXx5Rlg1cjyAOpEA9KJKot1rKPHz9AC4e1ygJW
	iU8MMoZMXj6rPEGek+uX/YugemZLJGZGG99XmyJpzffCrzN2RhNC3ytLYUyqkPfhZbOP/H/UlNB
	RiltPe2WM4ZgKnMbunQuMAZe8Id4LxCqLk8O7s6xSrzwM2/nwbkmys62MCO9AiC9oXA==
X-Gm-Gg: AZFdTZdaqSiBq+4HU7BpS5hZxstyLFO2KoOY6kn/l5VnL7I6YfTvCAkPfHqqbwEwML0
	g5kRgKpEDWV6TN8LLpKrXf4RnSuH+fZ/V0djbFPFPEu3Ovt5140ulNPaXvZLQo0zQAm8eFg+Hme
	4YTwXWYSjnJZr4pgeCI4so2GHXxgsZl5G0iN8zZkfLXlG4jmUQIfgDV8iEHZyehfARRtMrm02AZ
	GHDd+gL5D/QGUtdj8u5NkdzRHnwN6XIPIVhlwmhyms4q10MZ0adTc6vb2wIZ5pqzUorqjg4TSFy
	Sfn8Jvj60qCARkCo3eOW0NW24m+cN+iNCxQHAph24/992RLIIyJr4/aTaFdBDIvoe+LZbqL/EjB
	KgNNgq6Iv+dWRKGdqesp+G11usLfuhjY9JkfZ7eYE
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783510f8f.6.1796651947672;
        Mon, 07 Dec 2026 05:59:07 -0800 (PST)
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783410f8f.6.1796651946993;
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17025430f8f.6.2026.12.07.05.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:02 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>

On Sun, Dec 06, 2026 at 05:26:34AM -0800, Haishuang Yan wrote:
> When sendmsg() or vhost_net_build_xdp() fails with an error that a retry
> cannot fix, vhost_net puts the descriptor back and the worker retries the
> same packet at once. The TX queue stops and the worker uses a full CPU.
> 
> Patch 1 drops the packet on -ENOMEM/-ENOBUFS from sendmsg() (e.g. an 8MB
> frame on tun). Patch 2 drops packets with a bad virtio-net header in the
> XDP batch path.
> 
> Trade-off of patch 1: a transient allocation failure now drops the packet
> instead of retrying. With 10% of order >= 3 allocations failing in the
> vhost worker, a guest TCP stream went from 104 to 42 Gbit/s; at 1% there
> was no throughput loss, only some retransmits. I can add a bounded retry
> instead if preferred.

So we are trading a ton of performance for ... what exactly?

You send a ton of bad packets, break your networking. Why is this an issue?


> Tested on x86_64 with a program that drives /dev/vhost-net and queues a
> bad packet followed by a good one: before, the queue is stuck; after,
> both packets complete.
> 
> The issues were found with the help of an AI coding assistant.
> 
> Haishuang Yan (2):
>   vhost_net: drop TX packets that tun cannot allocate
>   vhost_net: drop TX packets with a bad header in the XDP batch path
> 
>  drivers/vhost/net.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> 
> base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> -- 
> 2.43.0
> 
> 
