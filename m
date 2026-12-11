Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982741;
	b=DavO2j5ynC/JMTmVEZjLGgLxCNl/u+8ond5xVMUucccUN8/m7WtGwSNz1qwVd7N+SY2M
	 ITby+12iB+EWLeLupK3LYznJJDuGeRkIzy+e701/hQ5n5xMeUBtgq4/dWQxGd0NdHcMzd
	 /zQaAIl1b/Tz+k/WnQgvApDXsb15ry7I5MQc484xNwXEiR1Pnlj9J5h5534BNiTRIe8rF
	 DlM8Zpfju7duZgNU0pUAYWI40rsPCuNpP6bCHboju1D6K0FWtNuwMqyRAWZNNDpnY7f2I
	 tcPh8mZ1Ax+2r4cd9APU8hfZkEfAX5sJ1+as7/pMt+4QgI3psi7dnSyonP4j00nxvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982741;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5RocPqvvoZjrchanSBH3L6QdAAJYNvvJ3GC0DXp5t1M=;
	b=GX4kWGHzRedI6DUFI1D3p/UZEyd6747e5xc9jdiC+0dfgDa3TDb0pHJgucbIr3WCUcYE
	 cyd3HGWyhNgC5mOJ5cHo5kixEwiXHxMSiDP9MRT6HDR+PgJabV34PPpJZonuVlho1x+je
	 /c5zqhOMDZu+pvPJVJ+vZKi5ukO2l9vn84JTS16+i38nVACyqRiWaRVOJUzdMrriSG4iS
	 HBZSTl69NgLZzBDRxALD/MTA7UMZaXq8DOWZXjJmaAOhU5AOTtwtpG3iKUHnybhmV064/
	 pKPT/IZySS37RZb2SNpyAno+LkOhvOCPw4Gnm3L7YnhaeoKne9bFgNmWlAfZeKtQqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bgdx6k1+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bHGElH+m;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AE6606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AE6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bgdx6k1+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bHGElH+m
Date: Fri, 11 Dec 2026 10:52:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796982739;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5RocPqvvoZjrchanSBH3L6QdAAJYNvvJ3GC0DXp5t1M=;
	b=Bgdx6k1+vTTfaMu6MxiM63gg2dt2z+zLOKKD8AaxMlscdQ1kxxgwiUtwXZtqBlU/U8oAn/
	FHM+0l3/6OstA5Q4YCD+iHxl9K3SO/qU6C7KD3Z19M7FVO0jWFXuFFJ1GepMjTrejgXF1b
	UIwi5W083t6kkqeyCAL2KAy7r96rinWecyoaiimZteDsAcH809OYpbeYsEGVnDtqk14D26
	blZFdvofcmfUVaqzkEZkhH4x4w88bNdBqRltiRXK+25T6D0K7RrDuq4uMWv6tBUvfvSmZs
	p9Vj74IJ3qj8RvynqgiVclfM446kDQ9Oce1Xvh0ZIw2xQwnFIiblQc8cimRXdA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796982739;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5RocPqvvoZjrchanSBH3L6QdAAJYNvvJ3GC0DXp5t1M=;
	b=bHGElH+m/51PU0tJAeL1IkEGY8JUeozTv/q1O4mpnCWGhcAG6rPHE/yM+lq0TW5H7X8Cck
	/UWCyLbAJOgPRCAA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Message-ID: <20261211095218.1hXv66a-@linutronix.de>
References: <20261211093540.14512-1-kmehltretter@gmail.com>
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
In-Reply-To: <20261211093540.14512-1-kmehltretter@gmail.com>

On 2026-12-11 10:35:40 [+0100], Karl Mehltretter wrote:
> Found during locking analysis, not from a production report.

Staring at this I was curious how you triggered/ verified this. But then
I noticed this line.

Sebastian
