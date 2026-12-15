Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355821;
	b=vA3IgHwEixNKcYdJAV6rvKIYMb7BlTWZE6N6PYU8Ner7VjAzkXRxZvirntpdEQQKdmG1
	 bJk5Q/t9NzF5oGpqrLNsdvG/AzotppHy3QEJitKIofzdKGLLi+vTh4YsTMM4b7UNFzdiB
	 +k1DVQuYS7u8CwNMW/8aO/u0un72PprHD/p30iOGvyGHIsKe2wwUGzQ2QTp7/VoIGzCIz
	 SQr0UMOOr+SLKjAB2ZylJGHh6wMXDZeyWygZSBiYKiy08tPCUb8dsa2JUu72M8fDDQOxD
	 LGHsDPDeDF7YxLXi5vIoUifiItyCZL4mXLeTKF1vw+Qiso/2GtvW8vLryqimgil2wHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
	b=oildatUydUahVrDLyj8LF9dfM3nxQNmph/nVah4IxCS4bauJcStQ4D/FUUFi653GWov3
	 SpRNurVUv4v76YloZm8g5cWsDepHlWwvxVmsGNaxpwBeaF29ufM+XkzssV3o7xNZZ1dth
	 y+HOC+vLLBNBpzKvYLtViCwhQ1jcg9S4n4bZeEAkcHyDzZLsSWlc9gHA1HgaYELFTe7zs
	 PefhTBHhF11B4fhaTzZf1FH2in7F0P8iJ9N9ORhY4156t1iZ3uI1uMqnHwG8qKw/P9Fd8
	 oyqkmics3xLHzTe2OsjXdJsR54z/tihdyee2YV4ihSbv0uW14SpbZ2fWTB8BR7+f9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WDEP6YQX;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A401606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A401606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WDEP6YQX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so729584f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797355820; x=1797960620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=WDEP6YQXwiDJJpKY7px64g5SnlfcfbvAbEM2pW+hvikuODCFxA/n2BMqf6j7LnateL
         lAE0c9je3NyNA8mZCLBWMCRJA+3SerC/6b4ZsA1/BnOWH+Sdg0KSIRA1T2fwHx1BH7lB
         b/RJVZJNCbuLpnOCwjhMDyUVGtBZqVpb50XHwdaE+gGEaVz/zRdxwmjnwZjtgQpXWnSB
         AvtndAoF/76GTCcT2PWVpW/n62NNnQqQYLGcW9eJ6cRyNsiQKG0MQw9seNqQBUiOAov9
         m2zvuKbwq3GAUA5Hrbic3UEkz8awrYulS9m/3X8vFU+FI9HcnjzyN0UKGLAXcr8r1yhe
         eVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355820; x=1797960620;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=PtTmzhhwEbZsNl7pqY5bBJhKlcTDqxTL+RrkW1XTqcwi3tsaYiPYX3ky9qkaZUePoP
         LWQ5RKTRhuIIiJJEoHIZqwP1YLfmnb3I1zN1h0DrIvlzROArRU10VxLrSkirLHK9EM4+
         4T9aSamSLNKEo7GaEhOLRRvo2h4g0/jPo0DpQahKiJ8MrwHPVBI4Zric/CJinjcAm4+7
         lU0it3VyDwudZ0fx4tPf5TNJyu6v9+/MbeuHHeJ9vaA3zqPqRxkhA4tyekO9pz0ejFYj
         pxFiM6ZMawYm1aomA+pVNYMIHNZn1mvezjgkfIffyI28Q/C/tHwQKrrCAWm609Kbhj4C
         1Vhw==
X-Forwarded-Encrypted: i=1; AL+hErGLTOMLWnpLkcfhTyvTmPY87uDGttc2K+AoXZ8rkT1CFbsZv9dwGseE8dzFxiilBZqsE+EhCOqCxlWoH04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKrfToVQcYjDsRAxNzukXlzru7BRa5i2eKCqPtaWzrmzaV0MwS
	BDw9YVlleo6or/dMeJNsdbw54qGNFs8QtypvJzZqQs5GxBr8RPbA4PMoztAKPi6V8Ac=
