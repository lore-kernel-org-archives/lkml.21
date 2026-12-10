Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945017;
	b=2U9WyQ8uPEXJdkRES5UXKOBoRkNX0sUxg3qekv7GXdPriADyUdcva3K+ubbp7wmCkj0j
	 cof7OYrBPKKQWy5+aTThyOlw7GwgqLk0nvwNYkJiGGZKDLdRaG6mdmKV9nuLT+tWIpW9S
	 h0bsf2pZJBIboD3PDQRrBfZ+z6gYOhEYfCu2+H3SlJzaZKGdDvFK1fvJ2qiOSfP+hIdge
	 gbuwlMNG1/hHMmXec5Zn08cpFlS0ao8tu6jiZVi5ITCPZgWDzrJOFkIZFEeSkDIyhLN5g
	 TJ3kBp/uxe5ermFhTatAeJdPzN7ro9TEGR7w80svJSbbgJZBdgGjyG4LEzLhEQC8Mdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
	b=pUX96A0klnEc6H0EUrpXPdxj/w9JbPETmhF65H16eNh3K4nEkgcYJzAOyTYQ33Awvx0r
	 ToL5d67CUPZB+QeJLf7mtOf9P+frca+iSKZEC119LdmOf09adxN5mTljeeJkzgRNGUo+P
	 1gGCT+bPrVHWGiqRCQrGN2Arj0CMtlMg3GU/dTGC+AXRZb+n+4cHEFFO9Sija+K9rpMbB
	 KrsJ2q5sUf7Z7BAyyv3/Ie9JPU6qHFq/qp7Np3/iCARZ0KcnP1CZaJzplb9wvwjpuL+7L
	 j72GZ//lnZwPo/ZY8Kypjzxxvcn1Qdv2Hla7LdwKlOgwNMTHe/n734vmtarFz7Iqvsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FCg4ZmZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1384606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1384606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FCg4ZmZ0
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so162547137.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796945016; cv=none;
        d=google.com; s=arc-20260327;
        b=PrIJdxV0cGEMJh8ZnFQcViuq7rSWCdosi5lrX8MW9XJpV6l8lO+SolQ5aZQNl1IgMI
         24N/n5Hzrm88x67mSQFV+vnMFmYCFSMgN8HrwzpjClNpMWuuh419i1Aj6nCgpSVG7GBh
         PjljzHvef1rwF1q9cfbqoCaF3eCcV22SDP2z3CNmlZ80NNgadvjXErpzAOugJAUREqYb
         RtdvB0rwzq6y+4xmTz3JKG2msdz3bmMCEPcVrPjueORZbrK+4oI+J74fpw+YqFDJ3v5t
         eiH/JPGh5KWTO/nVzjqmKHVGteCRoZ0A7pr3fSDX/PJFkbp7i/jHRuZcj/t5QUI0V89i
         G2uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        fh=EtCWlzAJFL6JW92BBDCH9HYVGxPzaGs7aaHtOMJHkQg=;
        b=X3lzZ4ZWYsVGfj92QBH0qjQ5av8+Ws/sLTw5siD1C/E6QcMMEl7MKnimRiJ/qZiU8R
         hGrYW/6BH82vquy5cwjVwzWcQkgSwxvfRgPo3DSJw4n2KoCp47zsrCbW9WFtYALKUgs9
         XyNA2W+7ZUdre5DxosHhBWyOIMR2sDUtYC+qDPOmXjcwMCG4dfzQFjlW+H+evcSKb6Hc
         /DxgdtC1+hueYqtkdyPMZv0iVUBo3DOeXiwOmJLQ2WB/uRz1dFZiPCOnnQzfcKBoeMLj
         eX7DRJqQ3QkNPNgrAd0h/42Ivobd+Q1ToL7yO+PqCHGOOQQEvjKAxpbEnTBuL6OReM/+
         JhAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796945016; x=1797549816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        b=FCg4ZmZ0umS2tNOa6ZerRnzp49b4X43KOL8r6iCXxCMbMXiZedcLli7ocEGLLNZcxV
         qMoGSskqFQsK7Uav/mEeuVQuHw87uk41i03ULKeGYORK/d/vFSjoB72RSAOFDBAElInZ
         OrEYawkfccdmYWhXgaNXazqeZXB5n/dSrCliwdVDPV8tWgwRoRGG5tIhjJdT0Fh1IkH8
         IpfQvBNMb5sGfqaYEfpQKpux8PyD5cK07Eb8cjpjMO2qZ8kZTKVCSfK5xRgeejmvUh0u
         lxK7nOSNE6hIs9PatHWEI0AVKc9tMJUE2eXzolhDyM6nktZ3ADJ7e+2HKds4xCZCVCVe
         gV6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945016; x=1797549816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        b=zq64WvZdHqVDxFLYJdNFdIsML10TQIObWEXqUyI7I8jyUdFMgZ7gZw/X9XOeCHXBsi
         NhGUHGw6UgM0QWSiKjjyHHa9sXgIHn2oWIhj8m9rrMJe3d/u0tmeaZAPFLEZgyxMLtRW
         inMp59TvPyk4qGTtCddyMEObL/9nHSEH4VbPZaMXcRqiStWP9ZPzDW7F6GK6e5ZLmL9S
         VLbeZIU40J8WYxCCrFKhcuQurIAYTyng2E9moQ+398HsFSI/6WJLuwzbnXxNbOCAfqNe
         rzq50DFuIxJCeTHYOjZwE1Ex7MkV4EzxMkIhNIGTbi/dD13xaMkZv+PWMs+DSQHe6Z2M
         s6Yw==
