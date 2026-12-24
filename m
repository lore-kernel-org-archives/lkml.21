Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106810;
	b=FJeLwYE5xNC0SuiB6eVpM/xoMqumAnZ3PwSbOsofjw2lcf33/QVBFuOQHQwUh8PUUNM4
	 7YlqozLWM6ppea8c1ksBmfVYd/OJ3/eBTieZ+cxkDA72NcRMh1Npov8Llit+O1XfUhpYU
	 bxqRQpSz1WHvtUgXJ3iKQPcy/VZ0ELiBR/tLJPkQ4btHqbkaTdF3TBU+Dr/OPHQ0dm43/
	 A1lrcvDnFnaAEUJ+f3OK5gs4WJ3wSF2TjAIOQOVouUYX5TF55znGbLAfFb7BAJk/ovBvD
	 9wRjSlQ40Nnql61TCB6Z5jKuaqglYAWXt/YfHqLFAjfCoMbSUI5sRcspzegluAzy0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106810;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KxQybVxuVlzfn+ZpMsrdAbW81QwOTDli43FhSus1GhM=;
	b=CK7Qd4vImK42UCZ9WV3RnYo8dddGzXKXjX1Fna8Uc0/T7TkwJ6No5x3sq9TFgBB/yrn7
	 G5gsS8SpK7c0RRCefqI6TWSNiRxfdzR6GXPfObi1vm38jL5gio0l5/yo1YHYGHTgwcEWm
	 ynlgKbLnqQ52hPB8evj+FZyLp3/ww66sSgff3YXfLHVONneERMqnU2kLk72ldB753w8aC
	 A/TaxLOayOqMpMvwHUeEdjRHh67nCAT3kL+0Kqnh8uTUA7RCvitu5W6unImEVwDWvQdSF
	 LGXsRbVyBiEFqVf9dpQR4XG/xME+hGDA1lLHDlCcsCQnxUOV/XJCp34ahQpMvJHLqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=K8WCRn+x;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8837D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8837D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=K8WCRn+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=KxQybVxuVlzfn+ZpMsrdAbW81QwOTDli43FhSus1GhM=; t=1798106809; x=1798970809; 
	b=K8WCRn+xG3XZad4kCpp54dhLRTS6leef3jNodtWy9BgO3WaH3d2s3vP+n3lc44m3biR4/ZbvL7t
	j9cAvmgIof9DSTzNY2iCcRnwltK4NogLlCEKVLByrx3845oE5I6KgOKl+kWfZOqTz35n9HNqD5rMi
	oNcuPNbEQGuWNaoOUl8OOiiwyPRL0jGg7LL8hg//m2rtlL/vR/kx0a0+drWRVawUzBHl3qNfO7VEF
	1ByZ4tDYxnFy5QFavsieO4PzL5Q4QS9V0AYn30W22+k0phZukcDv6IkKN+LK3vd21HMivzkZy90w5
	eDhukHTN9qOIPi4ekvZW+p40Du1ADyXq/gEw==;
Received: from [167.220.238.211] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xgfiZ-0029OL-3J;
	Thu, 24 Dec 2026 05:06:39 -0500
Date: Thu, 24 Dec 2026 15:36:30 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	tglx@kernel.org, peterz@infraded.org
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
Message-ID: <ayzuptwQ1I2SjRke@csail.mit.edu>
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
 <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
 <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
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
In-Reply-To: <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>

On Tue, Dec 22, 2026 at 03:05:43PM +0100, Julia Lawall wrote:
> 
> 
> On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:
> 
> >
> >
> > On 15-12-2026 12:54, Julia Lawall wrote:
> > >
> > >
> > > On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
> > >
[...]
> > >
> > > Hello,
> > >
> > > What is all of the python code doing?  In particular, I wonder why you
> > > need to use python to check for NULL.  And can't you use regexps in the
> > > matching rule to take care of the various endswiths, etc?
> >
> > Thanks for taking the time to look into this, much appreciated.
> >
> > Python is not required for NULL check, it is used for
> > coccilib.report.print_report in report mode. But Python is not strictly
> > required.
> >
> > I used regexps in v1, as Nicolas pointed out it was very slow. Moving away
> > from regexps led to 60x reduction in time required for running this script.
> >
> > Is Python usage not preferred for this? If so, I can redo this. I would like
> > to understand whether this cocci check is useful.
> 
> It's not really in the spirit of Coccinelle to match code as strings using
> python.  But you have a lot of relationships between different things and
> special cases.  I think that doing anything different than what you have
> done would lead to a lot of rules and a lot of redundant endswith calls.
> I think that overall, what you have is probably the best one can do.
> 

Great to see the convergence on the approach for this patch! I have tested it
with my series [1] and the coccinelle script flags the same issues that the
series aims to fix and in addition, the two predown state names (arm/bl:predown
and kernel/nohz:predown) that I decided to leave as is for now. I'll add my
Tested-by to this patch.

Regarding Prasanna's query on "whether this cocci check is useful", I believe
that the motivation for this coccinelle script was based on this series [1]
which identified and addressed CPU hotplug callback name vs state mismatches
across the tree. I had originally used AI to identify such mismatches, but it is
certainly good to have a non-AI based script to re-check the tree for mismatches
later (say after the current merge window is over). So, I think this script is a
useful addition and I'd vote to keep it.

[1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/

Regards,
Srivatsa
