Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.134.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016531;
	b=sMHNs5sVeoCj/NtWhyyWvmtEsSvpfezyUbRHstzwuD2lrhwkEtBWNOL6NrHGeXYOH9EP
	 fSufYpBseiI1BjCvuqEFtj2maUyaEW9rphrhHVeq4bFn4CBlgS70jcB7taB+I5UQYREns
	 d6zkc33o4dR+CimJToUvTV9DcvsM+xaMHlrx94+1VnE2nEEi3GUhm5Fl5966HW1drkSLL
	 ewG2yvuvAcx3WC24xpx9mYOBlpdBxOEij+MPkJhEnKFG+te7vfb+g7WvBrWauEAu69qWH
	 LmwAvv90CkBHYgq7PESatcgrkYb8qhJ5sjr4LxQ9O9ph9tYpGj05h/lAKlZQcjVaJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016531;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=rQQh76ZAZzP3S8nNO9xkSwU/fJblTh2KinC4GAOPnt4=;
	b=n66+n5L1J1Usgf5V1NhMWqKJ39SHKVVkbUEWG4EHaOBYc+/OR3bXf3uRQQAu4uwG3MXI
	 GNAQdGT63S9U2PnMdCa0GAihEmvvLYervHcdEsi/9zvjQo6SwQ1ADsQ1K/D+2V2sJ7MGz
	 pazfpYIxYDStJYsXaBmR4yURRNQ8DfARTvjL+5MO30hEU7T49UBUOwA/Nu/3TNVx/3rsK
	 ICqL2O7RYxiOTUdnHL7GOIetBn6hq9Kwshso00ZcYcTFmzdV9pYdvJNFG1s7csaZ0A5zT
	 /fy1t/u8NVxIMSPAMddq1cq386G0zucEp3yd71htt5mPXqf58OnWUPXy/NKZVy913Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aol.com;
	spf=pass smtp.mailfrom=aol.com;
	dkim=pass header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=OZR+tD27;
	arc=none smtp.remote-ip=74.6.134.40
