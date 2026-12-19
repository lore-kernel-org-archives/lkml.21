Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678985;
	b=zR7pEdkLOP4hOFyjE4XetNI95cSq/4/NgtMX7HLldZ7nkuofZteXVMfy7/yDxl9UiF29
	 3ehJUYl3jIFI+j09i+zUIxjh7Zp7SOK4WjtoonGN06Qdx7zMNegGBtSekVYavPcw8CXBW
	 sGZJ4Fv6YBMV1KqNRcwlB5PJvt3IYN94UHFBZxCq6HKY5QiY4kIghKGRMNrHGNuU32JG1
	 UqoU0T7H0Wt0nEAJ6O4AqvomX7XGyGqSmsVHRMFOrPBY3T+ZyD+Y7Chu6zhvh2RJ1s5l6
	 5avdjrCrn4MZhZlrhvcAxHqKXLtFDhJzw+sX3R/6nLfARa2uQE8DlQClmWBH9gl77Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkAdnyr1CogkDrPR2+gK+3r/bw4qB0sOXOGihC1fG+o=;
	b=xJYgG4vMUMQH3SFsUzzRxLweWGpCSeKa2qgWpov+wZftqJVV9Ede4yixWsb2REDsX8oi
	 GvQjv0fd1pBegcjUdbeO+Y9l/cF5MFT1D3pyyKtY7MVZbx4xpQWucbJz+J0XMbxG83Hbw
	 mjCBobDK+0jyrPIh43a/RQUXknHKRj+Q2bHRyS3+5iCkBZd+xG6FD2BattV7iJBiEAIZg
	 4eGEkJIbDCkfjKVa20aiexWhV5h27p/4cXnqReN88u9ZQMLeX082xaFz+4Qw/JnKOyujo
	 VOVGMB70yfovVX6dIZ+tOmRPu8UBTp+39DCF+m6KZmRVI20Tqqnv65t/9YCujy5YobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaD1Yg43;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10B8606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaD1Yg43
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso83836f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797678983; x=1798283783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkAdnyr1CogkDrPR2+gK+3r/bw4qB0sOXOGihC1fG+o=;
        b=iaD1Yg43GvjVybY1Yu7u+XJnWVHCm7j2c3bM29V6SNMO4NQjOc+6XkNft3JikF916L
         rN0+PivsO5tlDiimIZQAGNE8VeRjA1tWQ+E96yNAe7OMHF28azbMraP9e+i0xJQXN5eT
         XjWVDNQ/2b84qzabkqxuFogGZ9i68V41ItjfFzMpNLyyIK9Akpiz2P9cBD/Z84+WkLhF
         W/x4hchaFPPZNpSi/TmzM0fOS2M7rcftKP3dnKyRRfCOes44AGwjKZerdgl+W2r3sxlC
         cC0UEuIV2d1ga3id/mBQ8MhFrkpK/pmr5/UQPjl5DdqZeypaxMZwYqps75cjYfygAPqb
         ZB7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678983; x=1798283783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkAdnyr1CogkDrPR2+gK+3r/bw4qB0sOXOGihC1fG+o=;
        b=UiX7KhYc992OdBr/36TdwZhYlGkJw2sudJERwKmW1LznTtswGA4aXg8J8+rgSj3Ek3
         dnmfpg8brEffcvuQj2AOFkvQKPuMAHPLaMP9FQNTBNFw55783DGFfiC5IGYHUim59zzL
         ne1ddo4bPp+qTnQt21b/WmxxS3L8L5eYnHwmNJL5Ss8wWfK5ZXCvfm3RNGCl/Dhoopy7
         EYfvH21NJQI9QoOh9i+8xJqMkj7B13+TAMXMNAusFNcR0atDjPJx2GAaF3yP/mNp6Ril
         SndVyfmMC933BsTp06ADCbcQx0l1+RyK2TZIz2Hbpm4bjGSqQMRIwyXpVb/B87LGMQqE
         x8nQ==
X-Forwarded-Encrypted: i=1; AL+hErF9PLeEy9IbeCssBg0rSHUSiA3Xwq5yAGRvknoL/8n8kil7cZFWCU/yglUdOckFAY/Mz8XLkl7JXj1vIVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHtDAujLpdXZjzhYl+MMAIjYS0cGxdV2fnvI0SZdFGenaoiRXb
	nISHdwn2ocBDJwr0tf9TGAYM6iwTKmBMZp0wZWZ1YNYNmmrOvOO+kwgS
