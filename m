Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751498;
	b=4ydVjv0gxbsyUFY/Ab/baabFRV3GiFxrKf6N95DbWY8ayEI6PcU/MuTPF5Fnqsjaffz/
	 2jgWLVKoGCuy6e1q1QvGRyBOHqFbnVZnvePm7ONNoHA2MezpHA4x1DFm1OfAawkersjkX
	 FQef1aaIuNEWrQD05OKqIdMEGKp5MlSCtDVjKQ1KQuG9XxEM0JHrUzPX8mxVTdL/gLuEO
	 +4MTqOMIHBh+YPamJHzIn8bwlMTi5oBoFdfkyz6n6JZ9nf0pAkeBQhJhXICXOHUuHwpT+
	 DB3cozlHH+WsrWe5duHb8BFCTVzcIKZYCd1/ufNHd0mw8ubArnpyKYm7B/JLnTL7APg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
	b=tmB2fjU3VW21OpymLguuIZkU49t/jkFbD9oW8EMfw10GaSEV5ZJtr1ZNbfgcFbFhY3u/
	 Db8N7IdXUKROOpxTSDiVDWPW0ouV84/1gHyfJ9DzPT7jHXne/Hsu5EeRuPS2S7Z09jmGa
	 R/RRR7JCVLzLxJVuzuPo7hkWeIABwqIgXL+QbSNax+KwyAR4ldLRyjhXXmNs68naRb+wh
	 yOHjPur+AjgWFck8N0LgaPlFJH62KeuRVArMJbr0rMsmIoBM04ZJDjFJ8Z4PHvLRu+Tf3
	 YxbjS/fLeqTINR51Eu+IzAg6UJNmunD4PfE3iOSld2u4Dz0Okr8FCWlm5Tg01TpNCcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VvhAi/B3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93219606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvhAi/B3
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681dfbb1225so354423d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:24:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751497; cv=none;
        d=google.com; s=arc-20260327;
        b=V1/44UBVCsiuuFEgcMZ0WmX+BnDWfSTaRUYWhXjkzaeuF+N3Uyjn14knePIl7swCWW
         H6CdiUXHW7+HWvPNQ54IT71SlR8wyudMT8/Sa0ceZmdZq4ZVdKavCwFY0SpclyfsfLLp
         jAJhclUdmM1AgispWgdgVnrYpX6RbUvjgZ3fji87MW7fU7xNWCt/pGCYFBY1djoQQ0ys
         QhC/EO2A/+iydabLKom3UiIiuNJVFlk2is6ArMccb633g/ZweD0H5LRZzUAqTKzEPg2o
         3sM2AU5at0cs0KTNhz9maUPUjTcHph0PxD8qXh/JDNT46/vdMLkr4VXClaZ1/1vZ1IP2
         BNoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        fh=9S/dF5Kurp2QifcrIySzogCvKNpGYUizYhk+KGoGJJ8=;
        b=aJ1pnXQ5Tk+wKrC7KnuO2sT/K0o8DwuR1ghzpu9NZQn3Cgu1e4tsE2k9qZKFTjgPqM
         Y9v+44X4Xe5pE4W32NmTsR26JF6ybdHJ6p8imi6HB7nab65ccPqnzFfsdIGta2PS3ICW
         4FSrf2m4Hob8hr3OQF/jO7k0xWPRMOpPjbGinqEJ0ebNPxk6ruXbkU9Tg2JiN2IFxsBs
         zHYf85y+JY15+7FscOYdHiNB3vidIALm9Ik7T4aB5ukQd/Ab9hFo1quz54lvf+QqxOFx
         np6Qyw+nnaxbue40ng2bahRET66o5MURGpOXTWn+EzlfBLY7pXVzTUQyXJM4hNaAqBHf
         wQyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751497; x=1798356297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=VvhAi/B3+8VkHKZyO4UrHzos0hEteEgYv84PKeXPMYrGdBttN60baTci49bBdxfWKQ
         g2sPG7IlFEyEsc4h0fCdRvkOXgNvb6aM3TpXwjDdg25T+iyOu1lBqy2920VGdQ0grTS3
         1aYl8kBuTY8D+NUB0qiAu0gbsYVoEnRSeYXGYxWV8s4PjfBjyelilGkCXnkun1GsA6AE
         s1AhP7+fwb/PJv2Kn2raYEC3blrxWsnsm/uy70KtQFBgIu4rFrPenfEeEksjOKVaNhhd
         Bk8UFYMYxpHcE0/VkmEd8ZwrVG5RnScqzPOCd/0CtJY1xTnvi5rTyETCATLBxSkqpqJr
         fgYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751497; x=1798356297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=nQjX8Xy2GKembI9eyiAGmtF9dR0pOPiyQ2yTUR1cCN7nF1JIQJour2lEz9spGyAk24
         sWdVNUjG6hsYWtrRz1mx340SGB8gICPwW0r3sJVpGz+5qBuw2yUmxvhkeUuTnrvgs5On
         xdTIbLoKZWKQ6PlSDQ5b9qQnLXmusI2rptHucWY2zc7AOeICo4L3eEKe/jqqCsK6bU2x
         WsOE1xvoG73yWX7mK0Z8zxPd0fP51RWlKD7LoQGB3ebl+81xYEAmgPLJdZ4hRrO0zirN
         S5vlrPeV+FquLWcP2H5t8sSrgVYmgENn49puTECxXh9XobMFFEczq8M/GifbTJkrI/C/
         UZgw==
