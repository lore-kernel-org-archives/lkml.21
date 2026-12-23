Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064352;
	b=BKck4+B3spGVSKg4j2FPDVK/BgtR3bjYkj36dME6b47HUe5U92lCwKYsWC5geIjnHS39
	 ofhqo2yW0MTfI5eSbnTJ7wGi1wmXqZxuaCckhOxJ9vhUHJAPNf6wZaW4bMP/DT1aGK/Gq
	 MuvGrFeAvM7dgVdZ/yVPwjQ5dIqFrOxC0A8EOIoeBGZ5f4XgUzuDfTOoUHdEtEITi8xzx
	 Bj353MkY6dZwNjTe/dxVlCFU7ITFo7WxYpAOHAXI+P+M3k8uC7CanMpNNh4S8sSZ/IWvL
	 J+Sv4AdnOuGjIlvNhtHA61GNImtW1ky5O4CuRNP69Hte69BGjoKBQ5Z8h31d2xyfmUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
	b=0LtM8ruXj9pvl30CujJyhEZEoa4SUjI4DfiZ6tSqZtr5942WMkD+8IVqlMjU2I6WlUSy
	 dQaxDQYOWmoM2mkudWRed05JrXNwm78eqnhdnJP2rMSNVx2e0xjeIx3ZR5ddJ+S1dCBjg
	 Or3A7vnA5X45JCnrZsjqIlQgGQhE5dyk2Ifu2ZZytOFalAlC1lOAUepH3ufUjsCrXhd4e
	 /MRThPJKDsnAffChrBCIQLjf5woXv8Lr99m4jtF74GzOCZ0qa36sdDdKy6Yp344BntjHZ
	 jJQ7KYpV9bQhRXQgoGznoJNeDFM81FljYydDBNtP3LmqNKzaDtRcCbelFJNS3/jyMyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veGWzgtD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8409B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8409B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veGWzgtD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so1194582eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064352; cv=none;
        d=google.com; s=arc-20260327;
        b=efrv2C3NdW+yMd2xkG34JCJnPRbepcQLFbeHwd7AHs+JuUDTPHA4bY/LLio5cesl3Z
         ep1LvdGYkNdfaM6SFdhGC/3uWxK7o4eebiCad8y/CkIUzF0QRCa6j+h6LjO8Nzq707KX
         v+wlCgEELXqvgLwRKTZRSJ8pKE5wxz9sqAre+WYi4xHDFlxPnAMiZ5RqfSnNvtXXyd+F
         G4Y5CoKnGr7pyVEmkr32o1iyxpYV7+OEqg9FZczDF/x8I8UbCCEWg+Efn+tZvagWwMOm
         3I9jA782EVtZWqnPoVIAcVLBFIArILJpaiDa1jvxluacjW0muwudeS0+FqBFxMYNsJk0
         CrOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        fh=yAyshhwvgkGptclTGvgyWgAtQGpP1ysck8t55vRMGhE=;
        b=cwd3OKHyZ5p9tu675+y21Af4Kqo+RnP27CbjGw1KB4Upi6yb5sX6TByvPHAO1u4Cpt
         l8H/jKo/nMcFgIqFGdJiZBJCSoSBftg3wtyecINV3GSI1HBYJ9yK7tvAPL8xxJU29ifY
         g2ogBv4Bz6okhflhWzaEa5pZocBLo0qkQwFKB5SDjjF3uAOL1k60na5KmDiPfhkcF6YA
         Wb4/WsEEGb59+dwklN1dn/8h2GzL2fwLD/95OwWdQQzKwYDFOB3A4R8T2gYilrcX9HRe
         5TaTI/mfC6tI8JuUtFJP7vxRniqCEvY0D6KnRqMuBzMT51S/DA8boiR0aH+WPTbOCOx4
         b2TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064352; x=1798669152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        b=veGWzgtDB5WAMIQ52DJFXjMfSEWZZbOwvrjhjedTSh6sRqKMwAn5RgwYk54bnxfSY4
         kCm+zJh7BSTIa+fcZTmig3RSMYcunEnLoZ2jkCjlma2pN9Mu8YtRSawByIrJnFQz0b2h
         Qz4hYCAEPuzOeVLXNayZg0g3yU1iBKwJpL2ngzSROWj8a0pjasniMqeY9jDb3nK+UrUt
         eHFw6FYKD+wJN7BkJ9wuZZ/nuYkCXZ84AD12eFbj3ZQlYwLj4HRIX/mDePAwvJPRJPag
         99ahfThLyKfvZevQ2Wb/wVbPc/ojy7n4YcsCmnjuz0oiweIc373lUGyHnxb36oh5wFAz
         6oRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064352; x=1798669152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        b=GodE8ke5As+vGDQmQneN+ChbISa5dMGf3a4pcpXdqBpCHo4km79gQ1/RAMtFwO0cM1
         uCjyFGxBGqiXnS5pt6fbGw8hihuuZ/HeRWmlErH+5lUIRHeTTJKszHOKa2FPca9WM5UT
         /oTIW3J6l/z0A7N9aSrmTH/tQRBz0BaQBJIYOVZWJuX3bCbsZhRNaq+maNYLjbVg1X/1
         pb/veqwWt1T4nb74/xF0eDnV7I0UvkfnZlG6OqA6RP1VNF6s7AssnbatNyf9TZ82JbFr
         1maNqGIj0ipijkFNRLniU5NzD1DZTwA/tx9xveaTIg1W0+C9QVfUDqz8122wFBvoq0xa
         R7sQ==
