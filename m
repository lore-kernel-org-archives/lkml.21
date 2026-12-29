Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561233;
	b=dDHUmECQ/2sdEdI0XcVBZgUOUnvvzVcRXk7mpRKYSAumAB5sl+jycsuhIrUVc4PLre+P
	 LmwUZJSdvovf5GqG5/c1PmH1ih6vVbvNKbfZPDZRYWwURvjsJTuQLKL0FwAgpQs1vTJ/y
	 RyXkjWXTl8EpPg0j/YEC5cg8h8J5xZSqsdrPv/eV36vdVR0I6Mw4Sk6W6O7pCcHTx+0+q
	 fh5e+PxVNtm0OTKI1cLTQgZIVpTDrqz470CULMB5nrcIz2p5THarMJ2HYu0GrDmW4lWvP
	 3ugsupygY4HE+/uJgJpcfOPWnCLrROWKEoMEaSiWtuIww6NnoIyks+MlBf9o1cDvP7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=QEbcxR/IoLfYIyfMaC2d8VjGq7opfRTfG45GI0pjAUSnQ9dPv9S/QzpFZt4sAAtlddTC
	 PQwSR/EbF7K8CFrzlkoGIxQL4BY5KHu4GDjpZah0G57+BLbF26en/Ep68jtLjP4Fv2SNu
	 5x5vmD8xuf4AFLY8S7cl2G2fVcTiEgznATs/OK+j28pPEzT+p2aK/rpzmFQDgZoEONG9M
	 by1s5b95I0yBNbarq5yoJ/FI8C+fhwfObfRxnI32czz6jZrBguQTKIMtlGQo5JIiBUdxB
	 jc7UCpOcm+VyJ1rzJ8nbP4eJaZEOlOYOL0ULONGKZe1obl+Wg2j/3VvbrXYn2/xKlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39CF606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B39CF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5068178f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=ayAYh1go1p7Tki30NWlFUgZwRjA/mL335aIHpYpXCX5Z2ScsGqnrDdzryzpJl5m93k
         5g88RTmM3cdMjxDMcvUieq2jcGk81fVpsl5srLxzmMdw/X3+ByQj63F2WOD/NrInAEmu
         HFknIOfZYamZ4kn6b8Vge+S2Yiy3F46qkH9P8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=kBxq0aMvzoAFusFlbOmrpsb47ODqkhxZ13rerh1Ji7WY5JJwkHrzaSQmouss1s9vZk
         UXSyMcm5hEZKEECvHPMwJCwfiLZoOyXhMYSFS+sg9nMQy3PPvamslGP2zZSY5DFsMm4a
         47hlwuky+GWxMIaDREWfoz4MbwerIuofcO+Tdj+vVQDALBKz9zXcrGejOjWyeqEZKI5u
         MKXq4a+pw1FCnH0XhyKIU83d/c51n/cgjCZVqvJt+PmVXQOe57hZOuzGHkzuOtQA3vkW
         WezZSTpr9lcWZI6PLjwYhRtsIVsE0z7BZ8pfHnVu0voqq7Y4sObx1yu5+D5PKNjl+fpu
         C/bg==
X-Forwarded-Encrypted: i=1; AL+hErEOuXIzGhSwiIU0FQY0dDsKpROXa0dzkynXhJbVCobgwoAZs6TU/6fjI1DJf/rBmfup2DiF0Wg9Sr+wBvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwEOe5DQbzrh9AIDh75mIR8XtjKhaZHQQnDxkuqsN4a0hO1Ys
	QGCCkXD19+n6S7NHdqznKujSCFBaN+cX8R/WIuzkyMITgHgMZh7uz8yNXvb8oXpK2ks=
X-Gm-Gg: AZFdTZcBRbK17YHX7cTAimODg9OqGpzsymP1TpvcnRqT0tRSWqXqiHYY3Zv5qK3n2Cp
	XqzXz5WwOaIfcMme6EH2Uu7dFZv2j+39uIZE4BLEqOyZKbk9ZthQtc1nj2MnrSrUFeMHTd260bg
	1yDAi87naludUEVzq3UgM1WJu9CysP3MALNuCAx43+7+A9LOS6qAxbm00PjMjSqTJ0P6MeS5eGV
	hFxHnrNPGK+EsUBNqMwSPI64Fa+vFcyx0Y54A5K6is3OQaYV1cQWtxV8hCCQUjID3WkZcgegEwY
	ei9gm1Ia9GvnOm8BGpJZ7WD5DYhwK6m1BJX7Vy1Nb0ejkKlb3EZxWHAscZ/tk6W0MjoCpq5v9Mv
	jWmlcO0MBtOKSMJwLs5MHyVBbU4zOcs8d/0E8UGw0p95guqt39hvJ1LUKokUMA4rnFSVBYyD7Hy
	9eBQ/uggWZ6A7dPKVw2ebyGbIC4g3RxgA+ijvT4JewHlMj15PUE57jfiTr5THVS0ldGtjJmUEEM
	Faze4rH9lLx6ISCV0dP5qxoBSEqHwNygIjHVX+C0K5qSitWUKF60XcQNbVeEjxiVWE3hhc4w56O
	mN6YPru0EJwfGf/f+Q8z2ATygtceit3+edxXtTcCGKinM9U1g+xBRPCKNtGvx4OU+2OXjfdTXRo
	1/qn1VkNShTdsiounflyyeYkZBTbU8KyLynrGICcpfJXYTnRtm3+LIVoE20r4Q8IYdRngQGEdMQ
	CHgyk+/biWiUf/wyG7rDNO/6tVdlS+jgOeKl9qOq8Kh84Y47DbK0xN52wfh6B/kqFuzS4HyNh0z
	jZldTLo8rGMsQ==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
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
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.98.0