X-Gm-Gg: AZFdTZe1y28/7ppvRZP6V3qeutuRvfbgdUqJw2uyR6jje36zphch2hp80rknlqaMHA0
	79SUucGCtzP7chqoB1YR8Bv+hz46tw1KsU5jEj/TpbOw9zhSowY1ByHqWYwNfXhL22NWLkAeHHs
	BXR9JA0U7NqTgoCVJiF+AEXtc4bCNmRVK8Eja70G7SmhmHx5XdPWwjS9TiFfUlCl5MAKP6k/4zm
	m3Lw4jivSSDSI9rnMMUzQhf+VzFIQsF2ruOE8aLLPVmRSTuvnSiMGFkTLkWv2Jh8feD0vK90Pu7
	zuWgJCxKTPR+nruNcmmhanwYT7SeA3ZF7EjqVsXpIqopt4OGHco9wUzps/luxkk6RurHzcN8tlf
	2RQdXpD2a4yfgovN1Xkm4fzv+CxplMu+Jw5ATNGjFK4GddkIB0vz6WbjqeTW3ismjFi0rlsJoES
	C1qSr3AAnR7s7c/65W83hTsrMe5ZUswb9OAt92irm8hmTQuqsFOBLMVjAZwK99PzvOXoCC7GlqO
	1XTntOm+4fqlyCTobq/CyjN42rqIDqIV+bzJud6P00SB5s2Um09dNWMjf78KpXQn1Zz00Pz8Taj
	MSo1IiLpdPNoHkKC1p+FK50m28nv0BA87R+b1G+5OqWJQ8e553Ln0GOR0X2uCRd3oZWz5M5BAVZ
	6KByTeOlvAwJXsm2+2D0J
