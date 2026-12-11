Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=D8OtAmMo5ksyxUudP833iVUNmlxCaJ53KAZX8Hyyo58zmzoze33G6840e/2QB3HV5mAQ
	 qyrFoesEqv8GSmpoJU2SjjvaMDBdryCho9R5INnqTW+ig7iqhbAhS8PX2FjZUdkAUE6ws
	 i0d+mdDtcsQrF/X2hG/OEfD6fHr0q/7QNH+RxR8FhepdWr4Uzz+R16Vny5VFHMtWWvZoG
	 A2BuSAprVUzaciLj79rYBaCAXuhT6IAh8ky65U7epjlt8Qtut7cQcyG9HzoH3vqDsEOIc
	 39bRI8oONXAGPR7r4/24NK75wtRVTfLuEkoRPkvOzZKiqvDzN8OxuSZDpYoSfEQx7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=07swBGxLkfs76th9rVXKhvgz4FQZt67NdBwNZslvf3tV3Ffkx0SLF6eDZ/xb98PdiMAZ
	 VGUN4Dk8GhUJ9q2n1eIn4B+BLNu3WtpTvBq8VMDH3RCMhHCBXpAtT1f6Hovrh0DxU+bfh
	 8ZsoV1CHxv/Wo+6W/fZKrgsPiof2N4w3MSS28nyFzx+5HRHYFSMrr/234lJK408nJZp/1
	 xGzZq+l57FwfV8rLK+8SKNQyGf+gvWxKA41Uk8Zdn6zagh784RBl5gJ5x7Euhlwp8PQVn
	 defHtSetpu/J0O8kBlBPlQHtjEKKlnRcRnxX/SHM6P2XY8Pk45O3CZU2FBZp6vaRHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32109606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32109606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=SWOJJHBNTml2mAYoYZlE1qrIEVWpM6oJ5dbzWoi3wiXVut5PH0UVJnsm+W+qN5hYrZb8oH
	5oxbrjY8GspDuHq3G0a7Aizx5LwRds/zvvPEENvAgYLx9ryLBoIUivTXVLe3ZGWpSzIbgy
	uDQTcubTITfQhc1aqtO6zvlOBgS+7TU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-86-7hkNtMtVMkWxt9kgT18bZA-1; Fri, 11 Dec 2026 10:59:35 +0000
X-MC-Unique: 7hkNtMtVMkWxt9kgT18bZA-1
X-Mimecast-MFC-AGG-ID: 7hkNtMtVMkWxt9kgT18bZA_1796986774
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so2913165e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986774; x=1797591574; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=IxaZp6lz5Q4EGiQ6XvptToIvb3Ie/fgsX+TTR0bOp9RzdCK1EJkNwbaxjjBWJi0dKQ
         fWKzsn9Zre8TdmWl2kzutqu2aZ3+s5vO8slJ1thdB7ge91VqVrSlah8/3ECahmiFUFVV
         e5B/7qSJdkTGmbcYEVdyKxdhLMCGtlNm73BcLKG29iUzfFM7x9VTqtM32laV4vrBOT6j
         vgvBoQuZThTgzh2NcgwQnAzPq91Glw9P9SBz3VSRySI7+unBnWymWnwYB84ENXjY+dAa
         ZA+2CmcXU21mEnU9oYKnnprfTSTJTWQ/L2kj0LHg4mwac+T/ZqiLo6Xc2PB/RM0nrHvh
         FF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986774; x=1797591574;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=hLcZ/Y0sw0Jrx+uAj6dAXzuIOTQ4g3PkYM1Y0VgXs9xJYSBl4tteTVJj6C+r4qrF9k
         U1XPrq2ZntqciSWHG96YEZ5DyDoCQWeZt9/S4pcL8jiEPxvywgwJTLRw8tZzMKu7ZXEi
         pqSd+PoEWsUbYITmNYRaR5KflUUjlPXTKVLcIAFqomPy0vn/qVHzdHuydcE+jb4XeKuB
         yDOKs5BNjzTwe48QOIwKe+Tw9NnzWzBO1K+2WsfVRSPk/x8SiG5KCxwJJW/CSsMsES4L
         cnoIQeNEtSrcqA04oDs2ary1cNLh6ZslGqZTI2TxUdn7DVmwFoFTuw5pP4klEgJ8rOh0
         +X7A==
