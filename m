Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293330;
	b=eS+GFNc+TIvyUbaW5NpNsc5SLa6o4Fj7zNif1fA/fgj0szlA+xns+pEl66tmR+aWusje
	 9aWldwAk6SbCI2ldhE0NIwE80pEakdm3r7I8yup1PqJJgzDP4VziNCVhSMCMR5isM2AmG
	 W6/nlqsDuMlM3I8VYssLLZ9SslMHJJBI4ViKlSL0PJa1jEmR+mKOj0mxrIS1JWZtSmLni
	 GYdtynV3LQV05/OmiQlMG32/W68nbXouHxLdx6u6uUGphpYTPAkdGR0BBtE+8on3HcJbl
	 2zoaAgIBbqt3KKusFXHsq7QcZSJon54t0UUMw8Vl/zDhUY0nqXQFnMaUkGsDRj4EOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293330;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=trqre6ScrHAer9WV/oW/JCq8deKWdtom+B9aYDJFCBgOFsXCJJiOv+WvtySoUPMnYZxY
	 r8YxAL6ZolylQH9ON1/mNe1/0PtIfFJ6XyxpOYZE/dJ+Jf/Jd1Znt7KsWMHSPVUD4oKAQ
	 RnPlieUZoUF6z7jwfYQ/odfSysvr9FAeCiFyNDVAKlrw3/cKhGKiPFkdy9oAUtfL/eIpx
	 TsokxLEy5zmfin5oCkZLtyslLGKl9rTIk9AMFHa8carjrXqQic+gQQPG+JmSsZiOAky1L
	 zeDBSEeOZ018oGxXQa4aXZ8KOzI3kasa8FogHUPORrz0HHTQ7HQhmcwuy7pLoFs1diw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YpRd5WMQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588A1606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YpRd5WMQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293329;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=YpRd5WMQHpPwS3dCbqgD+D495xhFEn7C3TxWvRaLa9uRmcyj/FM4GLlDwqKE9ZyBE/kKxd
	XZdidtm0+fvt5j40XyzwIFqTzCsTMmvPG8DkqNH9cnT2kMGuZiA8ib4AkG9zLfoyJ/G/xe
	oVMgJRGGZcjo16aQhGBlgWGmSLvqqXc=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-9TJbqzxKN-eOGfLDVwKy4Q-1; Thu, 3 Dec 2026 10:22:08 +0000
X-MC-Unique: 9TJbqzxKN-eOGfLDVwKy4Q-1
X-Mimecast-MFC-AGG-ID: 9TJbqzxKN-eOGfLDVwKy4Q_1796293327
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so44395225e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796293327; x=1796898127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=efCfIwSR9FKb3PLk1sdVsfSOi2fuGJw2uq4jpbdsn8g2MBjFdXyUDmxpQ9FgEOFp3p
         BrAxTFJ7QffDo1TiM6C4edvRCe4HAYTw9jXa6bHxaGym4sFTCxgprxXvNMN3ah6EIAsE
         Oe2pXTOEP9gi21fl+TGvwIpPNPcA50CpW5gOpUO74LdygbEq2n2CfkC3eKIGfMW+zLFS
         SKY5KyQUy5V85Ax5qWsnMI2ln9oPW0mKB1baG7VFv7HUjDb/D2vh8xKuyTR2aVwQaB87
         mI2/1QuAxt2d1jo3fPe8Q6Bu7r0FRgk/dUjkkml5vGGLjmnoy0fHkerhxNHgee136oWx
         0Msg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293327; x=1796898127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=KptvRM72CP5xKeyp6ZBABYoPjLvuqLUXfeYDlNKuHzllqSSM8vQtbqP3AhBgkq8dMF
         QflxYFZud5BIrdpVenAKueMQYi7uAn7FGsycIN+PyJZYpWBYKh3Mo9UMKfKjWJs5oNxM
         1L3b5lXXVuFmvEptqFAr/Jq0/V0djgp8ym6M0yg+HzTBmMdYqTziGrgMF7jFE0pPEE6C
         DvTWSRB6Uxq6MvQ7nUy9INgqmu9twHAUMLdVmVOYgPPN7c7DtUTDn6BPvqkG6HxlnuHe
         m6iHnj1ib/e1A26yQCEaltmq/02Uksq5QpGFV+ji3XsFS4D2S4x0Ez26GjkTyeVqLckV
         JdQQ==