X-Forwarded-Encrypted: i=1; AL+hErHpQmDcWJ0gbqqE1IwNDineqh/L1ZzHhHlVp7SGVai1ZrwUZ+BlcrSTwKpuPE+jSKMVPHK7dnrN3GYmwkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2nUe7DMPnqSxsq3NqcAMVk91elIT3PhqFCvuWdh74ffn9zQGs
	I343g74wZ8EMx+A3gh1M4VLhBn9zFZMW5RPluyr67v/lFL8YCx5mmeKSBpfu+6dFjQxt73/55sy
	nbNft2KN9Yss6DHJ5HnGfDL+Gn20WR7U=
X-Gm-Gg: AZFdTZcSOf5B/iqD2JXncPoZGomXrq0V/+2BDifQMgOokv2NeL1Zipszu7kk67BVEG/
	TtxkPP5XeBETfRz/fUet3dNq0bA2UZWz0n5qPTezNyISrNE76Be5eNzdhHtrfC2V0JfNpmaRZ10
	Dym7poCQQmo5C6HyoikqGbY7Ofo4/qh4EPifYZvxqSjpU818oXbMxNDLg8nZwOy1MLRuAcuN23l
	gqOtTeichJ9gSfsuQ3QjaXX7WSXS+7cxhXnQY4RnLsCBgAIu9pzwVxmByHNqq1TU/nffqPITxOx
	D4fMF+ampqarcCx9e6HzcKZmbl4kinsPb7u4IKAgZVZ8eMdYqrEZ5skSRl43GWg25WrtaR0upXh
	lVy6/NHCVHs4Varjmlp/myHqjuGj/5jK2dtF44dWpwxaAFbvGQqnFAZ/hpb0WQtrmj5bgnSS9YQ
	nBik0a
X-Received: by 2002:a05:690c:7003:b0:8b8:f35e:d99e with SMTP id
 00721157ae682-8b8f35edb12mr5760497b3.46.1797751497676; Sat, 19 Dec 2026
 23:24:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082119.729292-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219082119.729292-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:46 +0800
X-Gm-Features: Aa3M54q5kl-pRw8LTCZF_iVMzXZmQTLXbum3DeUUuDAKrNIf91L21Sd4N6lQNKA
Message-ID: <CAAwbnpcXvj6ejsw7-VuUktHVwvLovQaY3Sbyb7boR7UStrBOyg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ISST: validate CLOS only when setting association
To: srinivas.pandruvada@linux.intel.com, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:21=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The CLOS field is output for get-association requests. Checking its
> incoming value rejects callers that leave the output field uninitialized.
> Restrict this validation to set requests.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clo=
s id")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c =
b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> --- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> +++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> @@ -762,7 +762,7 @@
>                 if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
>                         return -EFAULT;
>
> -               if (clos_assoc.clos > SST_MAX_CLOS)
> +               if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
>                         return -EINVAL;
>
>                 if (clos_assoc.socket_id >=3D topology_max_packages())
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
