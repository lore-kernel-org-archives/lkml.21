Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040846;
	b=DR4FCAUx9PnFuRUOILD3FaFiRB2w7uWnSs5fULiCV1ruw1vZEuG/cNVJtqc2X11CPbRt
	 MrA2DTgKsEb9dN72HbnIUf30Cmxpun5i/c2g2k5NfJGVnCL4K0NnQpE7M04a59kXR3ONu
	 is769haEaCJ7vMDGKTi+hIM5UKKLo8yNlsXjpwux8m+54t1MW5Tc2kfWdqD8tZQdpMlDU
	 WkIIbx26DWqSGLr9Z5jSwB7zq4GJjP5d3/NNY2BtOa5G4/FFO4YJ6fDF7DhiRAbbbofRx
	 49epROMF4BaAJQmWPkzhkMBQuUBBksoqisHikj5cKCtHsGX6Rjdz9fs3zQqUJvvksPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040846;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rTlFhirP650An9g82BHJ8oFBDx0fkbWGxajM2S6h6cY=;
	b=mIkhZIqGzH10kvLldcjpfrXEXNGI2FmQJ+kYcW/KoWR3ZNWh+7aEwsTvve+ZCP09OqTy
	 PVPgC36KbZXAJFuYbmVM2y5fYriPPr5NAD2NhiEW6hGkRCOmCsHFr3BOrmG/jh2f2851R
	 M6qVR67o2uDlFnR3zHjylEvP9ovMa0u631Wfjq0obX7+hLwtxQEzC7GhjtHWp19j9IcHv
	 3p400Ka0fF0uQSnQuMlruJI2V4Pxgr9fFEDRXdVoL6PW4G+NWEw16tt+GzlTCz0l49Fhp
	 7SjyisEvAQOouH7sGitByserMu7OSP0wkH2hFLck7wZWUWYH9AizIZACcEwC9FynZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD3+wKRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1E4606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD3+wKRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9121F000C1;
	Mon, 30 Nov 2026 12:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040845;
	bh=rTlFhirP650An9g82BHJ8oFBDx0fkbWGxajM2S6h6cY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FD3+wKROiBzzdlJD6xyTP7q/1K3e/pTTrDtLJ4qjQF0DTd4mKkM4PviJMuF5RT90y
	 nzvB+tYLHoqER32CxUj8NUg6+5KGoWCZFVZG8a6p+svT6Kq/fkocflCw05+6HzD+8z
	 QEprHWn5K0np2P1ZK4ZyMNK6RK3RIhrxYksGdWQio/DeAPhS9XGwbAteaODT+VMNYN
	 K3Dx5yuqKsdJMWp/gmZ0cxI3zX2F7Ze9qit3bwqdrnm0GhmIz7JHZP4Sb9yzmhLbrX
	 vXRRq61vFPZYgW7w/nHIHn+iCjhXocs6cG8tXQjF/b7uvUQ8Tj9FLvZxaYfVWGgqs8
	 sW+P29Nx2vfMg==
Message-ID: <ad079283-86cd-479d-8faf-04b3a033f392@kernel.org>
Date: Mon, 30 Nov 2026 13:14:02 +0100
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
Subject: Re: [PATCH] virt: vboxguest: fix out-of-bounds access and invalid
 kfree in vbg_hgcm_call32()
To: Ziheng Wei <zihengw03@163.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
References: <20261130101349.1379461-1-zihengw03@163.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261130101349.1379461-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 30-Nov-26 11:13, Ziheng Wei wrote:
> The copy-back loop in vbg_hgcm_call32() advances parm32 and parm64 in
> the for-loop increment while also indexing both arrays with [i]:
> 
>   for (i = 0; i < parm_count; i++, parm32++, parm64++)
>       parm32[i]... = parm64[i]...
> 
> Because each iteration advances the pointers and also adds [i], iteration
> i accesses element 2*i. This goes out of bounds once 2*i >= parm_count
> (for parm_count >= 2) and leaves parm64 pointing past the start of the
> kzalloc() buffer when out_free passes it to kfree() for any parm_count > 0.
> On user space reaching VBG_IOCTL_HGCM_CALL_32 via /dev/vboxuser (root-only
> 0600 by default after VBG_IOCTL_HGCM_CONNECT), this causes invalid frees
> and out-of-bounds copy-back accesses.
> 
> Remove the pointer increments from the loop header so indexing uses [i]
> against the original base pointers, matching the copy-in loop above.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64 with
> CONFIG_COMPAT=y and CONFIG_VBOXGUEST=m, and runtime-tested in QEMU+KASAN
> via a kernel module harness exercising vbg_hgcm_call32() for
> parm_count=0..4 (invalid-free and slab-out-of-bounds before the fix;
> 0 KASAN findings after).
> 
> Fixes: 579db9d45cb4 ("virt: Add vboxguest VMMDEV communication code")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/virt/vboxguest/vboxguest_utils.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/virt/vboxguest/vboxguest_utils.c b/drivers/virt/vboxguest/vboxguest_utils.c
> index 1c02b3c0d..f9e1d1fea 100644
> --- a/drivers/virt/vboxguest/vboxguest_utils.c
> +++ b/drivers/virt/vboxguest/vboxguest_utils.c
> @@ -717,7 +717,7 @@ int vbg_hgcm_call32(
>  		goto out_free;
>  
>  	/* Copy back. */
> -	for (i = 0; i < parm_count; i++, parm32++, parm64++) {
> +	for (i = 0; i < parm_count; i++) {
>  		switch (parm64[i].type) {
>  		case VMMDEV_HGCM_PARM_TYPE_32BIT:
>  			parm32[i].u.value32 = parm64[i].u.value32;
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