X-Gm-Gg: AZFdTZfICQAjXt3slD+YIa1goqpk2+juEuilumbiNjHgBqhb/6ZSTF5yVKBe3Qu1x+T
	tY3yYLytca/IYhCKK/rLAh5QrH1iFGIUQnQgnDrrZTdKbms6IfrXj3vXBHTS6/tGQC21rdBgH+e
	raeuqan302MWua5WJEKrq7fppsbRcnscan7epw8Ue4NcYXY7KTVurJtqXsV3Gyk5PGDpSIDnUKf
	O4E+esLTOZC9q1N8ndfdcAktTcGwXhDTAA1/rI4zdIiLdwcpLctTD+5NG4Fqjnbeu6vrBL/ENkL
	U8f9tu+/nE9tln5mspnqGtihzuxnQAUYZC+KnHgMSBmPQ1ruVJgLoiYCM40la0Gtqgba4SP4TFJ
	IYftrzrocfyoGec9eGnXnl5EG9J0TXGblZ+ou/aLYpvdwQqSbnWOInO72uAYHGBfR8NJs0WcwdK
	QrPE/MypFiOXZ4Mrd5A8ozENvdWLvALCu4PFKnDyw76IESFVgE6TImayr3UOWhLkH7+geT6ML8U
	Ct1qtn9poYj8q6ZMy36Ad4o2TbYKoa8je619sDY9LezUTBNlfqsryFeImvzopN48vA7Ivo1ye8P
	xrCR7sXC7+cfQBvCWY2RV0PVzOMqnoYBvZ1SUCv5EYNEg6/M2dDznvhJFTyOmiy5SGrnESK+Mpk
	y0yfH6ULlYofLtWmrZnv/yO8XknK+21yllf68QAWmn/8lmKedW+8UboJQZcSw+2xVvuwjBXltaW
	b/xLwL+SfGClmiSmqhXA8=
X-Received: by 2002:a05:6000:184b:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4eee4b00a69mr2232247f8f.49.1797678983031;
        Sat, 19 Dec 2026 03:16:23 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:ad2e:69e7:ce:7738])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ef405b942dsm1486064f8f.20.2026.12.19.03.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:16:21 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Rani Hod <rani.hod@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Conor Dooley <conor@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] riscv: Add support for rva23
Date: Sat, 19 Dec 2026 13:14:08 +0200
Message-ID: <20261219111556.1126554-1-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9325a1ab-62e7-e61f-ab55-cc06b582a23a@kernel.org>
References: <20251210-profiles-v1-0-315a6ff2ca5a@gmail.com>
 <9325a1ab-62e7-e61f-ab55-cc06b582a23a@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On Wed, 14 Jan 2026, Paul Walmsley wrote:=0D
> - Continuing that line of thinking, I think we'd want to see some=0D
>   performance measurements after these patches are applied, on=0D
>   hardware, for both RVA23-specific kernels and non-RVA23-specific=0D
>   kernels, and the latter on both non-RVA23 hardware and RVA23 hardware.=
=0D
=0D
Some measurements for the part of this that is about letting the=0D
compiler emit extensions, from a non-RVA23 core: a Siflower SF21H8898=0D
(XuanTie C908 cores), where we build the kernel with Zba, Zbb and Zbs=0D
added to -march.=0D
=0D
Kernel 6.18, GCC 15, software crypto in tcrypt at 1 KiB, speed against=0D
the same kernel with the stock -march:=0D
=0D
                   +Zba/Zbb/Zbs   +Zba/Zbb/Zbs and -mtune=3Dthead-c906=0D
  SHA-224/256          1.41x          1.48x=0D
  SHA-384/512          1.26x          1.33x=0D
  MD5                  1.18x          1.45x=0D
  SHA-1                1.12x          1.17x=0D
  AES                  1.01x          1.16x to 1.20x=0D
=0D
The stock kernel already uses Zbb through alternatives in a few=0D
hand-written routines, so the gain above is from the compiler's own code=0D
generation. AES gains nothing from the extensions; its gain comes from=0D
the tuning alone.=0D
=0D
This only covers one of the cases you asked for: a kernel built for the=0D
hardware it runs on, against a generic kernel on the same hardware. The=0D
extension kernel does not boot on cores without these extensions, so=0D
that case does not apply, and I have no RVA23 hardware.=0D
=0D
Charlie, the OpenWrt port for this SoC carries a local option for this=0D
for now (a free-form string appended to -march, under NONPORTABLE); I=0D
would rather replace it with your framework once it lands, and can test=0D
a resend on the SF21.=0D
=0D
Thanks,=0D
R.=0D
