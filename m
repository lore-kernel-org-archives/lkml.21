Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115423;
	b=KueG5WUwE9vA0Yc5CNRGhwIte233Ni9x6F0QznNO7X9TEGIsAj1NIS0QA/ig3wUUN+HL
	 CasNzVmQTjdu7ptGPAv+D8uUse0z8L6q1mUKLwu89d5twxkn8lEjKfgADX8SbbPs2ni5c
	 1NNeB/qhcE0wvFhfuWrczyQGOsBUTjbE4EW4UflWXiAwWkvvabO/PcDQ6AacMWqEhx7uq
	 cKol/2fCE9JwI7pj2EB3di7aXXIk/QGS4fxfL+LSzFXlAi5/k0hMw5zPckj7Cum38HdaR
	 KKNu7pjvUJ1kzNw0FcpNRPk3jIGuTNXn1KQZecjZvXzJtqMlR6y9VPXHyVEj0H78FyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115423;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7vR6dtDhRHmBbp2BNlvkcvJ4r45GR1VOOwoU8E6u4lQ=;
	b=yBColfMYDj3SCt0O1/Wp3qX6qazQq3OPtsc0yZL+dSW/Vzbl0w75qESkXbLMKboBiolg
	 R7my1g7HtYXqpVTLlmfeTdPhMM3wypB7wgnjTn/SZ3XtFFb3cn7qvCPPyjPQ41EXgPyFb
	 7h2P142wV6fz+M1B3dxPEevBEjJekZoKGRqjAabasmYUKjqvfG2m+D1/hOyLzAqDQWR4O
	 +VQsjFqf2UXkf7Mr/JndbneaYkEJYxhlmDxaOyqpvXJpVcm5O4NNudidK5G3pLOBRnjEL
	 eYjgGMG2MRr2VMfuuyfujdhMyW9oiZQyGfKLYIquzNBgt/qDPNktIwWKx/LEVolcp8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=j369NCng;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6B53606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B53606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=j369NCng
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D0A91575;
	Tue,  1 Dec 2026 00:56:57 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F24083F86F;
	Tue,  1 Dec 2026 00:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796115420; bh=wbN/m1JzO2JDSHZeIn6NSC8Y169l/Viym9YQd2kFj7M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=j369NCngavpHOVL4fHP5hBpq1YQKSfZvdWRA0WxXg5qv49ncCKA+TcgZMsKVVCZvm
	 n+MM5XRPZvM+buxSydGNnuY6wX1MpXStXFII3vuUWCgG+stGRziZ+aMowM2eT0EFjt
	 vvNHwONXa0B2fZGs6X6gbk2p0S6PqWWj2EGcJIb4=
Date: Tue, 1 Dec 2026 08:56:57 +0000
From: Leo Yan <leo.yan@arm.com>
To: Kepplinger-Novakovic Martin <Martin.Kepplinger-Novakovic@ginzinger.com>
Cc: "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
	"mike.leach@arm.com" <mike.leach@arm.com>,
	"james.clark@linaro.org" <james.clark@linaro.org>,
	"alexander.shishkin@linux.intel.com" <alexander.shishkin@linux.intel.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"coresight@lists.linaro.org" <coresight@lists.linaro.org>,
	Roosen Henri <Henri.Roosen@ginzinger.com>
Subject: Re: [BUG] coresight: during reboot-loop-test, boot hangs during 1st
 us
Message-ID: <20261201085657.GP861809@e132581.arm.com>
References: <f3e3c30ef76310fb6fb7d00019a8ef11e91ee1e1.camel@ginzinger.com>
 <20261119144959.GY9176@e132581.arm.com>
 <d1ca1f8533228923a400a22ce91a870f8a92369f.camel@ginzinger.com>
 <20261125100048.GB7209@e132581.arm.com>
 <dfb4856f1ad8b81c4a500a8013947b06c1ed23ae.camel@ginzinger.com>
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
In-Reply-To: <dfb4856f1ad8b81c4a500a8013947b06c1ed23ae.camel@ginzinger.com>

On Tue, Dec 01, 2026 at 07:15:35AM +0000, Kepplinger-Novakovic Martin wrote:

[...]

> Hi Leo,
> 
> The most interesting part first: with nohlt it reboots indefinitely again! (30000+ over the
> last few days)

Could you check if hit the issue reported in:
https://lore.kernel.org/linux-arm-kernel/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/

So far, I don't see a fix for it. The simplest approach would be to
revert commit 65705b18162b. One thing I'm not sure about is that the
log you shared shows kernel v6.19, but commit 65705b18162b was merged
in v7.4-rc1.

Thanks,
Leo
