Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696853;
	b=YQTTEkxVib0/4doglbSazMGTJJVMXoFTvGqJSz2Cs0uabgMrN3HibQJEwx5pUPVzGf+V
	 LFkfJRKkdOQFoIqIFOof08epMUVpAg1nMxbrJrWsGuCUckJZREgURAUSH9plj/Lf+tpEZ
	 /SB/JkPWB2NZWd1BejJ7l2gwSG0mNAJV5bne2cLt6Ra4su4cPnSTz5kKZeoD0najAbVaw
	 z+krtcm/qFy83kAE99Do8krDr0wGYsOLpVmj+Eu4TaT0zKSsVSYaenhyrnqgPokJzGg8v
	 73i9PFh8Htn0V+oH+ML2dCRFkMffYmJt/Tw9OZgPUjwY20RaFE9gU3Na/ZiLfE7Z2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696853;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:User-Agent:Cc:Subject:
	 In-Reply-To:X-Lms-Return-Path:Content-Transfer-Encoding:To:From:Date:
	 Content-Type:References:Message-Id:X-Original-From;
	bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
	b=LU/kRtKe8Vt33l9qsu8E5oSxVfKD49KJf+Q8+XROGRDML4orvwDkDS8Kb9lfYInqIvph
	 M0I3cPIcfVsguv4xzvKTW4lf/RemnZYKqzDAxaKQcptJAZoGi/P6P2oXK6GNPCt4f3A9a
	 YPs5b8w6zCLVYm8HAZvZhnAHQQOsAhCSDZ4wHBaUYKJ75x2TCiJZkq4tWg3cxvLmzLoLv
	 b4+hAQCHxasNKsfcWms+SVqK12QoW5H4i0law+f2/NcmBKnA/sMBeLuqtFhrKmESkDK+o
	 BtpOmkavjnW8R8EWj5c0S6hZ4I1luFS6iGHjujRxxt2UqiJ2aMw6EvMaRtmwuqNE/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="fwn/W3nS";
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B6B606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B6B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwn/W3nS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796696847; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
 b=fwn/W3nSV9DJwm1NiFkozuSLXh5i4DUDZVROCVfz4t3cKzD+vkoosJ1LmJBYgquKIlHCfM
 gaSJmufuApN5rkZEQu93V424m/BdyD0L62NNwEGQaWV/oG56SOBigkNFD4ZnheINojCN7D
 0rmYvrrXgD588cB3h68Ub8UeDC2rnneQHss1CmLlrXHxF49m9O8I9Sc825h/BS+2A7nHE3
 29wMtYkgcTYKTJTxD2rrl5RFyJhCqOjGiPJljuhw710z7A2TspVXktszKowmt7d57P8Tog
 5tXdB7dMw+7Av2RAKXEZBMS4SgWsByME6G0l2Agd8dEnyHZSc4MDt7uGWZqAig==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
In-Reply-To: <willemb.30d4ad4cfe4a3@google.com>
X-Lms-Return-Path: <lba+26b176b0d+3fb046+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Willem de Bruijn" <willemb@google.com>, <netdev@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue, 8 Dec 2026 10:27:02 +0800
Content-Type: text/plain; charset=UTF-8
References: <20261129020508.70428-1-zhaogongyi@bytedance.com> <willemb.30d4ad4cfe4a3@google.com>
Message-Id: <3efaf039-32a3-4738-a016-88814bc2aa36@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>

Hi Willem,

On 12/8/26 10:14 AM, Willem de Bruijn wrote:
> Please also fix the same pattern in tap_alloc_skb() and
> packet_alloc_skb(). Separate patches, but as one series.

Thanks for the review. I'll send v2 as a three-patch series, with one
patch each for tun, tap, and AF_PACKET.

>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> This was introduced in commit ce7c7fef1473 ("net: tun: change
> tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
> af_packet and 37dfe5b8ddeb for tap).

I'll use ce7c7fef1473 for tun, 37dfe5b8ddeb for tap, and ae6db08f8b56
for AF_PACKET in the respective Fixes tags.

Gongyi
