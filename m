Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.8.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976925;
	b=NqHA7pjbPOrciJ5JfdC0lr3FXykHf2C4+zPIbux5lTomiDHUZtMahQUNEbzri+vFmEVn
	 s5S5G4wLD2hxX43Rn/n3XndiVQLyTj8Mi4WSGypzMJXUV49U5wQHus5xofxSzkWnYG7Br
	 wvQ/rQPuOPyb21bZdtLYoo7rZaItFiKoezOGyf5DjJic8HDrkKrIVUAy3mtcQpK+iAgZk
	 kk0J1JNMEQWjymdpREHL5pn0PF+1vrwcB/FFwsiJzwKTVkWoxvcOWncb+GvyRKXWjo/Tg
	 WTJR8FVurymWhRFuZh8JX7QoFwph+IAlqyZNHDNE8NjJ8ZV2XWhGhe+SwwdWpf4rRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976925;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Organisation;
	bh=BZu0qoaC3xQuZ6ya/kRl/UBEc0XRfXkSjMmWJlOClmk=;
	b=GnndHMn2ac7ukxUD2Do1OZ+hRIMTmwSY6r8tJvK2pxoEEyekjeedxk2R7CDQjqpF+yyA
	 eBsOWaXFEwYVIqybb09kK8h2H17DI77ptbJ4SszwrjdNKazV6egpEz7cJrWlxjHbTFw27
	 RzpV4tdX3ru/ALUcsSgWznDv6MmCE+yKZPTC/WnYbkM/wYlphhzOgFHh69nAOnTXjocwA
	 9Ls8vZWNc3Oz8rFNDc3ADfMIkKZ7Q4NgCEyvm3LLT3Qe9sEzWMq90Ls7eewVHPlRdgkcm
	 6nSiADNgTnCdMpyDkAMGubzHa2fqu5AWktxe6i5pswCQk1OuPWPsb5vJfbCiCS5HJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fr.zoreil.com;
	spf=pass smtp.mailfrom=fr.zoreil.com;
	dkim=pass header.d=fr.zoreil.com header.i=@fr.zoreil.com header.a=rsa-sha256 header.s=v20220413 header.b=NzYg2Ipc;
	arc=none smtp.remote-ip=92.243.8.30
Received: from violet.fr.zoreil.com (violet.fr.zoreil.com [92.243.8.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBA8606A31A;
	Tue, 22 Dec 2026 22:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fr.zoreil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fr.zoreil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fr.zoreil.com header.i=@fr.zoreil.com header.a=rsa-sha256 header.s=v20220413 header.b=NzYg2Ipc
Received: from violet.fr.zoreil.com ([127.0.0.1])
	by violet.fr.zoreil.com (8.17.1/8.17.1) with ESMTP id 6BMM1Xs5762299;
	Tue, 22 Dec 2026 23:01:33 +0100
DKIM-Filter: OpenDKIM Filter v2.11.0 violet.fr.zoreil.com 6BMM1Xs5762299
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fr.zoreil.com;
	s=v20220413; t=1797976893;
	bh=BZu0qoaC3xQuZ6ya/kRl/UBEc0XRfXkSjMmWJlOClmk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NzYg2Ipc9WBOFX901ZpBGZGlcJeCqjK9vMtpz0+HrBK/ZjCZ9UGCb3tJExm9eRiMV
	 u5hCiVLWIdopgq0PqlogPxxBO/4+33Cko8MLESkREz0DGyhJV5/vv9tTXZf1tpcS9E
	 vqSXZ1j2Q6qRUrl4qCPo8YW6Y9KMwBdcOGAWU6Wk=
Received: (from romieu@localhost)
	by violet.fr.zoreil.com (8.17.1/8.17.1/Submit) id 6BMM1XcW762298;
	Tue, 22 Dec 2026 23:01:33 +0100
Date: Tue, 22 Dec 2026 23:01:32 +0100
From: Francois Romieu <romieu@fr.zoreil.com>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Jedrzej Jagielski <jedrzej.jagielski@intel.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic()
Message-ID: <20261222220132.GA762178@electric-eye.fr.zoreil.com>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
 <PH0PR11MB59027BCD57E54E92FE0BBDD1F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
 <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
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
In-Reply-To: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
X-Organisation: Land of Sunshine Inc.

Yang Wang <wangyang25@otcaix.iscas.ac.cn> :
> In sis190_start_xmit(), the queue-stop check executes netif_stop_queue()
> followed by smp_rmb() and a re-read of tp->dirty_tx. Because
> netif_stop_queue() sets the stop bit via an atomic RMW while the
> following read is ordinary memory, a store-load ordering barrier is
> needed rather than smp_rmb().
> 
> Replace smp_rmb() with smp_mb__after_atomic() to match the standard
> Dekker queue-stop protocol.
> 
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on sis190 hardware.

I am not completely convinced.

Can one of your analysis tools send a sample of real world generated
machine code exhibiting a plausible inversion of netif_stop_queue and
netif_wake_queue ?

The barriers are here to sync the indexes read/write between different
contexts.

smp_mb_after_atomic may be needed if some queue operation could be
missed between different cpus but it would be a different problem.

-- 
Ueimor
