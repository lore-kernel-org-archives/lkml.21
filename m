Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797436286;
	b=x2MjX33UD3BEYx2/7asEfmgU7HHX8ccfPhv5+Fas3BJMOFxu5NwVBzeCi0I7WrfBkxic
	 M/lQX2BwzRi6RsyjCtTLvUbHI8JOkiezB7PZqo8UqZEqlcazqMcIYb8l2kUDP362/kcKL
	 i6Khp2rfOeVABB16LGV3v5m5sB3npfW7Z0zh1er22v6SbNq9pDKKEtw0WKgAC7hHsEY5L
	 PEj9RTyUXl1MJw1V1RqMoLgXHMBzzm/dqyBwmg40JkTwc+OFKvsKN17BmstjpXuh+smlD
	 gEZw7B6UzcVtYsWc8bAwXrxvbmzL+IS+16zuOzZ8/KduzxtP7FQTwbL3om2K4w+frMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
	b=iqm/6tsvRENqpeZCTv0YCaRZvY1a/XvomNi6WV39lQoEGmLXN+DX05sKz2P1emvjIYnQ
	 oU8SebtUuQHssLrcAtpURLLCcSK6yI1P4uAWnx98hI/U8PH+3aXOg4SMb65SlOO32KFoV
	 IDlMvI4PWLOgPCqwJE2FtQZNLcbPCrohuKZl5Qws+2A2I8MS4VKqh+oK4rwUWXbkdtTsO
	 K4w0W8JxehT/mXSHWm9+c+S74e45PyZcAWDhO2Isg1+dtk+Sj2FeSEksMBPsxgmQVLTqH
	 739jOwi1UGWWH1xRqS3tbbETeMCYW5/BxFACCQ/o2qb568UNUa/aCIMRONMPUSK/hGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2399D606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2399D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c566b9e2899so209197766b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436284; cv=none;
        d=google.com; s=arc-20260327;
        b=djyKDxHzdjzCX6NPEMHfBX320zEE0haDdnagXi3f910UM/MwSzWp8Tlh+YYMffd0vz
         HFLqD8S6YZn649f7OL/QEG7FfKdqLk5JRl//Ohx8SeTW/SsTGOrp1BiDjEqh23t+0zNV
         dImMQXQN/ZW9ymGislqILfW+FN9YyhvEnl4AcBKqMUMZ3H4ZP+fhW+dtz7WcirgWitER
         3NFqlDI8kZsayqTd9mgh6sMaiGP/CFG/OaPNjgfp8GIZSKEwFhUw/SkTEqgYFtMrf9Vn
         wtTjjy8Mc23xqIBrxZQIHxt6fCEn0ai1Iv5EOoLAmV1DRfXxC1HtsY4bCOJ+C1Nru8vi
         EueA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        fh=DwSTMn+mrbaNSIwpp/kU+BKfaRnrCnrdKYP+O8WqVHY=;
        b=CbmCFBN0Yao3Z4W2L/BypaEBCkvJekAPm3MzPE90ziqFRdMo8+bbMd/FxhVlb82VNi
         FlB1VCCaKmWyYK7wJU56ItjiFhAfM4YsEZouwJ8nZ/RYV3HBhK2rXdAJQ0g5Mrqw306N
         SGILGoiIqY/Vbxqmdr5uEvYLT278xZ0jaVZmrEFQ38Wx1vGdWXg+VavkkL7c4gJc8Afk
         GldrgQpS8F4fl3wV3SGHDJma1YpHd0UgrH0hD4tS4k9FhD6rBcaG5Xyu3AEd6Wi4wOyt
         KdkRslpBdecnhVRlDDQtk7ulPE+fSDPXkPiQMoekIUpizzEHqmKzkr+1G/Q4sMty1l5f
         VCCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797436284; x=1798041084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=XbymaJzqNFt8g+xgpwL+EX6MLqVxoYA/WvycP/2Lb2S1iFxv7X7s6A8LLICvs2vDeM
         qShsr8lAb61HBTzraroCiejNCYChQ8Kaz1z0qjRCyUQD7ayU7fA0lnEoDTbGWIRnQ71O
         01vPZ+J69bxmcc0sJyf3HOLZNxoLx1bagvPIPcz1WJ7Zt4U23bSXA/Ewt+SecAHZdRHN
         pFPnsUxdMX5ghBJoA1YS7BmYNnisefNcIXAeEzUNZcDFIapAzfQuYdUObgAmObzjJm2e
         O5lkFI39mg3jG2+FGl8W2f/xv4JrtVNItAJBKbxP+4xK9yRinNvYgkndg+NeuyLsPBw/
         2mEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436284; x=1798041084;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=CtEw5Av9Kr0556p0Wmcx1puF9jxLkQfRh9554XRFg1KAvOeQrm3jT4LR67RTPcuqEJ
         vlE3EYyuNViMDHHIic9rOfHtO5rAh3L/t7XTa+ObpL+Z1vU3z75CLfDX7P6HJ0jX5tJG
         AgrGWZiX6zuqqWcd9aumszdDQA5ZXWzjznKQsDGmj826FM69Z6XBLRHjmfX6jqS19j6A
         skoLs40bmy9pAtP3SYtqeGcxb++7y9hd3rx2tW9Akj2ux3U7ldruJxQha/+IBrC5zayZ
         NEi5n1jWyE8tblM3EgCkof5wgffZGdxiV52st/biPuBAzvBTFJXYmrI5eH7WjJXQrwN/
         kZ3g==
