Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712540;
	b=WnDudifm0YWYg46Emuk0HaNJHmkGdb0dTOKe84KSJsGvz82ILiR0VyoSqRDSjjO5+MxL
	 ijayYCWmYBssLvfs1ALJxWSt9FLrd497OgVMvhmv0Ps3FC1LIHE3dDLvnUhchpllqA9pY
	 kDSpdZU70Me6oo9gH1ESd4G6Lx8lGhSVGLnbhbeJrKUUIBRJJurPBmByZCcrOCyC/YVKz
	 7C2hS69Z1HNBed2eTHgiIQKeahEDIvgbQb0FX605cBI2fZZ+ckw63whXbf+lo9cD3tvi+
	 WpHSgpPo6o+yVkW/OadgaQ7ispvk2IJkem+oB+Vf3GZWSTfFMBigfxZoiHHDbG6mjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712540;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5Btej75a9/ZhCDxZKoKNslA2hK9B+HpDpylAywaHhzk=;
	b=5UkfmrtGOvzvJ2fzbx8aHlpKABANTNbCxz1bRaQFjvHrKwpJUPipOrdaWWY4SpdS4PKT
	 h+j2rvC3OzzGIoP/wWN+dgh2/9ve41bjt3WBvh2cJsN11QVhJK/uA0eG2JCpHEnLtG/Sq
	 q1Ox5XJR48RsW0nzilBCXCoP2DwSWDgKL8Bt419FGD90q6lZn3AmjFAmM7AkZB3qEOYEb
	 tGqQn525PiiT+ctla8uf4ZRTuTB+BVD034/h/GINXWzCnhe7U/M/gj6VoB93y8WJJ6Ats
	 Mz6FgdzxPkKmgalTNFTHkWfKZkkbVkY6LZN8wkZw1iMms751l9T/d3TdgJXsch7rYgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=VDY0r3tK;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B0F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=VDY0r3tK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=5Btej75a9/ZhCDxZKoKNslA2hK9B+HpDpylAywaHhzk=; t=1796712540; x=1797576540; 
	b=VDY0r3tKzo25TF34Itbn8o6GJSSpoFLoXvV3fZ4APzCntQkvCrPteNCzbPJwlQQOQW1symym4GK
	p3UPTN6ZIqZISveVN6vnF1r+I8vj2MFWTIacTevVNeffgqoebwSk1ICOfhYB7kDzkyT+LRfFf5S7T
	O+Zq5hWb9a7eJz8tkZSjdFClYLi0ZsyCUKm1NxDLKMEMcP1nmpNiVXdL0/ibZztkrOLcgOUViTZHT
	zyTcHt5JaJc1MCSycaphPLcIN8Y5YJ+0DsG8TTwwgjXY4S0xONM3l3ZYoLSeuwSglwfL60lav0cCP
	w/5Qb148Qxc0Fpn0MGBfR5ffQ2/RbriOQXQA==;
Received: from [167.220.238.219] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xap0I-005cUR-Dt;
	Tue, 08 Dec 2026 01:48:46 -0500
Date: Tue, 8 Dec 2026 12:18:30 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, ssengar@microsoft.com,
	srivatsabhat@microsoft.com, jork.loeser@microsoft.com,
	tglx@kernel.org, ptsm@linux.microsoft.com
Subject: Re: [PATCH] percpu_counter: Compute the batch value only once at boot
Message-ID: <axeoPj_AgWMY0FHc@csail.mit.edu>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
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
In-Reply-To: <20261207191309.625624-1-ssengar@linux.microsoft.com>

Hi Saurabh,

On Mon, Dec 07, 2026 at 11:13:09AM -0800, Saurabh Sengar wrote:
> percpu_counter_startup() sets up a hotplug state whose startup callback
> recomputes percpu_counter_batch from the number of online CPUs. Setting
> up the state runs the callback in the hotplug thread of each online CPU
> in turn. Every run stores the same value, but going through all the
> CPUs one after the other takes about 40 ms in a VM with 640 vCPUs.
> 
> The callback doesn't depend on the CPU it's invoked for, so compute the
> batch value once and set up the state without invoking the callback.
> Hold the CPU hotplug lock across both, so that no CPU can come online
> in between without the batch value being updated.
> 

That's a good find!

The code changes look good to me, but I'm a bit surprised about the residual
time taken.

> In the same VM, percpu_counter_startup() then takes less than 1 ms.
> 

Even after the optimization that makes it run the compute_batch_value() callback
only once, if it still takes ~1 ms, that seems like a lot, isn't it?

percpu_counter_startup() isn't doing a lot of computation, and I'm guessing that
the locks that it needs will mostly be uncontended during this stage in the
boot-up, so I'm a bit puzzled about what is still taking time.

Just to confirm, the actual callback compute_batch_value() which does:

        int nr = num_online_cpus();

        percpu_counter_batch = max(32, nr*2);
        return 0;

should now be taking only a few micro-seconds (us), right?

> Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
>  lib/percpu_counter.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/lib/percpu_counter.c b/lib/percpu_counter.c
> index 87b261b87b0b..1b02ecf336c9 100644
> --- a/lib/percpu_counter.c
> +++ b/lib/percpu_counter.c
> @@ -401,8 +401,16 @@ static int __init percpu_counter_startup(void)
>  {
>  	int ret;
>  
> -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "lib/percpu_cnt:online",
> -				compute_batch_value, NULL);
> +	/*
> +	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
> +	 * so call it once instead of on each online CPU.
> +	 */
> +	cpus_read_lock();
> +	compute_batch_value(0);
> +	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
> +						   "lib/percpu_cnt:online",
> +						   compute_batch_value, NULL);
> +	cpus_read_unlock();
>  	WARN_ON(ret < 0);
>  	ret = cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
>  					"lib/percpu_cnt:dead", NULL,
> 
> base-commit: fd971297c11afb472a377ace9708fb8d84dc11b9
> -- 
> 2.43.0
> 

Regards,
Srivatsa
