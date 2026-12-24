Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089047;
	b=itSmNjb68SVaYcxE64E/3BX6uWTt+QXsgxNyVABJAfBfUjiSEm+BA3onUnHaMIvPZgxL
	 utbLnDNXefnktCSvblJMLWIrpW/5phgj489alff3dm7PT1dfF+wzeADe/I0NbBTkmzouc
	 leXFI2zhtGP6lHAfunLwivlo3K/V52/9cOfr8GmbG4zPlP8NQy/5iy0VRBd5b4socN7e8
	 i1YpnPZM3qg6d4tHZ6HdorvoKdYumKp5SSHmKLn/BVF/IEvSDffOYgYjjaBB71K2utHBt
	 Gug6K+MMTXF3BB9DVUNGGsa2qwTii1Xo5Nry+w74nd0aD2XZsjwcY3GSWpy1lIDk6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
	b=cEKLGb8Uxu7oxtGR5jMoolDLB8ByJjZiFsKblIONEK2K3c2Hls3F5MyxEfm91j+/0fLc
	 LlI9EI5r6W70XQBp8P2CASm6HH0osEPbZlm8PshCdEwLiuTXv3sGyTzOvBcXFKh//w1ls
	 4i1UWSyl2VVXhbcSg7YP2PH0oVNek3Pfbj9oYgsLgOqSRbjxnHUFd7fO5KBAuYkj1fXUe
	 3O/OaROdHLcCkqj6wV6tzxPztue2daHtsVRHckD7NCq3GI5bs6OZBKe0O4bqQRYcaM5PU
	 XwwtGtfLCDQ/5Oqht/vYxMWGdwpO020pc9O/unK4mpB1SRMQ64+npkc0xnSyk/iSrAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFD0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f761231c6cso158205ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798089046; x=1798693846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=JArtgKFk0FS3eb/VbyXH2wr8zgn7oEqyJTBrF6mW7Bb369bFdXTUfOvMFZcBKSUM6Q
         F0I9VWh6Z2mNOTyA02Dpv5tWvb+bDP3CmRu5bJp3gaVYj4yBp9F561FK8Epplx+z78L/
         maLUjDzPhZhkYt+/6kDIV7ORqpx1viPY6zQ3DwUkMAPsPGJqH+w8Cyyc50rtRveqOQ72
         +S9XIfeVsQEK5iJ+FmQs9gfTVKzgYJLntWhWPqqu0k8IeXJVgdm8Gdu9S+c7xsD2YYGr
         2xUjXoDzlK2ta1/Cp//5s3k2sBWBcTxUTqAuC/HWD88WUsOqxgdB5pG9h+UbiZ1BU37s
         bR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089046; x=1798693846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=YQCxtD6hlBGkhvNWHCgW+5atYreEnV/S/L43oZJCfkpUUghgYG+5b8eXcip9VgtdRO
         o/nUF53su16j/jYo1E3klZC+S9KGwIOc4dRMMzxTXfgsllLV3PcEr9xps3Hryq0Tepnv
         PF/m2t8q3boMILlguUGax6u/X1OYPfeW/rZtoyrgXlfw8QdkSlGyacQ/h3eKJd5hDgEJ
         ZZ6zTeRG04g3AmTVU5BDtIzHoVwCNBL5ikmWFr6+TgGzYfgYg7KXeoQ1/XCt1oM22pNb
         Uq2nwV+I1+Znbmjzn3MvOFWCz54AQpBakucQrbcGRECXLqwRcB9gUF4fT/O6T1bh4b5M
         36Ww==
X-Forwarded-Encrypted: i=1; AL+hErF3n+RWvII6wotWj6q3SfUDRY9X3Jor2vkxnu0d1+NO3dyKiILH7htYidv7pLddamlgi4BYBRDbje9ZU0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZSgQn6QwIeJl0BoHyEc6sAiVTv8QwjxwyvintyYdcgVOqT6n/
	bqKv03njLlN/lY3+b6jkc7IrOcOi3gvyc2rgj/BgTIhc/NF29/NC+y3C/PhBl0R50g==
X-Gm-Gg: AZFdTZfkd9H5B1Dln7zkfo3rqUxElV/OTTvY1sobq8aGYlqmaWZW3ZV48JitviAG/S3
	aYCD5FJeol5AukX9dMtgoA1N1ugu+C4y55cExGiVyy2JGxTCqiA0l8c/m56+MRaHhbnoOds0dq1
	SOHrdtzWOBQuEGDfUrU+5V7hZDs9EPH/1PXqG1agqrIljfpwUYTcF20QsZJMD324XPC5XMyqu5N
	vklx1wibcesky9a/HtgsNxaKJSMqX7gv2fSAcKnHEQCAG5ZM5A0/e1gCoRsKHUlLcIU/rWWDru7
	Nr9t+WQ/Y2QoXRvXxGn9zVBSi0tbNbA1mqP/nPujRCJMCgZvrRmVCJ6yBi0JlHAwQvTpZHmGRIO
	ZXDT+ShI5/vwg0LCxBjLo9QJdPhHZPtMR6zQBeTC6Rbw+f3RH2er2cZWLBGTjSjNsNoYD1cYrDr
	c25AD16l4sE6h9/yEhZIncVm7SyJIjVdqAHj6hBp77bTy+t+8HqhCzbRGvXWnNiNY0m7en8aTuR
	l3ms9VSONoVe2FSaAb9FI4iNketgnvJ4xMnmzAvBDVONLqn9XIDYb7l3EcwaAkEH5FoVS87mKyT
	vxck43qXB6mJRGkBWhNc1Lari9269HOSZ9sRut6gH3YIrk3Nf2H9wZ/mg9KUb7SskssCUskrmJi
	4E7rKjpolNfs5KrNwhV64ydTwBINi3zY=
X-Received: by 2002:a17:903:3504:b0:2f7:6729:f4a9 with SMTP id d9443c01a7336-2f767eecc0emr6533505ad.10.1798089045645;
        Wed, 23 Dec 2026 21:10:45 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm103573775ad.46.2026.12.23.21.10.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:10:44 -0800 (PST)
Date: Wed, 23 Dec 2026 21:10:41 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 4/4] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261224051033.GA2545543.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-5-almasrymina@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223002159.724622-5-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:59 +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").

Can you also say what the bug was? Without commit f920bde87fe6 ("vfio/pci:
pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()") the write never
completes, because the task keeps taking the same page fault, and this test
fails by timeout. That will help anyone who sees the timeout later.

> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Please also mention that one run covers only one mapping size. The test
only accesses offset 0, so on x86 a BAR of 1G or more exercises the PUD path
and a smaller one the PMD path.

> +static void zap_bar_mappings(struct vfio_pci_device *device)
> +{
> +	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
> +	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
> +}

It isn't obvious that toggling PCI_COMMAND_MEMORY zaps the BAR mappings. Can
you add a comment, e.g.:

/* Disabling memory decode zaps the BAR mappings, so the next access faults. */

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
Tested-by: Vipin Sharma <vipinsh@google.com>
