Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433012;
	b=fnNh/moawvrAJdtBpyy9InuH6pwO+jByu7PDxs++P+gk8/mNdpcAPvXxj3sfmzpNjkV3
	 lYvZtUyYfWo81J5schNKZvZ00Ln+u68equUBbTMuQEouTOxTjMG0Y/ybQ+P+Lb+hM7TM5
	 SitmfYBEKAfLwa8Jv5qmGf30dvMvDrgr0y9fyX27jp2zrpFPwme7bT14E5iDOGkpCHVpg
	 2K3MDbPQwY3VCFG+c2HFfwF7qy6WndRZ+FQjM2Fl+vF6YB+aAgerpUfzpKLxGbf64Ut2U
	 mW/FVCmMOoBYo3kFy8QjF3WO4JQoYxhFbwkoinfd/h2yHM6jlNBKuSz7ri6BUzPYFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IijCY2brO7sT0KYHIFIkZ3w+eQrSG1cEcE9UkPj3tQ8=;
	b=ZFB7ShWOLEaMxlIraVYPKtuM3dfUGmtTTxIAX3WhxTncdMkvWKtTclgYSOZ0usjKNTvz
	 u1cfyqbqBRMjuTs67sWXZuZzcxdv5JGVPkZydxYu8eVX1PCw7lzA6w0+wk789eN5l/Nl4
	 KsFVXSVQ1F6MSUL6xqks+zAwq17kYruu+ie59hbs3YmllqoVYj+XNtFWkvWfFEKStShKd
	 MWWyNbxWp+LjxQpeQgZbaIBEl3BC2ypFzT2dArQSfulGqOl570YYOPHcchYG0d5SKAvwN
	 llpwRDUR/Q/xfwkIg8zMPeAufjWxVnR1ZcR31G+0wsl0wOZbe537qWgo1neNYDjdw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzW6mcgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B5E606A31D;
	Wed, 16 Dec 2026 14:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzW6mcgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2181F00936;
	Wed, 16 Dec 2026 14:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433012;
	bh=IijCY2brO7sT0KYHIFIkZ3w+eQrSG1cEcE9UkPj3tQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RzW6mcggs5g1tJ6mOPQH18ka+rkowM2x6WI7XNXsw100DvN7pB1noRLaRCc6YjuBk
	 5yYkTYMhj/fEAMWirumLVs9zZsMgTs6wsncHRhdC4PYBG7UD1T7Ndi4fOmWc79IwqM
	 ukTcfr00CpHhBed5IAmNaaxkx/dpJ5+Nhtz+H8/GbDpXyrWoBhFMZ1SaWzOmW9wj1m
	 0tg59bpynWM58vHR8VjI01eYjHJaaH6a00lE+YNqOeVNZOG9/mkqn1c1veKChCE49B
	 m8s+yCPriITaJiN8py2jf+48U668l2g3xBG4IZlyuohDeMTYX7E1XEqd206znpPZXq
	 xHejD3rYKvzOg==
Date: Wed, 16 Dec 2026 14:56:49 +0000
From: Simon Horman <horms@kernel.org>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/4] cxgb4/cxgb4vf: fix the W=1 name and
 fw_version warnings
Message-ID: <20261216145649.GI192805@horms.kernel.org>
References: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>

On Thu, Dec 10, 2026 at 09:42:16AM +0800, Aibing Chen wrote:
> Building cxgb4 and cxgb4vf with W=1 and the allmodconfig COMPILE_TEST
> configuration fails today, because -Wformat-truncation is enabled there
> and CONFIG_WERROR turns the warnings into errors:
> 
>   cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
>   cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
>   cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
>   cxgb4_ethtool.c:209:52: error: '%u' directive output may be truncated
>   cxgb4vf_main.c:371:38: error: '%d' directive output may be truncated
>   cxgb4vf_main.c:1560:44: error: '%u' directive output may be truncated
> 
> These are not only build problems: the MSI-X interrupt names are cut in
> /proc/interrupts for a full length port name plus a multi-digit queue
> index, and the ethtool firmware version is cut as well.
> 
> Patches 1 and 3 size the MSI-X name buffers for the worst case their
> formats can produce, so the names are complete.  Patches 2 and 4 use
> scnprintf() for the ethtool firmware version: the ethtool_drvinfo layout
> is UAPI and cannot grow, so the string can still be truncated there, but
> the call site now says so and the GCC builtin check no longer fails the
> build.
> 
> Tested by building all four objects with W=1 in a COMPILE_TEST
> configuration: all of them fail on mainline and pass with this series.
> No cxgb4 hardware was available to exercise the drivers.
> 
> v3:
> - fix the "%s-Rx%d" size (30 bytes: the queue index is an int).
> - add 3/4 and 4/4 for cxgb4vf, which has the same two warnings.
> - describe scnprintf() as silencing the GCC builtin check; a long
>   version string is still truncated, as before.
> - realign the FW_HDR_FW_VER_*_G() continuation lines.
> 
> v2:
> - size the MSI-X buffer as 2 * IFNAMSIZ + 11 instead of IFNAMSIZ + 27.
> - use Link: instead of Closes:, as the lkp report is about an unrelated
>   thermal link error and only captured these warnings incidentally.
> - add the cxgb4_ethtool.c fw_version fix.
> 
> v1:
> - initial version, cxgb4 only.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>

