Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204159;
	b=lcsUxfZkXQ5kmGXbVN50zTQT/7be92qDse0B4pBwamwOBn2acoa/mOisUp/NOG25IskR
	 Ca1n8WnGCsPdJPEeklKXMY5wGz+Kyi+4PVxM7pdNZgH0MOK6Cbm1BNZ/HXb7idDLl9jVj
	 Q5sJbyC5Gv8w3YMBNuCWmKP4y7t9FqRQNek4WymL/YGQa2n4qotXQtGgUJszsiaGM0cZN
	 px8hqhv6TsW99CKlHeYja3fCqqAuxkIA5/CLLVJCzVYN85DIh3V/gyn6vg/UXwWg6pgdy
	 JvQ0fvMhTqmNPkfJg3kOcsJrvje9FUdEvTe9NlVAbyGgmAUo36UgzNQIPlfP/cjcZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204159;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
	b=YJQbtoGpT2Dcc/E+MDSq6Ne0Ll9YPiV836GW02RAhfOvSTrk61s65fnk9rxEp6uINo4Y
	 T4gHXhNWYK0OELhnEdtb2K72/7LxeBKsyyVxMXA1dKFAa2pkqTwcYRi6qAN7AciLsha2U
	 ZQDs/JBwYUAgZci/8MBvjCnbE1vgdE3wnluWyfdp6+yLsf4cpWNEvPY6AWZZ+t4tgd/Yo
	 TSJpO5GlULcZuu/VrBzzT6MKTedpHDxBcbsn7P6WTfnkPlrfNBq5NyTWAosCNwjzLQrIk
	 5Aep5rZNdllKMzPWxehsZ8L41uF6qNRR787zOKSrVKcZ/9g0hpxQ6wyXFdlCbRtwR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6jy3mcY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEKgySB5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD88606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6jy3mcY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEKgySB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796204158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
	b=A6jy3mcY/6KGCJEht2GUeeIeFceXlaOFQ23vA8Vn6whGdRWM7xGHJtLgaLe1TW1Nvmm2yD
	u921TsLlRWy39gsgmMua3/0MtL28wNKEO+Ubsl4dDiWKal3UGOzGh0rDtBR7XpnUXz2uQz
	dNa8FDjRRuq56xL346WEV52buxRmYeE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-693-4ZpqAPgZNJqRAKR6USQPpw-1; Wed, 2 Dec 2026 09:35:56 +0000
X-MC-Unique: 4ZpqAPgZNJqRAKR6USQPpw-1
X-Mimecast-MFC-AGG-ID: 4ZpqAPgZNJqRAKR6USQPpw_1796204155
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso107403515e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796204155; x=1796808955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
        b=YEKgySB5+HgzGPzp6DsWGkpOb3BmOougnhxwDdqhTFVxpRDmozssDRj8mAGCOdd3Cq
         XnG9f5zqo99+6OfAqNj5CgVUXZqhpfmgHlbdmZGQflnSmrl5cbJGpqk+TEV/qURnm0yK
         eQc833DoFe/Svx04/HNYFNGc7JYStpAWo5vQmLjMkzKrvysjvuyKHaN/9TNzrw/TOBvj
         RtmKYIgc/ryQTJ4FPx01U2yAni1TeMutWJ5eQr6V88mPwdXUqzmTq1ki8JL5XJo63n/d
         nizotp+LeWHLWzOMKqUVJFQVD6EnhLYHcv63AKxZ0h6iohekHX8/nGbYltCVTPv+Fb/H
         joOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204155; x=1796808955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
        b=fQ/uCIHld1yo0IOwWU9DizU9qmugzLzIPVcOGktLB33fdJvu6v+fKI3yO02Sr7CH9w
         F4+YnPAlw/35Zs1ZHeqrMsLHwU450Gh1YGQrlXO2u5YZzRNivQs1D5mr+8iZnz+mkrFb
         CRwJucCETiKybS3rCejRgVniQnz6eGgs/Sv4/QCg1Z4AmBB58ZQYkkWkakPCkGukVY9n
         8yg2HyW9i9ZlPpzgVzgZsufo/MxDTDusvnGkTIrGP7YygnYXAwhhUBJg9qOSX52LcYXw
         StsIU0KRTGz3EWEgRmrXKfVF3VRbu8JOjWv3tIWvXAnLB7AX6gWFXvP6tlLN0+eM0kaL
         pTAg==
X-Forwarded-Encrypted: i=1; AL+hErEEEGOIWSuQZQP4EGvdTOPdzQ/UajliYsFCqKoybXrwcGrbL/2wacgrRJo8hHVlDC2nT81SyrcVff43l1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zDj6I7Yx1fr0swiNAaw0KyXa2EZ7ruCPxCcBkCX9iI8JfHbAn
	JmqDckuD9aYCHq6polOy74E4JvfpZMGyvGe9i3sSTKau9izRo51bRvfw7tTboXSMR6PM35NVMp9
	Q0JaBQJsd0hhgkzZJwKDiC98tZdVMZMFSh+HcntFUvv6PGPoTMeVD+QENjJWYDi8+NA==
X-Gm-Gg: AZFdTZfv2GRvldSUITdLbwKLNd5WxMdaOUGQ3E2rgoZ8RM76bP5F7kX8+MAzH7/rA06
	6VLUgKPi+gUwNKPX2BpQ4lfirBgciXbbIPQUrD+j7CmdnornExJzIgLzW3b8rgVrKjAS4BOnY62
	U9hihoGG7cil5BiZkairsT7UtP2RQ4X9JiCoUF3ePvcdMWPa+wPdmP949CTRPAgtqGqhEHcRQgZ
	I8JppsltAnPfZ1Z+fuZHvtirlcmx7FlsGWI1vkrMoNLv4uit0d0BuK/g1/PofY5Wbj6PeuX2a/t
	uBc2ux8uF1jwcWn3YZAgM4EH2zOoM8gqdJfyLk6ruoUA2P15HjADpo51V6ruGAKQG04NwcsIzV5
	hQddRW41ygGWw4xhJ2zLlg6ziYl1FU7W70MX031Ijv+YVj/sKCtODR5dnwmFY/hvUR7CDwaI0DJ
	1a3Aa3tfhJ6lsnVd8arHtsf67xVGs+UAjwt5MzJXXMoKM=
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818373015e9.23.1796204155411;
        Wed, 02 Dec 2026 01:35:55 -0800 (PST)
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818372545e9.23.1796204154935;
        Wed, 02 Dec 2026 01:35:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm75557435f8f.13.2026.12.02.01.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:35:54 -0800 (PST)
Message-ID: <7b2988d2-732c-4de2-8f54-8e6ecb08ef3b@redhat.com>
Date: Wed, 2 Dec 2026 10:35:53 +0100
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
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave
 fails
To: netdev-bot+sinfo@kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
 <179552388563.3294.14587394953378202358@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179552388563.3294.14587394953378202358@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 13:38, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Please answer the above questions. Also any changes to have this
scenario covered by self-tests?

/P