X-Forwarded-Encrypted: i=1; AL+hErE0oNd29kWJvcWfs2/SLYmwXEsnarA7dJDfoWQN4fTLSQHqroEG57FuW4iO8dYlVVqo0NJAHPQTVH06rTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb6rR/gHB6aEtPcBSq6Kteb+xTxWixfpPG675Of7kgrLd695q/
	s2jNvgz5tvEnWyeKhIqWselR4u0i7PtVxXomM04dlymfrE603uOyxyJphc/+uks5X/LwmAK+QXc
	QbFbolN+eu0qYvmzTStVBQncXzqmDCEzas2eKcY1qmw==
X-Gm-Gg: AZFdTZf6gl7zz9d3OlQCG5Z7Rwqfo2mpPyO4+3EqYP+ztcD4qH7g2pI45CeRTo3pk3b
	nlYMkDA6eaK30A3eZoI0kbfoBWwJiKOEasdnjX8XLNJv/PhhOVgGZ3L6/Tb/qgVEl3DCwRIHIGs
	0of4JZTKotloJu5qIae6gVhUevG6sGPtZqX8pI0pEKxRzUVEVGPOGQGo7BDBYKWc8hbzaB43qom
	EyhgXUnH/USJYTfvLEswWhOcvFOmb6bfQ6Q89E4B/dTYDOBg2LDnh314ex1qatBPLH/qya9F1ji
	y31QgMn7JFMj8E3rYhACjc70RUYV92nD1WAImKH0dkJ/6MCLJX9xwXlL5WDynXwsT83cT0++PQQ
	OpFN7p1a7pasR88lhJaYcFST0zUtGije+scMUV+r29Hu2P9VBitMYEL4SD3NR25jNqmfa1U7ESv
	feKx+859u2LPU=
X-Received: by 2002:a17:907:3da7:b0:c3f:84aa:af0d with SMTP id
 a640c23a62f3a-c566e51e00bmr322389066b.18.1797436284610; Wed, 16 Dec 2026
 07:51:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com> <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
In-Reply-To: <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Wed, 16 Dec 2026 16:51:13 +0100
X-Gm-Features: Aa3M54pNwjTBD6kGOQZUuSOGurDNmLANt8XhW0OSqB56enxhNMHbq5-5cKgyg9U
Message-ID: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
To: Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:22=E2=80=AFPM Xiubo Li <xiubli@kernel.org> wrote:
> Two things, though:

Both things here are older pre-existing bugs, and while fixing these,
I found many more old Ceph bugs, turning my simple bug fix into a
rather large project. My stgit stack is at 15 patches now. Sigh.

Will post v3 soon.

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
