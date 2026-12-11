Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986725;
	b=JebVeWL4SdLxbw1qaAsZcsKlC1TdbuybNsZh73xfO+hw8Zk0nJ9EfSdvwGQU8M3mbdef
	 RdsPRm99QqksN+4fRu+tUEqQk9fA9nCRYzSvAQ425AdxGLIi6skOsg7njbiIVeUt7GWqA
	 d/Z9rmO3muv0dMQenGDpBPgeL70D7CmP8FdzVAJ1EcSRx6uNkHuyCpE9zwQwDrOTErDS8
	 TzNG72uVhQISxVHTB9yAYtwzqFT0fmlxnVLmfQXMrRW6ifl/64Pcoi18KbY8V9ifuRKcC
	 B3wOsO6G9G5PFe5Kbn+gHp4yJ/euuzCgULkdGXSSCNlZKc7OWnEZ+deRnarSJN6+X6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=MeRL80pwzmiZAn26zcnjJ5sXBJUUlEMpXb1uhRhsbC9NVNaaU389DQSegWc2YZ99godO
	 /jRtnmUWfNI/9Cb+8PN9IMB64+4GPDLiBMBAXJ9/VpZnGsDlEu0r0EYyU3VJed+SrrurC
	 nc5FKcM/s554iFa1sMXu+1uBhVr3DvQp0o+xjZ1PktmcRI/oGMSJiZs2co3jsxUtTzue+
	 SL24MAfBUdn54nSFRvsoPckBH5Pt+N46PoQ9y1dbGKrZqGDWunDPvasjoXnt5rllncp2X
	 Yk4vgMJkqWmOnx4yMcB13iX+uKPmikKDL+vouyVUMiSGPN0RVVdHLBBOueVL4BB4Gvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55261606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55261606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=LOeNIoTQYA/mXeNACk1IFRVTd5OLuqDPD3JKGpr8VRhEFYmDLN7ybs5igI5VnHKTRyz04n
	xufWRG6iPyIGXVCALDn+x0EHuGPmw0v4qxNLI+LWplQzLP38kpWPyvk0unnrzERGcgNszh
	Iy5RceAix39NC9KMlWkwiF8nqvyHd3A=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-338-rD9tewbdM62DEofB208vMA-1; Fri, 11 Dec 2026 10:58:42 +0000
X-MC-Unique: rD9tewbdM62DEofB208vMA-1
X-Mimecast-MFC-AGG-ID: rD9tewbdM62DEofB208vMA_1796986721
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso3794595e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986721; x=1797591521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=n5OaEUygLuqA7BOiANGw02G2QEtY9HamoUSrMzL2evnFqkUeJ3duZFHF3uSeiU2qpA
         Qk/9NqQqXhenyJ1CbAbKK6KQfHm5KADW7ZPydFvBstWrJOr8QVwcwlOoYLjTUR2cwV9q
         oUsmsUR7CUdq1xBwmWjWikLE6IStxp2dUHbIjpDZAA/MjSHYj4oLaK6jDm+JuAV+VU9u
         pr6TcvlLzPG39muveszO1jJxBi3S5fKmG0yCmrl/w38jw/Qhp/6Zdx5MLYRXc91/sCho
         4uc2Obx8685g8RrWrYLUbn2Au6JitbHe2P9LYQ65Xtna5USTk5KG7oooQvlPnmP+hHz3
         vM1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986721; x=1797591521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=AU7p/BKxJozWbweCkEDd8/c+k9SxQoz3MYnlZVxKi8mdvFEsLvbiJpopgrbuL88GlT
         4Gr+SPqOCqRNeomLIcz6WRfVRxbilleQVIeVC7K7+/Ys0qFEJvltSWd0hwcZ7qMc9fk7
         QL1VOrGByFk6m1rYX0fj5uNEzN5Viv+ZE2EkQAvw5jNlpn7SKyAV3yMfE8lfsR1Io4O2
         rCPakhxbP2TexGHs9gXolNbZTtoiFkedA2WlDjJ+DGUpRYXlrpDVN4326ounm17cAN5i
         MGAurZHbbfBHKChE0Om4KtKKNVwsyBC7ynBALDY+cWcYoSBkMHu6nOHZ3h2DwlzwQSPv
         Hy0A==
