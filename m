Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148790;
	b=lPAnGQEm/4PKm9GkeDJeYmv6SZqEtkCfy6i0Cod6OraBdHRHKIWXNe+ZFh+UyEbZkNK/
	 2cMfNE2vcM8jSshOWij8gbAsZa6Jd2M1U4DalE7KHYehvIT+jHULbUpzGd5gMvm8szDxJ
	 mRPDPNoUcR50s54+CjISODNzlDCj4gTaQl76qlPBNdNtVz9Y6HnipdEboSJXAz4ECE75R
	 sWQ3Gc4HHE2+/HQxhACIe7JGAKSv0osUiHKkNviWVlNgxPftBZ0t6AAgrGEF4MoRLgloi
	 OS2qqhyQPxu5+q8YBWEoNGzXtqdnSKg6Gu1f+x4T6thdlWvnyMnV+tCKHH/pkAuVAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
	b=n1uX6Z84XNl67mOs3zVoJLTrlUx5iuWsE1R7spJ47B4lliSPFC3RymSoBgRqxeYgb1Ql
	 1RD1q3iRCkfRru/imMFcYR3k4uMKvWXdWriD0vp6I8xdiTsdSQ5ZEv/KYMb7+P90WtRvY
	 QUqQJOdhB+Y3x4Q5FM4+JbUDtJ7IvQtlt3MrVG+XXLzK3tXd48UwEPF014qx82qhefjsw
	 IF1FZnVWcOj+hEcQWywabtBSGsaQgh7kGJ3WnFNaBq71eAuE6emX92Mgn+4Vf6IVMydhj
	 d42vWY7S0aV5wdXFDA/BoKCfNvtvvhSZxMw5EXHxGn0BGuf66I8NmcKazUuOfdjPuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D937606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D937606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3407696eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148789; x=1797753589; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=lk2Go9Jsas+cWhI2hbKuSVOhIFldz/lJsiXcEo4NqxGdINC6b7RbbtA1sJrQbQawtE
         dgaJS0zJmKY17l8V0xHVsVvXz5t58D+B3iRf+OCxDnFK878g3XMwxLgP0I7R4d8d2VHZ
         bgq3Nw8BPegeQ/DQ5DXWP73G1/LnyFLLi/CxSnWd0q8ZLIWgsDly+wzS5NGhq4zSij/h
         N7ZjRpIqJiiNprLDU87XykjBx6RplbTAszY3ghOndhN4BVTwQaRrKrK0Iquc/DeDFsAv
         5ZzNcbZyBpMsu9cKW6mVPR0YU7+5wWVRxPoQIaeTzTzHYgGAgCfhb2THgrXLoWF/m6u8
         D+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148789; x=1797753589;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=DjZr6142Smi11OFy+QIH+9J1gQF2XSOktABcilQi3rz7pIXjNIOP8/wcfphp0Ty9U9
         v5lhmktw8E9sY5tVaeTVj43qFOhOjkpGS3sx4RnYRCp+2ieRG9xmEYxYsWLNS65sCdhj
         TMTz96qhYrWMxrD1lZFI+4Z0vQT/bcGO+tTO3VXjPwIw87eAb7wcNjffwKV1GJ2GYNDR
         NLcgDlK0iP3ZUmGuQdwKPbEzBCqoyKKx25CwzeRulBvexmBdlPhC7KpB5zdckb9FWp1k
         k9O45ElUbE0JnPaq+W4aMF4mus3j1WpQaWpZlIk7gRZk1We0t2nqN1m7Sk6NisVc2c5O
         78lA==
X-Forwarded-Encrypted: i=1; AL+hErGQtrXDXU88plLJv9wiPsT6teDRcpqoGV6IrKHi/NKCL8ueT9HroaBTpBtZ54kjgOJeqM4guQZc3ZnwZtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2knIZxTg4qiO7h2XTYN6TExY2SoXyR0QB2EGxzc1/VXhjbFBJ
	ZmDtCdjBfcqGmyRSJAxDs3ua8kzPoccIjIjKDlkMHddy2qqkQ4TpZ/hI
X-Gm-Gg: AZFdTZcpB+CmBu+bzPMUu1DMICVWZcbu0QShYFxxkuftrR/Zu5h8XJ0c73u8eUHU8lM
	T8GJpsnsBQRaiPsQfj1MnGpzp+plJU9eLq0WdzFzM1+YCIwkuwS5tBb5tbYENXmvuWFhadibICe
	OFfYgG60S2gHADfsepdZc1+EKGfqz1kSxQzsHiJIf5UBW7CeO7TUPK4YMFSx11Zu32Vs/Mqxx44
	GgNkIR8V5aPLODulQsy/Jn9cwseL+PL/GwoputpjrAOJyBNaoGwVQ5PmmDkJgL2f5/x/EDqAQNN
	G+7BV6W86BqV3//sm4sUYeDhDf7BdDPcyfghqhSyYNNjnvcJffWwFJ2CGiGk83VrEBFrx3WT0Hm
	9/Ztb0v2H/YdoqDeEAr/mrKS3hm8POGsmjftVpbG6CWgD7k09cvr2i7eY4tSlwShtNWNwZEHJj3
	l4R3P0r0UN1f9VN+QXsRnGLbHr8DS/qWUKtSDWxNdPbDRxDwUtaEKsRefX336Y2qbRsvhp+AIVK
	PgE6vvU8JqdQhaqV3VE5AFe7hDpBH5NJgNqPTx8S5+3ehmwqI/0E0vlHdoHEQh6h8JdMdabSLbH
	fNU4BbWkxATr7FwcRBekY9eVEUUsPBa3KAdsWtoJR3RHD1NbHNU=
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr3792087eec.15.1797148789019;
        Sat, 12 Dec 2026 23:59:49 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:63::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm17239156eec.17.2026.12.12.23.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:48 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: net: big_tcp_tunnels: run sit
 with checksum offload off
Message-ID: <ax5Qc/87aDPtuhul@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:43:00PM -0800, Haishuang Yan wrote:
> sit was skipped with checksum offload off because it did not use
> gro_cells on receive, so no packet larger than the MTU was seen there.
> Now that it does, run it like the other tunnels.
> 
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  tools/testing/selftests/net/big_tcp_tunnels.sh | 5 -----
>  1 file changed, 5 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
