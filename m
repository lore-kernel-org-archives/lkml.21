Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809622;
	b=n1GbdbY9YN5JtgBx2RoGFNFtieIBTygXZJwH8VpdHSiXnp4u9xWUru5etoHISeQpDrDU
	 bE8U8lkPcfmRu1W3K9dhulewOFDwWAUz51f4efzkpczGTeAdBGZ+bICYQK/2gkqLZWpvr
	 iQKqGvn2T3rqE7WVXmh7a7slGpF34CIMNsCFTvdUdj5mZplAkRstFbLg1eI73ALrOeby9
	 eMrDxJ6zVfDwQMbq62xxfDHOmuG+Y346ixVgobOUNjALUpbQfbJ5rj4g/WZSuL37pdx/V
	 I9wQ6XJl11YZsaeLQrCO2h1zT6zBgtNbj4LA5C2GP1Cq2TREAskZDvg8NQr2lca/eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809622;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=p8Rs6Dl6x3M+4mvFlZmy1/h9PBnlzqFwxOz//PXaTjqRgX/mpYqke96Y0jak8hH6asAs
	 BlPRoygTb2bGLpDAopUPh/PtoSaILGvy6GgWAYLSMJMvD+ZKLIoZvKZIrEGYy2dBNynTp
	 yx8nSpKnQvsN8G1DiJWk1NcPV4Y28mptz0GbR8tAiIpPaqz72M6r7DAAtkwWUQkVWVQ4h
	 nG/KQrElRVIW/1LY0GFNr0nvGkpAq/DGGs1CWyEEuhlEHeJbwae12MMO45ZNodfC4++3K
	 RSombE2aqIZJqIzmeJO3r7/51RUx7otPRYDWZmaeoVDJFNg4YZAEo1tfJWERk1YTQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="C2CZYX/J";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C20606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C20606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C2CZYX/J;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809620;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=C2CZYX/JoEgn2FX2FNbsybVgtqSJJ18bOsbKYN+GHSslV0J6desgPEfKMXmmpaUJyFKa9l
	NVnUMOxu5gEWd2r3KXyrkYLC14C2LQKhQKi9L78N0nQZayCO4lNsDTK41Ne5UJc/0WskcR
	D8lh0nj4+AOf5vooeMXM6JlHzpsGBaM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-589-2t_5FJXvOE2lrPWREnZlSA-1; Wed, 9 Dec 2026 09:46:58 +0000
X-MC-Unique: 2t_5FJXvOE2lrPWREnZlSA-1
X-Mimecast-MFC-AGG-ID: 2t_5FJXvOE2lrPWREnZlSA_1796809617
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so5749285e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796809617; x=1797414417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=s1OltB5FcPYm5KR/LUYw3gwkOD3eSoJofOmvTzwdiXs8tutl6v6Pi+WXL5lYsUkyiI
         5/nonVt9ch84n2E99vvjQCsFfKjP3N1kIoyF6+EHszWyCl1orX6NFZDGxz7qPK0SbXDO
         vezuNvEORVtK+vgckfj7CKDqIH7cfcqfKCH4HA02DZ2Ol7ee7jlPeA3xwRO5m0vF3tsA
         4jrx0wigOk9cNXXth+kmOCNMjMaW+bbZlC5nZrogjvkS766pPyj6er0u+GLwx0QMZmhX
         I3kcWSOYDru1V/7sBKlSRvG/2llRXd96LIN+K9+tVkCmBxR8f4E/dHiZAd17mNI+1oMh
         /Q4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809617; x=1797414417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=iUbT2YoznmiyuUvNXRQFD7qcwiBZQke7JALggA64NNK3f7KUU7kSfeqKl+QeQGvr6v
         PjH8eHvxe0NDYuR1ll9U6ReT78XOvLbW0DX1K6uObSji9BO5FPg6TDgtsk6pgaFsny51
         OhDRJclLczZxJktgLb+Ubfsbvsk2ndGw7cRi2e+nnL8No3IsIKrCivJS69w8sK3snuxf
         7WHJxm1Z8WFVvjYcfGg/1haUvVb4yeR5LgfiW/ij/iar2jvecYe2ndWwzIet7GcN4RLK
         /KN6yBnJ8tV2i0R2WGcZCmHNTKzppk+PU+458NLaf2HQQSrz6huxDsF0RT+ghtt27Fi+
         NaoQ==
X-Gm-Message-State: APuU4Z/VeQn1w99qiCmRgobWNOyZzkrzzyHLHlGoIpNOEAE94zPuQUHu
	iApAJPtlYli0TDdZpr/WvVhTcoq059e3MSVhihwKSCnhEKYAnB8jeV52+abUInsJT+IBws4KfGM
	+ZTavEgbOwqPHHD2zRnhH6wtc+kwjyQ934YLwoeBWhaX51EtLU72XaVog9ujvjpUNYw==
X-Gm-Gg: AZFdTZfO2bWwWwDMOOtdQ+hSAxYu4LTaCZnr8/VZSMNpBGJs+X4sqAyoVHolY8WqBKR
	bl0GMyt5gPbri/ysqNYzfWZX6V1gFGHuoMR6yI24CjoJcnZf1JQ6VOmVRMxnh9RvF++LSc9bWIh
	TCTVQ6VHKchqATu3u/tFXy8HCOy3pis2YV7cIyCRodM+Gf6YpcvQCXgnRZsQunYJBMR1hctyMbI
	I7yDQKElik3MPrr40G0x5FLeUglfbZLEuifz6ccHYrusQD6d1ptEbCEoHeLLIRDkNQ/JOzZS4q0
	BbWo9X9O0kVvtJgJipQDQpsIzb9H2U2WKBNbVYWkMpldFGPjjUGBgbC92DcAAojyq+Acz/QaAWw
	MomlQHVqb8QFOgfeF9kuDaBizOJFvYSjcqbJ8+5uZqA+1QdJuQBYTXllVNS2cTzs5JTSe6tKHsO
	M1H9PnO/b5phKHS+++bUwmeQY7PWtRlc+lFNreo/Cb9i8=
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39301965e9.5.1796809616744;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39301495e9.5.1796809616252;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm18713655e9.13.2026.12.09.01.46.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
Message-ID: <b36ccb58-1fa7-4c06-813d-54aff955586b@redhat.com>
Date: Wed, 9 Dec 2026 10:46:54 +0100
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
Subject: Re: [PATCH net-next v3 5/5] selftests: net: add a scale test for LISP
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> Scenario: an xTR with the mappings of many remote sites on one LISP
> device.
> 1 nexthop per site, half of them with an IPv4 RLOC and half with an
> IPv6 one, and 4 routes per site, 2 IPv4 and 2 IPv6 EID prefixes.
> 
> Another xTR stands for all the sites.
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
This looks quite resources-intensive. Do you have any numbers handy
on the expected run-time? We should be careful when adding new
large items to the CI.

Thanks,

Paolo
