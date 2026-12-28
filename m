Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461780;
	b=GdPE6mI3Ug4WWQSmk04iK0iDzicR4Qe/BK8W5WkEoNJtxFAtjex8JQg2g/BW59Pg64WW
	 v8r80Fs2N9b8hireEzUpT+FgxH2pCZ4dROtetniJTF3iANWGC4qTJxCS1Hrsx/VgEXnKS
	 FJBdPp4EifFJ4IJp1Ni6gkWm4YKc2YiNhjWID2oUGVf0EI4seOMYz1kNr2fM/ft3DR0R5
	 cBUYw+B/n+K1TDzeRqecrkhHJvy2saUAO3hWRQWheF9wIqxtkqrEsULVNArktkY8XDHmN
	 wQdstXqe9OS1M9ZclVgtxvBW0K1H8486fiIrqoKbLiZBWfSuwqPnR+OFEUvYd/yKp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IzvNc0ho2glChd9nnsdj9MouacovFpge2iJZcLNH2Hw=;
	b=LhURlWN0NK9yu1woGK1y7TnUsT2YpaAZ9gQ7ShQYn18fWITXeaCSPBUTtCF/6s/dT/wQ
	 CZgSVdyWUlIQmNGwtOSRptklt9vUIg2jhSUnA1Lqt/ijPBfjNsQLG33uo0VlB6DIWbmm1
	 M6ogaKxTh8Cin4PinbLG2x1L9VXtf2zcGE7V+RvZ5vDs+VXOG9bfG+lWrVFbUR3U9dqGI
	 18kVWNYFaX/RrdlFphAe+rOer/ToJAr2S9Y2WG4b75/asBD1NZCpNAE7iHOkhfWoYZbH0
	 hU4tvDEyDqyK5VLr4DysiQTf6cMaWOa/2ckhe/2MX4yQeAz69Gl4OSQq34RhC//ESMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iji+pcvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC934606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iji+pcvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3372B1F000DA;
	Mon, 28 Dec 2026 12:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461780;
	bh=IzvNc0ho2glChd9nnsdj9MouacovFpge2iJZcLNH2Hw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Iji+pcvkaflPlLiyOSd0Q5PgUCF/BDmWwZyPEc9mVZFMhmXNFBssTShuFjbox0Y8O
	 35sKBgzti70sb7Gf0R2w1nsjGjo4zSqhjE2OvqnG4/vLzB6xmurEF4vAZruN7TW3tQ
	 P4Wax0hCY7yCuBWB4I+UfIBzd32OLgILztmWFWN+mbPVm6AlIWCauBAZ5sZjq5Fb2N
	 y4z+kVb+m8VrmZsQHEFJi/YQUa3AxQX4VbWx+sfWNrslfW70MDigV5yuz+YP4cMkS8
	 7rTbtJTkcg92PdHzVloqGTj4P+Z/JdVuE5WMOpj2rEinwUFaYJSSYbOlQrqH1IHljS
	 JVdCtBN9NEjHQ==
Date: Mon, 28 Dec 2026 12:42:56 +0000
From: Daniel Thompson <danielt@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: jason.wessel@windriver.com, kgdb-bugreport@lists.sourceforge.net,
	dianders@chromium.org, riel@surriel.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kdb: don't read the parent of a reaped task
Message-ID: <azJZUA914xXJ_e4G@aspen.lan>
References: <20261210034644.14865-1-mason@kernel.org>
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
In-Reply-To: <20261210034644.14865-1-mason@kernel.org>

On Mon, Dec 14, 2026 at 09:39:36AM -0500, Chris Mason wrote:
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
> This also adds a missing rcu_dereference().
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Reviewed-by: Rik van Riel <riel@surriel.com>
> Reviewed-by: Douglas Anderson <dianders@chromium.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of v7.4-rc6.
>
> It's from this series, and Alexei only took the bpf patches:
> https://lore.kernel.org/all/20261208195337.14861-1-mason@kernel.org/

Thanks for reposting. I would certainly have overlooked this otherwise.
I did, in fact. I had already archived the other thread before reading
this patch!


Daniel.
