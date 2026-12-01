Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132274;
	b=XohNhlkK2jrMT4YM9JWS4Gk9+104EepnUImqS2TJtNBwyiugm8G7SOQptuNZbW0CpzKa
	 ZBU9YjdYLJl/5/HtWuR1d3ZlaYj2LWiVMMfEuth0XAkSIc8zx/gyqIYvt4UKUd/9rm9Nd
	 CPK3QNQK2gbkQI71jukjCUEd2+jNz/WyshrTo2KCWSFh1OCJ+r0xYDBywNawq6vNheLkQ
	 +fx4r79jXZXnHTMiJLGCEKQi6bbPgFcWifKqDHDorQ61gb2LgX7LRRAK9qrDnd17Mj+ME
	 BbyfB+S05DjEk5+nOwhOGrx9Gy5X9ZYGD4eT+AgrgT2mRcmTZ9nqOQSTsM9BOj7GXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
	b=eJPQMYpht8j25mRIpCUGNaJWqZdUmMnLH+X7I+oK1nuw0doT+HZ66F8TkbziQ3wmkiDq
	 QOqGTjc9VcPD9+pwDGVE6zRAYTtJLuTk0TKyvvmWAdaEkyl4gfKIwbtDzMxg4ObbFbQ4h
	 J1pdeJ+GeljJlRu2H34suFR6JEKoAjms0tbVO85qRY9IjTL160fhSNnqtbTFgKmGpIpkV
	 iP0PRibEQYjk+vpEbxnsJV8PLN/lbaXv3oSraZrEII0SGHT1WSEh5WYgGpPpDDdHRP/U1
	 fOxtekKU9pKCOdG/n2O1byE0XyV4XK/avPWQ7UyC0zIKlX3JmjTLPFO6J3ZHrhNjWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=esb8ICLG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bZnN2yaf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2738606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2738606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=esb8ICLG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bZnN2yaf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
	b=esb8ICLGIRe68kwp/KM/Nh8KGco/IHMJqLxPrjOJST96AjkBRgYGbWI6SErUbATjqCztca
	vBnDUD42Tla3JDd7bpcUOrus99yEb41FbayVGqYHKNloTmLd/8/DRB6UvWLpEQTaRhzBT4
	tbXSaXwJQtEeFQU90H4ye4WDP2do5UA=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-159-xxU_lU91PxSjp_XbNecqGg-1; Tue, 1 Dec 2026 13:37:49 +0000
X-MC-Unique: xxU_lU91PxSjp_XbNecqGg-1
X-Mimecast-MFC-AGG-ID: xxU_lU91PxSjp_XbNecqGg_1796132268
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso84614235e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796132268; x=1796737068; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
        b=bZnN2yafl6IiYo+D5Cvht6GmBVSRLm0xBBuzpLd4RSqnPtEC9YbY7g1FWgSqwh8a9K
         wPvHy9qFyJxLsaeHNMwOCgcco2jN0P576QkjVkzN/qCnAb7XUAo9al3yyqkBEZIqh01D
         nTuirHhdNd7GdaPArGJmlr9maXKj6HPV6S3j6DYtlXJGaduR5OVFcf0dbrK2teFkHSPz
         Tf6zdPKlAfq43NI79H5KPPNt0RJUlilDAuPzvGi5FL72cOWFOk7e2dngZfBg9kf+tUl1
         nXIzdWU+kKge93K1Ar2kanwY/eXscKZv5BhhoaVyRdoGY4smGqATxLEaqLhKWsBKBGc/
         huqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132268; x=1796737068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
        b=VqOmyQI5ekw9LLGN5A1Wgs9gFAefzpzMb3dof17hAYPEZ+5avvfBOs12zLBb+cBrj6
         gNuCItRWHUeKddqxkhNxBSyygucHvJ0Zl/UVcHlBvS51yAn29kUJn6OgzupfgfNaYbeL
         3Fg8AcDgInFrAA4QlEkpuAZxuMO1sMhEspXv2DfbSvDEfEXvhTuLErAX/S03ciEWzyz7
         ah8roKEIqe8p2Xt6FmHP8qR8+bMKoJhjsbcM4VuG6fsrihVdk/PwnikEsrIDjGsJIIFF
         tBTmCBgHL4XvS2QbhvTE4dSNmfsbjhcriDqnCxuPgYMPqEmA4V/vQFs84nrnTT1qnBQp
         2Uxg==
X-Forwarded-Encrypted: i=1; AL+hErH+a9PjFqfOrn2Dw1jJNX/KHFn9GgzYZvFgnxZ4sO/qVyEa+aJXkuAhwNZYF3/4Y0Qhf5sKm23P5RHx/+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LXxkpKAyauclKISpFu3STbwMMuqmyormfcmSPsjYtHK9qk8UN
	fzOUT37H724C1iqLDsfbnlxjCJRBx8CYQGmsluFNZ4T6X5/8oF/S0i0NVgN8nwn2f+ya4uKrreA
	HNfsp6H+AIS4Se17RzclFtoiXy+EuCvUnpnDI3H7q2pDV7/+v2H1jjV/vgGApM5WypA==
