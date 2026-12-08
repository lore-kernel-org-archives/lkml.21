Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717101;
	b=iEk9TfgFWGS+fjg/8YHMYcPhGwTnle40cARwsTLmIp8MeW/O//IYE7Dclj73+KEzoxNI
	 FxqHh67MVNoXKx/5IPKjjNA30AXudF452CyiMoY7rIWSEC0L789/BnDTM8j/rmMCxZVew
	 oyt6+cCew1I1QwkFx8isIP+MkZs5+CPMqd4PFJpH9ntc9j12BHpfRG5fcyqHIBpQr+cxq
	 S8jdauc9QoVXvmGVjzeRk0vV0r4fP3Kz4RmfmnmIysEVrwMXjuiXcuSW4liHy0y0yOZ5J
	 tv49wKRh8VAvkNBiLtAQAc2+Xt/w46CRnyX8w7EQXhMUVpHqQ93WcYh28eEJpyAv0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717101;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jLhJ8r5qA9aeD45XOGzJYYw+Bl7nxrVnUciHhw8bjJk=;
	b=3+eknbYdOUjd37SRkxo4CIQ3RKhTudjMsJ7eR50dTg5bjP+S1pnIRbTTmWl6uaTC918D
	 sd8Yz4EVvIjEnlWE/ubnmKnA/uKGrclHk99A+B7nywgg9VykTdjfkb1owastItQwn1Ocj
	 CMe+avlLek2Hv5bYZIR/EyWmULMbUNtOmE+5oGec0wys9QQ6T5dq81RckW52F9yUfT03D
	 X4tauz8jFx/oErLGiQsKRFqqpk8C7UIaqJYEUkkCdZW4NeFasdG98yXxgGMP7IEyAQ79a
	 ROa9fkauoC+TBiCPV8yXvYVAgwc5Uum0X/oO6yds+CkMDw4IASrx8wBk+EV3/xpRUOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LhlNqjMi;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E98606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E98606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LhlNqjMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jLhJ8r5qA9aeD45XOGzJYYw+Bl7nxrVnUciHhw8bjJk=; t=1796717100; x=1797581100; 
	b=LhlNqjMiB//TU+ab/UuYbJzYbRMvfyo1r/vtWzQ6Gnguu8KXFQ25M/odB0vbHjDPHcORrHvWfBp
	7bZnCBSbAg5m5kGLVuOnGSlUTWg/m/4jkuxMQAk2RsDLHZHh9JWUY8MoCqkSrYUM2DPCELxxs96th
	5TmC96qU9qF32gqNd3U5DKvZwoJhomXCo7Gm87rn5c2vlGDMeD3MX4seTqhCqFHjoTLcPCUQ2Hv1B
	etxzT01Es5aXYKsKNEICA0m1VEX1NzgxUofQnwD4SSMMtsFUWhSsUEIJrJv9NeiO1AFgvgTvrYPOR
	ZGD4lT/TH2RfDUc7J9XgerTLn4C4+mMju6vg==;
Received: from [167.220.238.219] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqBy-005rPu-K6;
	Tue, 08 Dec 2026 03:04:55 -0500
Date: Tue, 8 Dec 2026 13:34:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Saurabh Singh Sengar <ssengar@microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
	"dennis@kernel.org" <dennis@kernel.org>,
	"tj@kernel.org" <tj@kernel.org>, "cl@gentwo.org" <cl@gentwo.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Srivatsa Bhat <srivatsabhat@microsoft.com>,
	"Jork Loeser (he/him)" <Jork.Loeser@microsoft.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"ptsm@linux.microsoft.com" <ptsm@linux.microsoft.com>
Subject: Re: [EXTERNAL] Re: [PATCH] percpu_counter: Compute the batch value
 only once at boot
Message-ID: <axe6HUdvfMjVbxFH@csail.mit.edu>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
 <axeoPj_AgWMY0FHc@csail.mit.edu>
 <SE3P153MB1824E6F8FE38C77536E4D141BE562@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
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
In-Reply-To: <SE3P153MB1824E6F8FE38C77536E4D141BE562@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>

On Tue, Dec 08, 2026 at 07:40:37AM +0000, Saurabh Singh Sengar wrote:
>  
> > Hi Saurabh,
> > 
> > On Mon, Dec 07, 2026 at 11:13:09AM -0800, Saurabh Sengar wrote:
> > > percpu_counter_startup() sets up a hotplug state whose startup
> > > callback recomputes percpu_counter_batch from the number of online
> > > CPUs. Setting up the state runs the callback in the hotplug thread of
> > > each online CPU in turn. Every run stores the same value, but going
> > > through all the CPUs one after the other takes about 40 ms in a VM with 640
> > vCPUs.
> > >
> > > The callback doesn't depend on the CPU it's invoked for, so compute
> > > the batch value once and set up the state without invoking the callback.
> > > Hold the CPU hotplug lock across both, so that no CPU can come online
> > > in between without the batch value being updated.
> > >
> > 
> > That's a good find!
> > 
> > The code changes look good to me, but I'm a bit surprised about the residual
> > time taken.
> > 
> > > In the same VM, percpu_counter_startup() then takes less than 1 ms.
> > >
> > 
> > Even after the optimization that makes it run the compute_batch_value()
> > callback only once, if it still takes ~1 ms, that seems like a lot, isn't it?
> > 
> > percpu_counter_startup() isn't doing a lot of computation, and I'm guessing
> > that the locks that it needs will mostly be uncontended during this stage in the
> > boot-up, so I'm a bit puzzled about what is still taking time.
> > 
> > Just to confirm, the actual callback compute_batch_value() which does:
> > 
> >         int nr = num_online_cpus();
> > 
> >         percpu_counter_batch = max(32, nr*2);
> >         return 0;
> > 
> > should now be taking only a few micro-seconds (us), right?
> 
> Hi Srivatsa,
> 
> That's right. I haven't calculated any delay less than 1 second in my experiment.
> Hence I put "less than 1 sec", exact value should be few microseconds.
> 

Ah, I see, so 1 ms is the granularity of measurement. Got it, thank you!

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Regards,
Srivatsa