X-Forwarded-Encrypted: i=1; AL+hErG6hot5E5NWZel9t3EUo46ZCZZg3w8j5B2MgH9Sa5O4QqbXdWdVMgOApGnSKNztYJg2cW4QlL139VbS9fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BIjsepPNBpIgNkOer4NG0QaQ2zU78vzTlmphYSCMu//Q0rZ4T
	NuB2Ce0IIuUSU848qMQesAMjOcq8CZ+Vh+244cfwi5/DBFmXpxGwz3q7+w9rd2BAyuE/d4ILQZK
	neTma2zZXcluoyr4H+oeWDhXc4msxa1oQdSt2aSF9sk0qBx8AQiisk27A63nZuhx0kg==
X-Gm-Gg: AZFdTZc5z5m1xruF0zxInFNZm8u7FRIhwfbkxzIRzxbAYwuTZKQJeuNMtM0klJYwbtj
	/KuxVoscsI4XnUDK2KbBJUUJyzs2ADod6L2ZSoo1c6CZ5WWGgWMst/uKf4Kvw1DxlBtgdzJVf8w
	SbL/xj5FJcNT1dGMf/k8aPfAEFIa5Zv9AlUYrnIAyEWkDpPaPoiH07iz/3Y3rXB8yp6qtKp1Ow/
	kxxBXRV4BQq9GMBTFazbIFr8j2fUpE0+yvSssXw2wiJj3D9ULkMKJOWSILnNtbMdhpwPp9o4Eo2
	9IhYjFakWKMhUs0QMlZNq5K/IuJ4xgOxT0sGTr9AE4atKYaJE+VVU1aKIaq/gleXaipAUcKDCw9
	49/XaW2xwg5fnGOCrbI5p1e3jJYyo82v0r/13W/tBc9h1OXiuyRNP5Q==
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22428285e9.15.1796986721508;
        Fri, 11 Dec 2026 02:58:41 -0800 (PST)
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22427715e9.15.1796986720985;
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm38437615e9.0.2026.12.11.02.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Date: Fri, 11 Dec 2026 11:58:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Bryan Tan <bryan-bt.tan@broadcom.com>, 
	Vishnu Dasa <vishnu.dasa@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Message-ID: <axvXL9RvixeF1Y3Q@sgarzare-redhat>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
 <axLn6cRuGGSMBisR@devvm29614.prn0.facebook.com>
 <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>

On Fri, Dec 04, 2026 at 08:06:19PM +0100, Michal Luczaj wrote:
>On 12/4/26 17:18, Bobby Eshleman wrote:
>> On Thu, Dec 03, 2026 at 05:32:16PM +0100, Michal Luczaj wrote:
>>> Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
>>> vsock_transport structure"), which constified the only vsock transport of
>>> its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
>>> add multi-transports support").
>>>
>>> virtio_transport structs are immutable, move them to RO memory. No
>>> functional change. Value added: less .data, fewer options to take over
>>> function pointers [1].
>>>
>>> File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
>>> Sizes of .text and .bss are unchanged, only movement being few hundred
>>> bytes of the transport structs relocating from .data to .rodata:
>>>
>>>                                       .rodata  .data
>>> vsock.ko                              0        0
>>> vsock_loopback.ko                     +384     -384
>>> vmw_vsock_virtio_transport.ko         +384     -384
>>> vmw_vsock_virtio_transport_common.ko  0        0
>>> vmw_vsock_vmci_transport.ko           +352     -352
>>> hv_sock.ko                            +352     -352
>>> vhost_vsock.ko                        +384     -384
>>>
>>> [1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable
>>
>> Thanks for following up on this. All LGTM. Sorry for letting it slip
>> through the cracks in my series.
>
>Great, I'll wait for your series to land and adapt this accordingly.

+1 in thanking you on this ;-)

Stefano
