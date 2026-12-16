Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447624;
	b=EkKlxGvc3CBee3VICWnpc7lo9cXebqSA+QF/SWeUOoLF8ENOLA0tEnINF/r4m1ZRd2wL
	 +9uqKNrY/uyKG7WviFIhOgIeDY1NxpimkNeKXFzV0H1SPJ7lnKcDm6Ow8sw9aBb3Mk44a
	 gtZZwqdO4U5jg2VVrjKqLyDcyqsimUADpM4rqbIrPPJ777zrWRsIc/aBoEQ3rZbj5HDbf
	 K+aiUaHs9pPEW0I7rKLR28pxSNhgpXkj/jlxa+7x/AGb253RuAfAuJRMgzUTlTe2EanyP
	 U3F/yt0ZGO3JoTssuMh/IDNPURw7+4ptTuo8hP9PVLVWAEtmQEjcqyyUyXkyNsLw9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
	b=WvCYpNZHK82W2V5W6VCTAUD2WyU2zM6ndWo44bkdFCP7XtGoMUCcFXdfuP8HKztCUTtv
	 ZjRUla39ui4CfNnZwq9Rcw6RnAgn3MP8hiVZqGk2NPprmfjOSFQiYqAxDQoahbA955Y78
	 N4PLO9TLTXjBPvprOk/x6FHoTP+NiuQjySjXLayFof+XDF5d7eMccjc46xo2nwSJbFYdD
	 7s8STSqJKU7S/PPu3FFAKe7IpPcluwNTfao22Wt4a3180Ctjydu2hzH0CboXC6GBMiXzr
	 VcOtOuX+WZA5oucS8M9Sv98lpQnAZkUOaDPpzFl9FkvhtEGk5SR1uzX0M2AOahq084A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58;
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1854C606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1854C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923e770686bso9410696d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447616; x=1798052416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=kvwwyg58gwdtYw2lC3OGc8d4Eg6cRZ1Gwp+2E3M2wHLIugsL7G21myLHgr8BXqWg27
         PdAN70C9toMXfzDLjdHkGh9Arjwl8kn7bxj+10vBVeuICs1UfzT+cGzAo+cbUeOk0i/t
         qNvY1D5P81YNL1e70kxKaaTnp4u1P+5kFfd0OMbnV8Q1QZeU37PCtLdhujt1k6ZML9ey
         FEq3Sy2NsDGK5Nr0+lEsiGW5guWnxJzailHeiF8am/1ZSi56GPvXfiUDluA8/OSDOv79
         Cxvw34xmp0S62ZKqj6sNF94EtHmiVGYpZJwJ71syQdnFjXgcSX3gkW5HbGfhz6281Qet
         Svmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447616; x=1798052416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=CTH1opuLkQnb5X7aFK3J5dzQNumwbwGgWBA+5HuKJsxlYoJZGPAzPypXCM/yeg5ecJ
         XEC9SUEweV2uYGfCvIny0Mqe2N/4y8yMIdvNR5RV5XztNMEABKYE8N4kNvE3SBtaCkOg
         Dy4Uj1yYJHlKq4QkYGm0UIsg9Rf4xN5poJTVQDE/BkC97EMFj9De3P2IDmvZA44q0lMB
         Z99WSDCcaZZC9QHL3zQd0mNMrojbxCowYrs5Aa7zHLZlKgjUT0fDUsYrbw6hj+U8Ep+Z
         dBQVh1JNEwbq8yTkuHrSc0YjrQLgrYGPKYpg3DnlnNT2YtE26fUz8JE3NOwyeZy6eWd6
         3BjA==
X-Forwarded-Encrypted: i=1; AL+hErFm6Fym5FZ4qNvbjxqTaUnXsu39CSo/12Muih3Z9+DVsTvR/Io9gbcWCNWo+wQGb1MmnxEW0Iz9IX2RXDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpYjtJ/PFettA9PxSHDG/XvbepdVP0eksl3koRP74jRFNkdzEH
	UE8zmpVQzZSZdN9C6SfgB2mLvdSzQVl9VUMfD3+WcVx10DDS1sUFMLhv
X-Gm-Gg: AZFdTZcZmbLt5f9an3yHk5PDcw1UwuL8219PdSltANNqZkA/wkoMISJxUkgNNEWpJZ6
	hIfDh16QB53NDgPycBJh6GdKXZjZWPavLBm/qqJbbWIdwEvyQxN0Tuh2JEoauRUdnzHPieGg3QJ
	py8YA9/3FuSMC0kwg3Tp1PCeda+ncc5mzRPGxlS587Du03NiZLADZ8PrL9IxnKW3mntus0+D+1a
	varPZvkHyxtk7jmu/M4YguSAfh2cfbjNjqW1ATnfWYeuQt4PuQxPKjf9uGZNe300t/5nqN0V9Dn
	t7vfs022i0wDDfJ2HXPsc/L5Zr5KmGqX/7P7HnP22PNwq/rf9YBquk7cKLKdSOKjxIw1lqShv0x
	tg7MiS7pITdkd/sMesZcgImgDQwBC8CAaBO3l+2Zt934HZnl6lKJEyl1rJNr1L28YEDRAoCXubh
	/GTr6/q4P4DwG+fSLPgEJVp7hCouE/2EH7GTSnuhV8sYrn+8gVxw6MumDLTxzEylRq7c8QE7UsF
	RTfjtetg51Eu7y0g4OYYxAND3UlScxFi2o2Z6y7ZSUvHh0lYKROEyA+vyVaYBah/TJTM8SDNsnw
	J+cs6Mho+OWOw77oPSB6RC4scQuEF4oM0vGbaOL5yKEPO1JKqmhMQw5ol1HxbdWKjCk1yIa9oqj
	ILw==
X-Received: by 2002:a05:6214:dc6:b0:924:4a58:456a with SMTP id 6a1803df08f44-9244a58458dmr5443566d6.39.1797447615550;
        Wed, 16 Dec 2026 11:00:15 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841f84sm24463936d6.33.2026.12.16.11.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:00:14 -0800 (PST)
Message-ID: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
Date: Wed, 16 Dec 2026 14:00:13 -0500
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
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 13:46, Jarkko Sakkinen wrote:
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.

Some background on where the keys come from today. nvme-cli has a
daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
them from a KMS (over KMIP) or from systemd credentials. A systemd
credential can be bound to the TPM, including a PCR policy.

The plaintext is in user space for a short time in both cases. With your
proposal, nvme-keysd could load an encrypted blob instead, and only the
kernel would see the plaintext. That would help for locally stored keys.
With a KMS, the secret arrives in user space anyway.

I think this can be a follow-up: another way to create a dhchap key,
while the NVMe code still finds the key by its serial. Hannes, do you
agree?

Martin

