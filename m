Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127912;
	b=gLZAGZ+FPcLj09MxgdRojmi5rdKb9VPW0SI+gTk9s5znGVV7UZJspCSQXBxHBC35O/0t
	 JF3p2lGmzu/nDSKfmiYyWmBpE65+zE8O4WRnbPI4z3Fw2HDSa34yrBtcTBwcMNEsbDlQw
	 qi6gnOizxDBJHOKrzLJ/hbom8X2mPdvNUSurQ3INx79rZt8M7ss9DH4hEgsCkj7UAogUQ
	 j87YiY0MvH5nxEtDpKCxtofWbB8Or15PbNZUd/tFK2g3cfjZR4ILXGIhPuueD6EGYcAil
	 v1r/SlV5MAZKy4iiJIVn8urdbcBOREPIgMYV44bfidFyNfvcjfk3cWvmMDKJlO/8dWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IEDZeVU8jzCaC0I2yd+1GMT9KOH0ObSl15u8chS5h+U=;
	b=ECeEae1o87WfpM8AE/Qfs/zued/U9nGozLXqzzfMdxYhbgzwKR73WqIHwQNy+U9AG6sR
	 TlXjx93c4Y+Thr+6E4cDKJyrEixSJJP6Yxg0pWj+mlIm8rqMyQYKnSpjIAvBYsmcN/Xan
	 rueBwYmHn+q03CgHDeInLVpJZm1U9iaIzCmeHV4WeC8n0iRxw92WT0bkx2b6dAdhkqapL
	 ro8uR50H/AyOcTC9H0eGCHfXDmWN4S0KDIUlvY/7pfqGCuBA4I3VfWBP/54S6zgKDsBpR
	 nc2NOMHgyPFyMiFHseWmksTbQWk84zrzp7giD+HL8/5pl6zKKSxuJsftOthp3KNj+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7z8Ns7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC46B606A32A;
	Tue,  1 Dec 2026 12:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7z8Ns7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5333C1F00937;
	Tue,  1 Dec 2026 12:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127912;
	bh=IEDZeVU8jzCaC0I2yd+1GMT9KOH0ObSl15u8chS5h+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b7z8Ns7GFYkK36QDXPYLZIhQ59pYKG6Hek68tU/azQcKSwX1natr8bX8AXP1TIsyv
	 yCHXxfHO6cu/iArLn/TJ9q37PX+nGUA0jNztLDD8S6aYOACDsdhfMnRr8Y4j+Cqvro
	 bjPs0UL4X0M+6m1/CRWC5w1LrS0kB5697Q5kQ2QA2mN0Udx+8ODt1BftAQrEdsTNKP
	 QFiZIRTdqlmAgTlVBZAFxAIyn9uRCsvqhhNmGTSv5WWkyrmchcsC2a6j0Djz6FsedY
	 g47Gxo+/cN/Q3OBwaQD5CaYVrN6pZc9fT+jm0MZhynoerCd83CVVfuomNbnEJXsB+A
	 jrMVbL64t5p4g==
Date: Tue, 1 Dec 2026 12:25:07 +0000
From: Will Deacon <will@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the arm64 tree
Message-ID: <aw68o90k9CGYMFe6@willie-the-truck>
References: <aw2RvlzRomXViNR0@sirena.org.uk>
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
In-Reply-To: <aw2RvlzRomXViNR0@sirena.org.uk>

On Mon, Nov 30, 2026 at 03:09:50PM +0000, Mark Brown wrote:
> After merging the arm64 tree, today's linux-next build (x86_64
> allmodconfig) failed like this:
> 
> /tmp/next/build/include/clocksource/arm_arch_timer.h:113:13: error: unused function 'read_sched_clock_is_arch_counter' [-Werror,-Wunused-function]
>   113 | static bool read_sched_clock_is_arch_counter(const struct clock_read_data *crd)
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 
> Caused by commit
> 
>    71c11e8be95d2 (clocksource/drivers/arm_arch_timer: Add read_sched_clock_is_arch_counter() predicate)
> 
> (it's missing an inline on the new stub function).  I have used the tree
> from next-20261127 instead.

Sorry about that, should be fixed now.

Will
