Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330523;
	b=GWChPWuAcq9QskGkCd5+wEFrq4MI/da3IHWz1acR07+JspqgCfFi36lsGFvb2OvXoqqH
	 C4pYpF9XLPcYpBSe8jyDtIwWxBtUbvZrGLfXmx3YIbcJqz7XBIoF9SpF3L7gkapbTdmpT
	 Z0zpqPGZknhWn21gb8SC6Uvc3oWEGVVt/OemD67B73AITbc8KnX65+aaMjdV7LExnZPRT
	 zBIlOpIO1GgZ4yUuuoSlAx3b3IoX3qdy9TtqczzMOIb4GYpTWkMYWbJHRqga3eMRI49sj
	 /P/66wvUn5qu4O9j7/UWa3z8kNEJcPgtwEfiddhsiNA9s9d1rkpStvmdLpDpPRrP7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330523;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZRFxHbBUZfOYi/M392fyHPg2Q1yySQp3ax7hsmi5UOc=;
	b=wlNqlRCBNtejDoJmxqGGYk0FZRYuntjb07ElIawRPknfKH7XsoMdPVOxjYoN/W6q0B2E
	 NZuEAyAc6IvL4uzsfRMO1saQOg2dpEPjbUUY43YyLeoykS0vvFflvJvxDJoiXaklz8vOE
	 LIqaPuwGGfsN7KWTBkH8n+evFvy0O0x7M56flXQubFSYJcWijl8QKswgsqd5M+2BTJy58
	 3RRaBNv9rfKlZHCSXtS5S9AnE5xrexrsuXuAqsGdh0Ef0kttjydIPqQFS33GwwQQe2prq
	 1AZxZPkwMKJct9xzaPNfxw44JLCVC+1zrTL/hl9xNqCT/VvbUw1+7XMMneZZtc/g05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gtx+ewoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40024606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gtx+ewoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522E01F00936;
	Tue, 15 Dec 2026 10:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797330522;
	bh=ZRFxHbBUZfOYi/M392fyHPg2Q1yySQp3ax7hsmi5UOc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gtx+ewoQg4GuQQpNpHI3yJUBFGe/edfWPYQc3xwf7Dv4QURezO73QuS5PNRRCsPn5
	 KwJCE1JKXWeqB4JsfCGj5cTqTZcS0WS9LiR/HBWaO8e1lqEILIjzRYFDJCkYHWuVOO
	 HKqNsFAQp5F6CPXS02tQ0sgqEU44DFAjV7rQtXTM=
Date: Tue, 15 Dec 2026 11:16:55 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] SPMI updates for v7.5
Message-ID: <2026121549-saxophone-parched-ea69@gregkh>
References: <20261215082413.1217466-1-abelvesa@kernel.org>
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
In-Reply-To: <20261215082413.1217466-1-abelvesa@kernel.org>

On Tue, Dec 15, 2026 at 10:24:11AM +0200, Abel Vesa wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git tags/spmi-for-7.5

Pulled and pushed out, thanks.

greg k-h
