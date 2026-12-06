Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547219;
	b=VLu0SalZs5ElXIi1hsAJzLgwxa/36nQNU6Gpdnu0S6HIkcqksOScs9FoFjDwoCgHwMUG
	 ky4CSSzT0SQspmwBEwAYdsLxG665oO2Hue0T17xQLoDDeZeG71K2d/V7S+PF9ti6CW2FF
	 wiZyo4/5gpeJkb5hN/RJhC2XL+05i7W4MlW9MhCHxAWFkwgqAPiGM9Bz1gDJf7a/CRJ6M
	 PUVFku5HjDQcO68XEfzYC49rfG2c0wzSCMr/UMzxjYGsIyr95/wa2cTNWuIGiNa9KdoH6
	 exWKihfqxL/hM/OtXWySlg4tys3forswhF+hduiRXhwe78qfR21npkm8r9u4OAGRqGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
	b=03nRp0u+5lC8uo6ec7xd4D1CJPMgSuvoLAVvmtG163XWW7xB0IGMOWxZ27O/AeOX6LYq
	 SBWzz7walddorZaRST1ZGN9FXUUJU6sHtizxhO6PG4rgMf+zQJtp73Y4gcRe115R3MOuI
	 QzdZ6x7ghhjqxvU2ongNmlEwjn+LpOz9QS+pCybyuiJdTmfOxXfWTP/+a6J5yEptCU/es
	 sN8sWQuSDqtO/6AzhHA1ig/n80DqxvUAfjH7eYYYyC6Je34qhyJWlVhZktmsRsZdehlSz
	 /z4TLhRsEC5SacvmVQOp43w70KE1R3faL35xxZ566VDKiya/4il5xd0QJ5u8xv+6Jtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bnAwabfk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22174606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22174606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bnAwabfk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so2380860c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796547217; cv=none;
        d=google.com; s=arc-20260327;
        b=AVcWLcZW3AOfxJjhpHsXhiLjiv38H1eNFNQ4Tgll5kqbvezXjMwk4hqf7Uvm2ZllyN
         Rfio4RO8wJqg4m6BgFM6TVGxeTyrnqvWptUOjiJPBqsZC6bIyWzSGpMr6NXNixiAFJV1
         P7NR6cnlGfJU2QU5SB+QtOVEuJIX6Pt6UC2yOBxtoXNZhYvBOMeBhk46XoAH0cv2I1YE
         3v3WeYo4yuUbOOwosiwqlhAets1AKay+fN9FHIvLuP95ojszSMtkD8AlY+DjKRN1TZgo
         a8gmXVRHmX272NMIpLaXfaRBhVx5NncnepEDYWFtZ61BFr7cwlZXlGM2GmM4h4Hwifd9
         CcfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        fh=Lo+U0n5au6+v5QgWSzGWczUtUwowQYMWlHZ4QAYFbyw=;
        b=XZPadWb9dcrntGBOPz0tYYIcKl4ZKGDATIlbT+GhZn83dm8bUWNvbmWk7lXAYENLG9
         +wWqJEH3NwXA3TwKWjnfgjNFHCKSNLrby8tCWekKCVWSOp+aHapUEBLdW7Yu17HraMsQ
         +5Mgeab8/scS5G24kAzRqt8KQuEpOzaGyWQc1H+QxNLRzuQ5uc9EOonPsDDpPfrVWPLG
         Xx3aOqqR3PUeThh9IhKUeyY0VvExa6ifNt3JkqCLEa8EChGBKI4N8jRd9GvDusbriv+n
         ARQD22HLhdqrFAVsUQiEI7oXyEd/Yh8OMnznS7nrx8tVEBOQnf7YUqgAlyu0F90zlo07
         Iq9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796547217; x=1797152017; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        b=bnAwabfkooZQ/UGjHEa1egTaztmD1L5C8Pnoqf9Og9qYO2V5QyVZkNpTAEbQlvSYI3
         +kNWaWNRn2LnIKYYqBT0Gr1kuzsaB5cDpeD8ldGQhs/eIZY+77LqFe+qDxYR7yQjATL3
         zthP/71C4i4lQfhQYrGfUDBDRh3B/YaXrU5j4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547217; x=1797152017;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5ezKUr1wWQASKg+GQamhZ8UYYG3/xsMyCAHJrSrAYsI=;
        b=2YIUCQDerVuVAiUSY0eUb7ECZGbwcZgM+tAi+8iUjZ30UTucaSJtInhBjPJ1hr2caq
         o5KuvPE35b9y+7VJdUtMQZFUxAZy1C0Py8H9gcu/xp5lY+NoTcvBKIuAh8brEzLLEWDg
         laMOnKtXHhilm1AbxdSjkBHewI9MV+wlspUshyhKtTgLm3ZNv7u/Sr8oxk5vk+ikrFnG
         VQ9NHQ5O5hIqM6FHmMtuNJQrReBQHyda2jGsa1PtOdUGrvCGGUBp0I7A1DvcBDViwS17
         HUFcBa3vJAZTKeDSIookhSFNrZBqSKHX2FFM9JdXdvPoX+qSWdIidC5wX/ff5+fnCRdK
         4Iig==
