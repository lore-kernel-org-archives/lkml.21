Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221002;
	b=XCnyjCpQFzyeDXDgPu8V04UwXNvZ5n19kMuS8X/D1+Y2+wsn0kuglS++KJPoYmpu5l80
	 xY3gp3mvKSXraQ8dSRwlKppaXFNUv1Ur3TvSYIss6+o2hlJ9zka/GzZbtnDjpqmZEcRnk
	 A7f9Xsyp9PrtPXjVEuNCpHbu99rC04qjRUN9gjmg9ryJzpVxnUC1rRSAzxo0pgxC8cKG8
	 G/y0bFaTVPQEGay/lXwnaMuwkKJFhp4GD/k7gzDRK8dF39QvPxyOHc4RRFdfrfK1nXHTt
	 MkZBlmWcfVWNfz5wtbjggzFxI9FdvoDi0RgG1JOMefe3VKFeNon4UARtQNN5bSofFGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221002;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2P8+qe/298ZRmol6/Oz4K2Br4KmNv6t+a4ZrwYSC81k=;
	b=oehdbgsF5P7xtKXVtQ+sdKYY9VN75QOAj7owJQYEkTUMZzFyZ1WrszE/45RwTA+fkMch
	 CYYTmrZjl2crkgXdGgF61cPenqvSj8D6kzLiGOKT74B6FeiINw1M7cD29igQTqeKnJo/Z
	 /N5Ok+rCSWqyCszuRHPpQxaE9FbHTZu1Jhzh4Kxc/WeNZTMi5NL6eRsMe8n84XQv0LGEd
	 geY6OjvtJZ90fxgt+wYSqAw25mh0Rx/XUBQoahZqOuF3rkd5HRptYSk+ab/JHbBkT39m5
	 QAisrKNajGS9HaKTMfHBkfugYOWgfFkbwHlDvKCvZt0Cq1W9YG4NUq6Wc0Mc9QtJV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/wvPvF3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A78B606A31D;
	Mon, 14 Dec 2026 04:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/wvPvF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635151F01563;
	Mon, 14 Dec 2026 04:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221002;
	bh=2P8+qe/298ZRmol6/Oz4K2Br4KmNv6t+a4ZrwYSC81k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m/wvPvF3bc3TYxJE0AH46jkRZfSWAwXePMnketpTmZHxf5NLrZ7HLnqnxyUaX2QNT
	 grzq7vPhmT39Xz9Mj6+JTo0BVMZAnoieQHNGLc7QXUPVcbHUngIw9cIZFLRra7RhnC
	 SzzViPqkoBlsnqwzOPWRP/bpH4rCxEYfTwQjgkTqdhVjIWEWQmNw5TUJfg+ryudw2T
	 nCp336+x/79SZYSvHNEXSaZM+uPAbe/bwhAAw+6m30YZgN+nSCzL/r3maT5ssKXmsm
	 QhiILv6B3Gw61hSurvksUV0EZ3t1G545GJY3yIzmGYWXc0F/9zh5N4aLuA0H8dofiM
	 um7R2oU/Oc6Ag==
Date: Sun, 13 Dec 2026 22:03:18 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox
 driver in
Message-ID: <ax9n8_gHPYOMItaC@zenbook>
References: <20261204173950.21188-1-jesse.casco@gmail.com>
 <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
 <20261208011413.3515-1-jesse.casco@gmail.com>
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
In-Reply-To: <20261208011413.3515-1-jesse.casco@gmail.com>

On Mon, Dec 07, 2026 at 08:14:13PM -0500, Jesse Casco wrote:
> On 05/12/2026 04:18, Krzysztof Kozlowski wrote:
> > defconfig does not fix the issue, because any user or any distro will
> > set it to module and experience the same. The drivers should be simply
> > fixed or made non-modules.
> 
> Fair point. What I see on the A16 is that once cpuidle is running,
> SCMI Performance replies no longer raise the mailbox interrupt, while
> Base protocol replies still do. Whether that's the CPUCP firmware, only
> Qualcomm can say.
> 

Yes, there was a firmware bug which in some occurrences breaks SCMI perf
when this isn't brought up prior to the first cpuidle invocation. It
seems the fix did not make it into some versions of the firmware.

> Until then, would making QCOM_CPUCP_MBOX bool be acceptable? Its only
> in-tree consumers are SCMI nodes that carry only the performance
> protocol. If not, I'll drop this patch.
> 

One reasonable question to ask is if we should invoke cpuidle during
"early" boot of the system. We're clearly (hopefully) not going to hit
any deeper idle states while the system is half-initialized and actively
booting.

If the answer was "no", then it would seem to have the side effect of
working around this issue.

Regards,
Bjorn

> Jesse
