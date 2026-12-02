Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217617;
	b=GPSaXMSkpBfW+h215hh7AUqW6xmwZb32CpYLPPV7zDQVNMxbTiMJbUtIEyzqyZ9UDFbM
	 +gj/do7nW4+n00KZaPHDG4z7dsd0R/Ow/q1XsmSwI4LAfrAo0lCI9zhKCwLRQqjJ+Zi9v
	 pQwYz3vdX11OvS2Ad3sRneo/2LGUYOdbz6iuPMcgHBhrOOAnok0Sot1b32KuOrhxLOhOx
	 gieNO+1shEYJx2CDnK44EhVhX/1u64gyer5gODhqzCpqCFUrSyCyEY2+nkpwvj7cNmVVJ
	 WoOh0/MRs6IRaj+PSsvYVqc+EXZcNWoaqK+jblz0BlFZxye7oOlgQSkfal1Z0wMS5hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
	b=rSP8cSAwOgvOLnvSzK771TGPTQ5+LML88v+mrRuXR5BCNDFCTQhZOcy//Xr1Ry6cekjZ
	 zAE6AvfPOYJbpjxZ+nZLh0gk1+APKGCpySU2xGgrC9tejH4P0A7ugib7x+QfxejOtHJOQ
	 oVV1ifC3XORf3jMEinBWmhEbCb715IB72nlAKyDXyNt3fZUEc7wYV4KDj1wlevdOOsjD0
	 JZT6kZ2XLR0fevRdZNf+9cAodkNtSfam5ea2CKZ7RycrB3IAK361gIZOSyGhbcPQec8xi
	 eVr1EVXEEnRaHIqiEdEXaGKFPZJJXZ4iuclnuNp5aFnYfIMo1kPb0fGOOm3mfR4Kmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A661606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A661606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4cc095c0bso21409167b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217616; x=1796822416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=nMTwJ7lUwJPBKx6uTxOwAMU877UEq+tbiLB/OtqXsizkRwbGYcq//wOknUWkPMis31
         ci0237wKhbH+0HiseglH4WpSAuiV3Hhwk3b/r+6iSsRtUOdWua+3IfAAHbUlmY6w8viC
         feGs2/7hw6LNXC/CYnj6PkYS3CrA2y5pWvNV2T9SMEHzOj8W+IkbUytADRyt7fM5wiT/
         DsKDY6FWJEwzcKc7R70xCKSG5W2EKZhUmSxZWatT7oJcVxlrRS5MFyRclL5fj6HqoGOM
         eFBJWlEaLP2ckVbQH5T2z455qJM2eERyo+8MUALXpd+nnto8pMWxpLpAwLodJB+5g8kp
         JnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217616; x=1796822416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=RDjPtr+8217WfVz3Pabee7be+MVhVYaZDMci1wmKC2rgQUsMLqDUBULkRpvqULZIOj
         dm87yCw7I5w3rNNP2rAFAi27z1lyuF1fxUc/vjaBlAhrzLAKPzlLBNuThi5MvWOMjV6X
         VHnKwHq2blRMF8A4YpPSOAiaQcwzt+lFarnu0N65kfcyo1hPyu2cVPyquCpBbE5pQT3f
         dhLskMsbGPdn8d3zcsYK2Lg6MJiJeaI6luJqj/Ai9RfJ0rUMTECwyyVAC6TZ5V5cQ+9D
         jwokEm/Ats0fAzs2nxL8Rydbq5jfm+OXgSU7YEz8pVNOie2PYmqLMUs49GzimU7uhnjB
         hsmQ==
X-Forwarded-Encrypted: i=1; AL+hErGgNl+x1VtI0QaW06YBn46RkYm7CilOdYx5K30CfxbGqU6/nuC5jkBdh54pOXdZLbUrmu+j3Y7BINXRXS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9POUpSFPWO4Th1/WfwJYusw7ZTabvZXW7daWndrjbErJcVtmdd
	XCoE7knEAs1TZqfhgV6g7WjbKhUWX6CqkEvrkJx/4Uz3AF4ITjuOThjc
X-Gm-Gg: AZFdTZed2XbK89wy7Mh4fvC6cc4OtBBbsZzlg+XUt4/5GrzT6tXZycm6KDtDmZmOLBT
	cY1B4ScfYhMnSUekz3tREVbaiFWatelOIVC29LuLtc0Pl0dSebbAKSSB8T9+GkRvwGKsvSgDbQr
	+R6N8U1dfp8ucl7EbwY0531/GDOgt2xlcKckhDQpdLeAKUrE+PMbho1IGoEyulG2FHbTC5e+l7E
	jGJCQFQK2pIoLBEuNowDrkENQrXQaah6Z/b6N2ozk4twHICGJt3EitG5MrUYcw4dznATFqNLywf
	+s8cN8PQcwlDxylBHrcnmnphVed3TZQmZ+eO1RSurSmenI/n8YvI2AhCmgUJ/C+PQ4CtJ0e0a2e
	SniGafEEBJQlLZlCjd4YMpzilntVmSADsEOpBZbiBMaoJ8cxHVXpOsNa7xB2dyeRJlrmXyfAFn0
	212AXwCrRtnKH+zeUU/upUdnvEoKpSdkUn9uSOCx/yR5rSMP7hKiHnqf2uw2lTvT8/pJ5gLao9s
	9ExChlu61eXVe15a7hWFLxYRsAHmJjWpGW4/aQ80iopJ2DMTBRSIgqrUspdBIdedk1nju97p7PV
	xRZ9cq01Rm+ONo9K9QUx/2vkiHQy8Gp/iA==
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b5204f1269mr157262797b3.56.1796217616215;
        Wed, 02 Dec 2026 05:20:16 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5c4a41536sm32504217b3.43.2026.12.02.05.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:20:15 -0800 (PST)
Message-ID: <1476db26-db6b-4c2a-9c50-22081a6b3e70@gmail.com>
Date: Wed, 2 Dec 2026 08:20:14 -0500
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
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
 <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 07:58, Hannes Reinecke wrote:
> True; but I'd rather defer the naming change to a different
> patchset. Lumping it together with this one will get too
> confusing.

I meant only the two new attributes from 07/14. The existing
attributes keep their names. A later patchset can only add
kxchap_key next to dhchap_key, because a released sysfs name
cannot be removed. But if you prefer to keep dhchap_key, I can
live with that. It's just a name... ;-)

Martin
