Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145278;
	b=0J1/jLOm3rAqW5fFsPuoMkZ4T86s9Qg/8E9buqNDM2l1HqtFLa70Tp/mcJEG/KTeBdZr
	 SchI8jxJA4jdCo+OW/bpaPF/ccY6VURkgODkf4zXVv3kvwJnEYPWEZMs2PKYNAusX/rnl
	 X6XtJxiIZOi6ZNRHtj4tnFoHV54AO4TJ/4EBZ9tXbRb4Ul8XhVwwH5N5k0C477492fqaS
	 P34ui3D0jR82G9SQWkd8uAez/P71h/0c+puNqDLH6WO6xZ2smhIX5Sras3TH7Jn6jjjMi
	 2epsZJ1KLl8mg2evOvo3G2jl2lxa+4LmKNjMrMdoAzvXqpBDle53Ug23yp0z9LFetjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145278;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=CWYqGWc/ORXE+DScKGgOOC/BmEuc0yDu8RT/4ydTgp5rBTf44sPMrjLCxc8vYjRwgK39
	 s1w9OA3Y2tLnUMTYEV5R2t7+SlMfgkx+FEW6u718+5GALSA4vZj2pt8milG7ZZH9OnRZw
	 NpXcDxISdhAqMXDQ3UwRTurMDo0+BrOuC3aib6+z66OKW2rxzcYxqLWUMfLfbRLFFMUdR
	 m7fnAdgVTxlDxn63i3xLlyuOHwy6nLOUANONqbvY+3n/uJOXIfMzIuAkDVDUh92kTqH4a
	 907JFwDNWNe404PmG3Wmzzb52d9De+OSFyRf4pP5jQndKR33s9R8wFi6S0LLh9z94sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F7wlUyqn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BED3606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BED3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F7wlUyqn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796145276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=F7wlUyqnQqW3o08Jf/0+VnKnVoEzBUVGfhcho2C/G/QJUQ1rLAYbuwiC87VeuK7+lN/Dcv
	dNVNo7C4w5O8A7fkg1ockmZPCGhdQVvxTd/VG2ofPFesY+DahD7yRgVUFEGLhP2/dzGieZ
	ztQXSX7tlZt/TKEwFik0DTPmF7rxR3Q=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-WVO2YekVNmidTo0IEWhQtw-1; Tue, 1 Dec 2026 17:14:33 +0000
X-MC-Unique: WVO2YekVNmidTo0IEWhQtw-1
X-Mimecast-MFC-AGG-ID: WVO2YekVNmidTo0IEWhQtw_1796145272
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so9780145f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796145272; x=1796750072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=KgrUx3MKo5Fk5mtQgt0jCourwYqHbsuOmkWLqfcg9557JDh/+jPKx7wU8ZnMZrIFHZ
         zbcXc3Lsy+pyaJnsy9jrq/nVOhsJ9cd7Qvm0kXzVBl3mgRZDJnrY93LNkdo53ScZYQCj
         6ba83oPTRiA9pG0yw2cftxvGfMzrUsIhTYTJ6b7fE2HDeatataO28TaqrJwfx4/gkObH
         atwbMLGxyYqAhB5sS5Q/mGtEO2ngpQRRcU+OwWOSMvnn7jac1RcpWdf0UUs6TpqXGA0Z
         l4rwj5AC7ASgUoCgsZBNusvWfuVUl7ooIXsY15ojovSM2g7uM7Zlb2KfPobuK/f6evlX
         RhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145272; x=1796750072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=q7A8S6Z9arnlEAgxsvsoDdUdfZSyLgq0jIt3Ptwq8xNGR3Er0S1ZF6M+2eDsv/xs2o
         je0rSwnUgODxbJkttYU0533hs93VUcaFnYvTVeRqLSO2oivVliSNj8ADKGtzlgPG0VzX
         Lf1XgrVOtsliiaFctNP+jdGI+/5IYWCu9+NlXWj8lzwYAuVKNt7IJ8iw/qBIjLJbNWhk
         1rdhlwt1LkHGlbbGNAtinC6QWd+D2F3Q2DHyVXqezPEABjICxXM+wT1BjsOUDphkhXAU
         xJd9mLxlOt3srJMPC6FatG2oy5kpJ65jnkVH1kD3Krgvy+RWhCw49bbPrut9eTjurNyC
         0PRQ==
