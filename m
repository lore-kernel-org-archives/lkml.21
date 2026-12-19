Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712244;
	b=D7UeOF1Ru1iO5Zn8xGXxiBHyxewDrVp0kjlgdoeZyQgrKT6JMo4KtRPat/0D5BL3Lx1e
	 e4XeVdwr0CXDo7sjS2ueP9DjhiMuvanF+kQhHjK5qTf5AXZwgff357LutkSFNB2smbDyR
	 y12T9fYi/MO1uswNBvRGZPVesO28ow0IaE4LUa13pAykKr+5UYy9bN4qlsKCryzP9a5jp
	 cp4Vz+m9rAfH5IIcWF5JlQ1aNiVFFpcvS8ijDfBtyaDTB0va392vQHat1QJ6kyxbbrY+S
	 cmuiZO7Y4fW3BIUTcyvFagpLDRdjfYgstDzN2oAjbRT8Jzz1HuBgYI6aUw/2yMebimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QX04PNqw5lfn0PIU7kAIqm0z/9Z0MDUoNL6or+kCSKI=;
	b=eS097Nubt8Xb1ijz67Jg07EB6HiJ+G4plZRt9WkoEh8TUxJ0ZnBqM4r74lh6FXRlSfh3
	 C05LUAOK7xLoAX8xoCUzpLlzO6QbVV0ZHAxgaLoXA/6+JPvniNtGI6Jd3YaMov8+kYxac
	 3JHfE348FsNUXYj0a5l5jGE4nYkrRwyckdfgIh8LpTQZV2JNgN1Nt+h/+bXzvsKImk5Lq
	 bKDA8jbogavJZpeQ4GmUwGYPa1SyoKJ2IjLtBsMGpZGqRVVh4tLSBYIsV5WupGD3D4ZNd
	 GL7W7UZdDdoPrQtIQni9LBh3IwzUc0eCLCVOz+2kTSnVtlsxQtJ89Z4S2Y3NpQtwSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciEiz1JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EF9606A32F;
	Sat, 19 Dec 2026 20:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciEiz1JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827EC1F000D9;
	Sat, 19 Dec 2026 20:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712243;
	bh=QX04PNqw5lfn0PIU7kAIqm0z/9Z0MDUoNL6or+kCSKI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ciEiz1JDhdt09Av4HAnVbV/vbu3flu1OMVbipQeWgrnEuBoE7w8ErCkkhJcZhKk/T
	 uMy6zRfS5OFNQ6KaGB7V8wGcyjNlCTBGK3CPkUW91u1gJsuTwAay/s4f62od99sGk9
	 4LbUaq5HOvPreoDmvbcV7FgmjIf3dkQTvc/6c9leXq/tI1sWw7Q4LUvrCP2UfRZE/V
	 oBOw39avzy9Csrdf+YjOC41Np9kWRvyR956nJUiVZXpyzj1NSpHhsMlSCsBGshwONG
	 0PR2TxOyAGa5Cd83xpjrAJKS5aTwYJPSBJCflg7UhW2C4XQm2a3BOlAGPhfLUvGfAH
	 Mdhlu6GMYwI+A==
Date: Sat, 19 Dec 2026 12:30:42 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: <subash.a.kasiviswanathan@oss.qualcomm.com>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <pabeni@redhat.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <horms@kernel.org>, <willemb@google.com>
Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
 handling during format changes
Message-ID: <20261219123042.36ee0a4e@kernel.org>
In-Reply-To: <000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
	<179705745664.3307.12556074402269185082@kernel.org>
	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>
	<20261219121151.5aa1f7b7@kernel.org>
	<000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 13:15:45 -0700
subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> > > "This patch series addresses the code review comments raised by Sashiko
> > > as part of the rmnet coalescing series. Changes were tested on QEMU only
> > > and not on real hardware."  
> > 
> > And which part of this quote answers the question "[was] the issue was
> > actually triggered" ? "Tested" means you checked for regressions, not
> > that the corner cases fixed by the series were exercised.  
> 
> The patch high level description in the cover level and the individual
> commit texts list out the issues and corner cases fixed.

The bot is asking per issue whether it was actually triggered / proven
experimentally or it's just eyeballed / pointed out by an LLM. 

IDK how I can be any clearer :/
