Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671879;
	b=g7jISl70piVkxmfe3vyr6YNcgG5MF0qjtx99p7IaWsipN1IzELJQUexzlc1Iv5FNGjAj
	 Wg86Ys1mO3BoIkgTfHe2GDugDI+AbCWNgkDMdgNGcMZMkgakrFPQqQYrIRKUrPg5Gtnbm
	 32iFpS/LClHgCR8MoMxpX34fd/LT7WH5ZhXh4RTksDugl1di+KiTj4GObD3XbMiEa+0og
	 LXv4xKzEyDoePO4jxnI+c9cBnYALG8dHnaF5DtekSZsQD9u4LIfwn5rsMzbduYoi1o4P6
	 l2GEx0eA5O+Hl8zlF+xtylHA+ILyY3+gpv3HE0GiHwtyBO06p5FyHxJrcq9XwO/8DJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
	b=LbRT3F/VQdq+tmb1iZQJ47eXEJdxzaQPZeff3HxsPI19QwjqbtN2inSSEu4/2ts5NCHu
	 0FP0jPNmpOobZwnV/jTEBdij06WtLMPJqsX4t/oxARrGX8i/joZHZ16wS04lBRmdQzHJU
	 yglIY9D3iMbLHqPMRrB67/Aw9PaAmjpe/9z4HNIHEcYzZhqKREIHTT3lLB1a8wgIdh1AO
	 fGCaf/FN86+/LMntzIcoii8PsB+GupxmIStQifMwdEcYTnsmY69zlPuBcG0EmSbFrPeNN
	 /SzXcqDKYS3kCaWR7azzphT9DGbXuFQrkQeqL/S1DLlhUaxh4wKzqAlK52ZF2RbYf1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75799606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75799606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8e373b9e4so531317b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671878; cv=none;
        d=google.com; s=arc-20260327;
        b=AFmNdxOxUfrs00MjaLlaC3ILc3uIKdle6D4wUuChcX/oMoJSyGCa+4odsGr56D8xo7
         /kcPVcrh9vX0fZFmC0WZ3I1OWo7kvLizjXVuTSpiLUe5bg18WNBJmdF8yWXJTrEqN3UE
         2/jzOpqk3DA1zSwclKmfyaLGastAClWfNfw6hfuSPOdK6h396xYyt2pE4Og6UpqwW+xA
         a+HtdIjnh6vPOla6Jc5IV8dOEgF7Nyb0iPZDde+suWgBObnv11lcEaqFL0Hsa+yvFUv2
         UGOftqrbvOldn8WpWsvnzgKM3AwtgyfBBFatmVWJft8+hQTxlN2S6Tu+k0ZZadZrhvKs
         ReDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        fh=vWHT46F4QKObkjGXoUHbQ56raqqlbqxSgZ4lu3AxyBU=;
        b=fhG8Wx/NHJfe5jMwIJuPvaDI/ypR5IQ66KilXovhpoSnT2W4NRGl4akClZhNUm3cVz
         pv7OgmsVwrZPnTr5atwyFd1D8kCxnysOKX2wp2cCRHERj1naNSAhzUCv7ROTUs41KwLB
         rqSAJ9fABE3DoxqKisd5zZBwkEYSAoMZ87JSbFZNriI+5HVTzcoqRh0R7MKVo2F5P08K
         32wboGZ1Aw8zURfG87pj9J7tVW5d0z+GN7rCpsMUBsv33rlcGhmhnqZsyYyMu4zg5BDc
         L0ssHycexVqMF90NfW2/Uvl+nUesZnbcuxAYbQLSbzeESsjiqviPqqA3cFlE1a/2zyWL
         qT8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671878; x=1798276678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=RiKLt3sgX4yepAB5jxD1cRxzGkOFM6TT8UZ1uaC+hW+4mkmEooRPPHHyEBUN9hNolU
         z6znzvuM6sQJQhjMLn0lVyjwYGoVMOj0LSY/N6N3+SyAoGdCzo8NcQoKyty9bslEKZ/S
         G8ULmHYP6lIeoGGuY3Jlv4xuQzx00IW8cVJvpIkgmh9Z0ncF54/01Jm5UxhoIDFjNPkQ
         Vt4PX4vCMQlCjEk9it2+YWaxw//BsK0gJunISMjvq96XLEo6Jb5Ew8V4/4Xs5K5oUpJU
         L1ZABLT19UvRthp5FNtU20fgPkPAaJLuU+LJtX2FX/Z27+skH/nBf/CaGn5e/gp51EHl
         2K9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671878; x=1798276678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=lsgKNyVU/TpFylC2Osulk26A8AJ6FZuBIl+AcvYXCniuHR1EaaekI2qoXRXQePOC5R
         h5imB/eQ64ZvJZPQuu7bw3MRGFZif0MLGZZApvma8NHrffnj0QhkeS1g83h4SnryJZlG
         btHHmDwixK/VpN5UDIawku5Ty5dNSK+ILgFXoLE8UKCXjskH94bvZcYGdqCEKJHH73LG
         0QtLhhDih642BWg/g6hlmdcLq2oO4fcmiDtGSv13w1A9P+Wk6ap2p665HJsTFUXKuTsd
         kmxUPKeblsRP1dOHZwQZFbF3X8hBZ/EeVezuq1Yvlf6etsEaXqCcN9rxPJy2DxTB63fh
         STAg==
X-Forwarded-Encrypted: i=1; AL+hErF4BN6cuhp8deA+FZapeZf+IDLCSN72iMFj3EZOtqwWoj80BBUMw4wYdksype1Vd/mBgiXt2ojYcO21ieQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQk2ePzWQCEGhtXk4LkJ7OEjlM3a7VimNj7jpQFiFMCPZxzOfc
	LlfVfb3AeRZLbD4H6Vv7h/g1+6PmHskiV+7UTHk/0c2lwY7ZNr5/1gopNn3qVjbD2jq/rB0ozBV
	0kycJaRDXtXcRtM4hnesmWI9Kn/3f8v4=
X-Gm-Gg: AZFdTZfsPZ9kTnZTzrIjpSiJQF6eM2ixxjNbvD/cSQZB6uUbjHyXR2bHrLRi7R65/1U
	2LLfmsC9BQL9SfEPzVFEicSuFWiTpra5IWeW/zCN4c+8WbBLv4VmePX0pi9pfwrs9urh2IY+/Ee
	xeeJ/eKN+6Hl0K4rxQJLYe7c4nIqpc1/9boBAF96FvwyVcro2j7p2JcgOORlBgBXq2MI8AKa7nu
	pxa6LYH/zXqIsKsmTndocFE3soJ0x6yET6IDW2a8CP83fbZBOQ/96G/0RxAX7FdH2jjzWY3yag+
	J7X3Cz9Hk8It2gADUF/OQ8d6EuiHGhqjFB6BpPyKI6sDmI+uCRZrePhV3LcVWIYCt9h9uGE2ZKH
	jTyNlnn5Bm0gD8Yy8KBPey8AmwUKbCi4yZnBjBwNjdhE+wSqJ8e+sTF7b8tY=
X-Received: by 2002:a05:690c:60c5:b0:8b7:ef86:ce09 with SMTP id
 00721157ae682-8b8e4dee354mr3781237b3.32.1797671878547; Sat, 19 Dec 2026
 01:17:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
In-Reply-To: <179765524472.382735.10746955999223823198@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:45 +0800
X-Gm-Features: Aa3M54oz4L5cYQm1s55FLSMNAnbJpLzHHc4WcPNmeCQlYQvtn9meQzHoYtLPBrQ
Message-ID: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