X-Received: by 2002:a05:6000:2908:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4e55a6e4bb5mr18810591f8f.33.1797355819685;
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4888615f8f.16.2026.12.15.09.30.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Message-ID: <77408748-ac8d-4d18-8a51-a394eac53d62@suse.com>
Date: Tue, 15 Dec 2026 19:30:17 +0200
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
Subject: Re: [PATCH v3 6/8] KVM: TDX: Document KVM_TDX_GET_QUOTE
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-7-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-7-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 20:18 ч., Peter Fang wrote:
> Document the KVM_TDX_GET_QUOTE command, which lets userspace request
> DICE-based Quotes from the TDX module, without using a Quoting Enclave
> on the host.
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - New patch based on the redesigned Quote generation path.
> ---
>   Documentation/virt/kvm/api.rst           | 21 ++++++-----
>   Documentation/virt/kvm/x86/intel-tdx.rst | 47 +++++++++++++++++++++++-
>   2 files changed, 58 insertions(+), 10 deletions(-)
> 
> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
> index e95c9cda085d9..f6418e91aa3e4 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -7561,15 +7561,18 @@ inputs and outputs of the TDVMCALL.  Currently the following values of
>   ``nr`` are defined:
>   
>    * ``TDVMCALL_GET_QUOTE``: the guest has requested to generate a TD-Quote
> -   signed by a service hosting TD-Quoting Enclave operating on the host.
> -   Parameters and return value are in the ``get_quote`` field of the union.
> -   The ``gpa`` field and ``size`` specify the guest physical address
> -   (without the shared bit set) and the size of a shared-memory buffer, in
> -   which the TDX guest passes a TD Report.  The ``ret`` field represents
> -   the return value of the GetQuote request.  When the request has been
> -   queued successfully, the TDX guest can poll the status field in the
> -   shared-memory area to check whether the Quote generation is completed or
> -   not. When completed, the generated Quote is returned via the same buffer.
> +   from a TD Report, signed by a certified attestation key.  Userspace can
> +   get it from a TD-Quoting Enclave on the host.  Or, if the TDX module
> +   supports quoting, the ``KVM_TDX_GET_QUOTE`` command can generate a
> +   DICE-based Quote.  Parameters and return value are in the ``get_quote``
> +   field of the union.  The ``gpa`` field and ``size`` specify the guest
> +   physical address (without the shared bit set) and the size of a
> +   shared-memory buffer, in which the TDX guest passes a TD Report.  The
> +   ``ret`` field represents the return value of the GetQuote request.  When
> +   the request has been queued successfully, the TDX guest can poll the
> +   status field in the shared-memory area to check whether the Quote
> +   generation is completed or not.  When completed, the generated Quote is
> +   returned via the same buffer.
>   
>    * ``TDVMCALL_GET_TD_VM_CALL_INFO``: the guest has requested the support
>      status of TDVMCALLs.  The output values for the given leaf should be
> diff --git a/Documentation/virt/kvm/x86/intel-tdx.rst b/Documentation/virt/kvm/x86/intel-tdx.rst
> index d8d9409120e61..1bd95f6df49d6 100644
> --- a/Documentation/virt/kvm/x86/intel-tdx.rst
> +++ b/Documentation/virt/kvm/x86/intel-tdx.rst
> @@ -38,6 +38,7 @@ ioctl with TDX specific sub-ioctl() commands.
>             KVM_TDX_INIT_MEM_REGION,
>             KVM_TDX_FINALIZE_VM,
>             KVM_TDX_GET_CPUID,
> +          KVM_TDX_GET_QUOTE,
>   
>             KVM_TDX_CMD_NR_MAX,
>     };
> @@ -92,7 +93,12 @@ to be configured to the TDX guest.
>           __u64 kernel_tdvmcallinfo_1_r12;
>           __u64 user_tdvmcallinfo_1_r12;
>   
> -        __u64 reserved[250];
> +        /* Maximum size of a Quote for KVM_TDX_GET_QUOTE, or 0 if quoting isn't
> +         * available
> +         */
> +        __u64 quote_max_size;
> +
> +        __u64 reserved[249];
>   
>           /* Configurable CPUID bits for userspace */
>           struct kvm_cpuid2 cpuid;
> @@ -197,6 +203,45 @@ Complete measurement of the initial TD contents and mark it ready to run.
>   - hw_error: must be 0
>   
>   
> +KVM_TDX_GET_QUOTE
> +-----------------
> +:Type: vm ioctl
> +:Returns: 0 on success, <0 on error
> +
> +Generate a DICE-based Quote from a TD Report.  @report_uaddr points to the
> +TD Report, and @report_size is its size.  @quote_buf_uaddr points to the
> +buffer for the Quote, and @quote_buf_size is its size.  On success, KVM
> +writes the Quote to the buffer, and the size of the Quote to @quote_size.
> +This needs to be called after KVM_TDX_FINALIZE_VM succeeds.
> +
> +@report_uaddr and @quote_buf_uaddr must be page-aligned, and @report_size
> +must not exceed the size of a page.  @quote_buf_size must be at least the
> +quote_max_size reported by KVM_TDX_CAPABILITIES.

Instead of having this "wall of text" why not create a 1 sentence 
documentation per line :

@report_uaddr - pointer to TD report. Must be Page Aligned
@report_size - size of report. >= quote_max_size as reported by 
KVM_TDX_CAPABILITIES
@quote_buf_uaddr - quote buffer. Must be Page Aligned

> +
> +When TDs are oversubscribed, i.e. when there are more TDs than logical
> +CPUs, KVM returns -EBUSY if there are as many Quote requests in progress
> +as logical CPUs, and userspace can retry later.  KVM never returns -EBUSY
> +when TDs aren't oversubscribed.
> +
> +- id: KVM_TDX_GET_QUOTE
> +- flags: must be 0
> +- data: pointer to struct kvm_tdx_get_quote (in/out)
> +- hw_error: must be 0 (out)
> +
> +::
> +
> +  struct kvm_tdx_get_quote {
> +          __u64 report_uaddr;
> +          __u64 report_size;
> +
> +          __u64 quote_buf_uaddr;
> +          __u64 quote_buf_size;
> +          __u64 quote_size;
> +
> +          __u64 reserved[27];
> +  };
> +
> +
>   KVM_TDX_GET_CPUID
>   -----------------
>   :Type: vcpu ioctl

