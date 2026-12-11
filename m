Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014813;
	b=1u9+ULkUFbaPX1r3dGAd7WKlHV7uaEuNh5tchcHY32ZN4J6jKbYzxCXMzCQQHYyq6zW7
	 dA+ZzPj1d0QG0qyR8BTsIFl06c8/LvvhyIhEJ9Vxr8qGSfZAMze96gNT/GqIH1ffSjbPE
	 Zov4NS8E5+wDPapDk+ZqceCGkp1RTrj7GcMcqyuQUGnXTewVEb6TiRX3qSCowej7WNnh0
	 CQiB0eK8O5pgdV9rjF78MPVueGXJM9S59tR419nsFiRyHs8nyNGOtpxqR+nJ6S7oPQyhM
	 9UQdPJqNNb78ZLFzSvlV1LQQXILwLfnaB8d1dcAD+F/REIgGqgFG8DvdufbdjXStaFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
	b=LhGSexZUxR1pLqkS1eXThki96w3BqVA4vqW/bCyInE28HirRin8QEuetVBAyv0lnzRnE
	 /qYjF+SPquaY8payBrKgW7j2lhYzO3zHJg8uCiEz9pDSG1dnEgbNiwfHTBLVT6iyq79V1
	 YqNwZuOpqqqA0D7eQy1Bl6KC+AeDLZBKU4F4c7rw32yof8+UN6mKPPdlM64WNihBrWjVY
	 ukyrvSykKsgUgYlFytVvjhYtxOywuVeWjjKsiqYwR+gK7De78FZvH51yqfbYUZynqGrNm
	 0K3D02K7Y3od7ttwpl9Y0csWCoRlpMNDCnN/A7I1k3s3ckrZfIv7GotNBKxi/aLrobg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux8nH5Ad;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE26A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE26A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux8nH5Ad
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso12335567b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:46:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014812; cv=none;
        d=google.com; s=arc-20260327;
        b=Q6Zkvj3dxnSjlsRaxTF5Uc2vVLwa8B5gqRSrBsalsVuIgOnRi6jJXJMWeFPHpEsycl
         3593IQ/VxEnfssFBnEjYk9i0BOH6Ly/y4xIjQWfwCO8LEMq4jQART7+XCfigr46qTPih
         0oMtnHlZn2x3foW4U45VgxZU5zsMnQ6+90RiZ98HW1ceEcgqoUCpMb28YKioVCZUENiM
         bRPD57EHA7uFL3uz1qQAg47dd8aBLTcVBJwU3YnEWK2ZnFQHXta1dF9hLLuden6KqO9d
         eKX2BJ9ifnZgn2ahOFnDlGuvmrpuep5RFI4c2cAAWJzB0p3D/tQ70JJcMEUOoZ26/doc
         G/cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        fh=jOtrZs27TSgb3wyGB0JRmWe8wj3xfD7uCxuw4c1vLLg=;
        b=DEYbCuUvsUF3xHZ5KyMddGFfvW12ol25ZqXIIgkuFzyQ7nlAVLew7E0EwD1d0iw8Gm
         N7J2uT7mRYh/DGkCyfh4v1uKhwAmWgMoVjkUUuuskWi8SBJYQiDYub+D1qUkCxGDqxhe
         FV46/uFTD9DxrPQlFhUBfIqOST3JArxVtNGHivwicrvoNX0R5Na83254I2hWsDnq6NzA
         i6NfazEvWtD7uKsAAjyuMlF78WpmOAHBwiAcyKsQBWBpWTmN0xlmCBa6lR4HIHXtUnVK
         GDqLNUNjZbIrDATma8OoMt1a2x+n9IMC5W21ht/s+FIar1RyoS9cmPwfyhwP81vmNC6+
         kJFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014812; x=1797619612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        b=ux8nH5AdZ5B3H9dLOT0JYS4x76j6JzvUCAsTNEeA4ImZ1fU4l5RWOcYVFglMsvHIVV
         gJVVgcMLgcTRsLJej9AZwrx1e7bIZ9eteU5+ID4t5aU6H4TLrmw7qbVGaqkLFgkpuKee
         oTvRP0esJ+1kWrCjwos/RsJk79WFb+tGKao6/KjlUsM/DzPHZ93fx3GwZ3bA0puXOJID
         HbRW/YHnNNhxGR8YjHT4DRxKdYp9nsYH02npLaOhn79laZ3akqG0iyBCcAL1S/yJce6L
         K0PlEAV42i/lKXyssIPCRPWClUQu7ESPDglDWBvc1cEhGzMhwHb8dKykM4wNU35i9LD8
         leEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014812; x=1797619612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        b=y7jZJTlUifhakWsE14svIQnt1gLjemah90Pkl1Rf5BEhrsbGy/C1D0+TmpWUfwip+W
         En2vs1mx8TGhkTt8UXKV7ZYqRcYPAWqpCrsZlj3Hu2+P4R3nSnQJmcWdtjocOcbOh4z/
         D1aotFieGoK181nA3x9u5qw12FDXbrfgXni94NUbyVPpbPd69In6ydWRLlgPB2pEVvOf
         umU8V05AhutCj657wQM8v+yTA0nMGnSC0WK2SfI6P0zmhEdgPjUKA3LShRTNl/Mum8s5
         Eh/NupUAMERR1VXchOj7NIFfr1ZnrB0QZyu9fbUbrZ28BuSpbK3EGd4rjl7U7Ok1LtH6
         Y1IA==
