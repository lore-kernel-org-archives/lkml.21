Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217550;
	b=vcvKdTXmSsJ0XqC0oNScAMP9kJ07n5w6uKAI8TtnSpE6266eHSTZjzNBngM1tpZ4EMt4
	 a5OgfUotMekbYTYWTGRj+jN92R7pyBS2H+TcvyCgn68PZpRTkhzACYsh0IVwrS9HRpBF3
	 kxoPNrfXVMosGExdJbQxa7z8UgiADRfPj9CsCXkzghtWTJ6ID+5KsiJw9osI+GEBdVoUx
	 wfWMHUDfLiESVPkMvu8IBS/LE5g7fhX8+tgf6x0autivaLq2gpor58huKlK9NUBfISKHj
	 4UTMdD6qyLyCzB2tw2VzDkhYaFm2VGJZEA4JeQJEf2JcFypzWUAA8EsaVrtROlk3PmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217550;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iygbjMmZkf7w886wxBqdKancIbTfS2+qvZBw3iv/Nec=;
	b=oHf8B5ikixNth1/4kY1JgGeYBIYZSWQCube0YsoqOtVwbdH1VA8qqLsGKO1kXHaLl3D9
	 S9HEI7EhBjyFwdkngg7nOQIxu0J6jMbX/EBENHsLr1VrWGY1tDWfxIFLL/XSz+ZQEhlxK
	 BX/wLtraJ9WR0pBoim+1cRzNmGVcw0WC5RGlSnNSm+a/DWH/csl5jwlijUyfe7nPNkQgM
	 7b5J20dbAhqMoEWW8CYy2cHlBiedh5Uy9WllaunV/2w16a+uOjVDHRtl2piAeYbwyFN7U
	 vA/A+p69FOljGL0X4f6N7pdB0dq9HNzdNwSgqh0Nj80qIhQ+43pIu4nheJymsE0I3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FgPLG43d;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6605606A329;
	Fri, 25 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6605606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FgPLG43d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=iygbjMmZkf7w886wxBqdKancIbTfS2+qvZBw3iv/Nec=; t=1798217549; x=2113577549; 
	b=FgPLG43dpSMk9NhHTsSQi87wVUvm/fG16mNTZcRnLHoEELFA5UxD3+FQpXa08GNJZFNFTUCVW3G
	oAz/7PKr7s23XDs+xhNm6RQE4Hr6Wfxrv0JeKRMcjY96PrPNMPUucQHQ14GfYBivGsJNg+PaXJU+E
	QL3SN6Z0bocHSnXSdfycMeazlxf1LyKoil/hNk/3yOHu3Y6MrR+1akg9fw8is/ezsUtQA0vC8c/cp
	DJTeSpI87Wm2C6UWDX3uUdmhpyZrMrAkFII2wugyUiO6WMRMD4qGMQFF4xRtWv5TWr7zxCMejpZGU
	xR87v1OmzVt2dKU7ZgkqdFt2Xmk44MZAlnZg==;
Received: from 200-207-32-218.dsl.telesp.net.br ([200.207.32.218] helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xh8Wo-0000000A3cO-16Oj;
	Fri, 25 Dec 2026 17:52:26 +0100
Message-ID: <26a1f761-3885-214d-9e9f-0feaadaf659f@igalia.com>
Date: Fri, 25 Dec 2026 13:52:23 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH 2/2] pstore/ram: skip zones overlapping the initrd
Content-Language: en-US
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-kernel@vger.kernel.org, Tony Luck <tony.luck@intel.com>,
 Kees Cook <kees@kernel.org>, linux-arm-msm@vger.kernel.org
References: <20261116040049.434247-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261116040049.434247-3-xiaqinghuan@mail.ustc.edu.cn>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20261116040049.434247-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/11/2026 01:00, Qianhui Xu wrote:
> The areas described in the device tree only exist in the kernel, so the
> firmware placing the initrd cannot avoid them and the initrd may end up
> inside one of them.  When that happens, registering the overlapping zone
> silently corrupts the initrd: the console zone in particular is written
> continuously once it is registered as a printk console, so the initrd is
> destroyed within milliseconds of the zone being set up, and the boot
> fails with "Initramfs unpacking failed: invalid magic at start of
> compressed archive".
> 
> Refuse to register any zone that overlaps the initrd and log which one
> was dropped.  The dropped zone is not used for this boot only; the initrd
> is freed later, and nothing stops the memory from being used afterwards.
> 
> This can only detect the overlap while the initrd still exists.  The
> built-in driver probes at postcore_initcall(), well before the initramfs
> is unpacked, so the check covers the normal case; a module loaded later
> cannot see the initrd and gets no protection.
> 
> Report the zone sizes from the effective context, not from the parsed
> data, so /sys/module/ramoops/parameters/ describes what was registered.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---

Hi Qianhui Xu, thanks for the patch!

Logically it makes sense and I think it's a good safeguard - I might be
missing some caveat, but overall I'd support this one.

Only 2 things, a bit of personal taste: I think comments are on the
verbose side and again, using struct range on patch 1 would allow to
simplify the checks by using range_overlaps(), etc.

Cheers,


Guilherme
