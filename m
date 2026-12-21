Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889130;
	b=oy5eNUXNdJh2Zz+YjPIl1NQcX9Eno+XN60HKc36Tvbm9FVoXwH9EXPW3dvxS4Sg09Hv2
	 eyZoKpf8lPDUqTQ4tkxH99lf9z4nQSgIeFLO4Auuh8+XCgTN3Gfpj8MZN72T/xQUG+uWy
	 s4VxOqLAufZ6eA5mAnHR6Ico5Z0zzWl50ccgLmtRi3pEyAIiK1SUfTslzi2TbZJLvASFU
	 putw99oBum/JuRL/RBk5p1RCud738/gu7R/3R6Gs7kmyGwZOMBEJfMbbvtrefirD18vuK
	 XyjeZTw3E5r+9uqzlMUruKLvaYhxp+xosYZJkQjRgFI3T1WbZZ1vwuDI9+3YEp+1ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889130;
	h=Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=/WIgiRpdzyWfyTKTiKY/ZFJkQZQ94efxuBeY1imrrkA=;
	b=X7FvS5Jb5y68xa6sSbglCqltI/EqEX2iMf1NSuhuhp1OmOdBJr0VZEhV0ycDkbeH32te
	 C8Zdd/zHl2ICa9ImFtwfrCqgObr/6m2d3ifXXCjwsFkRcCAbcj57RL2mWyuDYtj4gmNM2
	 w/RxCodJkJ4gzSl8vGTFs+7EA5cG3Aet13L6Q2VX8TbICqMBmubAAoKg9OdtIw2ItzWIF
	 kfTdJarSSnwqRdy2u4rtFLZgAZBDezAoZKdq8eJySP8xCpmEG7d4vkvlDsLwDTVBQ+Nw4
	 z/3t8SGRqmoVNJNKLiqc61EHCA9DJtFaREyi8sYB/67L/kAJb4cDnENuI3NCqi4m/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E56E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:38:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCE71F000D9;
	Mon, 21 Dec 2026 21:38:49 +0000 (UTC)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 16:38:49 -0500
Message-Id: <DNQQI7O8DQDK.WYPUYOT0H5XU@soleen.com>
Cc: <kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation
 failures
From: <pasha.tatashin@soleen.com>
To: "Phineas Su" <pohaotw@gmail.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261219193734.15999-1-pohaotw@gmail.com>
In-Reply-To: <20261219193734.15999-1-pohaotw@gmail.com>

On Sat Dec 19, 2026 at 2:37 PM EST, Phineas Su wrote:
> With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=3Dy, KHO is enabled by default
> and kho_reserve_bootmem() reserves the lowmem, global and per-node
> bootmem areas on every boot.
>
> If any of these reservations fails, KHO is disabled and boot continues
> normally; the err_disable_kho path reports that with pr_warn(). The
> individual failure messages before it, however, use pr_err(), so the
> fallback of an optional feature shows up as a kernel error (e.g. in
> "journalctl -p err") on every boot of an affected machine.
>
> This was seen on a 16 GiB laptop running a distribution kernel, where
> crashkernel=3D reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
> reservation fails (messages from a v7.0-based kernel, before "scratch"
> was renamed to "bootmem"):
>
>   KHO: Failed to reserve lowmem scratch buffer
>   KHO: Failed to reserve scratch area, disabling kexec handover
>
> Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
> that their severity matches the fallback message.
>
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
>
> Signed-off-by: Phineas Su <pohaotw@gmail.com>

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>=20

> ---
>
> Notes:
>     Testing: Built and boot-tested on MSI GE62 6QD (liveupdate/next
>     13278f869c76, 7.4.0-rc4-test-kho+) with kho_bootmem=3D4G,256M,256M to
>     trigger the lowmem reservation failure path. Confirmed "journalctl -k
>     -b 0 -p err" reports zero KHO errors, while "-p warning..warning" log=
s
>     both "KHO: Failed to reserve lowmem bootmem" and "KHO: Failed to
>     reserve bootmem, disabling kexec handover" at KERN_WARNING and KHO
>     cleanly falls back to disabled.
>
>  kernel/liveupdate/kho_core.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4..8408986d2 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -899,7 +899,7 @@ static void __init kho_reserve_bootmem(void)
>  	size =3D max_nr_bootmem * sizeof(*kho_bootmem);
>  	kho_bootmem =3D memblock_alloc(size, PAGE_SIZE);
>  	if (!kho_bootmem) {
> -		pr_err("Failed to reserve bootmem array\n");
> +		pr_warn("Failed to reserve bootmem array\n");
>  		goto err_disable_kho;
>  	}
> =20
> @@ -909,14 +909,14 @@ static void __init kho_reserve_bootmem(void)
>  	 */
>  	if (kho_reserve_bootmem_area(bootmem_size_lowmem, ARCH_LOW_ADDRESS_LIMI=
T,
>  				     NUMA_NO_NODE)) {
> -		pr_err("Failed to reserve lowmem bootmem\n");
> +		pr_warn("Failed to reserve lowmem bootmem\n");
>  		goto err_free_bootmem_desc;
>  	}
> =20
>  	/* reserve large contiguous area for allocations without nid */
>  	if (kho_reserve_bootmem_area(bootmem_size_global,
>  				     MEMBLOCK_ALLOC_ACCESSIBLE, NUMA_NO_NODE)) {
> -		pr_err("Failed to reserve global bootmem\n");
> +		pr_warn("Failed to reserve global bootmem\n");
>  		goto err_free_bootmem_areas;
>  	}
> =20
> @@ -927,7 +927,7 @@ static void __init kho_reserve_bootmem(void)
>  	for_each_node_state(nid, N_MEMORY) {
>  		if (kho_reserve_bootmem_area(bootmem_size_node[nid],
>  					     MEMBLOCK_ALLOC_ACCESSIBLE, nid)) {
> -			pr_err("Failed to reserve nid %d bootmem\n", nid);
> +			pr_warn("Failed to reserve nid %d bootmem\n", nid);
>  			goto err_free_bootmem_areas;
>  		}
>  	}
>
> base-commit: 13278f869c76f01ab1a6f6c694f718d9f487bd68

--=20
Pasha
