Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387150;
	b=dXh4nuVg6btY6/KSoHDlherx+1iEMFZTQ4cfsi+npY1kuSCCf40qeTxAKjoBohc+Adq8
	 Js1s/8i+GU7fyVBzmdBhkGXdBRAVfQm4g4Aqxh7xNc22I6u67BdmnednicgdgxkjUSezi
	 tHFhmFrdwbC0fmSTQiP36jvA3cUElp2ohS4fuX3h0t26LQMDZvktBZzw1MVnv51OGlORO
	 /6cgh7Tu+gPng1cHlT9XFx1Emm6Z9W8WsA1sfSJYUC/Edt1qNwIcxtnuyftOTBzOUqrFL
	 P686Xz5bMhvOScI5U9USgFDTB7EhkcNna1Egpsvpl3af+zx4QruAZbC7rvNA+Si2RZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sN02feDha1rIc1nrbeQWXQgcboat4BnNmzbC4oohTec=;
	b=iohD2KiAnzbIAGmyk0SAiZH4ui4xDd3U5ZcTCuXsj2WQOeVIPVgKn7VQnq8EyjazQHry
	 2pH40khbF1vIQ4rFjX4/wTr+8CxxVTX+BAKXYLiBUFYhkTVFfyOFwaFqWAmpxTRsKuQAC
	 M6uHr390ApC0bkqhoCyPxhng+IFQhwqIrwUL0SB6YhifWsvWHOvs4+G9fUEiGVVtboX/I
	 A9SdaA/YRS2ykPhMmziOR7lh2wolLTbUywTZjOtzU2Z+NBZr5pqdyTngPu+lEWrrxb1OS
	 9cByKuMtez+9UJAZw6nUD6sN7KCFBTSLw1hMQfYOLCacPmSNvA/B3BTHULn/7zPFmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwdiBSSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3313606A322;
	Wed, 16 Dec 2026 02:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwdiBSSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A801F01562;
	Wed, 16 Dec 2026 02:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387149;
	bh=sN02feDha1rIc1nrbeQWXQgcboat4BnNmzbC4oohTec=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CwdiBSSOVpIWdnA8y7J6/vrWWS+y500tr2sUe9lkMll/F6jTmBoIf3VfaLrme2wRz
	 khW+Da8OwWW3CxqKmtVf4eVky8bsE4C8Jw8Ou5FXjGhFT3Wu4NqDHdW9ptemVQ/HHL
	 Fk5kw8SzRp5GBySlg0lqTs6VdBJ5ltcHrdw8I9Ctf9xU8VE4hKJmCxLgnvwMtby+G4
	 Z/Jdsck8uMiGSM1IrTwdiXsdH0/4F6raBe23cffXFyfyju4CBk73/Cyb4EjgExFDpd
	 rzoL5aAl5V3F7Ldi42VzomBRELN0Gzj1Zkb4GULynostMfQua2aF4qk2k/TWemRzTQ
	 aPGSLkqI4he3A==
Date: Tue, 15 Dec 2026 18:12:28 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Wei Liu <wei.liu@kernel.org>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the hyperv tree
Message-ID: <20261216021228.GB3451266@liuwe-devbox-debian-v2.local>
References: <ayFHv7KcN39ZABFh@sirena.org.uk>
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
In-Reply-To: <ayFHv7KcN39ZABFh@sirena.org.uk>

Mark

On Tue, Dec 15, 2026 at 01:59:27PM +0000, Mark Brown wrote:
> Commits
> 
>   9dbfb5af168c9 ("mshv: add ioctl to get hypervisor system properties")
>   9b73dc713f149 ("mshv_vtl: Add a per-CPU transition statistics ioctl")
>   48c9f826809f6 ("mshv: Change parameter passing to hv_call_create_partition()")
> 
> are missing a Signed-off-by from their committers

Thanks for the heads-up. Hamza was helping out with collecting patches
on the mailing list.

We have added the missing SoB.

Thanks,
Wei

