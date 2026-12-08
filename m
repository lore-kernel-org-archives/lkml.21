Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696897;
	b=x9E1hK0U8MK4kke80/fH0/mPDJlgFqnDC+SAolDSg2cSYYcP4VHjXoWw9XuS8cgQgsbw
	 j18aMJKH8DEM3gkMzsPykRaY4CIdky/CA3VdTt5/MKfHfWY/MrArILSV/UGMTNsfUdLlF
	 7QusS079kQhKYzQJ2q5sui2FqFXNdsLZQ5CR14TbNcM9zkKfqYaPW+QIp2Y8/iOXEUf3a
	 UkwdlpGjlWyBagdgaLxqmK66H7mn2y+Zf3x3YMx1qTr8fisgqX2BCyc20gCEYCQ862Mih
	 ygT7g2EcB4yF1Qm8voDWOwM1HB1JJMb1TDmztlEFIg8mIvaRz5/XFw2BONvkzRdTYvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
	b=2cMSNRjcIaUlAJMHkblLCGZebfa039Y4hlCXe2W85N/aI6ET6aVQFiW2RkAdw+ySBZCT
	 ga9BB2BbBPiobty7BiGR7kV3fhQ1vtLtUXNW/mJiq3j+4dac8GtPf+HHR8MaddB9ujFii
	 k3CrUEyY4QGRPvFFSsefPDVUz6DfEr5v4O1lshe1zj+7kVPMhgU4VUYkx2djVJ/37uCVt
	 xzVIsF+WWLyzEAeVeesdkZ20A/wnSEOCY1nPehFntkTXWvpkK3UqngLeuQHAEX6Q0BPl4
	 LRIMN78ZrgE7OCG4D3WEl8/HswvTmCh1nO3YnPbGqwcAK9aDq9gHhKsthkqX6KA98Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZwVyH4bN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A07606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZwVyH4bN
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so4014a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:28:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696895; cv=none;
        d=google.com; s=arc-20260327;
        b=Bq/2jg4QsyDs38t49mHz2ffJlS34SI2WBvMaijf4utZT/nzId/BmM089Re+uULGZTe
         6S/tQtEIPTvG0oDPar6KknPOjtAHDw4GZSSH6gYq0rIGo4ww8XZmTofqr8bJ1XI9pLJq
         8FVr85MUUymDuGV6vKtXU2VJC1HH2/e1K9mpZdXMonaKPfsFhnDHFHD6vgUIz0/jI/vY
         lsH6VJq2qKr52WcFteYgIHvBcnqv2cNyivZ0FYWC3EPYh7/yF8g5oNQIkCCRaR1TlLo/
         yqmjDC3lxxDRFXNKcPsXv7Ve3E+wtEoKuKgRrxW4K4PhHaDncdEoPEerRF/jonGYtBrr
         fbYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        fh=K8dgd6qUyt+fJGN5IZsPWDDmEUp5yDU0DK1SkTbd2bw=;
        b=B/DLl3HWsg0j7DixFVNHRDISkE/3lT32hjX3DCRcBLoYqhY1e4cma/cJfMkAdt/1D9
         tnhqMRG77UOy344rLaNkmKIc/evSDQ5TFRC2LrCsFj/FUed9Ak7dIW9oY3rsKWP2EKdJ
         pLf8ksn5iUeCszYZOIKCebHyKBF//lNfQdEJk6FFnDTTv1EEo+h0BfVauCog1bQPCIdf
         tBhOKstctRNy3R1pKuUTPJG99U0xNLllHXGTsXF7h8D2/lkxnuabvz3LIE+QGNZgP3O5
         v7v3i8dTjkLG2DHRi47yyHS//+IQbhBHVxYR5IOvot2syiikqmKhpft3CotTOjGYTkME
         E9Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696895; x=1797301695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        b=ZwVyH4bN2LMEMhCNuUv4YNNGtjHtVlvCSuFnskaa0JAoH5IZGklKFumjAeHBVSaVcS
         jdMWkDuHejtD78Lb2J5LqC6EsoNEYJh2H0TOBCV0HYL/187m4293UX1gNBQjmBeoRkn+
         sEtHniw3RGSSPu2OzENL5Clh7SJ/KivvtiR299uTKWyPqiIH2dzojKDtqksCX6yzu9Uc
         I1xL0JHfqZXwrexCkHW3+7KlJVUocsMOawnMGtPAJaQ48tvjbpYSlrIrgV5dpXQdR2dJ
         1sHUinzaBxBQvx/lxhpdHBZkPmM+P3Jto2SfUWoxffmRZL7O6gc1QmW1rIuMbini/jdp
         zPGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696895; x=1797301695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        b=jOcXm1VrYF0dVm//Mis9Oxc3+neHMiOngug3W3woW45wTUpxASdPu8eDp9K9TkLlDj
         lfO93E1vH0EcgNTWInhDzBFMbJyj1EP0Sj3ESyGepgdaBzR/uowcpexxqE3cl0KW0pEQ
         z0vuzY+SeAZvHHDR7UvGQ7a1Bj6aeX3CYX4IWY3EluLPvp47kb4HL/p2PxnTTwahkd9W
         LGkEhVof6UlWOFSFv58uFi1HJZp191iUcj9DFLBf8ZhNonf2TUBhscJ+Ig+PLGcILJ08
         X0Q4rtwU3wh+u9rERZB43Mo3WpraFGb1zDJihBtRrXwYMPDpgA4GW19sMDmNMp1MVBbY
         E3iQ==
