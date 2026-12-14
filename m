Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269107;
	b=k/+iyzd29MIKAyS1QG/eq29homl1Ym4Zgfnxi7bnmytWgn17Q/orZPF2DC9uk2yViKXv
	 9pQkqRALuMfw/KQhYcZ1mpeBdJFLaV7vinl9AKFBe6RxU/XEqssedMoXMqt/7qqFl4SpT
	 Kif8LxlJTf2fi2yu8/H48afY0BYVNB3JDNl9YAbUIOpVTtHmEOayBtANxfAUb2WeyIDvx
	 rbL8xHiBAZ9WU+hP5ZHrmZtpJMV3ijGMeBzF8ZJDICiba3gxCl+7DA+eti6t8/sGtLgrO
	 7ThopCINoE8kGpRaRtrIXz2j2eKqX0xOCZQDW2oqPsWopOxX+yS1IouaIrajtWkUWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DM+8VM/WPnh59YFENtoC7Wx4Q2n895OB93HSDs+2fwA=;
	b=VXH8px9MdsvAEPPps/K5RDahIotfFRnRiIyhuy9A/3NK9mGdwmgo1IN9QTx1YwCMJjLi
	 VXRskj3Rq23uygO/Dn0NdP8R0kAHeNnczvLn2ixRhHS/EhiPyEzCpOQPerWipSfXm8Q7V
	 F8i55a8wKwIqIHLpvlo1XvjG9OOKlh76TwRAwqjw2PJftzSBXp75xGkYJlZQKi3Oxwk4w
	 cUFV0C+mypjGy6z8ElUNIsuSJ6zIUxICfh7lxlbchzc/QzJ9S6W0cOMk3INcgnzXgOXrO
	 PDkvPczfZEGHpDW/uXDWp+DBNPoGZ/2wK7yBvC9CrKkM/lx7jl7EwgvnG2cHvvXLhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hIgxACmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA2D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hIgxACmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153B01F01564;
	Mon, 14 Dec 2026 17:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797269107;
	bh=DM+8VM/WPnh59YFENtoC7Wx4Q2n895OB93HSDs+2fwA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hIgxACmAIGRHnjP5z/kLZmlBSUdyay3nOz31i+daMK5+xEPQCmpTpfLLFKGSUzpEq
	 tATe+Ml1ZQLp36pOEI8nccySXb2HetTHqx1ley/5TpvF7ymEx3f4nZDv/9u/xXcAxz
	 DdY04n9b4NbB9/id4LbLQqm7NYbHSjXdbx0CeLbA=
Date: Mon, 14 Dec 2026 18:14:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Dinh Nguyen <dinguyen@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] SoCFPGA firmware updates for v7.5
Message-ID: <2026121415-payphone-feminism-d4cb@gregkh>
References: <20261214150454.860384-1-dinguyen@kernel.org>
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
In-Reply-To: <20261214150454.860384-1-dinguyen@kernel.org>

On Mon, Dec 14, 2026 at 09:04:54AM -0600, Dinh Nguyen wrote:
> Hi Greg,
> 
> Please pull these commits for v7.5. For reference, the 3 patches that enables
> FCS functionality of the SoCFPGA SDM throught the service layer firmware went
> through 9 review cycles.
> 
> Thanks,
> Dinh
> 
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git tags/socfpga_firmware_updates_for_v7.5

Pulled and pushed out, thanks.

greg k-h
