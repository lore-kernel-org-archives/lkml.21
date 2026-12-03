Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326056;
	b=Q/ZHMpy0P47JCPT5bcAaxitPT1UD9Ga44QY9O/ZmtJBQpzAGleHlR9Es+/v4ANMgtRhl
	 RqloT8pTLufNT7lDkyQnU1Gl2Liy7Nmpy9QhjuZEF77WoiSdoesLnNDtux/wmaPOovp1v
	 Iq+ls5Q6nzpoYl1DNS4Nur1Vjb6TdB6SaHWJVRhPrHLSUn6hOoZlrYKxlpWN/xsvTC9NW
	 sUHGTcnoybqLV4uJJdZ0PSaCotjj3dcboUa3CBInldVLxsN0cvPr4lsLf6BuNfSFUeqKU
	 JI1Aa4+RhcqlKJZyv4HOv1OuxPXAAAHEXLvitTEtxP0L9SUEUql6jV8Yj7IkWtoV8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326056;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=w70mCM3qnKGQtkfe7P06uvyOtWC6EIwMhE4RCFgSQJk=;
	b=iqL/HQnDCUOJ8vP9h38rm2qlL4JSPfl6JMMUxlerVO8IRdshu9yzQGu7un6/FMQ0zOMS
	 cdSave3v/XnQFe3wivXg+y42lxTvWVpTf0gZMX1hBZ4ueTpj71vNF60UvdiVJyslT0rF4
	 /lF11LL99FHOAkEb+INIrCew68Qw3JCdV0pAr+iMBOrGtYe9Inwh8h0siGuvKCfVAgcZ7
	 t2vw945wc7fuFa3uYhe71BaL8Qiqks4uaRC+Eaq6lR55aBPw3qAd2vywVS0xeSkyiN9iN
	 oCMkNwUtPAjBr5G5HoeznSrXlOQ0iykVsoSWn9UGSR8BtA7cMLPing1p2cjodlQslxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=GbIpyf7n;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B49606A692
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B49606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=GbIpyf7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=w70mCM3qnKGQtkfe7P06uvyOtWC6EIwMhE4RCFgSQJk=; t=1796326055; x=1797190055; 
	b=GbIpyf7nb/OhdZdCgR3vyLaYeicErLPa38I6aX5AOI2dDi43r01p+EvvO5SBpMe5SwC/qjTW1ZZ
	qj42qy4NI/dZDgGo7+qAm+1TZDBFfvrTWC4c5iolj4M9X3QuGSm46W+0uE1B5nhNDr0uI/jayGukU
	GCWXrvehHA+ab6pl0mSaE+UihQKbsSFqpr8M/jIQAyPdMT8c0uo5wu9I+CBT8LXixq5ADkxPo0qdk
	k38IfYG6s6EyHcgF9NQSLcmJulT5/VXTI7IYRAmDGj6KOEe1ce4n0IgtxWAyXvcVcxOVuSgw9t09F
	xhwTBNDAVgSKkg00q4xQlHP2KV4QM2lVjCZw==;
Received: from [49.207.236.52] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCSp-002AgD-Rn;
	Thu, 03 Dec 2026 14:27:32 -0500
Date: Fri, 4 Dec 2026 00:57:18 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
	rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v2 1/2] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
Message-ID: <axHCltFT_eMdXXux@csail.mit.edu>
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-2-ptsm@linux.microsoft.com>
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
In-Reply-To: <20261130094513.2454356-2-ptsm@linux.microsoft.com>

Hi Prasanna,

On Mon, Nov 30, 2026 at 01:45:12AM -0800, Prasanna Kumar T S M wrote:
>  
>  	/* Setup function for the CPU hot-plug cases */
> -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "mailbox/sgi:starting",
> -			  xlnx_mbox_cpuhp_start, xlnx_mbox_cpuhp_down);
> +	pdata->hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +					    "mailbox/sgi:starting",
> +					    xlnx_mbox_cpuhp_start,
> +					    xlnx_mbox_cpuhp_down);

As discussed in your v1 discussion, I posted a separate patch series to address
the state name mismatches across the tree, which includes the zynqmp-ipi and
soc-xilinx drivers as patches 1 and 2 in the series.

https://lore.kernel.org/all/20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu/

I believe these two series can go in independently, and the resulting merge
conflicts should be trivial.

Regards,
Srivatsa
