Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869810;
	b=A58L4xEOnzR3jnzjr8pD1F3WOsMqoESIJThkPe1xKiKJfYfHgfkjktt2XNSy+SCzI87p
	 kT3S6R9epG9tT4CT+l8uj21m4fWL8guFYy8fijy25D2Cf1apkhpVWdVVR8sYKALoX1fLZ
	 wOT/ltUPaMUiH/bOm469JBST0WSVS9aE5J39HyaeRYaaJ5Et9NBercvKqLSeq3g7HaZUS
	 /oNJQEjOVyY1Aa/i/QrIUkvT+esnxXxRr5mlegWWzHVi1L1xh3LE2ZFZGeimT6ebH3w4v
	 jtXY369RJdyH+s6Pyo71sz3ZrX8kiRTGgpHNcuuqh0Dt9/oI3DfSavznq5Oh+stoQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=44CGIjIanNTnoo7AtPLZ+gcFx7Li3+ylqYWn/WEkmgc=;
	b=TWwdz0MwZVJeHP9hUsvFiEc3H++081IcSOAw7wnPPTmo8RlU8WOyvRdW6E8bLy0PLuXc
	 6VakDDgLwdie3RJFF79jUrZEH4dUXYbxu3R7b33sEjAdBwqIZHMqT6UluVvIaT+i2kIpB
	 ic2/7E/3co34Y/pTV1zEsVXaoIRMeXH7nIKETgww+Icks/d2gFJl3wQCcwHEXEABzAaRY
	 Ul8fvuqK4+bai/cuzlAgmUBAiJr2oTf/vP1etBBmnmTfhZov6xNvsMFXhyQaYw1wVR6Lg
	 UD6YLmEG9xWOqQEmyoLVJLwvB+NHsJt9xueKnIv2p44LpqtQmtFyELJWlzgBTjl5DZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZIKzWYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E22606A336;
	Thu, 10 Dec 2026 02:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZIKzWYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4341F0092B;
	Thu, 10 Dec 2026 02:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869809;
	bh=44CGIjIanNTnoo7AtPLZ+gcFx7Li3+ylqYWn/WEkmgc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BZIKzWYYmahI0wEKdLjg+3l9++Zug/RTsf+pxCWhsh8R09G8raJEKVT7iBs2ioZhr
	 Qqcs5yZ1j5pbmRkgPhPbZjok59l7WrWI8xNcen72XSvKCbBsUQ6k3ks1am0z8jB3Jd
	 kgpscrCakIxrZERTvV2DNrIKW9ZAEbirn1Zlt/wfkNiXMs7RNCgYT8pBNoNXWVbRbZ
	 RKOO9PFh9W3JtYFhw7IJJh0JpQzKwM9xdyqnjMf5T0T+/DNwEA1rpXvMYJd4aL1Zup
	 KbABsGNffR4Ksk94gmSYYbS/bJNbaAJoDlbB1j37kb8WNzh3dFMOs8Wz+VFy27KEq7
	 CsokWoHbVxgdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C34380AA5D;
	Thu, 10 Dec 2026 02:30:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] MAINTAINERS: Update Eelco Chaudron's and Aaron
 Conole's
 email addresses.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686980840.2773679.13810978449211625430.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:08 +0000
References: <20261203135126.3842055-1-aconole@redhat.com>
In-Reply-To: <20261203135126.3842055-1-aconole@redhat.com>
To: Aaron Conole <aconole@redhat.com>
Cc: netdev@vger.kernel.org, dev@openvswitch.org, echaudro@redhat.com,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 i.maximets@ovn.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 08:51:26 -0500 you wrote:
> We will use our ovn.org addresses for future review and discussion.
> 
> Signed-off-by: Aaron Conole <aconole@redhat.com>
> ---
>  .mailmap    | 2 ++
>  MAINTAINERS | 4 ++--
>  2 files changed, 4 insertions(+), 2 deletions(-)

Here is the summary with links:
  - [net] MAINTAINERS: Update Eelco Chaudron's and Aaron Conole's email addresses.
    https://git.kernel.org/netdev/net/c/7a3f0e01cd32

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


