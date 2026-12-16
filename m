Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401389;
	b=qJHLoJ+9uJ1/qLvImkAMdRhAjQXYuzdS39JZoEhMy8npql7q0YmFcIfyZxRuurLgEHQw
	 pvYlljCOkunwv781BC9MxsrYB8jayHI+5w1jrxG8BgJWKhD/WoIZiV5oAXzyEA2PdHtvI
	 QEjOsyCn55XZXjZzCyH3qzMGxGZ+4+XOiW47Dt60Q1+779ATR/7QXTeOCDKR7n442BepC
	 RzxKY+9+B6fla/FIB67OVZ7gg8gywXiMzTZYHpR32lXZIr5ftEidtgGAXBpTfId1fUXjd
	 zs/42s9/OuZ2NoDk7FB4WvST88SAcViVHaVKhHaFhzwb61Piw/Gj2RrQhR4AZCv7Fgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401389;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ka4LHPBv1vDj2ONHGslO3QMfh1dSoPtLNMXyJ3VX/zM=;
	b=WrZxhnscjEvulELT1cYoFfYQVAy4NQM/Tpnxuns67I9Vsp+rt+pp1Z2Rup6TJhO5Leui
	 o9ySkjVs8EFSf+eXYGcTexB7FNP9Xf/cUwAAQ1jRINc4e2HmnltPkkLK0oOg1VXARRNUS
	 Xz5qya8tkNieTnL+7g8gUR6dzDyu5tNNMOZqWu+7Ml60JTfm6y3VhCOgcCYsWhoTmXCON
	 V3NWwy+43orf6nSUHxW2qBXQC7hnO/i+SOxKOVGg6ECzWxMxzl5dEM7dqFHrEuVTmjeXk
	 D/6czuxLPHHHKq2NMaYgJcaINh4zfAey5XPFAgMYOhCrY3Xkap2nuMl0IpZEXR4OOpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH5ORgY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04CE606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH5ORgY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0587B1F01568;
	Wed, 16 Dec 2026 06:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401389;
	bh=Ka4LHPBv1vDj2ONHGslO3QMfh1dSoPtLNMXyJ3VX/zM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QH5ORgY2iOUU3Xq5QvdpjQe5YHkUiAvn/F0OH3aOYLxx5PsUtlFjKDYJaxoKFG5p9
	 IMKjXgelR3QwiLBOjL5j/6ceX0ctbcQ7TRMNwPIulf/7+olkoIc4PN0CPRiYIGr4ph
	 IfIghUXt6YN9qhnYp7k9jAPIh2LtEFAtBxaMYatbIwoi7hs54Fs8Ez87b8v2ZANmAk
	 tUaiQf6kQLOVfft63dxpsmj+PQDD6bEDNjDgtSazvP+RYNq5rfZsmJKMiAieNkQONK
	 0QeKHFg3pNkYLLD8mbOWuKOeVqoTyeFXVDByvbLD+FQ76vpcXBhrhvLGRgINtnyF2w
	 WHny7md5A078g==
Message-ID: <f76749a5-de58-463b-8f38-9072629ea59e@kernel.org>
Date: Wed, 16 Dec 2026 07:09:41 +0100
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
Subject: Re: [PATCH] powerpc/85xx: corenet: add fsl,ifc to device ids
To: Alexander Wilhelm <alexander.wilhelm@westermo.com>,
 Scott Wood <oss@buserror.net>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Frank Li <Frank.Li@nxp.com>,
 Li Yang <leoyang.li@nxp.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 Pawel Dembicki <paweldembicki@gmail.com>
References: <20261021-powerpc-corenet-fsl-ifc-v1-1-81c3984db460@westermo.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261021-powerpc-corenet-fsl-ifc-v1-1-81c3984db460@westermo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 21/10/2026 à 08:19, Alexander Wilhelm a écrit :
> [Vous ne recevez pas souvent de courriers de alexander.wilhelm@westermo.com. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove simple-bus compatible
> from ifc node") removed "simple-bus" from the IFC nodes. Commit
> 25957f7c3dac ("powerpc/85xx: Add fsl,ifc to common device ids") restored
> the probing only for boards using mpc85xx_common_ids.
> 
> CoreNet platforms (T1023, T1040/T1042, T2081, ...) use their own
> of_device_ids table in corenet_generic.c. The IFC node is a direct child of
> the root there, so without a matching entry no platform device is created
> for it and its NOR/NAND children are never probed. As a result /proc/mtd
> stays empty.
> 
> Add "fsl,ifc" to the CoreNet device ids so that of_platform_bus_probe
> populates the IFC node and its children again.
> 
> Fixes: 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove simple-bus compatible from ifc node")
> Assisted-by: claude-opus-5.5
> Signed-off-by: Alexander Wilhelm <alexander.wilhelm@westermo.com>

This patch is redundant with 
https://patchwork.ozlabs.org/project/linuxppc-dev/patch/20260922210531.1103068-2-paweldembicki@gmail.com/

Keeping the oldest one in patchwork as this patch doesn't credit 
original author.

> ---
>   arch/powerpc/platforms/85xx/corenet_generic.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/platforms/85xx/corenet_generic.c b/arch/powerpc/platforms/85xx/corenet_generic.c
> index c44400e95f55..881fd25cad10 100644
> --- a/arch/powerpc/platforms/85xx/corenet_generic.c
> +++ b/arch/powerpc/platforms/85xx/corenet_generic.c
> @@ -91,6 +91,9 @@ static const struct of_device_id of_device_ids[] = {
>          {
>                  .compatible     = "fsl,qe",
>          },
> +       {
> +               .compatible     = "fsl,ifc",
> +       },
>          /* The following two are for the Freescale hypervisor */
>          {
>                  .name           = "hypervisor",
> 
> ---
> base-commit: 2c455ddca7827ad8fa3a64fdbf5a60efb928b46a
> change-id: 20261021-powerpc-corenet-fsl-ifc-215c32e2bee2
> 
> Best regards,
> --
> Alexander Wilhelm <alexander.wilhelm@westermo.com>
> 

