Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045048;
	b=1GHcutDJkVKvCDkhDMpAclX+/Uk4wK7HVxcW5TxmFzRJEsckOY0tPkEeonJDSaC/g1tt
	 Qv8ckGbqQI1W3woAYlpZMTkcU9h/WbxjnfG3IV8bJ8iVRcvjOJ7zx8Poe729YIw8pTT7v
	 C5SKG3dSRMl2IU0XB+bCcyXhKnlgDG4trzzocI9+h0Yx7LHXTGuvEnTgAMtcoq6sT5Te5
	 PoQxJF7gSdHSWQgSF+y/8gXF5uskhyp47EmqZQOGyWbEPxTNM5eBXLzN5RBM+VQA0QyjC
	 AC2iy97t/8sINWC5v1OUZ07bw3Q1+G/Fy7C5XSJxdoGveCIhRVRkdGEfOOigRJN66aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045048;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DK18LSESJzwCfnMF92rJ9XoEwT9zzBNroB1j/jLq+lE=;
	b=mfDJw3xx4H9x5CtZM8hebh2TVlbjM2Uuh4AKXlWp1/CLd/acL0MxWDqCw6+gSsce5rje
	 pEb2WqpZWvPi+DPzh7hnELw4weG1zrkcky8iqTZWpoO4EGf2WxEq36NaHpDxRWB6uAmm0
	 +YhE9Gw46wjA2GEIrX5oxRFxdoFXNlZQudOVdoMs+Ly2O4ot14BvIAMspxRrAB1wkzC4M
	 MX0htBn1nAsXzjRDKi1xFroWvCity6juLWqrXaZy3Aph/yu9aYf35W5GCiciEsZ+jYkhr
	 pOiTjEs4yerYscl4GQd4D68TwLS322RVhKzveIh5yv79NB4hqrXg4bjLHKV7Ry2sfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aol.com;
	spf=pass smtp.mailfrom=aol.com;
	dkim=pass header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=QmgJI3qR;
	arc=none smtp.remote-ip=74.6.129.124
