Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591781;
	b=XTNpWRDxRBLH5NPadIHOwLnBoRol/HP3dp7lvBLCCU2OclmExaKu3gs5Hi7klg/EK20S
	 jW1QeVbYEyHK+2W0xiGhv3F1F3WRe3xuG4YrqkH6Cqbh3snpAMVsKQ1byZFI7xFV4Ukz5
	 MHGbRN8wkKtbzofe0fOSyob+X4PIsn2UvSFH6gtt6NoOzdcotjmATpDixBk0UClmyLS+A
	 OowTRpwfdKhYw6RbvHLyb71VEjfZkvWMxeZ243nPBMv3p747QYgxzT++Dl3y0Fn+jOc/f
	 IlfHHF5va/vXV+2AhuDXhApA4VGnSvPG2FZd5tgsX+B0og2DbiNefRR3CUws9jNHkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591781;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sgOM4sjrn5Wz83XrnC01j9spdCLsPu2A5peAMopST8w=;
	b=j+Mtg8FFAQVXzZKxtRAOQzJ7tHg1KP7OgWr4jih+MlSWjwacM3H5KXwS6ICGH5RJSImI
	 V38QWgvIygtFL/SfuxgswmVWTaAdt93OjFeX/jLW7cFF9mE/VfsPorBVEOa8pOlOvqt+p
	 rxK4LVEVwkAGAHeTocts5Bbti/F9qsD7SkL7NwKgV8wMRHAbQ0fN95PdomEFCAwupDEys
	 1pzC609a68pO+jK9cW+/Jl/nnhHSDqUudls9lnvp/uqMBN0mzg+GOhP5rqdTZcRiajs+7
	 VbVhv+JD0MI/sMF6Y1SUJ7B9BBK0CMyYP/hvFffENBcJ3CXP4VE6sygCP+jeXslKHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UcXdMOJw;
	arc=none smtp.remote-ip=91.218.175.51
Received: from out-51.mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92109606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92109606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UcXdMOJw
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aCRkH4NMCGn7CuGQ0B/v2Ng1MOH0Rqbl0LHeMJX4o4o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798591778; v=1; x=1799196578;
 b=UcXdMOJwE3PuJ58tJJUEfVEPKes49LW7ce++IfhnG8x43CgYjiPHhWp/cUW4uRbJ/Vk9VNMU
 QuWNJwX2Wlv8zUrOcURqPl2GYAY4FZSZ8C83fHR6Mj6iLerRR5PGqrS5seMqXt/ugXkKhvS9rml
 Scdp67rQoh8bYlsqsR3kXTXc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id beb15adc066e534a;
	Wed, 30 Dec 2026 00:49:38 +0000
X-Mizu-Trace-ID: beb15adc066e534a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 00:49:39 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: petr.pavlu@suse.com
CC: akpm@linux-foundation.org, atomlin@atomlin.com, da.gomez@kernel.org,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mcgrof@kernel.org, samitolvanen@google.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_params=3A_Fix_a_module=5Fkobject_leak?=
 =?US-ASCII?Q?_when_lookup=5For=5Fcreate=5Fmodule=5Fkobject=28=29_fails?=
In-Reply-To: <20261229123803.622158-1-petr.pavlu@suse.com>
Message-ID: <470CFFFC-5CA7-422E-BA39-23CA12EC8017@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 29 December 2026 12:37:18 GMT, Petr Pavlu <petr.pavlu@suse.com> wrote:
>If lookup_or_create_module_kobject() fails to create a standalone
>module_kobject for a built-in module, it calls kobject_put() to release
>the
>allocated object, which eventually invokes module_kobj_release(). However,
>module_kobj_release() assumes that the object is embedded in a module
>struct. It only signals the module loader waiting in mod_kobject_put()
>that
>the module can now be freed. For a standalone module_kobject, the function
>does nothing and the object is leaked.
>
>Fix this by freeing the module_kobject in module_kobj_release() when it is
>a standalone object belonging to a built-in module.
>
>Fixes: 74c5b597e9c2 ("modules: better error messages when modules fail to load due to a sysfs problem.")

Cheers, 

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

I really need to catch up on my reviewing nowadays 

>Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
>---
> kernel/params.c | 7 +++++++
> 1 file changed, 7 insertions(+)
>
>diff --git a/kernel/params.c b/kernel/params.c
>index 8b25133fed24..49d825278252 100644
>--- a/kernel/params.c
>+++ b/kernel/params.c
>@@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
> {
> 	struct module_kobject *mk = to_module_kobject(kobj);
> 
>+	/*
>+	 * Loadable modules embed the module_kobject in struct module, so signal
>+	 * mod_kobject_put() that the module can now be freed. Built-in modules
>+	 * allocate it separately, so free it directly.
>+	 */
> 	if (mk->kobj_completion)
> 		complete(mk->kobj_completion);
>+	else
>+		kfree(mk);
> }
> 
> const struct kobj_type module_ktype = {
>
>base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
>

--- Thanks!
