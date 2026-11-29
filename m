Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947823;
	b=T7b5a5MxvifwceRsU0h10KEPKuw60Sa3/lmBbOyW4Dn3QC3lqeLpKFgTQXeGTLNjLQVr
	 oyP+ZPDupsEWMGHMeX2h1yEHydzlwqqTgM1+hD+/0Zdj1cPjUo8MZBkZ0JOq8MC1c2mac
	 GTDDDeqHDEqi5dW3fBHFlxoiOAvdcLsNFIBEnJ0JhfvQyBUpzFXxvBZCMbzGMo8flpVpV
	 gmbYt80or/SoM1V97BFu/0XQCTr9cv30uHnFw4KHWUgEoh2ox+Fd+pqmc41YiMWYGW8cx
	 BdN3NJfnxCTjgqQbO/c+itaKsttxkGGXZdwRqZ5rAh0jLK1O+1OBKII2jV4lwaoIwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947823;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AlPKqkLe0XhBDFtXytjjC2bpEUnj+h2XKX14Y0n2vfc=;
	b=K86ic0RoDviWTsPMPf7lgZfOOp5am1miHtcxE8L5VOrjGPnLPNp5NhFzAb8opd/I3XNK
	 tScDavcWQkcDWjT7NLdCIqKoezi2fH3dlCPKKVNznEYCw7f0+43mET9JdSoiQ1sZ7Goa5
	 ugr4mKdxNzIkUeCt1/r212PVjHJO3XuQ2eA9jpextLGKPWboZL+oj99TZ0XNe8nul0ZCD
	 npswcdV/dxLkwb7NWZcbQjfO3xzheIjE3HgmXmJioxc9MDUtE1p6nh6+oUCF8dHjCSXvU
	 zVinCjwX3PMNGMZbuWgqYKywdZFNLdnSP+Fn5grnZCuO6sT/CK7nWjQ3/96T+rq1GBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igJBReWD;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBAB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igJBReWD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LyqAUlKAFmPuj303Q8+1mwvna/fe7uewmevewXGJnjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795947820; v=1; x=1796552620;
 b=igJBReWDwPRUCyuXbLctdC6lOheY+VmQC2y8XUuV/dDZecrk+T5+F6q7bCv/7F4DqiDb3g/n
 gLfRSZ8bln8iz+YfZm2ZaqwG2JWLqPP9VhP2xlgDwm0U/CVOMY6GPNtVA7/7Fvga6bxe6ErkHfe
 XSsJ5JSmf8CwgGjTH1oa/6/g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32897dd24549bd8b;
	Sun, 29 Nov 2026 10:23:39 +0000
X-Mizu-Trace-ID: 32897dd24549bd8b
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 18:25:10 +0800
From: Chen Yu <chen.yu@linux.dev>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, tony.luck@intel.com, tglx@kernel.org,
	bp@alien8.de, mingo@redhat.com, dave.hansen@linux.intel.com,
	hpa@zytor.com, fenghuay@nvidia.com, babu.moger@amd.com,
	hongyu.ning@intel.com, x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 08/12] x86/resctrl: Refactor the monitor read function
Message-ID: <awv9hmHxjGfp0hP4@three-body>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <0f9331a421081ebe65996a19e73a8d6811d5c9c6.1793864720.git.yu.c.chen@intel.com>
 <df4d3bfa-6f7c-4323-aa9e-dcdacfede17b@intel.com>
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
In-Reply-To: <df4d3bfa-6f7c-4323-aa9e-dcdacfede17b@intel.com>

Hi Reinette,

On Wed, Nov 25, 2026 at 11:11:41AM -0800, Reinette Chatre wrote:
> 
> Hi Chenyu,
> 
> Could you please move this patch to be right before #12 "x86/resctrl: Add MMIO-based
> LLC occupancy monitoring support", the consumer of the refactor?
>

OK, let me move it in next version.
 
> On 11/5/26 2:09 AM, Chen Yu wrote:
> 
> ...
> 
> > @@ -279,6 +273,22 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
> >  	return ret;
> >  }
> >  
> > +int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
> > +			   u32 unused, u32 rmid, enum resctrl_event_id eventid,
> > +			   void *arch_priv, u64 *val, void *ignored)
> > +{
> > +	resctrl_arch_rmid_read_context_check();
> > +
> > +	switch (r->rid) {
> > +	case RDT_RESOURCE_L3:
> > +		return arch_l3_read_event(r, hdr, rmid, eventid, val);
> > +	case RDT_RESOURCE_PERF_PKG:
> > +		return intel_aet_read_event(hdr->id, rmid, arch_priv, val);
> > +	default:
> > +		return -EINVAL;
> 
> An invalid resource is a driver bug and a permanent failure. The return value
> here is translated to a text string displayed to user space: -EINVAL is translated
> to "Unavailable" while -EIO is translated to "Error". Since this is a permanent
> failure, -EIO looks more appropriate. Since it is a driver bug a WARN_ON_ONCE()
> also looks appropriate.
>

OK, let me change it to
default:
	WARN_ON_ONCE(ret);
	return -EIO;
 
> This highlights an inconsistency between fs and arch here. The domain_header_is_valid()
> check in earlier hunk returns -EINVAL, when it should really be -EIO. Fortunately
> the fs __l3_mon_event_count() does the same check and returns -EIO correctly. The
> return when domain_header_is_valid() fails could be changed to -EIO as part of this
> to make it all consistent but is not required.
>

Do you mean the following:
        if (!domain_header_is_valid(rr->hdr, RESCTRL_MON_DOMAIN, RDT_RESOURCE_L3)) {
                rr->err = -EIO;
                return -EINVAL;
        }

The error message displayed to userspace is EIO, and here it should also return -EIO for consistency.
Let me change it in the next version.

thanks,
Chenyu

> > +	}
> > +}
> > +
> >  static int __cntr_id_read(u32 cntr_id, u64 *val)
> >  {
> >  	struct msr msr_val = {
> 
> Reinette
