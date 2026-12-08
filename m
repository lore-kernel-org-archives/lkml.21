Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759124;
	b=H0ZAi4KGGJFjy/sGKIooJXgb1dWRreFj5Va8rvZQc/HUy1ZbA3WcTenCt1hmY4uPQDMk
	 39w+lNfBNNmkpP0/kOXhD0XU14RZYZ7vDeoyl7PlBGDm4oKZoXls7xzXjHeC4fC013O1P
	 fU1uLHELQC0BeHvZWzL9fGfGZycglD3HtCDFHjk2WR1o3ZcHpaOadnNyFFBXg1UXFBUyK
	 W7q54f6GonuKegjqUW7odL1nq40wIBbVRSlSqEXm6lGRavVAVDzc7VFz0uEMnAm/XhOCH
	 JUpazKm+wGsVXSHUAQNA9tx81O0FRZ8ftDf0hZ9l+RQOb7jxTEzznn3mZX7MHg2RvIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
	b=vzPJG/h2IkSRh7NE52W8f7QUEgrbLDWt2/3A7Pa5o4BMj+qPHqe3DmkeTjq0mAPmCEDQ
	 pKuR0NPjzH6QMKuAaCT6DD4EE9JqDUMWu+knqjR1RxNaWHhJoKDg6mMa+cel36Du4V4PH
	 AuPRuQM0pSqLenaN9R8A1fadTToIayYPUqIXE8vVE2sdwajZ2JDWk13Sm6XbsfF85z1EC
	 P0gnmiVlK7VpfCFsxq7FhO+oCrkogK21gr3k/TYLXQ9s+TRLMYltInYYRXrJbufx4BrT3
	 ycvlmW7Tx3jrxFr9fXVamZAVRcwhVZQnTHMifT/LCQFK4srec4DBZ0vt7Ax5zxRWc9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=easxmOxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AB2606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=easxmOxP
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71bf012f440so120842eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:45:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759123; cv=none;
        d=google.com; s=arc-20260327;
        b=sjsK7xbYNO/nP7q5mKLoxX72My4nSK2iGweJvrtw4P9/8V5RlBIWILCHvVJDJMepxe
         Ww4hJU/85GKRiYxAA7aNQ5tewZ1im3Za3jZbv6RMA/qYCMstw2IVC4PO2DkmpfZqDZkY
         NTDxUjGM2MWsfaOOGaZTDqThqGkppNApwE5YZyyhoI/NRq0gxoA/G1lVYIj3vmaMF7Gw
         QiflHclsy6A1oKXOh4vPv8nAHCllZIpsv8BAfJcBbrB4y5qMa64kerKJcC7JkKM2BbEs
         VYZrZDt1M1cbxAop47+u91IedfbwzgOKnCcSn0kBKikb5zY3+ibJb2y16SAkbabt7tyZ
         G5Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        fh=6bOtlLKPGRwu7s0g8OAqDZvTRsWKtHhMb/7JOGlvl1w=;
        b=A7I6Se+x7RrezfG7clMvemFyGnLxUhQj5Xbiu71+3GLqy9IdHV8APL8lvRf/lp8OMU
         Lb99RAGautaaSipMqrRLfmel3J6dZpx1/M9f+FHdYYbzMXoovFF8oIoBmiPPVU6aVv2l
         dgdS6yWNKdkUFfGGZDMPZQLLzyFAhB1CDbHtFs2Gq2iCex69BbzRlpHwmSXnrp3FJWoS
         z6bEjgz1nLXEZ0Lb/JJs1D8nleU+jUT27AEgM9jtjwHpZK9mlzHBe6TFhH8DZgYAjQIP
         r29LZD78OyRauylMhuVAIymfCVqF6KJWykgyE5ehElfnICsdtmlk9bl3Ygd/oPUkLttM
         oHpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759123; x=1797363923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=easxmOxPDp5oPyn25QywUAFBCPswzhlvH9lFtfwRVIQKx0h2B4cR1poUJfyQAJkKRI
         Se9c08titGSc4MnhB9AT2pJqsfrhOXPTMeiqVgPcdHvgiC3ZjgSEEtZqRqOk1BNy81rX
         VfdnQXwtXXF4wv5chY6D/iTDYy1Gvh0gorq5AjfcgAOsg0EWMQe/KBYAUFOGjRuBhsIJ
         jzcX/CWRU6JZVnlhd3tE6/KyORNc86JUsYSjjsHDdHAfmKkBiAT1MeVsSPjJQEkV7HV+
         4qMuOciT18pJdoUw/ZjU8/BZfWFRZQJQEahStTMiEt75u145RZQwYWbJQ6kSrVAMkOVb
         6T+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759123; x=1797363923;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=FAZFV7I1yQdVs92SM6dAsmvZIVQS5ZC+m5U+jdtsEEjOjOICbVS86Wx9GdAZf4q6Or
         KB4YKIjhu0gVCuwwgP721HfjcnY3Gydvual30Kv0FgSRaPjhvmG3LVsO4E68bkwXxyVX
         vejIpcDkWcodJ7K88vIWcVmHvIdk/l9Ukt50hLgsk1PQxe+DEBgjIK+JADgdeGaVkdlE
         1p+McRrvcIwOcAdJMhyr95PghtbMo0KKBTj23QXMETDVrMR44/Q3AvxW6xTLRep7RelC
         HwtqrNDbDZ3VjJnJsnsTgsGmH29Wz0jigjmAI6OVYZuyi1emhzsgsvdMN3LMW6CxkC4m
         lCrA==
