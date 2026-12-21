Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843450;
	b=MYOlBuXcPcwDGaxswPu6jwYtV9nTGAswtJxMOKbqCZ3US+CquCemefDs0YB4SaJJQiK9
	 Ig5FyFIz00q0sFuD0VRJSkgxOfsugRiGum6RcqF0mf5zoatI0S5Ny3cdjWbYENcG31R3W
	 Wi/OL2I4bhA48RiiSVitK1Hjb/+MQzjFOBBbPB3n3y+NAum4zEeKFdzJcJsKsyu46ZviZ
	 s1iKFoUbtT2+Ys3/+zGvFPWTTH4M6ipk3e6zeV4xwwSxl8U+cLWd7l8C+IlzV7QYhIKvy
	 vv/yMDaBJyNCAWEagjp5vLwL9XpIPuK518ym7JCFdZlAMUx5fJIOykN49J3PEMrztiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ALPCdniFB8JPofhFtVqoBVu+qnxe16uX2KmQjO1Zb4c=;
	b=ZhtfzIxcG/ZOMpixUoKwM3608JqI4/qOOHVJJSsKwFLto4wFQuMLSdNOgCLuv6OI0q0h
	 MtwoskPOBunFh6ixaYw+0FphLnYojv/zdmqWJC2YPRR3rZ+T5jhaRZzz0zMTGRNtBiqAl
	 YLadkXb0lA8wCagtWHJdHmvfQU/EJcKzC3HGd6Rt+F8ARCbDCfS7J9XEVTb5PeyZOD6Fo
	 OIt3PY9Q4F3AIG2Ry2iSNB+cNzRVIqRzsplvQ0j0m+faf8RGEBszz9/sWoK33T+Ri/ZZY
	 9NiIcRtdf5iF4xY/ZMhzwMkgxmjb5qYO3pMUn9xTb6ua36q7txmdShW5kw7DqgAAysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0LI9rgVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BFF606A684
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0LI9rgVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDEF1F000DC;
	Mon, 21 Dec 2026 08:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797843450;
	bh=ALPCdniFB8JPofhFtVqoBVu+qnxe16uX2KmQjO1Zb4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=0LI9rgVAdDf8rhpOEAZihwAF6Odw6DJIa2s9xMtmxbJYq0f14p+MZE0wvoI80E1v9
	 SvRTJOUd7HslmpU0kmMgfxqyX4Sge0t6tHU5RnCj6B12uLiw4HYlDIdbk4Z4EoPGbD
	 7Raav9c9zlSM0kcbUhrTTnJ27NPH7vlYy58v4DT0=
Date: Mon, 21 Dec 2026 09:57:14 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Seth Langer <langerseth15@gmail.com>
Cc: saravanak@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] scripts/dev-needs: quote device paths and split
 compound tests
Message-ID: <2026122154-ramrod-choice-d0ed@gregkh>
References: <20261221060026.34610-1-langerseth15@gmail.com>
 <20261221060026.34610-3-langerseth15@gmail.com>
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
In-Reply-To: <20261221060026.34610-3-langerseth15@gmail.com>

On Mon, Dec 21, 2026 at 12:00:26AM -0600, Seth Langer wrote:
> Unquoted expansions in array assignments and function arguments
> can cause unintended word splitting and pathname expansion,
> altering device paths during dependency traversal.
> 
> Quote the affected expansions to preserve individual arguments.
> Replace compound test expressions using -a with separate tests
> joined by && to avoid ambiguous parsing.
> 
> Testing against a synthetic sysfs hierarchy produced identical
> stdout, stderr and exit statuses across 112 regression cases.
> Three additional failure cases involving whitespace and glob
> characters were reproduced and corrected.
> 
> Testing was performed using a Bash-backed /bin/sh. Android and
> alternative shell implementations remain untested.
> 
> The script was identified using shellcheck-batch (scbatch) and
> analyzed using ShellCheck 0.12.0. Codex assisted with
> implementation and automated testing, and ChatGPT assisted with
> the commit message.
> 
> Fixes: 51fae39bd501 ("scripts/dev-needs: Add script to list device dependencies")
> 
> Signed-off-by: Seth Langer <langerseth15@gmail.com>

No blank line there please, didn't checkpatch complain about it?

thanks,

greg k-h