X-Forwarded-Encrypted: i=1; AL+hErE34CeQi0MNbTLlOS3hRtsaTwfYFYwo6erkc1WMcPr++0vqmozvoaERn0CPiROOLA4CIqcQJnMf+MKPkTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkUZzWz7ygCE5nbn+ukKrizQTdCEAuS9kP/UvtmCGFw3P2pd1i
	/7MDxmSPVNiqmM6bG/OYBTXMj4fTRWNZG8ZXSiWD0fLqG1+NgfubUlIxw43YzeZo3Y8+rpMRBTI
	Yu6+XL9myZobDDnt22AjeQFQ0nszdzhDl2Jrwdz3P
X-Gm-Gg: AZFdTZcPK5HxicQwue7Amamfoe6gLSwgniATZht/arXzMFuacYE5r5VFGIvsQKLRFtj
	u4gnH3vtx0He7WkvL0lpuU1tijIYO7y6ZODs/srViaIGvvOKipzBQiZVZOOvsmAfdECOMVMCIUk
	K3ZQvVud2lwKs+7PjwJmLfEyaZd0Rf5vvn22asUM7BqJoCl0fvtABdgJNTHxJl1PplZ9jR9sK1/
	cjWTDfV48W2VbarGUUdhRadKGQevVSQd0m1DmcpgbyOB8zrN4g1BGNByXm2I7gvfi/hsgYpUitb
	948PLKl+NVHbX5Sb9396B9KHOM3g6H8yndEIHM1FSavsOGBx5wT9my9uSiNT9ZnCVALC1TLT8+B
	aKUVZBteaOl7Bt7ayBstGBUsz2B3Q+fBMDfjbLEDB1txhRrLKxNOqtUCcJJCX4KQAHPKA0GqXfa
	CzWUUMLfLdFYCk
X-Received: by 2002:a05:6102:951:b0:7d2:7dcd:7c99 with SMTP id
 ada2fe7eead31-7db73067cd9mr693945137.7.1796945014986; Thu, 10 Dec 2026
 15:23:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209203906.800579-1-song@kernel.org> <20261209203906.800579-4-song@kernel.org>
In-Reply-To: <20261209203906.800579-4-song@kernel.org>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Thu, 10 Dec 2026 15:23:23 -0800
X-Gm-Features: Aa3M54pyCulNYQ0VF2W2FN8qvXUuL51bjuNwxwklypCZFUXjSzdIT19kssQlTwU
Message-ID: <CADBMgpzoLCG_A-DrT4A9Y2C24Z+VcCDOW_tGoN327fUDtBe02g@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] selftests/livepatch: Test functions with .cold parts
To: Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, mbenes@suse.cz, 
	pmladek@suse.com, joe.lawrence@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Song,

On Wed, Dec 9, 2026 at 12:39=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> Add tests for the stack check with functions split into a hot and a
> .cold part, as Clang does with CONFIG_AUTOFDO_CLANG=3Dy:
>
>  - A task sleeps in a call made from the .cold part of the function
>    being patched.  The patching transition must wait for it.
>
>  - A task sleeps in a call made from the .cold part of the new function,
>    in the livepatch module.  The unpatching transition must wait for it.
>
> Clang only splits functions when it has a profile, so the test modules
> rely on GCC, which on x86 moves the paths that call a __cold function
> into a .cold part.  The kernel's __cold is empty with GCC older than 14
> when CONFIG_FUNCTION_ALIGNMENT is set, which is always the case on
> x86_64.  So the tests need the modules to be built for x86_64 with GCC
> 14 or newer, and are skipped when the functions have no .cold part.

Is there a way we can still test .cold Clang with
-fbasic-block-sections=3Dlist=3D? With only the block (c 0) in the hot
cluster, we push the rest into a <func>.cold symbol that objtool
already tracks via func->cfunc. Since __noclone is empty on Clang,
test_klp_cold_func() would also need to be non-static.

Something like:

--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
@@ -0,0 +1,5 @@
+v1
+f test_klp_cold_func
+c 0
+f livepatch_test_klp_cold_func
+c 0
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -16,6 +16,12 @@ obj-m +=3D test_klp_atomic_replace.o \
  test_klp_state3.o \
  test_klp_syscall.o

+ifdef CONFIG_CC_IS_CLANG
+CFLAGS_COLD :=3D $(call
cc-option,-fbasic-block-sections=3Dlist=3D$(TESTMODS_DIR)/test_klp_cold.bb)
+CFLAGS_test_klp_cold_mod.o +=3D $(CFLAGS_COLD)
+CFLAGS_test_klp_cold_patch.o +=3D $(CFLAGS_COLD)
+endif
+
 # Ensure that KDIR exists, otherwise skip the compilation
 modules:
 ifneq ("$(wildcard $(KDIR))", "")
--- a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
@@ -42,8 +42,9 @@ static noinline __cold void test_klp_cold_wait(bool *bloc=
k,
  * test_klp_cold_func.constprop.0.  "return 1" keeps the call above from
  * becoming a tail call.
  */
-static noinline __noclone int test_klp_cold_func(bool *block,
- struct completion *started)
+int test_klp_cold_func(bool *block, struct completion *started);
+noinline __noclone int test_klp_cold_func(bool *block,
+  struct completion *started)
 {
  if (READ_ONCE(*block)) {
  test_klp_cold_wait(block, started);

Thanks,
Dylan