X-Gm-Gg: AZFdTZc29yhBva5/DVMPQZyClb5LEHLRrtq9MYKyimeA+Gg7bEH4F0d/YY4Xua11lKu
	A/aAXUaeb50d/WHtw7GrrGhC/m23Ig/heY11dEQCWM8AFRf1rOe6EkoJV2l0h/u6fDQayt7dhG9
	CY0sZR5GHCgt+u2ECMFJar3h5cuMAQ94nSL5oTQ5gRybM4+YExnoLxU2QTk4RH2T8kVbBu+IVWv
	PMYguah3TEW+0tRT1sHq8V7xUf7yV6+QGP1dYwNU9ndMOnaIN82QNSAQUHNQ14pJRUjs4ah1vnJ
	WSSYJsu/oxjG7QI94USsa2SDe+PG869+KhN+MG8Dk+XVxOgqHjb7WJYLKjlSPOw3fSp5eUH3RfA
	I03wEzpoLo7EYNYhG8GWCxKiTqoueHe6l9vTeGTCgJQ==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr808431155e9.22.1796132268195;
        Tue, 01 Dec 2026 05:37:48 -0800 (PST)
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr808430365e9.22.1796132267565;
        Tue, 01 Dec 2026 05:37:47 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70163896f8f.4.2026.12.01.05.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:37:46 -0800 (PST)
Date: Tue, 1 Dec 2026 08:37:44 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: chenglong ma <longpareto@gmail.com>, Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] vduse: don't set VM_IO on the domain file mapping
Message-ID: <20261201083731-mutt-send-email-mst@kernel.org>
References: <20261126062915.209-1-longpareto@gmail.com>
 <20261130095135.862-1-longpareto@gmail.com>
 <aw7MYSW65vDbUyhM@gremlin>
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
In-Reply-To: <aw7MYSW65vDbUyhM@gremlin>

On Tue, Dec 01, 2026 at 01:33:27PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 05:51:35PM +0800, chenglong ma wrote:
> > Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
> > fault path") set VM_IO on the domain mapping to keep vhost-vdpa from
> > importing it. Since 99fd6bf43d5d, the MM rejects VM_IO on mm-managed
> > mappings. As a result, mmap() of the domain file warns and returns
> > -EINVAL, breaking VDUSE userspace.
> >
> > Drop VM_IO so that userspace can mmap the domain file again. This also
> > makes shared mappings of VDUSE domain files eligible for import through
> > vhost-vdpa. The existing file pointer comparison rejects the target
> > domain's own file but allows a file belonging to another VDUSE domain.
> > Each imported entry holds a file reference, so accepting another
> > domain's file would allow the two domains to hold references to each
> > other.
> >
> > All VDUSE domain files use vduse_domain_fops. Check the file operations
> > at import time and reject any such file before taking a reference.
> 
> Now it seems like you're doing 2 fixes in 1? Why are you doing that? That's
> not how patches work, you don't just shove everything into one patch?
> 
> Can you please just send these separately and reinstate my R-b on the VM_IO
> fix?
> 
> Thanks.
> 
> >
> > Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
> > Cc: stable@vger.kernel.org
> > Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
> > Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > Signed-off-by: chenglong ma <longpareto@gmail.com>
> > ---
> > Please consider this for the 7.4 cycle. The mmap() regression prevents
> > VDUSE userspace from accessing the domain mapping.
> >
> > Changes in v3:
> > - Reject imports backed by any VDUSE domain file, as pointed out by
> >   Sashiko during review of v2.
> > - Drop Lorenzo's Reviewed-by because the import check changed.
> > - v2: https://lore.kernel.org/r/20261126062915.209-1-longpareto@gmail.com
> >
> > Changes in v2:
> > - Move the hotfix request below the cut, add stable and Lorenzo's
> >   Reviewed-by, and update the sign-off name.
> > - v1: https://lore.kernel.org/r/20261125152800.485-1-longpareto@gmail.com
> >
> > Tested in QEMU on v7.4-rc2. The domain file could be mapped and a
> > coherent vring page faulted in. Imports of both the target domain's
> > file and a different domain's file were rejected, with no entry at the
> > requested IOVA. An ordinary memfd mapping imported and shared data.
> >
> >  drivers/vdpa/vdpa_user/iova_domain.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
> > index 28a977248a0d..8acd0672fd30 100644
> > --- a/drivers/vdpa/vdpa_user/iova_domain.c
> > +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> > @@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
> >  	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
> >  	     map = vhost_iotlb_itree_next(map, start, last)) {
> >  		map_file = (struct vdpa_map_file *)map->opaque;
> > -		if (!map_file || map_file->file == domain->file) {
> > +		if (!map_file || map_file->file->f_op == domain->file->f_op) {
> >  			ret = -EINVAL;
> >  			goto err;
> >  		}
> > @@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
> >  {
> >  	struct vduse_iova_domain *domain = file->private_data;
> >
> > -	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
> > +	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
> >  	vma->vm_private_data = domain;
> >  	vma->vm_ops = &vduse_domain_mmap_ops;
> >
> >
> > base-commit: 44293796526f4343639f87b2acc53811c78b5d54
> 
> --
> Cheers, Lorenzo


And as a new thread, not a reply to previous version.

