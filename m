Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912683;
	b=LfGwg//DmGqx2eF/NTXpMXikxmVaqTvJTlIEUc0wCaDv5B8URenErD/G8d3xWFIxmv1s
	 XMvbhhLqIUbb7lRCgWlMFcwWA716S/hmqUE8pzp7HV6bV6Jgn2PgLHXeaUgUAeX4J7bfW
	 ihyoH34fHeeHjLOZTJh/tQ8ObIVgiQmS+UuoF9A8sNcCLBtiy0bpddEidyni3mFjA20+f
	 9Squ6fsCwoQj4zufVYWtb74+XM+spqobaio5NqDAACeqywOwxHdFdYYN/oQGz+YCDj2Kd
	 WU5GygR0Yhnxj+1eTmKHixlPXtgJYubNcyfvDhZ19snF7MHVU1EHcfa/Qp3EoxxJelg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912683;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VeR/3Xez7S7k5PhNwWJlEaOvPRMHEvqxz3Z9quRx4oA=;
	b=2z+8pe5OcmbZS86bm73YWMyIaiLo8RL0XSJeVPxqGBByd4hhG4acUJc63RBTSl+eDpHj
	 +/1yOOqXXEkRnNhFgOFX98OGruoPsXkbhEBdALlGWOB+S/kVeizLg8p4lMnOQlkfC/Y41
	 pg4LA5pNm/WkT/Lxxt6pY/HG78sRbe5UK9VlvnsAyOe5KiOCpLQyuYyHnjIAyGw6P4ei5
	 1vSrrQDryqMmhplPP5zfE5hjHJFXJwpeDl0hCjtBQfcQRoFvOglVZI6KBOFabtcYnV3ws
	 TPj3lhSTSjm14vtHAPpw4nxT1aO5VXLzn/J6aW4maGR6eVfAMypUr7mlBlQVvc802vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2JdexXa9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E859606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2JdexXa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F66D1F0092B;
	Thu, 10 Dec 2026 14:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912683;
	bh=VeR/3Xez7S7k5PhNwWJlEaOvPRMHEvqxz3Z9quRx4oA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2JdexXa9ZgWG5uyhUuSHTEUd4oI9WP6lNPVkkBI1xqHEfR5ihXIdzO7s0vYdc6cIA
	 O20U3hwDD6l7tkLavWiIRrY/9OOqCwPBxW/kl2OHycqIyZS/B9XTfK64YNZi7zfxkr
	 fKsfRnGGXksYUpOZ9qnJeihGKNS91Td1jb7kkwT0=
Date: Thu, 10 Dec 2026 15:15:20 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: chanwoo@kernel.org
Cc: Chanwoo Choi <cw00.choi@samsung.com>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL] extcon next for 7.5
Message-ID: <2026121010-roast-juggling-510e@gregkh>
References: <a8c6da3b-3bf1-4510-a322-a79e53347138@gmail.com>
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
In-Reply-To: <a8c6da3b-3bf1-4510-a322-a79e53347138@gmail.com>

On Thu, Dec 10, 2026 at 09:38:10PM +0900, Chanwoo Choi wrote:
> Dear Greg,
> 
> This is extcon-next pull request for v7.5. I add detailed description of
> this pull request on below. Please pull extcon with following updates.
> 
> Best Regards,
> Chanwoo Choi
> 
> 
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/chanwoo/extcon.git tags/extcon-next-for-7.5

Pulled and pushed out, thanks.

greg k-h
