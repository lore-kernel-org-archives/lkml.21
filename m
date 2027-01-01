Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777907;
	b=xR5JMPO1UuXb7Af07e0Hugxd48vePWJqxJtv54GIELaa/OiCvxHaYcAb+ArHnHGlJ6Gy
	 cqptM0ja8CKMCTpM3lBNS8vWkfpSNDTlxdQEeSrFhVqzn4owBXQTVqCel0tVTIzRv7Mn6
	 YOloxFZGDFE683TGfhF7wWNV803CjZojTnI8oJzV80BnCnLg51mUw0PUGkkzEU9UbI3rn
	 ygNYH0YwcZAYMhy/qJDJgcYkFJS5fIhacS9odhcdU0mVKqBpDhaUCbUmmTjEoxVsY0PX1
	 Yv4AKTKApFBDe5mN9i9T7RMSY9zYtkoXNvfAyvOkQU51WdV4UvDgMg9oWnJ/8UtjwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=WwnmlRdML5upotzcyS0eB4Yns7jrDI9lkmFDl2mrlHT2obRMwhfQ6B9YwUGCSvQm/B/G
	 dqLWX60lxJBW+9VwamTRIeFDz6weSamNyCrrwidMgMgSg+6OWHsaUsDHdqMnCcQRfHY4z
	 medwrF7lZuieKhFG1rTMxGr4cO0QEJnaG83x/7Xe2uSczodT0Qof2iI8SwMQ6iX4/EVYM
	 DuyFxOjiV+OZaKMwzAkO/QwyQtXmIqlfDIRIDyO92QmP04j4yVydriFxZeN04dldQEehj
	 MJis/fzRTMRzkmt75v7hokJL3tz4glbdAMOoWniCB1pGL6zxywMa01n4FHFTTvqoFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgQB0Yh4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="KQPN/21X";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01CD606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 04:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01CD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgQB0Yh4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KQPN/21X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798777906;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=CgQB0Yh4gD1xUOIz/8vI6M8ORbGdhz7R4H/9WxfJdZRUVP4IgYUUqwysTle9plhpw6h1uq
	SY7Q06hYh6SYHwMggj7owjen2uGHwq/2DAxdXWRLOLCNmvBmEtKWxNKrBqDOUFtqb4DumF
	PBhto3DUzzg6EwGfHTvLpgnbZ1xde2M=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-9udn21Y1P2mtwHWHnT4Jqw-1; Fri, 1 Jan 2027 04:31:43 +0000
X-MC-Unique: 9udn21Y1P2mtwHWHnT4Jqw-1
X-Mimecast-MFC-AGG-ID: 9udn21Y1P2mtwHWHnT4Jqw_1798777902
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so7090778a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798777902; x=1799382702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=KQPN/21X+Ws5Y7sDXue7GDaX8mZ7PuO6cRFFV5u3HCG9cJGd89cf6idlaTbJ3JBYk7
         jA5ieN/ZfGpRjEufKEyCHIXNGuTyKAuRXuPtNHKNQtdj/gv/kuLkjTF3mbGC4PTE8Btj
         ASwPHgSo/bvRVRw9ZyTLFAI7XWOk/QL010VrQJ/AwPyw6Ld/F7bvWYjR1XfKD3g0p0Xx
         WP+caheExSOrw1cwBiXDcCcOu1kHf6d2IIfbYyY/kM3miyoFIzxkab/QRUfUPUiEzDYc
         Gh3k1gVjfwK1GegGOBz1KL9eExEcoVMIkxsVhyYZ5Pz/8Cd3Ykr6NdtqAJQucTR5ZWPo
         u8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777902; x=1799382702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=l/V2QUaAm3jdrgx37wcPRc61uy8LR29A2HGXTmSYqFgVD+zc/KxULOtFKDH6ZMwm4t
         0qE4xi5RzJgI+YtjRZaMHYCBncNp9Qr5EGiS121Ke2wtcfPUBp8LIqZf50EPh/pBH5CR
         scXZvxt7iRhWd1gRBQPR2N1oSwcKztr1h/b9itrC+TPtPBIuStrjq/Z8vK2x2bp7A/yk
         B/3+d25/PsjFLbeE2eJ4f6kBBfUnrSYKuTu6NmYdFf6s0cmm3djVPZiceaqLAa/W9H6a
         lXm08lVzCeDwWXVt4FjXl4ejB7EyBsbiFWjW6I59eehLj7fHvpylwWgPzJqLat4wYnIX
         cBWw==
