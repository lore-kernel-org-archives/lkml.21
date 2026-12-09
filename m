Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806859;
	b=h5CBN0EQYoSfhJv3/EkhjuHeq0S7jq7YLEw3eUtXARaGZOIu6UF+EaEOAp2Vs2qI78r6
	 QSYIUmj4xFjD05ilgHD7GRcuOQRgLYs6JvvNtEYL0vPnJrOi2ov9gGI8x0lZsENgpi4Vh
	 o2A9tskEMjm/pDAUhxX18mtDEdVy95590lVpRItwt9Go2zJTY5pljIjHxyuImhH3xm7HQ
	 5cKxRyK94GFCSKdx70ON55ztVpmOVbWzMJz92dp0PTYk5UzoUipxBtKBoKWCYv6x0AGoy
	 uYORqBhXACXIhdmUcTKX6MXpjuWaJucc5CWkMOxN6ixLLCUQCdsGSsZnCE2U9mVFhNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806859;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:Content-Transfer-Encoding:
	 Cc:Subject:X-Original-From:In-Reply-To:X-Lms-Return-Path:Mime-Version:
	 Received:User-Agent:From:Date:Content-Type:References;
	bh=Z2xJL87YECWaHU0/bV5KhMn5QxJyfs1pTqqUPRy+xe4=;
	b=LxXjBQE2mwxV5krCQUZ8EgfInI7KD02fwrr0oja4azqCva8hqxqt2+FgdZaTfEIqmQ1j
	 ESiAIQalZQndCcFV1/UYq0QEvzkyvPgnlFTRArlxpyT/CNkOtW+Jk4ZIR9NUlnzbWGtmW
	 LNiIhFFnQfJYmKfav/nAi9Ea+gQdiHg4yPqg6HuTC4tCXzjzsttsB6xncUMioaAWMziFN
	 CZ1SF5RGR5+KiKXoy1I0644Xj1E5F84KJHmlU2m8+xgDxJmZnmVocNH3W0T5GJY/4JnA0
	 H2M1x5JpktRV5z4Q+JxFSZ80hzhCMaYWsrvlujG4rM3EIu0hIBwAxfbmLQVyoaQ3sWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=QbRMZqcM;
	arc=none smtp.remote-ip=209.127.231.47
Received: from va-2-47.ptr.blmpb.com (va-2-47.ptr.blmpb.com [209.127.231.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F42606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F42606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=QbRMZqcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796806856;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=Z2xJL87YECWaHU0/bV5KhMn5QxJyfs1pTqqUPRy+xe4=;
 b=QbRMZqcMGUcs7V/Dr5+SDiteXjv5ZvcAZm/mclGuc2v6jtp4lIUvDDCIF8jqsDeBEsfK8Y
 kW28QuFPbXMGrK7nJt6rRFak3Lbo486Q/oKi2YYMg7TYsdObknVhb/aj3GaKJKMgd7Dn95
 fKko5b4MfhPkzXmTMCW63hIcLGu93/8QUoBaNKuY3+ahICs+XLdTnHkTGWiN5RNg/UoPyZ
 VvI8OvtzTYgfxRKN6pReNaj1FI/BS4KbLNHhIcvy85UakgmWJ0sFigaM/cBetgH5Tk2bzb
 NUyEKZIsfuYjaOea3Ky34qFtWC89QX1eysTDyZPWAFDukSrKy7t1z0eBiDxLgw==
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Paul Burton" <paulburton@kernel.org>, "John Crispin" <john@phrozen.org>, 
	"James Hogan" <jhogan@kernel.org>
Message-Id: <5461ae4e4fe677af5351c9d4581af77fab26e0d7.camel@oss.cipunited.com>
Content-Transfer-Encoding: 7bit
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>, <linux-mips@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MIPS: tlb-r4k: Only apply 'ntlb' option to VTLB
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
In-Reply-To: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>
X-Lms-Return-Path: <lba+26b1918be+7484a8+vger.kernel.org+rongrong@oss.cipunited.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [192.168.8.156] ([123.161.203.225]) by smtp.feishu.cn with ESMTPS; Wed, 09 Dec 2026 17:00:44 +0800
User-Agent: Evolution 3.62.2-1
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Date: Wed, 09 Dec 2026 16:55:19 +0800
Content-Type: text/plain; charset=UTF-8
References: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>

Hi All,

Gentle ping.

Thanks,
Rong

On Tue, 2026-11-10 at 11:36 +0800, Rong Zhang wrote:
> FTLB entries cannot be wired and thus are inapplicable to the 'ntlb'
> option.
> 
> Print a notice message when FTLB is enabled, and ignore any ntlb value
> larger than the size of VTLB.
> 
> Fixes: 75b5b5e0a262 ("MIPS: Add support for FTLBs")
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index 78bafa317fa6..288fcfb8990a 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -839,8 +839,17 @@ void tlb_init(void)
>  	r4k_tlb_configure();
>  
>  	if (ntlb) {
> -		if (ntlb > 1 && ntlb <= current_cpu_data.tlbsize) {
> -			int wired = current_cpu_data.tlbsize - ntlb;
> +		int tlbsize = current_cpu_data.tlbsize;
> +
> +		/* Disabling FTLB will suppress the message. */
> +		if (current_cpu_data.tlbsizeftlbways && current_cpu_data.tlbsizeftlbsets) {
> +			pr_notice("FTLB is enabled. The 'ntlb' option will only apply to VTLB\n");
> +			pr_notice("Consult 'noftlb' to disable FTLB when desired\n");
> +			tlbsize = current_cpu_data.tlbsizevtlb;
> +		}
> +
> +		if (ntlb > 1 && ntlb <= tlbsize) {
> +			int wired = tlbsize - ntlb;
>  			write_c0_wired(wired);
>  			write_c0_index(wired-1);
>  			printk("Restricting TLB to %d entries\n", ntlb);
> 
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: f0ec6aac-mips-ntlb-only-vtlb-e1d248e397f7
> 
> Thanks,
> Rong
