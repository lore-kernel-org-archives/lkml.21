Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238959;
	b=YYBcwv8KjgVVP4jJqqKmBlA+PhukFLHs+izKH/Zl4XXxro9bQOKqrYRS6/is5lrEbI/+
	 NVo4lnOCZo9sIh9Y7nUpsMftMdVMMj0UyhIRq+Su79q6ZsGqp12W8Jt8bW+2BdbISwXVB
	 K9tCjs5sK+pShOhseiMzRkh81prKy1LWXMcb2FjJP3dUTgiWxTbZaw8hEEPtz0PiVi2G/
	 l90l9qce5qWyev6bESPjx2/aCTSxsBk1SiN399YTGghhY9CdmrztkW/CpNBMX/qYtOVxk
	 CIFZ1KrSHhO/rdALTZKxNiizkcSdUXrF5h86+wcdSgRxvxOqRuSIFUSIzyajm6L9v/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238959;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GzrsdbFczT1WZVpjek6tjuSCtAkfiCzrysNDgUBF3ZY=;
	b=1f7rTYhm/MICb7ASJHmKg6efHXGuX+kn8wVNiZ3TVKKkxtzN1UakjhY6gsxMYzJR0ybL
	 3p7N5Fn8ZMx4o7N9ZtsUE68SyR9HlwCd16p7QFAATGdpDmtTwmOkCgZdZGhqD2HqiG7Mz
	 zB3ge0K0KJmST7LNxwunH49KH02SGjttl7hLXXDxrG+G9R/zkRAeh8a12qHKKt3O8lO54
	 u/M8ov5VThxJ4sLD8qTCXKMZSqGYbolNZiB3RogWJSt3ipK+GPIlN9MYeoLqjy1NFjj1L
	 GU33ExYj61hA28WNDdmLE8DXBifY/j6gyvnTQ8J/zHvwQeldLEop1ATWyLg2EL7PELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unibo.it;
	spf=pass smtp.mailfrom=cs.unibo.it;
	dkim=pass header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=Z+PBIjpB;
	arc=none smtp.remote-ip=130.136.161.50
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B6F0606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=Z+PBIjpB
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id 6AAFC1C007F;
	Wed,  2 Dec 2026 20:15:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796238949;
	bh=pydFsP4LGhLDQCerH1mytiBkJRDYN17N7Lw8yXpAqx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z+PBIjpBAa1TEA8RLlQE9UjMgiW6wa7g4eDYuox8MVGw2i+jx52liGNi7XJeths0Q
	 ubCSzv4VtD0bHUl0ShKsJmH3GwYXwkFi9vnIMWErijFdfJPisrgzFePGN4l+KjiudJ
	 TRSOnCaIFqmRhA9HFhpKKZ1yDOCZ3tc+WAZGHR34=
Date: Wed, 2 Dec 2026 20:15:41 +0100
From: Renzo Davoli <renzo@cs.unibo.it>
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>,
	Mukesh Kumar Chaurasiya <mkchauras@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	"Dmitry V . Levin" <ldv@strace.io>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] powerpc/syscall: Fix the return value of skipped
 syscalls
Message-ID: <axBuXVJ8gGiiKCsB@cs.unibo.it>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <4982526C-FC5B-444D-A472-41F5A5FE39CC@linux.ibm.com>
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
In-Reply-To: <4982526C-FC5B-444D-A472-41F5A5FE39CC@linux.ibm.com>

Hi Athira,

thank you for testing and reviewing, and for the perf bench seccomp-notify case.
It is a good real-world reproducer of the problem fixed in 2/2.

  renzo