X-Forwarded-Encrypted: i=1; AL+hErE/92uplwsNbhG4leM6T6KgJ4ruyL2yO67TCFZj4GMc+HyLSb9QC3UwLQiBMqsLKOUSJgigFm+FuXD0+7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwkqF2GLhQDQnjxL0JIE96JORGyude42CWvtrTZBLrgPAaxCiE
	ARF5GtvcQpiNrjm1WcBRbrzW1lzCZ8TMjK7LhJ3yFCH9ZC/dNYiRMWpuAt2G2EiMJeuap3o/px8
	ljLfOQ5rZ1XMgokhLUpiD0nEy1LNCnn4=
X-Gm-Gg: AZFdTZeJ1k/T4M64++i+BnEBY620qpmIacGxzfTLjqqYSm7eTHvkMjojPAgVL2psDsI
	lSQez/6q/MwgFT9/Dn5fNpUV/hK6k0rTWFfUQbgA1KNOuXV8BlswX/YSAz13k/2c8xjeS/v9siP
	JxU0CqxyP6ON+ZO2rBaV1EiQe675W4T/IzcICml1dl5LuEV/WtaODvXARv6mMR2jkfLUZV2tAxZ
	8KlDysL7Rj8xOxdpT3kQbJWiINxTMQAKN/dRCw0/THtu7juusIovXoKRwbj5MxioONCouUObPqa
	Y0QF2C8HHyL5CqfMmTKMS5RwvSH7TabrPAEKyyf0nNDVofwD4yCh4/OmxYjA9FxQmhgksAlPS3F
	kKdTClGPbhOQ9I2/84t7bWY7RRz9kNyzyf8wXB0Mj3f/c3wX62HRbYcuXsPcyoYWXon0y/HzVYR
	9rSkxMi7P92WOAjlNrrkdepuNomfwyI2hpbyw7yA+oSVw9NejkH5jhmmIQyMYEY3hyoKGGueyAY
	kWi3IJS
X-Received: by 2002:a05:690e:c87:b0:67d:eb6d:7445 with SMTP id
 956f58d0204a3-680501f2e94mr2041278d50.90.1797014811779; Fri, 11 Dec 2026
 10:46:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <y7v06k2ZzX85teLSny6awJkSgJCJ9BSXWXChAp-tH0uoNVWiZX_QgwfUDWSYVwNCuKSGVhjwWspDMqKGupT1VzTYJftzxgr2El0FuP56DDE=@proton.me>
In-Reply-To: <y7v06k2ZzX85teLSny6awJkSgJCJ9BSXWXChAp-tH0uoNVWiZX_QgwfUDWSYVwNCuKSGVhjwWspDMqKGupT1VzTYJftzxgr2El0FuP56DDE=@proton.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 13:46:41 -0500
X-Gm-Features: Aa3M54qiUQHVgvl-VeSrNDxGo6CmxN5gjhfFO2Jzr3duA_L_UYkZv3wIIx7Y8D8
Message-ID: <CAEjxPJ5P4yFDZF0VDcJ5TvHD+RugmHW_YW=i91zDuUVM_-3D1Q@mail.gmail.com>
Subject: Re: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
To: contectforbusiness@proton.me
Cc: "paul@paul-moore.com" <paul@paul-moore.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:18=E2=80=AFAM <contectforbusiness@proton.me> wro=
te:
>
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> policydb container on this path, and the policydb is
> embedded in that container, so all of those allocations are
> orphaned. Repeated malformed policy loads therefore leak
> kernel memory without bound, roughly 66 bytes per attempt
> for a single valid commons entry.
>
> Route all three failures to "bad" instead. This is safe at
> each site:
>
> * size_check(): symtab[i] has not been initialised yet for
>   this iteration; earlier tables are complete and
>   destroyable.
> * symtab_init(): hashtab_init() zeroes nel/size/htable
>   before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
>   on -ENOMEM, which hashtab_destroy() handles.
> * roles_init(): it frees its own key and role datum on
>   failure and inserts nothing on failure; symtab_init() has
>   already allocated the roles htable, which
>   policydb_destroy() then frees.
>
> In all three cases rtk and rtd are still NULL (initialised
> so at function entry and first allocated only after the
> loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
> "bad:" is already the error label used at the top of this
> function with a fully zeroed policydb, so destroying the
> partially built one here follows the existing design. This
> is the same class of load-error-path leak accepted for MLS
> range category bitmaps in range_read() in Dec 2026, except
> that here cleanup is already centralised in
> policydb_destroy(), so only the jump targets change.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
> 100 single-write loads of a crafted 65-byte policy (valid
> commons entry, then classes nel=3D0x10000000 failing
> size_check) each return -EINVAL; on the unpatched kernel
> kmemleak reports the leaked policydb allocations
> (common_read/str_read/hashtab_init + policydb_read stacks),
> with the fix there are no predicted-site hits and the
> -EINVAL result is preserved. checkpatch --strict: 0 errors.
> Harness: https://github.com/thisisforlearn/kproof
>
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

Your patch seems to have been corrupted; try sending it using git
send-email, and if that doesn't work from proton, try creating a gmail
account and using that instead.
