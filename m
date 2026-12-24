Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146031;
	b=OYnNrlckILZrI3hgKO1PnwyGL9PJmVcdZDosjpb1r5JCsWezmwtgRH7j0HhEzacK/MI4
	 q7G4rlqiV8pbfwAwXDET0E1nKI6wTnfkCxDuADSgET3F8mldD0B0Y594ccAfNq3h0BtFh
	 AtdO6CRPJ5jdCgE2LzyF0IrR/3/fEXjzoT3aqSZ7hj386yt/dmF28fQosMd1OuTGiCpyw
	 FbsOG0nGk848b3Vgn5RN2UUyOp8az95AhRce5zp8R+N7o//52BC//bjkzKevkGGgjkawq
	 Yb0s/8nvHKnxyqV79rdQx+Jgmbx0cTmKi8dB+NIi87ikhHUOH05uEguAxSNFOxSU8QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Tc5HkIV7GEjBfoVGQEJocHrzeKTnWDrqk2cDpSPhpGg=;
	b=HsEKd+cwPClWMhT4wvWUlNhs8DLdk7VCEJyRmLR9WjR8h0QcelJ0fMnfzVjfKViyxnQT
	 U8YV64E487YANGEIymPZLZIRPSUaNODyeI2RM4kdxWHcQ9GxJXQPY0pof/lnX2VaZJPaB
	 9dKse8d/vlkj0ebK6Lo+8h5IN6L3EpZ7ZOdZpwvXgM1gqf/QSeisIwiYnGRsfEa5b5I0X
	 tNAxDcp2I8U6caKe93KUm6/5MSSUn166YxG2SnM0HoW31SKCbVjCTKxX3+N7ZIoewpV8a
	 mZC0D7DG6mheJwFvGXnaFBYnIWqwY5pjZ6AMvxS/tlor6GruSFX8eEMVnzUIpgnOh8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=la6hZIoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC569606A327;
	Thu, 24 Dec 2026 21:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=la6hZIoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF03E1F000D9;
	Thu, 24 Dec 2026 21:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146031;
	bh=Tc5HkIV7GEjBfoVGQEJocHrzeKTnWDrqk2cDpSPhpGg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=la6hZIoEH/S60zO3zHj49eIe0InsR5IS3/JugJtHzbsXEKHnj2H3YY6uznOfbC3Co
	 dcFb5sJ6Lf8bvWdNw8EzWZo5r7ikDats20JInT97HRfpGdbVhUrft/8jL/qyYSRLST
	 EcoV2S1/JzVuRG+nsk3YH/Js7sKDOg2XRNPCy6jok/egkEOTN6WYUQcASnSFSFH/jP
	 HbweHIN7S1SXW+WYEYt2+v6ftxCx2stBwWZQYV/8zacIPdIpe9IS3RIC95l8T3zdtd
	 ssmIXLa/SOcwvczYCtF7oX/Eb/aDSQ9Ymf/u1ivKARRv4BKt6DBhmGs/BB8mXAnZlS
	 BD21dtESGqvJA==
Subject: Re: [PATCH net v2 2/3] seg6: enforce seg6_require_hmac on
 decapsulation without SRH
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com, horms@kernel.org, stefano.salsano@uniroma2.it,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 21:00:30 +0000
Message-ID: <179814603034.179043.18244321554255731444@kernel.org>
In-Reply-To: <tencent_D10C27874083664C82217E5723007B2B0706@qq.com>
References: <tencent_D10C27874083664C82217E5723007B2B0706@qq.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch changes what seg6_require_hmac=1 means for existing
  deployments, and no sysctl value preserves the old behaviour.
- [Low] docs: seg6-sysctl.rst over-indented bullet continuation breaks
  rST rendering

--

seg6: enforce seg6_require_hmac on decapsulation without SRH

