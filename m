Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248010;
	b=lMVkQKKYx+CboUaltWJ6Z1U99qly7LTMPaf9/InrjipZV2GmP40uUMbF6CSd+IQowqFW
	 LfgKREyTFGu/tKOkmQ4v4TEp02L6Iv71YsZqYSouWxEpsloSE3VXum92QhYD6kpj1JeJk
	 Di5RhVAqJ9hzlIdyDjraTzT6SwuFKPAri1Ewagvn0uuerFqZnWR1Rdnu0g3PS+PaiYPLS
	 6Lz6pwhCC3F9Bxth+w8HjOpd30aSOi7elpT/K4qKnviWjcWZej5hFHuizEv9vH96di6qA
	 SSCL/g5/xmHe2wKIwrdaax93phtedT3eZifyBvyARLuWAXnHuODPpXFWBb/6z77sK6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=;
	b=dv1ItYMTW00FS5oOpAOpg7Cb7ZMzGQ4tNs6Z83OIOVzoyyALz6AbkxgEcODfEEPQP4yb
	 lVaTMbWiZH9De0mrKJx+bN7R5z4sQHXZrEH8EIsNan4G01+NdgxLxuY6oVf8UZZioyFLJ
	 /V7mFSKK4mB0J6wJxoOE1AyZ6KvSZFM/gl7tsM2CUvFPxMAeFq+jKNLEYPVQt5+IWr8jA
	 6S5s+/q0VvCQEijrp3nIXVr0jhOL/DkDVAZXQ8JnjRUhGfNWKD08HgeoW/J30vEqGOydK
	 i21tRQmMmD6mxy1aiO6OeooMkDBYVBjFiw3ABWiWhlKAz/u3p/xm5+wjbj8IoBstWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGA96+36;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E518606A696
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E518606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGA96+36
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b74ecc7ac7so3640927b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248009; x=1797852809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=;
        b=wGA96+36Pz0lXITvWOiG2fZ15l1/dimv8RcUzIPdVxF0qEFaQ4Ho6qg8sKOpK7GXYR
         0Wl2VvPNKvg6eDBO3F4KOvrPn61cUH8WyV3oMf50GyTC6kux6DXGQ90sJmBxYWNM9iTA
         kdRnumkwUMXWDMHVRiEzKXMbJfbSztx9677VAUmXbTHAfdJbu+3KetnDgcHJP2Bl5EF6
         c9ChHKSIiebyaUTL8jVYiznGFsXtvYYPnDAKtjZIONtJ+mt26j1lORK9h5zNU33TX2aE
         qLrmU5svS5bKN3sbhvxQ/eCfSaCjknNg8A/twB3YShAEhtlkVXLXICEw949NQ6ljJJCL
         1LnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248009; x=1797852809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=;
        b=EV+siWhdvqwzVqUgX/gPgSvoF0XPIoSI+KslQL6Ep2s0vfjL3ttjVl3lKcHvWBm7Ai
         V3Xc4YkhYNx4D9uxGsC56DGjrI90TCEUxLUiqkRbfq8cUTgWi6MIXpHz2ONIfSnY2nAI
         nEqhmrZheFHLe9wVm8aPSDXuspCbJ6ZzD9giMRputQ54Lqm8W5d68WZ92fqjEwYXkIIR
         DBMKE6lDGNL8g0aVqCJjGDTW1NaRBDz3G4mDJd/Hz6BD9ZcrmmGp0SV+3/xMnNBny6d7
         xE+BVsI3LPgI+Np40h3Z88ZGH86ZTsWJ5/uw5+QPaAB2odHPmItEEXt0YrHNENikYL88
         XigQ==
X-Forwarded-Encrypted: i=1; AL+hErGcMNGB/7vkDF4slu5JYQPe+1KYFtTyY4u3dBz9cu3D/0tscqNQjIpKxCSkySq52YDmjY1NhWqID4Vg2Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw9m3yrmiK/m9VAp/JKMbMlldaTRLLOrsU+Y96xspEp0hth+mQ
	9J8Mv+bFTxxjUgf7Em06UTKDmDZoV8xokChWhqXkskdjYDP9okNIL4OQ
