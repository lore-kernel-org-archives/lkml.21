Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519777;
	b=LZeqKQ11D3QgzPEsTHJEQwWegopWgNWm+PH8rqEaTyB9QTcEx34TpAh2vluXKkO9Ef2/
	 UukyGFPMNxffQ3h2Xln9KSejOFVU0CS4XK5xrbaGOCeQ+PahG7d3FyQUruMwGdvgvJsSl
	 +VmXolSB0QBCAstJS6dZULJnvdxab8mJmlxzL1biY9O1TtDH8kdGIuOv0r60bRqjUUYZV
	 zMAyFCgrhAIQtjRGLZ1WGeKLp03fa/2wB9X+1JBl0a5eYMC0WM2eMIf65Z4hTIksRuae3
	 nj3+VnIbEqju/S4SJlkfvtN+3U9w7+Urt6o1GFZ2/Wd1DInSzqBBgrmk5K8LVJU+DQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519777;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	b=icKk/WtQd7bTnNWZx+KR3nh0EIWCefOyngK0SmGRRBtlEDw3J1G9Us3T6jAAt39l+Htb
	 LNOsEnR3CW7N/Sm6hZVIgSKGrIXfQFUw2trXGcWn1BdDZ+8VcL7hP+t2D0KMseJ1XTNKd
	 5QCRVbF8MLbxa7DtoDlRSEqykbDnBG9dGVd6RxvvgTgnL85q2LEMRaT4t4dQjI767RSDY
	 GyDP/8QG6xjaIhqiBOxU+IiFhfVkjKv249zng/IDCGO2SR66Zbs3W7RHjyXEdLqgGO1cn
	 QvFqQjmyM/5B/RKC9z8H5m5uypOs0rsvImP7lOmPeRtYYdP+A+9ZSrcim1IhSBrpkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271C1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046421F0156F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519777;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OVywE5ccaeojjGlqS1uMb4FBNHHN+d3VhijiuxxOuyxIuL/hz3AugO3/FzcxFLIr6
	 BOgJ/vRGcYHy4QMu1tQfCZh9KcKE33qGHu1probcw8+vTCUZxmZYVbn+OlXiUUcbnY
	 1ZW/NHWlKSATqtX85JtWV2cFxN8o77S8B6TMSnvm+ysS2FyJu/ANCcDD3k7ha7Z9Ed
	 RM7rcyonjWCcy0Hxvnwq0iWwJwzt+IV9GTR//4A+NS+QDsH6ZW0vD5HPxYXGOq6epp
	 dltoMRdozn+xN0e9xiAhXWcmtHiC7C8SMpPGOgtPdB/qVZv8kIgJ7eAd7xe2Cx6k+E
	 nb2L1j68MDN3w==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1041623a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9KXrvQZC7idWDHRofKMdacLxA1dTgDukZBkENm/10SIOK7gduVVu/qttlewpVJcnzwEkrOiTRWhMg+LY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAaNSne4qOlxQErL7cbSgTKBm7E7j2qISTwgrzHlTnOeIgbEZD
	C9nqioWfudDhNBMNUTIDk84udzAWRt0dFuspthkLnLuij+nN41rkJjm40JWtdy91ET2KUy6PINP
	/s06k+yDm59neTznGimmAqKgdXSjtsQ==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com> w=
rote:
>
> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> range in setup_data.
>
> The /chosen binding in dt-schema documents "linux,kho-scratch", and
> no released kernel writes "linux,kho-bootmem". Restore the old name in
> both places, with a comment so that the name is not changed again. The
> rest of the rename stays.
>
> Tested on QEMU arm64 (virt) with the liveupdate selftest
> luo_kexec_simple: with this patch the preserved session is retrieved
> after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> direction retrieves it.
>
> The fault was found with a cross-version live update test harness
> written for an ongoing study. The harness, this patch and its
> changelog were prepared with an AI coding assistant (Claude Code,
> Anthropic) and reviewed by the submitter.

The incompatibility was discussed during review of the rename and it
was a conscious decision that compatibility was not needed. Are you
saying that was wrong and there's real users in production?

Rob