Received: from sonic309-14.consmr.mail.bf2.yahoo.com (sonic309-14.consmr.mail.bf2.yahoo.com [74.6.129.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09375606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09375606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=aol.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aol.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=QmgJI3qR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798045046; bh=DK18LSESJzwCfnMF92rJ9XoEwT9zzBNroB1j/jLq+lE=;
 h=Date:From:Subject:To:Cc:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=QmgJI3qRVuXo14E7k3yU5j6q6749/d0EkRGMMbkJozTd2TcCJbC2arlX91yL6r5uhWcF05N9bl8
 sgBPA0a+jhBs+sjryY73NWR+1jstLP7z+nmSGasYgUWt/cJ1i6I0MmiiNkN23CQyjjJhYYdmBoN08
 dvRYvKrG22z9btb6qmQacxiH8Ye1OGNLAZDj2hAhJvDlCSXvr3a928tIZD0EYzOlZqRSaNRAvJ/G6
 T4OfM0KwcS3Jc8pad+Q3e+0sYMMD6aWPF8Hy7wLOQHaB9/3VO7NTekYA9lkkoUb/hp9QvLLBJ+ehN
 Jrz7PJodXahp7CMtk59a0biRvmq2s2Yb+nSg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798045046; bh=o5OUcuErzOW5vqvABe6kbSjaF7ej/YkLn/Ov0Cp5ol9=;
 h=X-Sonic-MF:Date:From:Subject:To:From:Subject; b=rrupU841OsAMI/COOxblto5AHI3
 CoSscxmF8Jf2CCYaEkZ67sqvnSS+lfGO/U+7DpFx4noRiSw5SIqs44JDmZVfRrnwtUrTQBnpOOtyt
 0oJk5tiezynYK1jT+AUSK1F6oA/iqYcJC8r7DHwskUuYUDlXjjpMeuMLRznvQGfKD61E7AVslQGWh
 bJWsiPKw5G9EktYtZqpOl7bpFhSXbtFmYhjHDi5zOatMw1Lc0p8cQJ/iWdnK2eguHBk0/ya3VS92z
 geMhLUXIOmWb3fMMOavlZJftZzNbMJVExMaxChppQnqNbpQ/eeyxlBn4gINOWUuemKyOs+U4ggy7Z
 dBX3pMw==
X-YMail-OSG: 0MGtd4sVM1l1D8IzBRQMwgTpQEWyv77vkNeNqU1736COBl3XT9SIsFNShSemdIN
 9jFXpQQtzHBbTteWsfV9UAphnqvB42VA6nkS0WrL7JnrSEAaWF4xbfwfqsNgSwdr4bo0sY43_jP1
 TroBGwgQIeaKvWrkHbAoQUnrP05g_vFNhzWb8E_5vBfw1jVTfeT6MojN2.j8Y6SyRoz2QVomynW7
 odCCmui.xeK3FGzpgt_iznihE6E4Y9ze4zwZTFU9lFh_wB8k_aFMp5btIpskQ.dQaTGbGsfHRmZf
 0zFEA7TxgC4BFklWcDHZN_F9n4GjPsSXzBTZlOni8_D9uHxA4tPLtAsuq4omKYT9orTT1Rg7EtuX
 8vH0y1V51fU2vFq9cPDrj91.IkkCNqMjExxy75ptl.gQwNuqJ7Qf2BuSDij7KgZTPIGGoxZpvZLt
 lX5FK_ORPyHSDL0BW8Y03kTYDB5DhyDo0RNMQGJUmzUXlX9ZO89Gyvgvk9svUxqoMMe2iN1EMvP5
 sZRO1Zf8tXql5zRgFgHrcENNl7By6naGQDrMHx8Ro058kF.j7q2HpX8ajwifTHhtYwbgGCCy184z
 a7rvM0hW4kl7whO1ticLZ5L.Va52h0PmNem_7ub2hheqOi8bS9BiA3H5vpPnG.kWZ2BBYOVRQ_yM
 X9BBlkwEq2LmuBjGJkSffS2nDofDob9MqdOyh7Gu5nmJQi_SkK7mZehxUdGRuh63NcWeysVIZKgz
 6YEDzT4LBdiUtBvEnSEnGg._mYS0it2r8CZvrt.c9U_TlITWcv2oP.yHGDvm0zMCiaFv5dZ_H6nM
 Hrv5mEobN14RlneQ9XtDrzFcFTLjyIMVCflGzBsOg8VUYkpZwk34kdiGWU7VTK.DtwsPwNq6E.K7
 4bVjUI__T6D4il1EhbqahUg86PcoUCzat6Pf1luJbhn82Rl75K_idx2UkY3o2z.oeZZfd663Ngzz
 QfacsDaETcs3DU85Wmih0xkerSbpICLAuvl2NwENpC.ADzOXeBGMttcI8UXU6XO0ZtMN14Jp5XRB
 jlKrr_slPSVduoBUeYwzVW3iqTLcQivVSA_VlpRS6APdGYKgy57oZzOX6yDK6HnXO0uKJq1MR.tz
 oDoNUm3dPESBYXXhfoFqPOWnLfe.Cf6nta7yLbnCeg6o2v_Df_WfU7bBKnqi40eq4zHwa.3of7.u
 cd1hXsEudwpEY9Md3F2dUn8bE9Ti_GLEwunIO9VAYKohdtLma8K0.mcdHzeFiqQ9ILwEjkoVk5uk
 ft34Cn30eb8DfxulTl95ywDxS3oUzk_Aj2c2W6GLUpm6gmvfFVMHHute6UEnXP9ZnZ2pgAyJOM7q
 D5bZQW21EUsvB9zAvh0u2Im5iBYsFt1Za8xvlj7zIja0khA857J97bdXIMrOOL_PWZQkFxNJYPdp
 6QhQWhyMC6eSrh9JX7uIcnRVtuThVFBq4vDI_yUnVCXWSXJbd5LWNEV8zbBMKQJkxVtAc4Frw_Zc
 BTDwAHs3eJBDsD6BQVpJKCo2fiNbB0mn0hHZXZ2IDykLDVycV1e.VbZBoK7KZqm4Y54ekFMI7WXg
 fUHUbbHKgS1BDQyO_FtcqjXnmcwFb7xaYpIKA4Bm4ZyPQnqylirQ9JCbhfMeYc04US3mbOT3TJ_P
 S8XWO4aZklXpYH1ZWiPJeGppepi16uVvLLsSxXMBL_E6xz9myq9tTAmlA8vayIqBf2FkYv0XMXlE
 h6h7HqMT9gNVO3Ejh3lRTjw8nWt8HpbUzfIYUtabkUk2t88zulMnvgbWrDu7V5ynbV9NPSEo8oO2
 Ui1WfFJr4x3Rl7XTon.SdVVRSNvLSjU8rTn6Za5S8icb_UwwwKaurdx7WEaAqgxmMBDPsqACYi95
 2Itm1fRh0Am2NoIYObR2zTfKYgVdyHUPCdmdFBjn_vr0FEO2snG2k2iRsURZg9oT5Fhr4s5.OPDB
 ZCMIjNMp1NKK9TOphp2OgzzYP69nyhDY4k5Fm5pRULSkzb8FNMzaZLQs2xJUawo7TS_KyGqvWFcx
 EhtDDv_AEoi2XYmV0ji1qWCpRTpXVmzZ6h16Os5hzBHHndw7AmnQaAlRw3ezibeVgLjxKawY20Te
 poxTMIl29RmRjOLv3U0je4K.b7_fw6ymj01TFGVKCK52JRyQIUd4YBIofW.syBX8.DC_ICyQjblS
 C6jeYRKcoq5MpKqRMBcZeOr3ZrEJxrcc0m41suNDOwNsHcNnv7wlg4bFPz_WCTxt106Gn4SuGX0w
 .Pjjy9jNoLycpLl9o9troIW.ZhHnrer8kozV5RVB1vkX541Zamb1WWkehlntS0RkcCY8-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 51bf9ee8-62f8-43c1-a8f1-70d09fbf0be4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 16:57:26 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba16e08df3c793830b89b5dee8b8d31c;
          Wed, 23 Dec 2026 16:57:25 +0000 (UTC)
Message-ID: <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
Date: Wed, 23 Dec 2026 17:57:23 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@aol.com>
Subject: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu and
 Paul Durrant to CREDITS
To: chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org, Juergen Gross <jgross@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
Content-Language: en-US
In-Reply-To: <20261223020640.119272-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol

(resending, as the original wasn't delivered to, in particular, xen-devel@)

On 23.12.2026 03:06, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>   xen-netback and agreed to be removed.
> 
> - Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
>   longer actively involved in the Xen Project:
>   https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/
> 
> Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
> CREDITS for their work on the driver. With no maintainer left, mark the
> entry as Orphan. Patches will still reach xen-devel and netdev through
> the L: lines.
> 
> Thank you both for maintaining xen-netback for so many years.
> 
> Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>

As much as all of this may be warranted, ...

> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -30636,11 +30636,9 @@ F:	arch/x86/platform/pvh/
>  F:	arch/x86/xen/
>  
>  XEN NETWORK BACKEND DRIVER
> -M:	Wei Liu <wei.liu@kernel.org>
> -M:	Paul Durrant <paul@xen.org>
>  L:	xen-devel@lists.xenproject.org (moderated for non-subscribers)
>  L:	netdev@vger.kernel.org
> -S:	Supported
> +S:	Orphan
>  F:	drivers/net/xen-netback/*
>  
>  XEN PCI SUBSYSTEM

... marking the driver orphan is imo a no-go. It's a crucial component for Xen.
A new maintainer needs to be found if the two present ones can't fill that role
anymore.

Jan