X-Forwarded-Encrypted: i=1; AL+hErFGdgu72MnxX0XTYWeraR3BshFeAB6UarlJzG+eBFaQsmJGZukxZtrzZrxyMm+Uy/IBGNLoxgvjvUK3KG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AjCx8/fm//6DKNk2AbZ6HcT51ags0iYAT7Wck512jbuujDDg8
	YjjzazS+muwWxBpc1NBUWBpUuBTIMYW05sI82YvIhsSraiKp9am0bELA71YRbmlnxRPRXmEgd8L
	Wo91Epj8NzDoamtKMAdwWiFkMqqt7iEhvd0PN20r4xv/Wa6/6w0OxdQqHUGSHKdnPqw==
X-Gm-Gg: AZFdTZft8GaZHJVGbJntaXRRgsvXz04bT9VZVWt81mYfpH806/uJ/WtLliEliFZ1va5
	2PZANEnCXriJwtuL0peCUTwWvNRIkEI+ofo3rq0rlpM9iexmXm+j0iGFRV2JOea2x9q0qJu2v2J
	i1JqSihgvJSePvT5ON6ZEdiVwxkkLsgsUN1BXdp7tfASdKypmeeQF0s+HuTfWTjNNYaHkQMkcVZ
	VHLaY8gEE9nq/HBTrI9WRh+L5EJfwEBulzUfvz+skTPi7vTkhcjO630u2O5yIKlfALlE4VfNV/G
	dUt5SpwWXyS5up6lVbba/HECfSyImvuUhCQk4acpXvWNchLOPsUP0tRx37okf6UVg/Qwyl8JE8i
	/WWuG64eocZLnQ07NwMzpH8FsRUx4L875MDLlvZScJKSUYWgVK3Wo9FOOL0qAyeGimxanR+SF7F
	XgrzLheqHCUcznDA==
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047879f8f.29.1796145272289;
        Tue, 01 Dec 2026 09:14:32 -0800 (PST)
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047811f8f.29.1796145271739;
        Tue, 01 Dec 2026 09:14:31 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm46949361f8f.43.2026.12.01.09.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:14:30 -0800 (PST)
Date: Tue, 1 Dec 2026 18:14:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Bilal Hashim <AeeSec@126.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <aw8AB7LztgwYqBbd@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
 <20261201115614-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261201115614-mutt-send-email-mst@kernel.org>

On Tue, Dec 01, 2026 at 11:58:42AM -0500, Michael S. Tsirkin wrote:
>On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
>> In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>> assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>> hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>> waiting for an RCU grace period.
>>
>> Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>> its next pointer while concurrent RCU readers in vhost_vsock_get()
>> (called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>> vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>> This can cause RCU readers to:
>> - jump to another hash bucket or terminate early, missing unrelated active
>>   vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>>   to reset healthy connections or vhost_transport_send_pkt() to return
>>   -ENODEV); or
>> - loop indefinitely inside an RCU read-side critical section (RCU stall /
>>   soft lockup) when two instances in the same bucket are repeatedly
>>   rehashed via VHOST_VSOCK_SET_GUEST_CID.
>>
>> Fix this by returning early when the CID is unchanged and calling
>> synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>> and re-inserting into vhost_vsock_hash.
>>
>> Found by manual code inspection.
>>
>> Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bilal Hashim <AeeSec@126.com>
>
>Some process comments:
>- pls include net/net-next [PATCH ...] to indicate the tree this is
>  against
>- send new versions as a new thread not as reply to the old one

- answer reviewer comments/questions before posting a new version

Stefano
