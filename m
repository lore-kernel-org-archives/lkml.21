Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427342;
	b=cKunExfi+Fvs/QEYYa8TdYeaiohD5EDrNuyDMQr2pndPhAO4sd3zfyNoxRTqcl6pVFXQ
	 K+kEo37yVCXi7dz6jJd2xA3B4t4kmN4L3i3cw4Jnl6rPf/ZQhIZ9u0Jc7mkxhed9KEjl5
	 qI6TdezP+OKlzlV/gKDA86vi2fRkNYCUGvGejRFONmZ4pPdvQaJldOmge1Rw/ISffXCWR
	 adfcd9RguJq8kUPUMLfPTMuGBUdPdWf8CVI827uPmmWFHlTBYGTgmS2AZkyd3WPYI1nkJ
	 J3KqllM24BCfhyrpPcB/rALQK0b3VlXLlFUCtjQJqaQtiuDtiD0Pf6MrrNZvy1Yimkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2eWpjHR5G0wQzIeIdWm/wrbQ8A1qiuljTfroyDaZ9V4=;
	b=d5jvcoKbsNt+ZaP2FXcGC0HelBNTz3taFfP3Qyjrt4GCIYJ+/4pdUBkEIxghQ4TJfRo0
	 9jZqrsl6gn5BsHaa/VPURKXj3NbABJXpmt3ZYjHt8QCia1uYkQbFWP5C7Rdl83KM38DDZ
	 Ggj9AvWcKi1NVXOHX0cMZ20gK3mbPt/fq8nXwJ8Zs/joE0DPQQrI0dki7V1YAx1MXqxi9
	 s4P7ZIFY9i/K3+pyPHkTaEbirc2fS9akJ9MbzXQR7CKyzYRoP4ijljwHe8xNrByLC9QIe
	 tBI3BrUAIo5vvzk7/DxEA28IKapZrIuZwXgwRwwwflhktvnp9EpeFQfdLlqvuyZ+W+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hQbLvvZ7;
	arc=none smtp.remote-ip=95.215.58.79
Received: from mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8752E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8752E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hQbLvvZ7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T+o2WGXZZzFJAEF8wJbsvfYY09DNP4VfQSpi+hbpW/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796427339; v=1; x=1797032139;
 b=hQbLvvZ7u6EDSY97nFA6aOEaNLPGmjbpgaUsOd8AYHAXzBlmehS6TieqjcY6AeKIONf+X1JN
 0vMOUxNE+Hsk844rxCzmHd8igAqELcrMyvmaU1nHwtsPf/EP50s/e0E85AHJHhAGFskAnZ8FbT3
 ik0B3jcO4wt/Ql0WvuJn3n2Q=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 891515435daf85b9;
	Fri, 04 Dec 2026 23:35:39 +0000
X-Mizu-Trace-ID: 891515435daf85b9
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 15:35:33 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Espen Tveit <espen.tveit@outlook.com>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T.J. Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, "cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, 
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-ID: <axNOCs88_0jzptTL@linux.dev>
References: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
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
In-Reply-To: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>

Hi Espen,

On Fri, Dec 04, 2026 at 11:16:50PM +0000, Espen Tveit wrote:
> Hi Shakeel,
> 
> While experimenting with a TLA+ solver (warpspec) against patch 12, I
> found two races between pass 1 and pass 2. Details follow (LLM-drafted,
> cross-checked against the patch code):

Thanks for the report, I will take a look. Can you also run your TLA+ solver
against patch 11 ("cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze")?