X-Forwarded-Encrypted: i=1; AL+hErHoOvEYEc6DKz1ItkHl7AzKi539qVjGRVX4qg6wPqpBo8+fWX83BOe0/PVjjsL2m1gen6Q/cYXzJM245ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S7xsr1Q7KP1COdXh2YhHVnJVE6gjY5bZHvQ91gAubO8lTCgDI
	xI0nOLifAB1h2YUlCd/vBJrR5TCkhJJwNTLBImjmhylxncMcDaCzM9U14ZaiXcq7v3llz7Dgxex
	SjsGPzWKFuJoa5G0cBbeM8eSRTy1MaVOObtFEY834a0DT9KgB4DVpqK5wbpFzWItitA==
X-Gm-Gg: AZFdTZd/MdNMBvBEC8vAQawij48m4iq5WzBZ2c8WRCLpS1J6j/3kDTsadFev4hPMz1D
	N3rgWM0MDwj+ThgOKSi++xYuRo4UUS+/y1AI5xL5I5kxQIV57tf5CaR4dslyO3ocb4Noc1IpLsj
	2KjJIBvlw1M0YwEIpoll6tT44QEXPb8NLTVP5h3Z+lhdlTegIaxM+mPOpKccwIfGgIFa3EwGha6
	IXs31I9lh/sq9mzrtquTJUIicMIe2rriRo2TJaAoq+C5ZU29kjM2Od5Cwu91gwpobfw6iFJCLip
	GnDastr8Qo5FrkYEnJyUeR/Rs2dMggKqDLrLGh34bIvZY9h1VcOwhGEWUAFECIoP2gaApKoucFq
	f+VewnRdUpqNQCiI9g8Dj7NYAPtQqD17AEyVCVDQJszTSOPPZAlU9fQ==
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16910295e9.16.1796986774378;
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16909945e9.16.1796986773872;
        Fri, 11 Dec 2026 02:59:33 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm4863386f8f.13.2026.12.11.02.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:59:32 -0800 (PST)
Date: Fri, 11 Dec 2026 11:59:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axvXbpa4TFiraWd4@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
 <179630003262.439139.12879743486189024236@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179630003262.439139.12879743486189024236@gmail.com>

On Thu, Dec 03, 2026 at 12:13:52PM +0000, Krzysztof Woś wrote:
>On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
>> 1 commit for all of those fixes?
>>
>> BTW it seems your LLMs are founding the same issue in the last weeks,
>> so, please, before posting a patch, can you check if there are patches
>> fixing the same issue?
>>
>> Please test those patches already posted, and comment on them if you
>> think they are not complete.
>
>Hi Stefano,
>
>My sincere apologies for the duplicate submission and for bundling
>multiple changes into a single commit. This is one of my first kernel
>submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
>checking net-next and lore.kernel.org/netdev first, and I should also
>have split distinct changes into separate commits. Going forward I will
>always check net-next and lore/Patchwork before posting.
>
>Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
>merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
>accesses to guest_cid") and Bilal Hashim's v2 thread
>(179614298864.2872.3567081270371906851@126.com).
>
>Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
>two small notes in case they help that discussion:
>
>1. On Michael's question whether synchronize_rcu() runs on every VM
>   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
>   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
>   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
>   reassign an already-configured fd. Still, holding global
>   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
>   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
>   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
>   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
>   unlinked CID until guest_cid is updated.
>
>2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
>   catches cross-bucket moves at end-of-chain, without needing
>   synchronize_rcu(), if other == vsock returns early. One subtlety is
>   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
>   same 8-bit bucket): if two instances in the same bucket are
>   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
>   grace period, a concurrent RCU reader positioned on them can bounce
>   between the two nodes without reaching the nulls marker. Also,
>   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
>   publishing head->first, so rehashing an existing live node (unlike a
>   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
>   updating guest_cid and overwriting n->next.
>
>Thanks, and sorry again for the noise,

No problem, but please post those notes in the related threads.

Thanks,
Stefano
