Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297497;
	b=ftROFL1PEBUhtrw0UP1ND5iYqGc8fgdU91usemn6LIX6zVCp/JpRjMqBR2oO1FFP/dOB
	 XnLeOxY+oTDRKFNkuvP01aOtOrfyQM2pE4CgrW5O1kX458kDv21EfWA1ECOIAZOvE4Zxt
	 CkwFS3Ee0k824vQBlz0WL5yBla1cXc9CE6tUsNeU0Sdpelqklh9WFBhBjedW/tauw2ZOm
	 aSyWwP4iyr5+VWcUxtSQ1uXxY3txBFwQ7sHHprqQ/cY9T/d/uhXF7aS2dcs49eJIZTzwX
	 R9O/WS0ADF4xyOE5W9WtTA8eYW8pVaYlOYflk8zVmlIh9dfTCmS/0meJ6besAZGgw/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297497;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yox8zVkfEBQGftmJpQX9TA9XWoZrXilcNqYWh65slUc=;
	b=GDSlkTmzJA1d9oJ25/qU8Gd1CMHmZheTtyecpiY1NOf3KGHYzOVf5ruuSDFbH1RgXbGT
	 N/vwSN85Ffae+zL5vV3RrSC6lMbqgmEWdSDhgNMNjuiLD0mgEToR3g7twAOKrTqijJERD
	 75+cpCSd/+qBrINGx8jot4iN3z+5oZO1ZEcwkeuWbcvqRPocxZEAb3cSSKtXzpRXFiXJm
	 kMg4P6C40fhw6HojoJAJjrGia4YB76FdiCopyRYKO6V3dCHYSGP47M3yh7WKk47XMoUWX
	 hmjILRt89eMvABeInHpWVhRPl9Il5W0zWFdwVRnUHfPUnnaO5CKnhL+Y1Dro/3MBPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HKG9PXzN;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C9F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HKG9PXzN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797297494; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=yox8zVkfEBQGftmJpQX9TA9XWoZrXilcNqYWh65slUc=;
	b=HKG9PXzNzVh+fEH+vDB/CLUqVYg8y5hK/RMZcmVAISvVCi13psTcrvW40zHvNacI3vnHJyVbmcfxRsr9TB0Y6a5CWwKM/5cxKMijq8fbHipbwBlsvc097M0qR45Ch1RrQybxyWtjE7PGnpeDNMBngirToDkYOkiQiGFBPt/EanU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R811e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHLIj.G_1797297492;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHLIj.G_1797297492 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 09:18:13 +0800
Date: Tue, 15 Dec 2026 09:18:12 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Leon Hwang <leon.hwang@linux.dev>
Cc: Jia Zhu <zhujia.zj@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>

On Mon, Dec 14, 2026 at 10:07:13PM +0800, Leon Hwang wrote:
> On 2026/12/12 09:29, Feng Tang wrote:
> > On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
> >> When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
> >> adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
> >> the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
> >> reports and before panic().
> >>
> >> Add sys_info_with_extra() to keep the default fallback inside sys_info
> >> while appending caller-supplied extra bits, and use it in hung_task.
> >>
> >> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
> > 
> > The patch looks fine to me. And is this really a fix? I think the commit
> > itself provides a basic function for other modules' use, while this
> > patch is an improvement for error-dump of task hung.
> > 
> > Also just curious, do you use an unified 'kernel_si_mask' to cover
> > multiple modules like task-hung, lockup, etc?
> > 
> Quick test for softlockup:
> 
> echo all_bt,mem > kernel_sys_info
> echo all_bt > softlockup_sys_info
> 
> sys_info() could dump all bt because all_bt is excluded in lockup and
> '__sys_info(si_mask ? : kernel_si_mask);'.
> 
> This issue should be fixed btw.

Good catch! I'll look into this, maybe one more 'exclude' parameter
besides the 'extra' parameter added by Jia. 

Thanks,
Feng

> Thanks,
> Leon