X-Forwarded-Encrypted: i=1; AL+hErHkszxawt05wp4zqX8Ain/Y8LyuCOJvCPzoD3D+2biP8r3aoNWf1+qmpJ8S93/1r6fnBYyKDYeh2KYCLSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w6W9ZH1TKhXuwl4RDL8pXAk3yx3XCLNhh9xRn3USPYdk8WtBv
	ijAg2SQt97xtZ1Fub6DtSnuUyEqy8F5RoFfMyvZWt/9xKTs7vKmB/Y+uPytZk724HlyfAk1zlOi
	FnikuuNAU5VfRnsQdYVYrRM+qRawRAx2O36UL
X-Gm-Gg: AZFdTZc+rZtQmO1ruGmB4AmTvsikNc0yP+Q/c5mtG23e8P6sberNHAAQODRu7h2slQE
	CSv3kkPJ0u1bgmUYdEj4kTXQb/yr6M8ne4QyK9m969BMTFBdVXKNvsjl25e4izy8gX/ulO8yI5O
	ply3PM0WGIrsi5Tl/8XVXcp1kybrXF4AvjOKAWxsIFUhnsdZ35PxcQikdC0RhzbFm+qWb7zEakl
	Z04vfAG2OhkQ+EemdcxEc9POq5G6JrI4Iq5aN9F+nvhF+9X5UaIri1mI+3L/yLg9TKFV4fvbZ9R
	Rtji8oOarqnPlWdLYtYI+AWl8JD3ainv7HYje2K3iRR2nxb2vq5iIT9PMDBOqb6pSsUt2wEb6vb
	EDlhn0SAk3wg/dRGyumP/f2tPemX2yKpOxfmx3eJSGER+CeDQnO867xnTBVrma/9dZ2agf0BXYs
	/YMR7h1pQAwPrOF6E=
X-Received: by 2002:a05:6820:1c89:b0:71b:123b:9ac8 with SMTP id
 006d021491bc7-71c29c977fcmr452038eaf.84.1796759123469; Tue, 08 Dec 2026
 11:45:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:45:23 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Tue, 8 Dec 2026 11:45:23 -0800
X-Gm-Features: Aa3M54obobvlu_SbGWvaM6X10LrAnpC7cP_K-GbPMw4VjBla6s_B3EPOlMvpcyU
Message-ID: <CAFsHQ-ZDK_kK7WFdNdSHO+FqM9LnfejKNHJ70rmV2JGodkGVhw@mail.gmail.com>
Subject: Re: [PATCH 5/7] selftests/riscv: keep building and installing after a
 subdirectory fails
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Mark Brown <broonie@kernel.org>, =?UTF-8?Q?Ricardo_B=2E_Marli=C3=A8re?= <rbm@suse.com>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sasha,

Codex tested this patch on v7.4-rc5 (fe6ff8d5d675) with riscv64 GCC
14.3.0 and GNU Make 4.4.1. With a deliberate #error in hwprobe.c and
fresh output directories, the patched default build and install kept
mm in both subdirectory orders. With FORCE_TARGETS=1, both targets
returned 2 in either order. The clean controls built and installed both
suites.

One detail showed up in the default partial install. With
RISCV_SUBTARGETS="hwprobe mm", the install directory contained
run_mmap.sh, mmap_default and mmap_bottomup. kselftest-list.txt also
listed riscv:hwprobe, riscv:cbo and riscv:which-cpus. Selecting
`./run_kselftest.sh -t riscv:hwprobe` reported "file hwprobe is
missing!" and exited 1. The unpatched tree already listed the missing
binaries when hwprobe came first.

With the patch, KSFT_BUILD_REPORT recorded both of these rows, in order
(tab-separated in the file):

    install  riscv/hwprobe  2
    install  riscv/hwprobe  0

The second row comes from emit_tests, which successfully prints the
names even though the binaries are absent. Could emit_tests limit the
list to installed tests and keep that step's status distinct from the
install result?

Thanks,
Christian

Link: https://lore.kernel.org/r/20261014200115.1363363-6-sashal@kernel.org