X-Gm-Gg: AZFdTZde5By1pzf1lNmPVraUHzcYS1MjAPYhnvgyvOrukIAPdbqIbV27295BS1kphAR
	gTIjXzm4IrM18Ym9dbAkp0s9TYNDfVVMIsuZUUXo+xmzefSQNoU7ce+O3xt86UEICBTawTsF7Eh
	GOM1XphbRaStIb0dBL72Vzgm4CmE05+GM3R3/f7idtjLiI566MptlgMdc7tAvv+EgCmsN6rsVx7
	yD/d8VHWpBqaXwUjliE3Br/gQcFRAWS945c4Hq9FqqeMf4k8qvv0bolDfzzDN31tRdwtDq1Ut0U
	gH/ulqGHHeXjve7u0XY+8Hf+UWqFnLXxJMVALzjVqw0tdWvda2ZRNAHw9glIbyGJZwJXloOnhO3
	nb6PTesIpzpL1gQ0Md+LVUFwP9r7hCJf2A5HepuMMro1QZDWyGeSspQ4PjyN4MqZBi4anjuHrk/
	5M6O14NhdHx/iTObXHuLbbMPhSTOVqmUxPUBxdXJUC7avJVN3pIvMlONrzIEft3dMCza5qb39jV
	evMWtGVN5hNyzpyM+ycVA2WcR66eCvsruTDcFnPL3yAYdCjXQePNM96Kp8WsXsRKsyC9whkX4Ln
	PfoGSGtJFDNv91YoNsj7dsVS2vpaPun9RvMBrgVfehlp/5w/KRIWOLuk
X-Received: by 2002:a05:690e:47c7:10b0:678:fc00:8b60 with SMTP id 956f58d0204a3-68067e2c732mr1365671d50.144.1797248008393;
        Mon, 14 Dec 2026 03:33:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813533sm23614277b3.18.2026.12.14.03.33.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:27 -0800 (PST)
Message-ID: <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
Date: Mon, 14 Dec 2026 06:33:26 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 03:33, Hannes Reinecke wrote:

> Well, yes. But what I meant here was: we only need access to the key
> material during DH-HMAC-CHAP runs. So in the controller structure
> _any_ reference to the key will do, be it a 'struct key' or a key
> serial. When using the key serial the key has a completely independent
> lifetime from the DH-HMAC-CHAP usage; whether that's good or bad
> depends on the use case and the current policy, I guess.
> 
> But I'll be reworking the key handling mechanism anyway; Eric Biggers
> pointed out some issues with the current handling.
> So current plan is to 'duplicate' keys for controllers (ie not just
> keep a reference to the key but an actual copy). That allow us to
> work on abstract keys (ie keys without a keyring), and each key
> can then be revoked/invalidated when the controller is reset.

Hannes,

Let me describe a use case, to see how you think it should work.

A user keeps all secrets and keys (KX-HMAC-CHAP and TLS) in an
external KMS. All hosts and storage arrays get their secrets from
this KMS. The user changes the configuration in one place only: the
KMS.

On the host, nvme-keysd reacts to a change in the KMS. It fetches
the new secret and updates the key in the keyring (keyctl update).
nvme-keysd does not know which controllers use the key.

When should the new secret take effect on the host?

I think it should take effect at the next authentication of each
controller that uses the key, e.g. at the next reconnect. This is
how TLS PSKs work today: nvme-tcp looks up the PSK at each connect
of a queue.

With a copy per controller, it depends on when the copy is taken.
If it is taken once at connect, a reconnect uses the old secret. If
it is taken at the start of each authentication, a reconnect uses
the new secret. Which one do you plan?

Martin

> 
> But the actual details are still being worked out.
> Will be in the next round.
> 
> Cheers,
> 
> Hannes

