Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270660;
	b=WtnHMMXnFHRnfXBj3RDEzRUT8nOvN8bw/u/Jd5XZcAgsvaoNngfX3AshhzwF+CNI9FEr
	 zQQAQhev06kvSmFHl0RmvNUXWxv7rK+XZyXELVkk1Z+eVp3xuPmSFd6O1rX0ikY0gI1v4
	 57KgIBZqC0rumR5NfwzidwlOy2gLg7+OpmvTDHm1QSiKlDn9Xr9hEMcIcBu9qLRZ50xeM
	 4Uid7TVOzGf89MfESI2Vdl6oIUQCY91OUYMHZzHQ5tOBAuCfYihPzX4tRvlC68EKKQ9d2
	 xyy+hvedPWJP295wOE1yNihk00xSt5P86LQQclMvwBrSasgHk2x3/yhWyLgV/j3/pcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270660;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X71RXNU7GblxvjZbMdFrWf/pk7q9N5cvJqxyBdiX/68=;
	b=jxIUFs6arkQtTDDqCHFDwRemieElQmudF+nv6/oOJiZ4ub1919ZIdiZnYNG8hSwrAZgk
	 wx8bzWe0fzlGg7riuU1NqqWy+3YgfgGzYkjnzORU9KqoOP/nzh9YnUf8TsdDXtsWSwTcE
	 B4B/009ujDIovorFKbO7R+C/gcZqy3k4j6yCO0zDIuRONCMejZgR1Dk5SFvHrghoEfJbQ
	 /c7i+39olSbC8vk67WQttty5o4/EyR3O2hvD87CBPWxp6WXjzkTvC+SYQ4/5xdALUb6sE
	 1dULqVGwnZ03e0iVGF4vfooYBfksv6VaQyiTrbH0NTk7kxzhoPHfGgK+8OQ0zKcWFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xxLbYGuY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3054C606A31D;
	Mon, 14 Dec 2026 17:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xxLbYGuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C681F00936;
	Mon, 14 Dec 2026 17:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797270659;
	bh=X71RXNU7GblxvjZbMdFrWf/pk7q9N5cvJqxyBdiX/68=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xxLbYGuYh2WLN5RM+vNa0mxPWmHY9dKPKzOH9oAttj1+37p8/a+n4gOaWiOpxeL7R
	 E9q+Cju+xc9ln225nhxjgxwbCHb6Fi7dC31SRYOQtwGZ346IQrXn3R3dKZDODTGhON
	 Mus9n4kQRgG17rZXUfrvvcFbi7EQIoLOf8+ZKmK0=
Date: Mon, 14 Dec 2026 09:50:59 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: Tejun Heo <tj@kernel.org>, David Hildenbrand <david@kernel.org>, Hongfu
 Li <lihongfu@kylinos.cn>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, Linux Next Mailing List
 <linux-next@vger.kernel.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil
 Babka <vbabka@kernel.org>, Wilson Felipe Pereira <wfelipe@google.com>
Subject: Re: linux-next: manual merge of the cgroup tree with the mm tree
Message-Id: <20261214095059.bcbdb7160cbcb23f7fb652f3@linux-foundation.org>
In-Reply-To: <ayAoMsUpNdgoESEg@sirena.org.uk>
References: <ayAoMsUpNdgoESEg@sirena.org.uk>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 17:32:34 +0000 Mark Brown <broonie@kernel.org> wrote:

> Today's linux-next merge of the cgroup tree got a conflict in:
> 
>   tools/testing/selftests/cgroup/test_memcontrol.c
> 
> between commits:
> 
>   0e9c67f65e61a ("selftests: cgroup: fix unsigned comparison in the 50M charge checks")
>   e7d46072537e9 ("selftests: cgroup: check the initial memory.current read in tcp_client()")
> 
> from the mm tree and commit:
> 
>   79922ba71c838 ("selftests/cgroup: convert cg_read_*long*() helpers to s64")
> 
> from the cgroup tree.

oops, sorry.  I figured that test_memcontrol.c was a memcg thing but I
was wrong about that.

David, I suggest dropping

7e88edffe8d5 selftests: cgroup: don't report success when socket() fails in tcp_client()
e7d46072537e selftests: cgroup: check the initial memory.current read in tcp_client()
3a928f4c5b05 selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
0e9c67f65e61 selftests: cgroup: fix unsigned comparison in the 50M charge checks

I'll take a look at resurrecting these in the next -rc cycle, send them
in tj's direction.

