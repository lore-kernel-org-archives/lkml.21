Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621171;
	b=mXISbItWKkYSTX7GpxPJUDzbdsGnASvWtbPSemqdpjmU9vXt8zjdSChzvCoAikH3JMEm
	 pxdio7bYBtziINf+qXdzXiX6BtTjGn5Y53etKMlt4XPIJWLym/x3sKVJA49c4Opk+JJTN
	 939m/wqlTQQCqsxEtWsWi4btqSLq59yOuailMGhNonzFAkitRsT2NYbXwjXEYgtakDYEi
	 jqz6WVIfac+jgYfpZ7hIvCD+S+sArpcsP5Sjp6XdwIFKGEv3itdLir4tP0vKkjOQtiAxV
	 GWNTub2wF/T12pVPtrcWGH/p4Z8Q6DRmFxiA5vBw+4ZZTEYrTvQoKNHSanENzzR9cFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621171;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=370QzDzWXDeeV78QicAOwA+Ly1fTtcSbPIRpcwSeQJ8=;
	b=NxL6OiIrpgv+Qrgi0NvtrZX95D2rF5qR8/5GjB1By1REe+R1dRzFKghf/i7xgDUNHXwN
	 CGDeWaABqxLV+N39SVeVM/HuuACgSlC3DtierH9vAPs+xv7UGvPwfA11yuLlc6SE2cvB/
	 GdOexVnduEipZQW1td1lyr+aUXZalO7CAwG1SB4kKqppnbT74VKhLlLkErwkge7goJB9L
	 tzaRhrKOmE6WtseISGXfNIhmaJa9N6vzKOUyqjS4RfMZaGtuD/LmRepI8ktZfFrqFTRQ3
	 IeVBtARn2Q1Rj5yZ4JSr0PzdzNNzhMv6pIwqUO/GB7UJypB/+o5xcQkyLFwwG9ULk/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ttsaM5u/";
	arc=none smtp.remote-ip=95.215.58.122
Received: from mta1.migadu.com (out-122.mta1.migadu.com [95.215.58.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36D0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ttsaM5u/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3PnT4A3lw92pgUt8szPByu5X3S9rzpU+e5B0l5dWJWQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797621168; v=1; x=1798225968;
 b=ttsaM5u/09eVc6CWACXEfwxc9Bnn1zD677SwvWVARUYKH9RO/nkfz+zx13y6kqk6lFzAaXqm
 nZz/rNNd1U7xaCSW9JxobqJwK5swbcrhLw8X8LeO3enSvWzk7XmNTwwisN93raGtGBNjcBvBWx2
 a+RpAKQX7BwbhVb2/05WYLKM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d37963e72e75794;
	Fri, 18 Dec 2026 19:12:48 +0000
X-Mizu-Trace-ID: 3d37963e72e75794
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 11:12:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: brauner@kernel.org, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, jack@suse.cz, linux-kernel@vger.kernel.org, avagin@google.com, 
	adobriyan@gmail.com, riel@surriel.com, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] seq_file: hoist the buffer pointer out of the
 seq_put_hex_ll() loop
Message-ID: <ayWFlmjYU97QiQDt@linux.dev>
References: <20261218000658.573422-1-usama.arif@linux.dev>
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
In-Reply-To: <20261218000658.573422-1-usama.arif@linux.dev>

On Thu, Dec 17, 2026 at 04:06:58PM -0800, Usama Arif wrote:
> seq_put_hex_ll() stores each digit through m->buf[m->count + i]. The
> store may alias m->buf and m->count, so the compiler reloads both for
> every digit. That is cheap on its own, but arm64 CPUs affected by
> Spectre-v4 run the kernel with speculative store bypass disabled, so a
> load cannot pass an older store whose address is still unknown. Each
> store address comes from the reloads, so every digit has to wait for
> the previous one and the loop runs serially.
> 
> Compute the destination once and write through it. The output does
> not change.
> 
> seq_put_hex_ll() prints the addresses in /proc/PID/maps and smaps and
> the Cap* lines in /proc/PID/status. Time per call or read on a
> Neoverse-V2 host with the default mitigations, and in a KVM guest on
> AMD Zen 5 with spec_rstack_overflow=off:
> 
>                                       before     after   change
>   Neoverse-V2
>     seq_put_hex_ll(), 16 digits      51.3 ns   10.0 ns   -80.5%
>     read /proc/self/maps, 514 VMAs  106.6 us   64.8 us   -39.2%
>     read /proc/self/status           4207 ns   4043 ns    -3.9%
>   AMD Zen 5
>     seq_put_hex_ll(), 16 digits      9.95 ns   9.50 ns    -4.5%
> 
> On Zen 5 the gain varies between 3% and 5% with code alignment and is
> too small to show in a status read.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