This patch makes decap_and_validate() call seg6_hmac_validate_skb()
every time, and changes seg6_hmac_validate_skb() so it accepts a NULL
srh. With seg6_require_hmac set to 1, SRv6 packets without an SRH are
now dropped at End.DX2, End.DX4, End.DX6, End.DT4, End.DT6 and End.DT46.

> diff --git a/Documentation/networking/seg6-sysctl.rst b/Documentation/networking/seg6-sysctl.rst
> index 1b6af4779be11..7fade1ea5f849 100644
> --- a/Documentation/networking/seg6-sysctl.rst
> +++ b/Documentation/networking/seg6-sysctl.rst
> @@ -21,7 +21,8 @@ seg6_require_hmac - INTEGER
>  
>  	* -1 - Ignore HMAC field
>  	* 0 - Accept SR packets without HMAC, validate SR packets with HMAC
> -	* 1 - Drop SR packets without HMAC, validate SR packets with HMAC
> +	* 1 - Drop packets without a valid HMAC TLV (including packets
> +	      without an SRH) and validate SR packets with HMAC
>  
>  	Default is 0.
>  

[Severity: Low]
The continuation line of the new value 1 entry is indented four
columns deeper than the text of the bullet item. The bullet body
starts at the "1", two columns after the tab. The wrapped line starts
six columns after the tab.

reStructuredText does not read that as one wrapped paragraph. When a
line is followed directly by a more-indented line, with no blank line
between them, docutils parses the pair as a definition list item.
Sphinx will render the first line of the value 1 entry as a definition
term, and the remainder as an indented definition body nested inside
the bullet. The -1 and 0 entries next to it render as ordinary
one-line bullets, so the list will look broken in the HTML and man
output.

seg6-sysctl.rst is listed in the networking index toctree, so this
shows up in the published documentation. It has no runtime impact.

Could the continuation line be aligned with the "1" (tab plus two
spaces) instead?

[ ... ]

> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index b76e98effd74c..1124d34a96bd5 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> @@ -262,7 +262,7 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
>  		return false;
>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
> -	if (srh && !seg6_hmac_validate_skb(skb, srh))
> +	if (!seg6_hmac_validate_skb(skb, srh))
>  		return false;
>  #endif
>  

[Severity: Medium]
Will this break existing setups that run with seg6_require_hmac=1 and
receive SRV6 traffic without an SRH?

Before this patch, value 1 required a valid HMAC TLV on packets that
carry an SRH. Encapsulated packets without an SRH were still
decapsulated. Now, when srh == NULL, seg6_hmac_validate_skb() does this:

	tlv = srh ? seg6_get_tlv_hmac(srh) : NULL;
	...
	if (require_hmac > 0 && !tlv)
		return false;

As a result, every packet without an SRH that reaches these behaviors
is dropped.

Packets without an SRH are a normal format. HMAC cannot protect them,
because the HMAC TLV only exists inside an SRH. The kernel's own
H.Encaps.Red creates them for a single-segment list without HMAC, in
seg6_do_srh_encap_red():

		skip_srh = !sr_has_hmac(osrh);

RFC 9800 compressed-SID traffic and reduced encapsulation from other
ingress routers also create them.

After this patch, none of the values -1, 0 or 1 keeps the old mode of
"enforce HMAC on SRH packets, accept reduced encapsulation". Setting the
sysctl to 0 as a workaround means SRH packets no longer have to carry an
HMAC.

The commit message says that reduced encapsulation is now rejected.
However, the patch is presented as a fix with a Fixes: tag, and the
message doesn't discuss the effect on existing configurations or on
stable kernels.

The later patch in the series, "seg6: enforce seg6_require_hmac in
NEXT-C-SID End/End.X", applies the same drop to NEXT-C-SID End/End.X
with a non-zero argument. So this behavior is still present at the end
of the series.

Could the stricter policy be added as a new sysctl value (for example
2), so that value 1 keeps its current meaning? If not, could the commit
message state the compatibility impact clearly, and could that impact be
weighed before the patch goes to stable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_0A28E05B355AB17B71C071620BC869EA240A%40qq.com