X-Forwarded-Encrypted: i=1; AL+hErEbaEVXzadiJ7hlzRIc024UKlhBNe8h0/teP6vsuir+SuEo1ha0Mb9lcQ0sKKWqjJn4lpYnGx7EX17xtcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM7QKmfS4QGuzsB81V+C5Gt7e1uoBLO6Gwhtvj0LzBC2NpkDBf
	Wd55dyaBbbDmrb0BIKH5raaFfxyTDLqfXvlbmgGvWiXvH6XjagUxF9nFuAPdgp4uqofbZIXYz/z
	lS1PloK8M99/bU4lWxdAHmariV9mFThO6Czt8Vtnn
X-Gm-Gg: AZFdTZfXioYqdXAPfn4AyZ+ZcS3rmc3iHia0Qw13FoUXjrcoZocVDLCNzhqA6w+ZNmd
	PqKdIbDgY229BEZcFvn1jrAgC3TjjZHk+7mk0o5z+Z0BWbSuUTrYMM6giDYVe1haLZ/d/Oos5/d
	z+Vbc4aWdMfHThKaOxuuLSwbI77pdU0DvOsEgJxwWRF0kG4EGF7DJ9tZMoxi8SAIc6buKObDBwJ
	KQRcQPkfMsP3N9svE0SN9ngzB3JOiNg+XcTGP3KmsExq3kRT9+FrUekLwu2WMPqfFZqbIrGeuUl
	BfgTpIPDJaRR8OvQIAKzSWNKJOY3u/XS6CmMP5WGN/0gHGrA7EYIOcSJ56h+wRpWPg/gVJ3BHWy
	fJX6PBruDYBCwMaa1K3FUbHs1T2AR02oF1Bem
X-Received: by 2002:aa7:c693:0:b0:6bc:c231:f8e1 with SMTP id
 4fb4d7f45d1cf-6bd6e115e76mr19245a12.22.1796696894942; Mon, 07 Dec 2026
 18:28:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204114249.2115343-1-powenkao@google.com> <20261204114249.2115343-3-powenkao@google.com>
 <e8aa089030931b5678cbae3790b19db603c12a04.camel@iokpp.de>
In-Reply-To: <e8aa089030931b5678cbae3790b19db603c12a04.camel@iokpp.de>
From: Brian Kao <powenkao@google.com>
Date: Tue, 8 Dec 2026 10:28:03 +0800
X-Gm-Features: Aa3M54r28l6JfXp69HSNUdaJICh9au6CXpd1V0qXt91vMZHacl9p-opPZE594Rk
Message-ID: <CA+=0d2ZBOQG9j_+xbabU8ir2zsg+4JAU-9X3s1saEJQ+3akj-g@mail.gmail.com>
Subject: Re: [PATCH 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Bean Huo <beanhuo@iokpp.de>
Cc: linux-scsi@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
	Randall Huang <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Bean Huo <beanhuo@iokpp.de> wrote:
> should Pre-Coding be enabled if RX_FOM[7] is set in any run?

Good point! enabling pre-coding unnecessarily is much less harmful than
missing it. Will switch to that in v2.
