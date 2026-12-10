Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885913;
	b=j8THUy0ECmT+fJC80emRHtPspgVoYFAFVffaJsbCUFn+EQyvWrhCgy0BoQShprAlO9CR
	 bJDnwv1SQ/Q5ftgpt/k+LjV2X1lV3CutWZKkzNvDSM9fjuM5GHoY5Uds1CdOkUrFOtUqL
	 qtWKfevsKeLL+HOe5bKBSVi4eKcHemcwfSrG9UlT/nqcSpL8arMlkcAHd+KlJIKkaWqCc
	 QYuje6XK8tv2qnMxSIUb6vsErG+S/feaXlisz21w28A19E/zfYf/tJQwrvI1Fa1oCy08L
	 KNcezoPjX0EUDWu6ss3uhM9i/bTZu2bdVu1nQ6d0B+vEHPe/hPXeX75okR5gwsjFaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885913;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oe9S3lpH5G8Ljs7RziG+JfBUWRZJQ5EteKQi5pS49zw=;
	b=bJt5Ujye3xMuulNsoweBhmQ1bySR06ltV1jQszdm69Gr1mHxQbXkFOz2cDyqn/M0Q6d9
	 f/2WGb+RralJGzsZHSz+Lrl/8II25kPcOz1WA5Tgd1hPBWjFRa53f+rPiADBmqENq+TYi
	 HKhVEGigniskJXlebT9tbS3JNNpAbKf5dWTTvxrGFgQOREZStqJMxFhDGdmdZlw14hOaZ
	 Rm91IVqKabz4mirErpmJisO/74ur/jZ1IhpiDSyiLWzwAD9miEaQSQpT90e/EzYG5BZ3R
	 SjrVWRoGst4b9X818adJa4gnicGQGT0ZQFdElU+m9JqIAbQoz7ySsSSm5/StIiPIrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Rd+dYrfY;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1601D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1601D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Rd+dYrfY
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0025C40E0290;
	Thu, 10 Dec 2026 06:58:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id fetULkiKfsYQ; Thu, 10 Dec 2026 06:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796885906; bh=oe9S3lpH5G8Ljs7RziG+JfBUWRZJQ5EteKQi5pS49zw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Rd+dYrfYPykGFF0FM+F9biyfVGhegD3xeTbKglL1cxJFMOAZYTqJBeSScH0LFjC0I
	 xUmx1vQ1z3pnTGVNhAgq+hAWlXgJ5JSQ4/rTKD5vGuuuTTITIPZV4IL9Mj9JxUdVeb
	 sNhCadr/KmsUK6HEJThjq3PxSeThxIGeiABnWT3M26uFBk4gxZmZXiybOm2Mmg+IAh
	 /veZsx7oQ4ktiG8U+1Px9XVorpl4oLC2RCZg+R+diPX/C0bDyJ1tFZVDfS2Cet1frL
	 oBRId5PcfCcyvz3MssPPHP3DR/zFP/Anfp5h9smoSig/KDie2Ycoye5IamOL23oWjf
	 7DObduCxNypzcJH1QwyEvexAJ1xR/wYDrwiF0RTak7GeaXm8QuEc5eSPaldhShFLwQ
	 FrfG1gCERaikYFB9UJH51the8jl8oXq2MKnKPnUehxJc9PQTxMK7hJJI4ME9u+7Cng
	 iLzHRXpYKCu+JrKX7trMjSrp/awkJqkNlYYwoJ3NaBmxbBPs8Gcn24xQiGR4UKN1ay
	 l0laf5PX9aV4OLhncodV+oBPhOYwrpfjS0ipwvxcCqGDzb61TixgQVHtzxsZ/Yr695
	 iXXKyLXFP0Ik/n3onvhVKpd5i/Yk2u+CX8d8qBcwJDbeRrUBYeXCoF0YNcY+FRHA5y
	 qrEULOOzBEkLxsMCyXlOZn5c=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id EA69D40E0279;
	Thu, 10 Dec 2026 06:58:20 +0000 (UTC)
Date: Wed, 9 Dec 2026 22:58:17 -0800
From: Borislav Petkov <bp@alien8.de>
To: Melody Wang <huibo.wang@amd.com>
Cc: x86@kernel.org, LKML <linux-kernel@vger.kernel.org>,
	Tom Lendacky <thomas.lendacky@amd.com>, ardb@kernel.org
Subject: Re: [PATCH v7 01/10] x86/sev: Add per-CPU CA runtime data and CA
 get/put helpers