X-Forwarded-Encrypted: i=1; AL+hErEUorWrVL2toSuzoA0ptO0kOzDLzqpxuiHVCsfD1yCj6pdI4ENjcrtCuLuZ8US2EkL3ReHxto8L4gJM7yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzxhkdKYcv2HODyBaWY6mkolAMW41Z7TVXY96clnsTqi8JrZGX
	SHo2ApJAGM+w1muc9uLmfwfs/EYASzBFJyjoz8SP34hB/k4KAEk99mv+dhGg6KUYw/rNceL8fXd
	c13UFcnGvlNXLcCVIHv3mg892w9R7T+o=
X-Gm-Gg: AZFdTZdxj1fwrHNHnHGgniSU4gn8zBSzI/86KultViU/AkWLirwN3EaRGqd18H64Hn7
	NJUWwJN1+di1SekNrTCWoolrzro409GZ1vKEKWL50AdxrZFo+dc2FYl0mlykO0v0RL/ctXbNlVY
	i2alU/q/JBKZoEMde4dhOW4GWnLiyVB8JaWqCW05YF2nljcwcHN/2GIQXRj8Gh0eTb7r3sybZq2
	OoGKZvoM1XYIFC2e0xZp1PcM+ejiYjEl2vRqdZnmhuWozbux5Tc0eY7Szxrb2Tp9GygsFadadZ2
	DmLubEx+nWs4XyYk4Up+sRoWtdRnPlvxFf8OaVYUxSzqUu6sb+j9QIhRlEkQOnLufXVMzbuJEhZ
	GSa3yMBc3yupYAck1OmWHHcjHKlZjUQB7kCdalQwxYhJhgD6ut+vbzIY8SHE=
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id
 5a478bee46e88-38b181ea93dmr10165032eec.4.1798064351510; Wed, 23 Dec 2026
 14:19:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222021952.1156521-2-oss.patchbox@gmail.com> <81d8a320-7238-4b10-8ba8-99139d783b3c@linux.microsoft.com>
In-Reply-To: <81d8a320-7238-4b10-8ba8-99139d783b3c@linux.microsoft.com>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 23 Dec 2026 17:19:00 -0500
X-Gm-Features: Aa3M54p_1liiqxI6dU0BdSEEZ949lpXVaPou1u0v_3Fvulu6QrgGRi4qSaZy0Gg
Message-ID: <CAGG=RgACYTwPCSQtMVepCtRfmVnaKwt9cGbdQcq9aXkq3Vhv-w@mail.gmail.com>
Subject: Re: [PATCH] hv_balloon: Disable the channel callback while removing
 the device
To: Sahil Chandna <sahilchandna@linux.microsoft.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 at 04:24, Sahil Chandna
<sahilchandna@linux.microsoft.com> wrote:
> Thanks for the patch. The Sashiko's review comment seems valid, a
> simpler approach could be using disable_work_sync here instead to avoid
> queuing more work ?
>
> -       cancel_work_sync(&dm->balloon_wrk.wrk);
> -       cancel_work_sync(&dm->ha_wrk.wrk);
> +       disable_work_sync(&dm->balloon_wrk.wrk);
> +       disable_work_sync(&dm->ha_wrk.wrk);

Thank you for the suggestion, Sahil. I=E2=80=99ll use disable_work_sync() f=
or both
work items in v2 and drop the tasklet disable.

Thanks,
Yuho
