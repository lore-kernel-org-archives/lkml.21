Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571633;
	b=iub5if6z20VKfQjD6xArZa6fDmx7B2bs/TChecPufzK3tWIalj2OIe4P5xILhCZLRhrV
	 bqRghiOBo6TKkT8I0LjHcd3rdVGSCK0+EpJ3B/g75+AfhFd3UxIT33+9aUiMhPNmIFGdY
	 V47uF6xNKtWtwLouYZsrMVQ3fS4zX8qf7kj1k86IPqi+2xeBY7bfVVTX84mdmf8I8+IWM
	 7WMsrcbdzki12sDYo+oVHr/RchKMifof96X6qEnC0jQJBDue4rXYs+jnH8XGuGj3eE8mN
	 DplkcF34MGOknX3+FTa8tOQvKuxXgBPchubVfqSYpS/B5ZNo6/pLsmBeqbsJiJ3HhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571633;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=7n5NAaaGp5b2mJsBlWzSpafVKIR7xegqWl1fX5JFczk=;
	b=4UgTj+k4FRmcGhLcopOM89loLRCMTEvjAsRMQAFudKz5WgZsqa0XU/NPtG6yPzwGrYQG
	 OCLeh44RQuPvwOzen1sCSVBih0FgEOX/WX0srJMwJt/zb8ifVJKYQXwiqqXlbYRj43cvf
	 itxie1AJ21DS9hw2AvIOUvqb25MUjHabSIWbEq15TLTWp2UlZ5kM3/2xa+orsBVV/si2U
	 C7B4XNP+m1vLMKcebAy301F78uPcMJAVbga/CrJXUUck8Psid2e0e4Bfm6MFOdMpVZPIY
	 qMvjz7bGCyqlNGIpDx0ZElcoZ7NbltAFCh0UBn4mgIM9oZ6UWc3Gk3rCO8tnik2Pu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxHt3HBY;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB0DC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxHt3HBY
Received: from localhost (unknown [4.194.122.136])
	by linux.microsoft.com (Postfix) with ESMTPSA id 689F020B716C;
	Thu, 17 Dec 2026 21:27:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 689F020B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797571631;
	bh=7n5NAaaGp5b2mJsBlWzSpafVKIR7xegqWl1fX5JFczk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=lxHt3HBYsT6d7OUEuMfqSrOI3lUdXlZ1OBCfU8YSK7PSZdyAJk4JmVAMS1CYPUISo
	 jPaxvODy+ysAA0gFlkcOtTuMgr7+EX+u/NwyHIovPW9OvNOGIi9o3CWeEJeMZkpsvU
	 8NMm4pmI+hGOMNQTpEjIEpjR1LQE8jeIAR/vFjDY=
Date: Thu, 17 Dec 2026 21:27:02 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: John Garry <john.garry@arm.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, Joerg
 Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Jason Gunthorpe
 <jgg@nvidia.com>, jroedel@suse.de, mrathor@linux.microsoft.com, Zhang Yu
 <zhangyu1@linux.microsoft.com>, jacob.pan@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <20261217212702.00001695@linux.microsoft.com>
In-Reply-To: <8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
	<8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi John,

On Wed, 16 Dec 2026 08:08:59 +0000
John Garry <john.garry@arm.com> wrote:

> On 12/14/26 21:58, Jacob Pan wrote:
> >   	return -EINVAL;
> >   }
> > diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> > index b486b8bbd1fc..15fb580609ad 100644
> > --- a/drivers/iommu/iommu.c
> > +++ b/drivers/iommu/iommu.c
> > @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct
> > iommu_group *group, /* We can bring up a flush queue without
> > tearing down the domain. */ if (req_type == IOMMU_DOMAIN_DMA_FQ &&
> >   	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> > -		ret = iommu_dma_init_fq(group->default_domain);
> > +		gdev = list_first_entry(&group->devices,
> > +					struct group_device,
> > list);  
> 
> There is a later check for no devices in the group when we don't do
> this special transistion:
> 
> /* Otherwise, ensure that device exists and no driver is bound. */
> if (list_empty(&group->devices) || group->owner_cnt) {
> 
> Please check that.
I am not following. The check above for the shortcut transition is
reached only if the list is not empty. Because under the same group
mutex, default_domain gets cleared when the list is empty.

Maybe I missed your point?

> 
> > +		ret = iommu_dma_init_fq(group->default_domain,
> > gdev->dev); if (ret)
> >   			goto out_unlock;
> >   
> > --   