Received: from sonic307-1.consmr.mail.bf2.yahoo.com (sonic307-1.consmr.mail.bf2.yahoo.com [74.6.134.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF09606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF09606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=aol.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aol.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=OZR+tD27
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798016529; bh=rQQh76ZAZzP3S8nNO9xkSwU/fJblTh2KinC4GAOPnt4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=OZR+tD27nGbYw6UnpiJ+CRO9cyyPKNMmp9DUdgJRH2WjbBEMOM6wZ9bTj5HctGzW9YRBJMprEZR
 lr8yDJSmCLdhOJqagkve9L+ynchE8p3IbzdYpdTWj58HTWuucirlaPNtIXBr/IcOntwkVx+03xA8x
 FLSg+OdVQJNP4gHGspLIzIAlHk5z4WYCiEZvFy7CBSC5W6Gu7kiEYJMj8if/D2ga/sLNA5s4hJq2y
 JBxt8bXIcrKIrb6X6gVGEtdcOTEKZaOnSknCtJwraJPQKlQHwe+jlHYXyXUCr54+9WIAjL4JzECXb
 +q8jRXdqug7Ze8+S2IzWB4KUp6H+G8CXqrKg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798016529; bh=hjN/xq9yLip1E2gkUWNH2We1Qt/gSCiG7iaKazhqj88=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Nukv52KwNjt3Bum8wsCO7vHA8B7
 6ugIhU7agpF8DfQr3k4qPPVQvItw0SV6P/o1MVq8cUdjA61jiI7CRj8Ar1oyQg+zuJy6l2Vz9KMen
 aG/a9jQBfA56M2DgdnleORcrdzzLUu3KJO1qkhCe1gMstFw57OYkIRb98/xNDrp/bF7+y3m/JtUJy
 wGcGEuSCdVCWtSRQGvt7Q3uNt6zoL/IzfUXwto1tP1EsIQqN2Bp/0EM9OGWhlUaWc4fNgvomr9VwO
 6uw3M7FsbcabAyvefpI+d7G3ExzyrL82T+f4q348rEGov1yDCE3bS/sBY5Cs9YSryW3fvSAC93YyK
 ze2oGEg==
X-YMail-OSG: Ji3E4PEVM1kVNOeSmXccqXS5IXQsdRPFpmzr9tH67HEFH39Wf1mG0SYMcg024GW
 JGXFdQ1jbtLwdpgGMxcsZ2MIDACK5wKNftFtOGIcJSVGzMDClow7B3PMpp8b8XVwrWo7CEtofQKZ
 f49PbgATJenFcLvjH04MOvM2Qy3Psad474zSA7NzEg1LgESf0T6aob7lpNd7.uRQt1unwnqes7mM
 f_GF_snfT5RlSYIdWbUuFasH9bEmYA.oOgnI3krOwmgiOI39Ba6r53K5yrHqe4LwOkxAYTE00xUY
 tUHIyLFeT9HIsqZ_xaxJ3irdawYKjNQ7mHZe6Low4AOju7uTg7YEoJ2KxbLJkkJYGM8aMIZa2rlO
 bjtRQpe144e6KqkunaSnm88orgDSmcW5E41xPmBvPGuziSUmDiUeEwLeUoUrStKXADrYTjJ.rQc1
 oKRPOBgbG9ypIBc9_e8J27ftxdPhXcliXX5ReuPYXe.fnoLRQLCjQb6ZFx4WMeGerYTe4tVIIk5U
 9A7Y6B73cvtOa22tO.53lkUa1qxNADB2C77K7DA6sKpyg9i.l5eGsT6srCjCIUjVUOiWJqMduxZw
 XZrKnCnANvItM4HFysCtG3djXf7Flhb6pOvFf8AJ0fB449MndjLGQ.YaTZS51bZtT4NisllYJGQc
 6Mn0mxpVskGp3a0gJJELL6sKbNQ7_NXe0rzezL2xEgQa5dXrAj.2vKlNFd_8M..rg0CnXB.hKzYL
 Zq2hU_P04N0oLgsuufI6FkXZ7ZjuufCGVNRoaT8ij3G7KSc4CZ5rOD_tvrtn.atBqoma0KPdm.Do
 hV9nsieS9AxnBJrCtPx9lDNmdi8dnB9VrKQW2DojMTumg7TiST7FKLfCWaxPptL98zVBQOfKGz43
 yWIAVlz6brOzMI7IG3oZAFJZAhQR2QgWBrorPqhuz58l1Kc1r76Pc.WpbwSueXqswr0UXpivT6Aw
 k6kjnZconmnT0Y3VVsS5LuGaTUi2e248_2ZLz2X_Ho8qM_51jPKuQztmSe8hyrZ03KyjoG9GQsDr
 Lr.QLrDhIDjctVk82KdvZSS_zSSXDV2fzx6nUrAO3P_W2MqMjglX37K2zDGH2qjIazDl_fKbJ8rV
 NHLJ9wpxlSEi97z7dLE3SzqO8s_CsFQhonr4_eZ1f7KVfpA3f5S1TnDx_3_IieoantDi4hXEqrAx
 6bz5gMKyQFXsJpk5k3CLaDAh_GzyHR_GHRLm8s_tBRXw6dhAgRPwazNEBUOCXZFibHo04.oG9wTe
 m7bMmU5as_CN29w9OLNi4ARpuhZ5GKL0uw0eQiiFvu2H5w5AwKuRRU4VXRd3xqzptjApIxb2m5I8
 W9KRzMKV5Pdy9987GyMrLRoqE5d5rEOojZjmcPWtAj3ZKBRyZIDID7_vinIbl1wIvOVhKLFo.htK
 UJoE7oieRvyW4pwYBT65cVLhiQ5ybiGaUyGioezRW62oH2l2wK8Uia30_dzHPRUK_jTAz0AJPQvM
 NwYTaJTU4bb1YUne9o7FAwwQysONlw51PpzWvYZ2jaNhD9KU13852Bum2ksOZMybY69N4v0TL1UV
 p56uTHLdrkDwH19T3qNbabB8SCS8KJexNclTrbHDf4zCy2zeqvUyUdyDpa7UKkh85ZCzBbMTd35y
 o_3cK2Y6_lhwG9fvrR19ca1IUWWhJvURRMfQed865oadk2M0T.QXLjHEVRyBEkmT4wjtO6WzvY1B
 3A_h0kY53wBuHrmKoxPhGEQGIlPdHXyaoyAnGud7YX_4TxxSJmSidEZ4kq2ZOAxnUJ4k_jIfQzLT
 Yqb5XLP5aNYr38ngVo8GgTTRkIltlEhDNFGz0wpRMhCC7jj9pErX7AQMQLHijyyzVJdt5OVqswVm
 A2vU9kQzqiJPiSoV9Hr8d.WcL2DABYEeUlaX470lktklduUncdzwzdtRx8MrfyPicr10k19.pxUN
 DQOSE9kchIcpv2OWEU3sVZga8tVFLlKy5acioxcJR.gBpdqxrX7l0mEmle9tNB4r.rbqv.ioUe1L
 2v3XDKFbsUEsQG5wKMVWYf3pFCa6OY_jWA1AORiofu9TfggyFsMLdjHc6ufSFF3KTQQ1EzZ7.WKq
 GOsOkbJPICCx3ckLFSqdKAB0MlSDmvvEBZLbE9aJIzYXObPsaBqfwpoMKzHHM6F97HGZaZ7lsdGh
 fzKGy8cmL2Om9WlIufkqin0MyLusd1fFYIh0fUqUcSrosIuZKh4WQXIaaxPPcA5wQENoS73Rz.24
 Z2SE6FoPksRlSbNuEMH.q2cEu2m3D2P9RdtwrBU3g3kHYJy5TipNGf8DkM2HS.S_75KHi8jnHwMt
 Caq4B
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 680cbf2d-dfb1-498d-adc6-5034cd2cf065
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 09:02:09 +0000
Received: by hermes--production-ir2-7c4859dc89-zhdpz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 1019de057b8608ea9438c92dafb0f048;
          Wed, 23 Dec 2026 09:02:04 +0000 (UTC)
Message-ID: <1b38ea4a-41e8-4268-bf3e-2e214aca5f1d@aol.com>
Date: Wed, 23 Dec 2026 10:02:02 +0100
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
Subject: Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu and Paul
 Durrant to CREDITS
To: chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org, Juergen Gross <jgross@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261223020640.119272-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol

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
