Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113177;
	b=oRAbiapYlqyE72kNbdTWL1lqzObTMMANrzAWfoabi+WwxeqCg5kyVcxJgkzM0OQVKN53
	 rUCc+/SZdPlOKcN25DESFWFZoEdhEJCawxIhYB5lL9KhGMTJMrKpec7EllH/S4OfZ/wmb
	 PyfhFXNGYPUsonlFZN4nrUV2XYh71nn6Gk3zQCb6BpfSO59Aj2xnzsgd64oAehWTI0U9k
	 +PvE9dem8hy7LwZE6KPiTMvTIBMKDdypDUZ9zKB+qDNK9abDBSZxHhSF5SWZi46fWPBXS
	 HdJf/qZNn1EevQhK/n2JQSw5qTqyWStg2c/7l26KArNTg77oiQMu2Byy0wA+pRJrhKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=JXXznY/54zchN22LmV+wk6UL9E4sCoRaDg/trxSPMkOa8BJyeB8rGgVqEm+BwcUIg9ym
	 v1V35JxcD5linv6etRkPNZ0j665nmorR0QRkcKR/9sBt8vjy6Zqcu8n+pBnr1XkrbY2QK
	 c7hBS9t5sl6wXpGdB0OigV6p7YtzJ02UvgzRMtUfLEADVgTvWO2+oDORR/8X6yiEtGpsd
	 8PveWA7cvyrxwksguSD8tYL2r82t4K+gMyezQYQwjKH/Gc+hSH66s0qqlJ/Ge7t4SyOVO
	 mGJOX4abXUzUd9IjsrNJUuezPBaFfHRys41uQCPNOmJ+j6fQDPJMJoJasT+GFN187kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RpVagOv/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A333F606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A333F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RpVagOv/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=RpVagOv/Kkx/K94yY2tTUS0IKx7vndOlzYtZBLmeQsmDb59gcvoM9yZe3OVM4+GXICz+m9
	UaBKvR4vBiSDz/aewGSeOMOy5Ma1DwvUaRMnU87wotN/bwMLYvK27qpZSMjNK5NLqUjiXr
	O0pPouA5cOLTHuhOBKknt4fjkFO3JJg=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-205-M_p7IoySPxuQFQ8z86bZWQ-1; Tue, 1 Dec 2026 08:19:33 +0000
X-MC-Unique: M_p7IoySPxuQFQ8z86bZWQ-1
X-Mimecast-MFC-AGG-ID: M_p7IoySPxuQFQ8z86bZWQ_1796113173
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso9750695e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796113172; x=1796717972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=pzMrxQWWSVqXUdqzQfboz8LDgIwz2HKW1d1626EZMMImYuNqHREiuoPwCwxtFxwMJb
         CPmO6XVLGXqamZKrsda23VGH74YRXgprWn+0ANXA4VmD6DDYRRnGGwh8S0qZkeWOZ9E/
         emeyCJrwUHv1SdZLhSTLj3GWHrw8znl9LRCmFSJdjhXPCiSkCykdhsEXmXSyns7ZJSLh
         nNGQQUA9TvMCrV15OnLCRtPZqppxZfcdJL8yHVRCrUpNR1psS6WqqEYrg6eRrT4Svifg
         kru2COvHJ4P2HNBCIYdTIc/8Y+eR519iGc1TGCZWUQPea0Q9GlGaYqK+Ql62+JRsduRA
         HQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113172; x=1796717972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=ly+iHitmtmvcEUjnck+pn18TJBiygSXSM8qPBMd6Bto2uWBP3pl/KPCipcb/yuGMci
         2MCZbefy6WmPqthT75ZAFlzDRcT4unGzLyhljXck/JelTSVHibCBhsvz3aT+QmDpqJkn
         RR5b/3z2CR7CnMnBoDS/eG0qyKYBff4+BB55au+LZFdLQlrw5pqPs2HNHmtqIDg84xaN
         aP0QA7InZgVH10vzQU9dwXKEpOzYUtjpiGzVa1WbDmgtzyvDHXN8n84OkNASTtaYDC1j
         13MRrfbbQy8JGUObbXoPpkrrzF2QCIRWecf9SX+P3jeiTkUIVxPaSEC/rJwJAb32KBN+
         AUjA==
X-Forwarded-Encrypted: i=1; AL+hErF3hfgYgSp7DAGVbXsMC3sop+EpHIHy+GmsujBrc1et0CnfUtIK31M77+lbYc/IfWPTJYEquYGF33wJwyU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hkh+vPNtp8hy4VGYm+iX9EwDU6/LSv5eiL+oL7pcZGc8t+aL+
	Ap+A1sSFypQmjDQUUO03EXLB3f9s0xv+xfqmeCU26fWGXsMT4IMWcwcC2+s7fiiYMczWU4is2n/
	FbPCDIZHdjIqYjpbB+cu6QArk6jHZ5IpiAGmLMCL4nTjSo61YfshAk6Jr2TuQ0qVaxQ==
X-Gm-Gg: AZFdTZe++TbzyZ9hMyE8InHpJHLN4f3ctLHd+na1xSS+TYhJ4KFmSLl8HZ/+dVrl5O9
	QerutjxXoxuyGu4ZCLATCFHpdop0A5qdkRGcMA3nXGb1Bw3btdkPThkOC3OpeTkmI/X/AAl0zps
	Ry0jnRiIlBdbPujpvaCnFTCjCbVyCBwQ1mhvZmwQamV+QBDxbCrS/yX8MVQILlCLIDaIuXjoyIL
	zvFPyng+8eIrRo2mF3qmNUCkT3LXXd0cIv9AttqQgrjgBV8d6NIHW1zsj2kEkZjXNN8/PxUPemc
	ECj/HPiDxOlyf/TdsS300vNRgj1ll2JV6UQwvG3Vmx5kVfMTS2geGS4axyO/1ThIb+Fm/p+MyCh
	qfvHXBqJO+uEPPPDCI722OexUL1u9dGfM6pPKsx14vuOecQc47aKFR2yZzzyKyO5Km+HkqNHdaf
	p8YnJaqaZrZLVePg==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755879065e9.13.1796113172545;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878465e9.13.1796113172029;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1822827495e9.4.2026.12.01.00.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:19:31 -0800 (PST)
Date: Tue, 1 Dec 2026 09:19:25 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw6C274rBngi0Xy_@sgarzare-redhat>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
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
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.

Yeah. I'm happy I convinced you, I'm sure we'll do great :-)

Thanks!

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..5d7e26b383e2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29628,7 +29628,7 @@ F:	virt/lib/
>  VIRTIO AND VHOST VSOCK DRIVER
>  M:	Stefan Hajnoczi <stefanha@redhat.com>
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	kvm@vger.kernel.org
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
> @@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
>  
>  VM SOCKETS (AF_VSOCK)
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> 
> ---
> base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
> change-id: 20261130-maintainers-9e211de44e69
> 
> Best regards,
> -- 
> Bobby Eshleman <bobbyeshleman@meta.com>
> 
