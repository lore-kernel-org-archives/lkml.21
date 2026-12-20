Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787376;
	b=x/A3Uz1+BO8hDBfZ6KtytNhZH3RCIW5PHPOqrlewuP5px0NDTg6vD/ZHyUgFppCziHqO
	 Zm5FIgvKatbUI9s63P0CX19dxfOpT8ADweudPTiSyeGLr2iC/4JxkPMPBRSnw75MAhUja
	 zdVMBjxUD4+BS1BneZH6EwZ6DM+2ODtO206fjFVOtUaan9Ln9KQktorRoXHLRmzbWpMHA
	 kiNZWgg5bVdyQ9GGaR3w9/dt8z6gvEzBLH6UbD4EG/XpIWO0cFX5L623lvezdWAFiUQcV
	 GOYHF2tRy4mj3jX5WBN63Ze3KA8gah+zl9R+uc2RrgckTPQZyPcPEioosSV6WzNNSPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787376;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=LWbaqtu0lG4gNe20dMkdIr8IHsHU7RQ6mlHgikeOH3M=;
	b=F8tj0QH2K8A02KBUKhUT/QTbbVvgBd8d2yjaH4q7eu35MubE+c56C/Rxq5oAWpzwBH0i
	 SqXxVmGC2TIMwxpVK/PPto3mWi4pFdz81VyWt5f9EU2xWammNy3NGT+PwpThC98hZq6xH
	 TgBeMxTbtVe1XRrNBD8hiS7DkhG5Ge362AvYosOol8UP4sp8r03lXUD5LWFngAizObtru
	 l4S2ES5tdGLFpV6KAYgdOiUEph8zRseB5053pz0z+pIAd5rfmj5Wj0SDYsDeI+uthRNr2
	 HLk9A9LsFvyCMAG+7Y8FMgsu6oueirlGKTDCvjQLxXjrsuaISPXFGyS6h2rW0K5f4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=h6GzBCp+;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44910606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44910606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=h6GzBCp+
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7193fc31a;
	Mon, 21 Dec 2026 01:22:50 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Steven Royer <seroyer@linux.vnet.ibm.com>,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: Re: [PATCH v2] misc: ibmvmc: Copy user data before acquiring hmc->lock in ibmvmc_write()
Date: Mon, 21 Dec 2026 02:22:12 +0900
Message-Id: <20261220172212.35679-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026122027-salon-agreeable-86b3@gregkh>
References: <20261220132201.4162990-1-runyu.xiao@seu.edu.cn> <2026122027-salon-agreeable-86b3@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2947a433403a1kunm1e295d82bda83
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHx5JVkxMGBlLSh9KTE5KSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUJCSU5LVU
	pLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=h6GzBCp+oJ6KpNG89tlYn+Gm+t/bVJYw4sr8ik/HIwORSk+MEv/WLA4+pmrTwJr2UrJYUmxWVG2JDF1lPOemZhWNyzayXPQhjVx7PMpEYy9d5VDcsK1JYZ4RSActxnF1g1W88O4NArEwyr19pff9JtEMw6YDum3R6VDMPcVdqco=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=LWbaqtu0lG4gNe20dMkdIr8IHsHU7RQ6mlHgikeOH3M=;
	h=date:mime-version:subject:message-id:from;

On Sun, Dec 20, 2026 at 03:52:17PM +0100, Greg Kroah-Hartman wrote:
> Please actually test with real hardware.  You all _AGAIN_ flooded us
> with a ton of untested and incorrect patches.  Please do not, I've now
> just added your domain to my "never apply" list, odds are other
> maintainers have as well.

Hi Greg,

I am deeply sorry for what happened today, and for any trouble
submissions from our domain may have caused developers in the past.
Seeing your message was a real wake-up call, and I take full personal
responsibility for wasting your and other maintainers' time.

I am a student in a research group who is still learning how to
contribute properly to the Linux kernel. I have been deeply drawn to
the spirit of this massive open-source community, truly want to be a
helpful contributor, and genuinely respect the effort maintainers put
into reviewing patches. We recently built a static analysis tool that
generated a large number of suspected bug reports (likely hundreds to
triage). While the false-positive rate of the reports themselves has
been relatively low, our patch preparation and verification workflow
still has serious shortcomings, and I handled the volume very poorly.
After a gap since our earlier submissions, I made the mistake of
sending a large batch all at once.

For our current workflow, we tried to follow
Documentation/process/submitting-patches.rst and subsystem guidelines:
manually auditing the code paths, verifying Fixes tags against mainline,
running basic formatting checks, building with W=1 across target
architectures, reproducing and verifying fixes in QEMU with kernel
debugging checks where possible, and explicitly disclosing static
analysis, LLM assistance, and in the commit message whenever we lacked
hardware to test. I have been spending most of my time on kernel testing
and fixing these issues, yet I now see that was still not enough. I
still made mistakes in the patches I sent, and I failed to realize how
much of a burden sending so many unverified fixes all at once places on
maintainers. Flooding the lists like this was truly never my intention.

We have immediately stopped all patch submissions. I am truly ashamed
that my actions added to the frustration developers may have experienced
before, and deeply worried that my poor judgment has further harmed the
reputation of my university and affected others at seu.edu.cn. I humbly
ask that you please hold me responsible for today's mistake rather than
the rest of seu.edu.cn.

I understand that trust in this community is hard to earn and very easy
to lose, and I do not expect anything overnight. Going forward, we will
strive to verify fixes on real hardware or under emulation before
submitting them, will not send untested changes as formal patches, will
do all review and verification strictly locally first, and will keep any
future activity strictly paced. Contributing to the Linux kernel is
truly where my interest and passion lie, and I very much want to keep
contributing to this community in the right way. Could you please let
me know what concrete steps or standards we need to meet to earn back
your trust and eventually be reconsidered for removal from your "never
apply" list, as well as any advice on responsibly handling a large
number of patches for statically detected bugs?

My sincerest apologies again for the disruption and frustration I
caused.

Respectfully,
Runyu
