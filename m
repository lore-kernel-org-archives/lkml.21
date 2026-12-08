Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769599;
	b=u7HMryhDCWJbk9ZwSOQJU10q2YJtXfbyAokUu4qFilJKVoxj2xOIa2S9hoZ8cRUEDbsz
	 iqU7I+TX6zCP1fXUes1o/DJuJrnMEu2V0GeKpWbR/g55dBd1jhYAxeNGGKNgErH8daess
	 JAdxXKu+ykA+9RuVWzPHfgSVhHTdZAPo4wshyJsWN1mbQYhpjmqKA/+xtvHjft3UVWddn
	 w1hbdkFK/h83t3A4Vq3wbdxmq97vQRHWVB1OYAAdfmbfuNb0v360WO5UV7iR5gDPtpxRx
	 guQWHrpZsnEFA7l9z0UTk+QLLuoXK9yCe5zQtp+8fAmp8bywkuZlHmeJpnTJzDKSVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769599;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XQzFerBU+OwmTlvmLp3+BTHAv1A+FTYx4Oa3eJ/x998=;
	b=NmITqJkAnJQS2GL52lse0ayeV/6K/St5VgKpEHILOJ483/0YANH/XZJEk99y4c78A/x+
	 UKmd+t4Weoq1URFQ4nMC/xq4/MnX0eeoPsN9iTEm8rXqRHVeHMWNwle7p45oWkt6B/B50
	 iPqyeHFgtcEkb9Od7mjSGUpKiRvxFGLjth02WmZrinG7NzYOu502/qqcvpMilo+maHecz
	 1d0RNL66+o++SBXZ8oV9D5GFRVPcWcnAykZFl+n48mgQdIm34X12Dk0HOGwMRsgDKfo0k
	 4kLfpvvMhcxIAeKITbc9cU3fckwdTEpZ6L2FEKn7F4TftP7w/LPUCRhrBZmdmC9BgtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN;
	arc=none smtp.remote-ip=91.218.175.148
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BD4606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BD4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jZf9VGLwkXQtFsmo9UDeN3Jnc8WeFeEaMXMgBmpjVvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769596; v=1; x=1797374396;
 b=Wt29nqMNDATEkLevNN+batDWnDsPDnH6JNNEfBo8cE/IPvmI4EJOeIfl1sTJQ3iQCx+AMm3j
 7vyC10tM7YksKEncJVl/F2v0/azYg64OTI09k8jt/MAld6/Ylxfbg60qiuof3KCTRliWYkOlHu/
 txSf8HbGGe9AyQRCJW1xALS4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a4262bad550f542;
	Tue, 08 Dec 2026 22:39:56 +0000
X-Mizu-Trace-ID: 4a4262bad550f542
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:55 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <axiHJjqU_dFYG7x6@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-4-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:34PM -0800, Usama Arif wrote:
> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
