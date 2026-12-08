Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715506;
	b=rB40S/XUV59HiMSbAwzSEYoOTq5eY0QZ6JFxq6tfUwAe6mMYCqaPkShQdwFMhJKaDoUi
	 uHoPMLHZlZ8DGkNOEeAgYcD9oRjrDpDAi/c1nrRQfHy7AMpbnpBsNHkPG0Nm2eNwzrynF
	 NWSNUA77g65GD/VbmFkIqRE+LxJTCIWizU7w66Qzwd86tBE/mKhSfMiHWUdsmJou6n0BG
	 VfGehw3IMKp8CoDrd3niWtT/J6KU5ki75sfTEoIPNkAQ8ZHY1q7igCZSFtroYpYmmyxZw
	 cmWuvnSXdTsqXNeSD+L9o4kpbH66Tpw3hIaS6FmFbSP7CTMfsTnYtMTkSGEhjRkoK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715506;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zQpibmlJY52m9bOKYQtxQRztGnLTyEb49w6ZZvbKvsc=;
	b=N2UTcxMMk1DkUZKNkyer2N5zzbzPooEQJRfokZfUOBVOnoJfXZQbL7+7RNMj6nwEkWzW
	 B1Hfayt65MJcpsYvE61Eyi3SiRi+IkB0BkcZczl+/KQsATcsPkjybMnuiffTnHydLsZWc
	 6Hi+cQ6Q+vXtujh1h/U/urbLO4w8sN2Zw9QLocsI4ulifAI+FWY9N7N+jn4CoAccfWACH
	 /xO60mmsb3qbxTChNqUXiMICYUAHwxc3QwhWLiUAS/hLkwQZnqEp5j+Mao/J9KNb/HJfY
	 FFTxVfIfSVJOswQtLvjQG4Vg17lk6TXrkIn7xygZwDf2Qfx6EIINfOrQNFw2klDq/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=aAdlMhOj;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D582606A31D;
	Tue,  8 Dec 2026 07:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D582606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=aAdlMhOj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=zQpibmlJY52m9bOKYQtxQRztGnLTyEb49w6ZZvbKvsc=; b=aAdlMhOjLSh+3HsoOqwn2rHRzC
	efWAY5Jc9HfNQMHgT54ag6zzc5BfHQGuRMY5MUaCp0SrIcq/JX7OWsqe1X5DZRr2P9VZGT9m/Ifud
	hl06yAUefizYqezloB0NVKXRSALtdKUiS8DZBeiaeimZL4MSUnWFOzFEsTYNmxqDWx0Nibvf+Arwk
	1FfhUmOv7/8inI0w4+05l5auWjyFXIixhKJSUrAG8Rf0m9guPkbG4W+MQ5kt3nVjYEpUF4sH8KykG
	yH6Bk1UHM71jivttVWInsLzvw//U1SUPoG3yaxVQg0/mrLBTOLnkpm5n56reV17rW3dDoIzxxsEny
	Uc2UCYXw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapmJ-00000005icj-167k;
	Tue, 08 Dec 2026 07:38:23 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 2B1263002C5; Tue, 08 Dec 2026 08:38:22 +0100 (CET)
Date: Tue, 8 Dec 2026 08:38:22 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Valentin Schneider <vschneid@redhat.com>
Cc: tip-bot2 for Peter Zijlstra <tip-bot2@linutronix.de>,
	linux-tip-commits@vger.kernel.org, x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [tip: sched/core] sched/fair: Don't let task_tick_fair() IPI
 isolated CPUs
Message-ID: <20261208073822.GS2668564@noisy.programming.kicks-ass.net>
References: <20261125105313.3874773-1-vschneid@redhat.com>
 <179663845669.2286038.13096121462168001157.tip-bot2@tip-bot2>
 <xhsmha4mhrvcc.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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
In-Reply-To: <xhsmha4mhrvcc.mognet@vschneid-thinkpadt14sgen2i.remote.csb>

On Mon, Dec 07, 2026 at 03:58:27PM +0100, Valentin Schneider wrote:
> On 07/12/26 10:14, tip-bot2 for Peter Zijlstra wrote:
> > [Switched from RD to SD check]
> > Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> > Not-signed-off-by: Peter Zijlstra <peterz@infradead.org>
> 
> You may want to strip that one :-)

Doh..

Let me go rebase :-)
