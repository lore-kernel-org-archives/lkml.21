Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589805;
	b=078IKknSwcRSa5CRP/H5wibJJrv7S0uHn2/CE2So21MetZ7tXnfwQM9NAvl1cFhj+rMD
	 EaXYuQEcMIdYbjnwfmzmJW5+uyu6zgsB+PJR1J54zzQXQc2vj8MH2bMXniC5oL1YS3hbi
	 K1CmKVFVlYZvRDbBl2RmmqTX+j0ZESgdWpiX8h3uDvc3fd0dYqLZf47VYHffc21LShpqF
	 FDLNs6qFYOMfs+sSMxJi6m5C8fh+xeReNhMB5bujfSvjQRLvC28jmP56SwKUnBrHF7zfL
	 PgL/9nSlRx3j4rwVa9wMMK5r9NFJqqGym3ekl+cB1+2cphDFBH/h7uWJehlRO3PiAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
	b=155osdafMz35/g3sGJvW28Dz7Ba3C+WPsBSsglh9P3wyLVlQwBnvchXuLzAf/raxwlHe
	 UkS2Takq5QSeNDA+JvQWoLMHJGCh4RN0f1fiLWH9IuDRqO+VMT8bYLK0Q1lmiuhmdhXgW
	 TD5B+TUY6IRswsxXmNAEFRjMx3qIF3QhaiDsnan3EH7UUFjNKUhXW5+Fy+O89sQPa287T
	 vSXTpP0eaOUw6WSdf0SSJcNYm8QX23tpeC8YNmv6FsrJi6OxHaNHv8edz0UgEUh0GtqP8
	 RAiygrPnizfF95nuCP6j69Jc0fkMbr92Dk+SNbYmXZ4eUgkTR3z/nEr4zw5p1Mg7lLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOQaTgJk;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5651606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5651606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOQaTgJk
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f19b562441so3750608e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589804; x=1799194604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
        b=SOQaTgJkqFlxUkL01vzmFXLb6fJe1ba6C2N4wkIhqlqZGMtZvMWQn2IvBQBAFyUj+6
         KgmK03y8gPNfYtZYZzDb43TiBDLnrTrAwQSS9pboHXtdcKhsK0Gocve+VlnEq0aaaSfK
         yDBskSbarPvKQouPwiEpOHU04s+iUDHkZPfdexsRRvJoEQet1NYLMMzB9zuTcdjYk9ZN
         0foFZb8JsBmgWuNy9ccXblsIjqLzYWj39A1LXwmJOlG7uJNRDqZZHp0TC/VMhWgqSu1d
         4iQd8U2kh69yTiF3kVGJ3WzFmrMXaVfowcO2CiJMgzSzEfkIWdCvadm/0eKUHQ/x90eK
         QLqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589804; x=1799194604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
        b=YmNPK9BeS5XOlcRw503HpB/N8gA4YOP6boc/Etqim2pH7/nOg+SzURgTbDa+Q1hoXf
         ZePTRa7Qrhh4vbSh4mjMsySqArmCPhanWg23VxebeJK3r08JcagwFiTqL85+kvuokkiF
         CMvXS2ZHGGqi3+oa/7bbLTjK/toiE7lg8Q84tGVMP1mFnVXI53f9kLU8Rul1pEidjA9I
         cRK1DUl0twE2UOfodBN0zFbwT+8VUPW7c5WjERKT4S5GsIZsK43wtyysfeDYG7onUBEs
         nlDk+v6D03+Zklr5jWtzbv1L7ffEB4oD7ncln6AvNCBd6FHUkKrCahkS/oPGf4vG2hUY
         p1lw==
X-Gm-Message-State: AB4q+uGPW5wz0QNgh2XJee/JInIfQWvlJDrL8f+L0/I0RpDbg/cndIy9
	qfJkdnCwNtJI+Z8OkdmpIv2lAtA236DoopEkJEZkV7m11ofgdMXrnzxWzPJpNKGf
X-Gm-Gg: AZFdTZe0gZD5P86J/P161k9Yf7QM1erNznAoOfweb9jrTH1P4wr12pK52z3eed4TADS
	fTHMfDYgR1z/Bni9i8V+yySr6v9Mv/dh7W6r+vnwcilbQDOWAqJPOe6tlLEcraBUwDMbmCQN+3i
	pmWa1P3pW1eVzAC8zZorHCjnAJfY1q/z8AkBj6HOdZmVXG87XhCOcNb3igC1V9qvXMk07QFn6Vl
	s+dpEAV04F90C6wZ8vQpPHNf4tG8WiSGe5JDCbWngRvGnfjRKks1aqDc6jeeTv6OwvZs2sMkJc8
	HLb9gTCcogyBJGQQ30G9JCTfuXjAdjLZj5ye2knQVRk391l1Ep0it+iLIef+th8LXEtyg6Hs2Be
	ieC2SRpincsyxy2z7odBsY1WwlycwUHiCP8ke/vOW99g8XG9GV+gRdzzGiBzc440yPAyt3rDSKS
	I2i4oK6CUMgZUlojDeO5H7pQWMapqKLVv+6tG2xm2HFUt8jGjk93/XfG36ZlTNE33Bny1IKtMYY
	aPjy75hmleLFRp4qQ9CGEUDQtpinMLCyatDLtEP5CS186bpbQy94xd0/+QIv0hY/7gOXcRt3Cac
	8C33QgaKXcIFI8ya4P9DNv8SJwt8sjg3QGVTEVPQWtfTQucsUjljYMAddLHdibsboLiEnyoh8Bz
	vT7ETsu4YD8gKstPelYY0SjXxdgH+UEkD2823hpPy3e3z+xgLhRKdg8R+rnZdSiJ3qm3+HrhGgc
	pmtbLKw2HOQ081MA==
X-Received: by 2002:a05:6122:3d47:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1f4b072d8mr8218233e0c.1.1798589803704;
        Tue, 29 Dec 2026 16:16:43 -0800 (PST)
Received: from instance-20261215-222200.us-east1-c.c.amd-fftz-genesis.internal (106.30.196.104.bc.googleusercontent.com. [104.196.30.106])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903b927sm9096584e0c.11.2026.12.29.16.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:16:43 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Wed, 30 Dec 2026 00:16:31 +0000
Message-ID: <20261230001631.25616-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219225729.31587-1-davemadmaxxx@gmail.com>
References: <20261219225729.31587-1-davemadmaxxx@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jakub,

Thanks for checking. I see this was already fixed in commit
0822d2fe3826 ("dpaa2-switch: fix port cleanup on probe errors"). My
local tree was outdated when I generated the patch.

Please drop this patch, no v2 needed.

Best regards,
David