Message-ID: <20261210065817.GEaxpNif0TH5gp1W4i@fat_crate.local>
References: <cover.1796524449.git.huibo.wang@amd.com>
 <74ca13f71d6eb43aa85ff906d33f27e469b5f163.1796524449.git.huibo.wang@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <74ca13f71d6eb43aa85ff906d33f27e469b5f163.1796524449.git.huibo.wang@amd.com>

On Sun, Dec 06, 2026 at 05:13:03AM +0000, Melody Wang wrote:
> SVSM calls pass their arguments through a Calling Area (CA). The CA is
> per-CPU, so a nested SVSM call on the same CPU clobbers the arguments of
> the call it interrupted.
> 
> This can happen in the SVSM CALL -> NMI -> SVSM CALL case: the NMI hits
> while the interrupted context is using the CA, and the NMI handler
> itself raises a second SVSM call which overwrites the CA contents the
> first call still needs. Interrupts are already disabled around SVSM
> calls, but that does not keep NMIs out.
> 
> The GHCB has the same problem and solves it with a per-CPU backup page
> plus an in-use flag. Do the same for the CA.
> 
> No functional change for guests running without an SVSM.

Yeah, let's put the Sashiko text in the commit message too, for future
reference. IOW, it becomes this:

    x86/sev: Add per-CPU CA runtime data and CA get/put helpers
    
    SVSM calls pass their arguments through a Calling Area (CA). The CA is
    per-CPU, so a nested SVSM call on the same CPU clobbers the arguments of
    the call it interrupted. For that let me quote Sashiko:
    
      If an NMI arrives after call->caa->call_pending = 1 is set (or between -EAGAIN
      retries) and the NMI handler raises an IPI or self-IPI, for example via:
    
        irq_work_queue()
          -> arch_irq_work_raise()
            -> __apic_send_IPI_self(IRQ_WORK_VECTOR)
              -> svsm_apic_send_IPI_self()
                -> svsm_apic_msr_write(APIC_SELF_IPI, vector)
                  -> svsm_perform_call_protocol()
    
      the nested call reuses the same per-CPU svsm_caa and clears
      call->caa->call_pending to 0 upon completion. When the NMI returns to the
      interrupted svsm_issue_call(), vmmcall executes with call_pending == 0, causing
      the SVSM to ignore the request and leave the non-zero call ID in rax_out.
      svsm_process_result_codes() then returns -EINVAL, and svsm_apic_msr_write(),
      svsm_apic_msr_read(), or __svsm_apic_icr_rw() calls sev_es_terminate().
    
      See: https://sashiko.dev/#/patchset/cover.1793926736.git.huibo.wang%40amd.com
    
    IOW, this can happen in the SVSM CALL -> NMI -> SVSM CALL case: the NMI hits while
    the interrupted context is using the CA, and the NMI handler itself raises
    a second SVSM call which overwrites the CA contents the first call still needs.
    Interrupts are already disabled around SVSM calls, but that does not keep NMIs
    out.
    
    The GHCB has the same problem and solves it with a per-CPU backup page plus an
    in-use flag. Do the same for the CA.
    
    No functional change for guests running without an SVSM.

> Signed-off-by: Melody Wang <huibo.wang@amd.com>
> ---
>  arch/x86/coco/sev/internal.h | 39 ++++++++++++++++++++++++
>  arch/x86/coco/sev/noinstr.c  | 57 ++++++++++++++++++++++++++++++++++++
>  2 files changed, 96 insertions(+)
> 
> diff --git a/arch/x86/coco/sev/internal.h b/arch/x86/coco/sev/internal.h
> index 2e2ff48a7aae..96e89977fc2a 100644
> --- a/arch/x86/coco/sev/internal.h
> +++ b/arch/x86/coco/sev/internal.h
> @@ -7,6 +7,36 @@
>  extern u64 sev_hv_features;
>  extern u64 sev_secrets_pa;
>  
> +struct svsm_ca_runtime_data {
> +	/*
> +	 * The CA registered with the SVSM for this CPU: the boot CA for the
> +	 * BSP, registered via SVSM_CORE_REMAP_CA during early boot, and the
> +	 * CA for each AP via SVSM_CORE_CREATE_VCPU.
> +	 *
> +	 * Unlike the GHCB, whose GPA is handed to the hypervisor on every
> +	 * VMGEXIT, the CA GPA is registered state inside the SVSM. It cannot
> +	 * be swapped for another page on the fly, only its contents can be
> +	 * saved and restored.
> +	 */
> +	struct svsm_ca *ca_page;

Just to hold down what we discussed offlist:

This ca_page can also be embedded here in this struct and then we can pass
around the pointer to it so that it gets registered as the CA page with the
SVSM but code-wise, it doesn't really matter. It is the same thing in blue.

So we might as well let alloc_runtime_data() allocate it.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
