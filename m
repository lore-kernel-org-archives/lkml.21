Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984996;
	b=Dmohj1/MmkHCanCL1Ewpga1TY2GGaq10Xl19IzMGmiy/6BJUtA/YYjfgK4uAEKwVqVwu
	 LTM03rm4+WFzLWq6Vr6bjrFdQn3Tnh/GTaT43m2RkLiOrkkgctujCnpx2C0i35FvACHYW
	 B3V0wBgojTCoVbH+peP8mx1jFAA0oqF0GxWaHmJLzL+VN+7mf87yMBGRvLCb198NIQekG
	 nZ7HJhNCGSjyCUXuBPf+IrfrK+UXeW69d9LDV6E8vAkRMNS5fKS10M+foqJYhawY4EXoc
	 nJKA8UanhW+CLdl7G4JcHVWnY34v2tZqmA9VEqwaUfKkZbpqjJiq7qosjIzk8COaHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984996;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H1mcH1YLckDW9JZdqxJTJ2IoXvD5I95KNqUXQKzCVSQ=;
	b=s1ixQdkUquszPJCj1TCr4IXSGRz2HvXNz9+QcFSLtao/h03/d/BYCH9Z1RXLtn6QHsDQ
	 G/xobggfs0ITugtBPmU0vyi7L2/y2whHfCwj+VYpYKt2pB6jS7/tH9v+pIKC7iGNJwOOq
	 2PpDLhEFBJbnUfDH65cK5CZAQKtscQJWyPS3oKhJpIRYa2DRBVmFwVsUnlxj/0jSoJ1VM
	 5sTVrRleQpWLje1DHbHWg6U9vcpAp2YX9v2HrsqXVF/ETM+51zvMYTIUMBOJYfdPS6aaO
	 p9EIWnLmG1ODQ7IYtycQvA3I5SY+ZSSZQJCOXBUNhsBsrzRWr/5L2xIbMlCHp93yHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpOH+OOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C55606A31A;
	Fri, 11 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpOH+OOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF701F0092B;
	Fri, 11 Dec 2026 10:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984996;
	bh=H1mcH1YLckDW9JZdqxJTJ2IoXvD5I95KNqUXQKzCVSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZpOH+OOM6pw5UKuxh1MnVTwlRh1V3DHTupAfDCN0US9kaWS4XNGS7LaRfhD/R/1V/
	 SdMDbWzVzWHZNSoJ0jjPQoS3SYfMLK+g0+jst9BrNPOwZTr3YrKKp4frqUFnwW5vTI
	 lMUPrMQ9T5WHm8Ulze7xvbe0lBoZhvsHxg10e8DKIrlavHj6REv3N95OXApRNOJedN
	 mrm28Sfli0H7UPv+B7Xleb+gy0h8lQkIwMQRFWrnVUzlDjAf0k4j1x1W+0aMcxTjnD
	 cuyNHhP4Iy03GLB/dzmF+uhxAMv1vr+7rbYLkA93Eix8Jl6HDmoirJOA+0U0Gcpaz1
	 ed1mfbruTnwKw==
Date: Fri, 11 Dec 2026 11:29:51 +0100
From: Thorsten Blum <blum@kernel.org>
To: Thomas Huth <thuth@redhat.com>
Cc: linuxppc-dev@lists.ozlabs.org, Thomas Gleixner <tglx@linutronix.de>,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-spdx@vger.kernel.org, Michael Ellerman <mpe@ellerman.id.au>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: Re: [PATCH] macintosh/via-pmu: Replace GPLv2 boilerplate text with
 SPDX
Message-ID: <axvQnxPncAIP1Omc@kernel.org>
References: <20250915205112.353656-1-thuth@redhat.com>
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
In-Reply-To: <20250915205112.353656-1-thuth@redhat.com>

On Mon, Sep 15, 2025 at 10:51:12PM +0200, Thomas Huth wrote:
> From: Thomas Huth <thuth@redhat.com>
> 
> The FSF does not reside in 51 Franklin Street anymore, so we should
> not ask the people to write to that address in case they need a
> copy of the GPL. To fix it, replace the boilerplate text by a proper
> SPDX tag.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>  drivers/macintosh/via-pmu-event.c | 17 +----------------
>  drivers/macintosh/via-pmu-led.c   | 17 +----------------
>  2 files changed, 2 insertions(+), 32 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>