X-Forwarded-Encrypted: i=1; AL+hErHF6MDhDomDgAPXHBb9aKUI65CQH2VwEWRodoP/i7uZvNO0aEyG+sw5ogTE+ppQlgIl/QuvmxpwqVl2d6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJx1FhQgQQ3/TtFPUQOILNZpPG2YURARzlRxBkYeGznvAUxdnF
	BEOdP53zn839N/r28GJ2wktCyA/biPwxzTDdmRRp/7wxxe77USyNqhW/u9FWJwOXOtkF92wgWmd
	BGhW8Co/9R0QZzey3jcEH8SR3uiMb+1tTWPfbn0QW6+P47Owi5q0/BlP2GgC7v8Wnug==
X-Gm-Gg: AZFdTZdLPMuxm33GWIZ9zwXkpWdu8YDwNzeP3s8n1ZK8NkC33PJaBGlODE7KOcXr6LY
	bs3hK5Xoa6VlXXnYJIXSygj9Dn8ZnnCaY04a23GMg8Ti1nwQp2v0y//bbk2nedMCDQNdQNddXxG
	y45os8XbWjD0yrLMzqjs80FyDtZuVgnkkILQ84h4h+aVrSji/jTLVxLTfOtvm0viBJPcpapekhz
	IouIEtJpg7lL/8Er1K+dVBE2xdAd7TeYeDi4R3Pb5krUZIU/xWQY9bq8dbsVsZ2QS73+DMiGn/7
	IpCg8ymnGvOYN8icEyxOyiohmZsP0oTB3Zuy8+tmaDmrLxNMCwrbchUk883xaf3e3+4rElTixXc
	0o6Dp9ivawPmC/+u71UBVeWiaGi/0tTOhkIC+ojYEYERJVd2hDH49FGKCAhRqyGXwLbONQeaUdN
	5xL/vCtBsgRoPFkjkzxWEV5tD11J9kG+JliK5ahgC1Yt8+UzVBlWopwQ==
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949392a91.5.1798777902295;
        Thu, 31 Dec 2026 20:31:42 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949380a91.5.1798777901815;
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm2931960a91.11.2026.12.31.20.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Message-ID: <d22cd967-3b61-48a2-a406-fe9a3a7e365f@redhat.com>
Date: Fri, 1 Jan 2027 10:01:30 +0530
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
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..0c7dd2e9dbb9 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
>  		if (!val || len != sizeof(phys_addr_t))
>  			continue;
>  
> -		if ((phys_addr_t)*val == target_phys) {
> +		if ((phys_addr_t)get_unaligned(val) == target_phys) {
This fix for the reader makes sense to me for old FDTs already in
memory, and AFAICT it's the only thing that can help there.

What I wasn't sure about - unless I'm misreading kho_add_subtree() -
is that the writer still creates that same 20-byte stride. So a new
kernel writing this layout to an old kernel that doesn't have the
reader fix would still hit the misaligned load on the old side, IIUC.

I know a producer-only fix can't help already-persisted state, but
FWIW keeping your consumer fix and also making the writer emit a
small dummy property in between (or otherwise ensure 8-byte alignment
for the second value) would give us coverage for new->old as well;
otherwise please note the limitation for updates.

If there's history for why we keep the layout as-is, please let me
know and I'm happy to drop this.

Thanks for the series.
>  			fdt_del_node(root_fdt, off);
>  			kho_debugfs_blob_remove(&kho_out.dbg, blob);
>  			break;
> @@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	if (!val || len != sizeof(*val))
>  		return -EINVAL;
>  
> -	*phys = (phys_addr_t)*val;
> +	*phys = (phys_addr_t)get_unaligned(val);
>  
>  	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
>  	if (!val || len != sizeof(*val)) {
> @@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	}
>  
>  	if (size)
> -		*size = (size_t)*val;
> +		*size = (size_t)get_unaligned(val);
>  
>  	return 0;
>  }

-- 
Regards,
Mukesh Pilaniya