X-Forwarded-Encrypted: i=1; AL+hErGMgg0jU7Qi+LUrnamZDK2DhkmngKrLn5e5EGJEqLYd8aG5pwM1rhWJjJG+/GMUFlepNboktQ9IV2Ltn+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VGzykwSuaz1o8HqId+KSAdy1f7bZOqfgcy9ndw9hJRYz6kLH6
	uQjTSJ2CMSVRbmwi4t6yMHSRKSNrzC9Wh9RBzmMsUqr+Ql9GAZkcNZY5+TQOSKlAKcJfbF0w3R1
	OZbjCgeJgTCw+I50b0Gn5IiS+YOfxZMItLTrIKwV2U08kaTGR40t0iYvTikXa52ecmw==
X-Gm-Gg: AZFdTZcAIjMq8IAA+g92nv2oUv4N3PbC+z9AFXwxaugTWQKRHYCNSO0aB1ehVy/Q1Dq
	E5MhbwmrBJl4BjyI2RUVbG/tFqABTqwmPFuwVjgj2tT4OtBMSYCO/kzoyVwSMQ3c4qIK1CQxIrQ
	KL1wQjFg53ipD5DSMIL95pLYURJeHKGG5VdgqGuC9CvTw1PDZU6rbARuKGzBta+emyfkFeESw8h
	brB5LIdiJX9J2YXZZLlwvPY67P/TLTAXvi1x27HRVdmLTrl8NmeljyLVOGMJoeFcKQIPSyqe/3n
	R24V3dpkKezRK1OBmFq70fhvPt5Xc5FYYrIYEFkankRih4pxNSmfh3hZCKLbSSBn5d0Pt6+Obll
	Xt6NKSla6bgWR/dAJaLAnkfpNAutgSE/vn5vqNHEcY+MUbXKNyhy00Qf42hfxVUFZgc0cFrTanc
	m5fuE+AP2A2TPvWNOwIeMSBqL9k7nCQM8uHh5rhnupZok=
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36185125e9.15.1796293326814;
        Thu, 03 Dec 2026 02:22:06 -0800 (PST)
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36183945e9.15.1796293325612;
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm66302855e9.6.2026.12.03.02.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Message-ID: <1e1e6dd1-99d7-4d97-8858-977d73adeadd@redhat.com>
Date: Thu, 3 Dec 2026 11:22:04 +0100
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
Subject: Re: [PATCH net v5] mctp i2c: fix double free of midev on netdev
 register failure
To: Kenny Hsieh <kenny_hsieh@jabil.com>, netdev@vger.kernel.org,
 Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 11:12, Kenny Hsieh wrote:
> mctp_i2c_add_netdev() frees midev if mctp_register_netdev() fails, but
> register_netdevice() may already have freed it through ndo_uninit,
> mctp_i2c_ndo_uninit(). midev is then freed twice: list_del() runs on a
> poisoned entry, and the adapter and client lose a second reference.
> 
> Free midev only where it was set up: in the add_netdev() error path,
> and in mctp_i2c_unregister() before free_netdev().
> 
> ndo_uninit no longer frees midev. It still stops the tx thread, drops
> mcli->sel's reference and purges tx_queue before the core waits for
> the last netdev reference, also when a NETDEV_REGISTER notifier
> fails, and each step is safe to repeat.
> 
> Freeing after unregister exposes two more things the old order hid.
> Flows released while the netdev unregisters queue the unlock marker,
> which is embedded in midev and must not reach kfree_skb() through the
> purge, so the purge takes the marker off and splices the queue out
> under one hold of the queue lock. And the bus lock, an rt_mutex taken
> by the tx thread, was released by whoever called kthread_stop(); the
> tx thread now drops it itself before exiting.
> 
> The double free was pointed out by the Sashiko AI review of a pending
> mctp-i2c change, as a problem that predates it. None of this was hit
> on hardware: it takes a late register_netdevice() failure, or a flow
> key race during unregister.
> 
> Suggested-by: Matt Johnston <matt@codeconstruct.com.au>
> Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
> Closes: https://lore.kernel.org/netdev/179239912623.3135.11352652156626817288@kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
FYI, day-1, sashiko driven issues, at device reg/unreg time are not
net material.

/P
