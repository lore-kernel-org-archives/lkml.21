Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318494;
	b=bpaZGx0g3RsQfBmFSE+3sn0vPYj1qVVRlWTrRbA1fcdKpwLXsnObN8egqfVcxKZAcEiv
	 USq+prl+3FqWMSH6HTE+gFJMlftIskne2N+uXLSXCwQeb/3CuDXNK2Qv5tRx/La5tM3Ay
	 o2yq8XviXbZ4o8DjBXq2j6TtO8QMmkDcN/OjUHoNSw+xRPPXHXknv4u/vwKVlK84EWzSw
	 XaWEcfezSCP8hogsPyKN1N0Um5qhRoWrGIpu/B9lnyUOc53lyP/f8hR0V9KEvn2kPs9qn
	 faLQDdYa8yIV1GfAIn+spgCbbLTjMDqQFHTZNBd1fNEd5hBoq7fspEFbnKAulsmVynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
	b=l5ve71ts27az7tTXL7hy/3fSzLcPDd0OQMRAnDEIvGx7/qwaBb0GqnVxROWCTGft+AnL
	 pdsD7VVBw0y2Of9Io7CCuW8oRd3O1sDePa+vaQIoczRg6KmZq7lWEZcvFTq4LL9nUvfqu
	 L9AQTMkw0m8tIsy1uuhd2pw2zbh3lQt/8Q87nygUjw7nfNpd5deNMJiryRcCApp0pAO4X
	 YuvwvGhgkLcX7M6tPoqZIQCyLVmru4OKQ3w1/L0ONzUc5ZUCMMinAnX2n24JGVGG07Ln4
	 QmgXDEeVi8aAz5m9q1NEEMPes6030clVz+uZjUlkji3De9ulfrPcLfyuTIK+T82MNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wAJoZwZc;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6F2606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6F2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wAJoZwZc
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c567aacc198so617986366b.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318493; x=1798923293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=wAJoZwZciBK1hOleZoCtX4cXJY+3rPjiVTO/lV4x3Gq2yTX5gQoSPagReWytEZO4z1
         msz96/qqnrJrOF22qwJxeqcMDztw6IcWzE8oTVz7zdoHyn8P0KpQZiPDpoacPG1RpU21
         a0gQIt3S6+lwGXmQh/dBqbmcVLgwoQd0sSJkCRUzb8l4/FR6Oic6SQ2aMygyut4vhJmf
         F4q4kqDxEhuj91HAsiBF5oJzoLAw79Uk3XukHoMIloSQlpAqAmxZxYjq4bfsTDs+qCSp
         c3jysp8arVPDcTFnDo11ZqokNktf6AOS0mNm2oAnHPFlNN/qNoAI84Iv+Xn/N1OwV0qo
         V00g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318493; x=1798923293;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=O4YnxT8yD5vCRWVNPQiYutH2LR5JZLksN1TSg/4LCQaBvG3XBAB+QnSIKvOwgC8Nfw
         DMdMWAW0KGryzrVFJtRkmbfZeFAc8VjaavV2hrfJIgmKsUHw4/uP2deyeTsg2asz2OBs
         UTuNAE770c+afJCuQG38++WkxQibZxIh88tTKAagC57DqNUhE0JdkncLNXe7GVut4NHD
         aCZz8ZbDBFjow/gPirViLAWPBlTaNSr+T0h1+kwSinL0RgCsL01l8F3niBvPDJJBlaX8
         AXgZ+wrrBAEJ6yUS9iApwdF/fCYZvQSkZFm77ewl23rsYcHggUzRzGBrtfOMrIfUQoLX
         AtPg==
X-Forwarded-Encrypted: i=1; AL+hErHVJ1+Ag9wDVUWGYwf9vPAJVeYYurimSyIKiJPURoB6/BbNY5vYDSC5Iu+CcAmOMZDlzI10fxlB5ym2xbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuSrQuEPxcoBLvYQZCdU2nSYifLC7gXOxMqixBVnkfkPjbjKo6
	MX/f/DLl8cGrtpsvgNOOqe3Tse6FQTosNxlQcLXku5+pkOjf9z8Eh2gfY2W+m/qX68/RQawghgd
	Z9DY=
X-Gm-Gg: AZFdTZeIQPOOl+nU3fCjA2VFdwTeTNIoV8PE3NRrBqn0Cf9GoXqWzDwz3ebE31OaAPm
	pDkiTBNdTZWMY63qv/j+3kGUlZ48CZ8kMotTaflG3GBPrx7vRWBVNqQGPP1LoYDJNEEwhJX0syW
	GbclT8PSTdMBVPpKGVoNBiK3++Pu8OIpETezkrd08eH1qhoevvKhKVg8L181plIRYgvbNTPqrgT
	Wt9nOpT7uEPgcuDc0uBDizkAoC2MX7V2rkQC9NwO2axyVfZoaUtNSUCoDrgJCCnCf1iA3cuVjD+
	YYkNdgSDrvJtDvEfSBGuKp72PAtL6jN5BGcpbG8QjYJbewKIZc0HoTq9FTDrWyvIHmR3hxHB/dT
	J+hd9R1yglE82MAddxAgU6G9V01moLMnaBtpOt5hFcG455HsKTim3HqAYvVaC6pd6yNpNgTRDp9
	G0JmkfX7uvDEAxaWC3BfXqIoWGd/jGl5GQ4n1Tt3TciUiNcT5ieRJdJ2bC83AqKQnooeSCE/PNz
	y+bUBIQdqsYFSseJjq7JE+jDshqnWDlm8HZado8DeX/nwunJXUPGjZ63+C9Hk0zqp8ynuFGbeeV
	6czzFhgJHCWiYgJ4xTOkz0Q0wNrRZ8Z8rAYhdpLctCXu/IY+VghtJgaoNJzvH9OkFLDVIm4CUip
	WZE5P8SWJyzy763H7bcGazp9xWPjkPhbujtdUay8+0JBBb7WAMjrrcSLsV9PQn3vjBXq1p9JbgI
	19JTJEVDyvNTsV5ixs0L+lQv0kYa7pHCUnqrYsg+0AuZWhUnJFh/bt23JkICPPlW6JtLNvdps7E
	mr5g3msPGsHstdLF2SoTN8KKc4wTmYwIU36RG/CoC0m/fZxiG6GelARWkwp4y0IEQOQLxK93nia
	287Uriy+n21pjCA4rlTmizvSPVIFHNF6YZNMV+OVm+CjM3chqK7786t/ORqLKOrqv9BGnmiVNgI
	=
X-Received: by 2002:a17:907:3e9d:b0:c52:1b7a:5e57 with SMTP id a640c23a62f3a-c59ea5d8257mr996216466b.4.1798318492800;
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm644434266b.7.2026.12.26.12.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: baochen.qiang@oss.qualcomm.com, ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: guard copy engine access against a cleared srng
In-Reply-To: <20260805192129.61113-1-julius@bairaktaris.de>
References: <20260805192129.61113-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:54:51 +0100
Message-ID: <20261224-14-1140997-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 05 Aug 2026 21:21:28 +0200, Julius Bairaktaris wrote:
> ath11k_core_reconfigure_on_crash() zeroes the ring list with [...]

I withdraw this patch. Baochen is right that the copy engine code should
not check the fields of a HAL ring.

Julius