X-Forwarded-Encrypted: i=1; AL+hErEqT+B8fxuYIBgw9RTMK8P6brDtMwSD2jPF2SdfNzNx3YXWRyUoxdNeUQ2NcVyTPj+2VKOuQJHihcJ3k6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z91FKazXnvD6oC1siTWmQKtO97/vahpCv31KNLiNmABn+dbF/nd
	etFPdBNKqoqjVSh6sOzDhjkD1kQmhsWcBfb1l3Mabqs28GIIPb44o6wgyq9VNLayTArcn84vwdJ
	aXAvsMKa/dbuCeaN7L4HuL7e3YsF2pwcodRkWUK0pIg==
X-Gm-Gg: AZFdTZfEPQX6JA0iuTKkHbtArO0Vm3/puNaEeu5dm9zdLtwqBTDgMgWsK0/6epYkCSM
	D+zbeudgZdqBmzywx7cRFMoXBSNXNPaCPA+TWgtTFWLMg09I943qFSRWzh6bm6xdm5yI2XahyOe
	q6DXxaSiJvTpxQM+LdYCt7ULlfT07f+ElbTT9U2L1rv/m81IzMKuJhZWZ4LQIKePrg+lCbbuKOU
	awEDWsF1QdfdVZzqqwpOzmsvKDu+T82eqg4CSz1+1vJhBlixmlw3QtlTqFlX6m6tKWSo1G2+IcL
	ODqpJbNk/po1cVMszS6sjkk9xTcKU3YCNWAkqOeRBTqdj5LigPs90s4MIT5h4dQnyZwma/KpqSZ
	C5j6RPM9IjArQRHSc6O2LY1sDSVxz5M5TbP8c+A==
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b5d70e16c8mr6805694c88.16.1796547216891; Sun, 06 Dec 2026
 00:53:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com> <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
In-Reply-To: <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 17:53:25 +0900
X-Gm-Features: Aa3M54qohr5m3fc2MN50obgjwTSZBEBE6mR7zy0fR_azETH3knQHWIo74VqHzgM
Message-ID: <CAFr9PX==YbzXJ3=XVx8sLacmnudd0PJ4Yx_6+mpbtrSCTJqMew@mail.gmail.com>
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Pengji Li <wjjsn@qq.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Pengji,

On Sun, 6 Dec 2026 at 17:49, Pengji Li <wjjsn@qq.com> wrote:
> Would you be happy with the following tags in v2?
>
> Co-developed-by: Daniel Palmer <daniel@0x0f.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Yep, fine with me.

Thanks,

Daniel
