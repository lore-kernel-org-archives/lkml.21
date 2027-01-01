Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782956;
	b=MAJ/0GR7uMAEnzGmJBXRCOfGi1ymnXXiDdGr1v2oSi8a3AItKmjO0Q6CUarfdtO4dDSL
	 kDXxFDTJuebm4zui5Og3BUzGWVaj3LOyOCYz0Nm9h29AgoP3+pNlYFk8WyE4WVZRqJpYj
	 BYuCuzC6eNeliCoaR1Be/MdOp87zbrPZroKT8jxFNKI6dOdgvhvYhlvpQK82iPJ79dZlF
	 9/nM7yN6JmVtBKG4WBGoYjJ8fIgm2jRuNnasWOkabbP+QliCAHE6IZpck7mB7ycctQsmv
	 fEYREp2z4TqbNq3o/BxOwAo8K+TdjrVXdKU+1IUnwp9zeTkHvwk8UycIJKQWJgyYngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=nYSdLDTDMN/lVLLGTafn6+QfRN6Yf/kuJIVi3QvOBZ2Hu6HCFNN/MN305XoBP4kiJOsP
	 Of0GoFKVqGHvm+ly5MFTxSFIqwzX0TZWOA4RFsjFG3i9iDU/JPXE3C3VzE9TF2HBV/X9m
	 er3Gee/O7/Q17uWI9ktouJdL+TfhJr/IjeFh9QXoIF0kUQxg8dmr3nf8L2XADLKBgZaOk
	 W/7vQ4ivVNcVvvDlxDbCM692inbGObDRtFtxbi4o6MzR7goTq5v2D4PV/HCehNJizVHSI
	 2lphrNo4vX2wDnlr6pODsK7o0CNBC66Rcd5/xgpBDiAlabldf2wAaPu4XNHcRl4OkYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC8B606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC8B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so13441695e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=vHrn3rIijTsA7Co4V8B1iGk4StveBCqYtDGaodRxlTblRAsOM/Zg+QVk/4ozucgwNT
         W/ol43bGLKf2VO2e21V19SAbo3ghm8FT2eB9E54rCAcQY8Gk9WiZjhvEIyZtp3HCmElK
         ZU3D/Llsng0KwwkVMouRAhZZfbvj1VFDk380o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=fOoMGs4di7QEBUHqSx3jdlWBCDR/eYU/R48byiI14oRC90EBpSdBzSLtqJI4nsKd3c
         iObZZQTI/yDiuVNILtAdwGT0c6Q1/NunfirA1512oSHTqtwHf7kRd7FomcflFDCze+Pl
         EVPEk5Gc+YY9N6/iWiCs+WkZZTW1RT7UUSnGtH+CwPoUgaqmaJXFI4bUHd9w97dmqJAM
         G5CZQUQHxvzvX3y5PQTlciH61877KJiAuQH/AT9Z8qgQSAksGZjzS4t+5/f5JCGP/sJu
         zO0HlXzWc6//dswqVuP9eRDx+jVqH1c3wBzUA3WXTQVC5p4BRC4aMzDfFnI/lJfGctTq
         uO3g==
X-Forwarded-Encrypted: i=1; AL+hErG019s+zEoRk1+KwN7ufSL8tf8B/7PvUfaqUh1pKZssGZxZX5Hzmm7IYCjcGBqnIlkZkHGVR5XEK7Av3yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn18O4ZKlUvZoyIgoBk9+GUgfPfn1/OeOes+cQ6NxukZ5vyis/
	RghjRWRVbjlQQKG9A2OaX3WvA/8CFZoVumNJK7cRWDk8w7XeC4yUxCB/KA9+A7A6/Qk=
X-Gm-Gg: AZFdTZf7sMHq4Ms/Y1ka1IQSxkRRwYf1kxpoqDFM6IZy4wA1F4jNatXTl7/GxEASxyD
	ClijXaMIZ+8w1KpTNHiLs1Y4Z3PHV8JfLD+kKk6HTzFVraFcY6YJWGVjwq3wgqhjVkBWOL+Af8z
	zRjde8IGFjrUP2GXEBc2/ZzujDiFfbjaC75Fas0rV5C8zF9TXk2pNycrZieszAtEHq3k+m2LhXS
	Va/DLwIeiVMYRTIpApgbAfkR/rnEEsaeqte9mbWKiNUw5u6a4N84CI9wjajmdT0YU4az25ldEV7
	WJ8UfOqRn52HhF+t7RPll25mcP4hRMteu3noQHHRt9apM7dwMHr+4kSKPw9ovVKygIgzG6lPfis
	m5I10SkKGCTfkhidvnj5m9lz2zrTLsJpR8cj+5LkQUENqIL33SmFoHFc8jd0u4X8yCQkHlxTN/P
	wW2vmTdmnTvObbGdD6O6a36SD2n7SvBMIn3kQ0Uj1Z0hhKgY48+JVrlXHuXHSqpj9xivy7VyFaB
	Csh/UOEMkQtljCZCEU6fv7mGUad7jWtN7CxssWjZvt6NrOY0yw0CYdAgfk8d9vdvsRO48s6lkBU
	ttBWAdXfwRWWUl5nsEcFkFS0tcdD+ksNoYOPOXgObggb49ckuwZ6C+mvlTR/M2j7V0J3evOm9ly
	9rtSWfDPCO35n3WB8/jvpkw5jn3ZSLZM35NalEDAoemy5Mv5GDeEmFMKvlvKmoJ2NwZXD8ALsi6
	H4Y8IxPuWzhpOgSPSnjBho/5bbK/BvcF39YWs7CdrC6RJHfGtZ2T28LtfNBM2twZEjpiTd4ZmOD
	QgfPmoCXDvi+DnWCfeTtRwleyOtGqIp
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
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
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris
