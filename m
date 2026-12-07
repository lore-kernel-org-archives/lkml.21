Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675717;
	b=lWhen13XcH8+8pH5j2nmn1N9wTHAeVaf3FZBMTHgd/PK2P0IgjuG8A/ubs2ws9C8854Y
	 0yHz/kF3fhliKsj5PVC/FPpRqel1a0Uds1aBkNwbYURUnQAL9fFN/gfdqldym/1tJzkuz
	 v2eTiqku6WQ7o0OJQiMlDRWLNrxJATdu8OprhehCJv69QmlOZFxE6ujHPkntwMiGDW0XC
	 dv7+8nuQUMTtp/aUKg+AWJ4tew2ubYNt+cZRDqb65Afd+/IsRhr4jq4TquXhPh6vEUzFe
	 9VJ3/VljeXM3n/UnhliUuiK4+hsb1FqVcu/jYT4u6CNzA4aX6XaFjgqyEw9wsEb4lhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
	b=tSnsgmsW4O30u+xdcZp5PbeXLjGqiRr+FQgnHHTU1xaYSQDa/MOK+GUoXjpeTGpxenv5
	 /pn/2U7ZvbUmBOweuOmrVAdzSc/5uG/HfMWCSNt061MgGIA5dBCnAWVsjI11RgQrwZmqL
	 4tLrWldL/EkF4XrMVQ14c1eJNqhgYAZdrh2VwOAZbVozRmLiYjq0gZRSuiMCzzX1H8l8y
	 c0o6+W3P1pO3KBKC4Obcf153tpqMVGu8e0WrIUa5XGt6twXVr7ThBqA4JY1YTuZptkQxV
	 aT0mhde0CudEfcST9JW3ynDK0FnPhrfi0Nu1iaGhWizqxf3qlo/WhznBfSwCzn9MnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MYPdeWpO;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936CE606A6A8
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936CE606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MYPdeWpO
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67921b515a7so3570061d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675716; x=1797280516; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=MYPdeWpOYRsk7dHqeUOR4mXeSvDKzcKH/kaBT68nwynKO86DSPee3ftMksIxQEjedB
         XkwfTPpIGqMBNY4rJ5wcSH/yUMdtF17aP1wKQzCuoRunrW0AKgPDxNPwUJvQ/cXNr2bN
         Hr6c5exv6PKVo+fGZSPy0Plb0Iz5cXduczDM4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675716; x=1797280516;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=kzjE26z9Q6fKkAzN1h86tBvHDRbbbJdmE2KcYTcRESLXqCNM1oFpmqGq0wFij4JBqQ
         xCUsZA5ZKO00zdmr+9+cKWefdpkLSrZ8hhx/pzXoltkewhiCoV7LKjnFuwHQqJT9wuH0
         oJCA530mGM/n/apxwxOtyHReb+nKjxNcMg74J3IX3+3IynQ3AaJXlGFopnHFlTGQyreP
         Z8Oe9ys10ptC0wJ9iwGUSc2IwbsJzF1Um49WpFww0ulkK5So0hMhEiVNxdBj12q0Yxp1
         cD1AV/d0hL1PkDrsBnBr5cFCmxc9TL+hYAgPIozk27BJ5SwUjaIvmOQXw706+vD5GlGo
         90nA==
X-Forwarded-Encrypted: i=1; AL+hErEOuMwEvOFtCdEexNF5wKluqgPTqd2R8vcmy9XrxdJdGZOzBtoR2cQZwlgmnF/KxH1BhWL+g7RN2wLCVzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHet7m8OBg4ZvAPkmmS6KhxM2cr8Q82YnEue+1r17B2lCsi5YAm
	q2M/bKfjL54DHhf594Uj0M7mzEKYeqORkFgPotnqXSXNh7SESCdUwbM4Urj3hvEunK76DArVtV6
	vza6NW5bmKmNPif8=
X-Gm-Gg: AZFdTZcJdb7DDdWnWnMf2h0kgw/zb8K42Orch0Ji4xYHUCN0KcOzbigb/mkyaL5WEwv
	8/EB80mSfZcag2/0mw/tf1rS50qc8s3v3noTM7YRTExDyJL41cEmMY21c100FAx+iwe0ntotLH/
	BfmkgAVd6byaBtp4z66+pSZ4/+hqlluxhxd9OZ3rI3F22Ck6AiG4oVDEa/rIf28fmVgMnxWC+bY
	Bjf965jSwGLz7lF7aZvxau/i0ACNM8iheI2EpJhnybY8SyEYjJv5zDrfTBjVwLeQahq3fA8P7Ce
	HG/eO/l92JE8KQo549iIDx1EF37tRjLGwy2Jck+rBQ/NuzwmUEMTo1BLzRD2he4HgalO3YJa2/t
	inSb9ljImAlJvm9FUKApBtB+uWCVAP9BXp1VshvOigoyn7CvoIeq4XTRPaOjCMYFQOhJNuJUViI
	kvCv9zxGKh6M69E8tR7YOzZfNYYzvHKRMWlTDv4Yj1PzBrGNDLchmRX+Bnrbvj/6m7kapdH08Y2
	Xa2VIQjEYsjweFPjokXbYc5CJyKdBnWWvT7aN/7s90rxMDlzgt6/EjgXr38LelrAGokECmlb9W/
	F1bK4Kg45Oe9L7SajDgGw8z7kbQK/ubbmzpjMT4OyUdCqy2N8/z3X9R5XBIcxlUDomLme5iuiU6
	pq3kBVHjxPCG+bwDtDIcGQtGpfilrRgz5R310qC0ygj+psLfx8CbYZCrWwLmJCznyiKcJxjbBNh
	i/3ZClq86muG74oSI9POOrChp1cw029qjEYDYTqGzUeuBqVphglHOEKoPnq7ysvdMX1kvnIenPX
	xHyl7KCcx1Ecj82x1MdOlA=
X-Received: by 2002:a05:690e:80b:10b0:677:d419:8a27 with SMTP id 956f58d0204a3-67f6eca051amr3502168d50.51.1796675716590;
        Mon, 07 Dec 2026 12:35:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm5021755d50.12.2026.12.07.12.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:14 -0800
Message-ID: <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel offset as
 memory in use
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

When the offset in crashkernel=size@offset isn't aligned the way the
architecture requires, reserve_crashkernel_generic() can't reserve
anything. Rather unhelpfully, it then prints the following:

    crashkernel reservation failed - memory is in use.

But that is codswallop, the problem is that it's not aligned, not that
the memory is in use.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/crash_reserve.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index d3364242e3a9..817cfe6b7d93 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	if (crash_base) {
 		fixed_base = true;
 		align = CRASH_FIXED_BASE_ALIGN;
+		if (!IS_ALIGNED(crash_base, align)) {
+			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
+				crash_base, align);
+			return;
+		}
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
-- 
2.56.1

