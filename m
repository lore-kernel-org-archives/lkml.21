Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797996881;
	b=uyMH0q+nJRJuhodMqw2C+Iw7Fmlh7hpZpoOpIIKjusIH3P7I2XYRvWJaDHfhPXSkw21v
	 fwccbw8rIpOlWNt4hNHaDlX8tQEz+huot6dtSCqRg5IaqG0sOOq80FzoTJa7GU+GrougG
	 C/bAtQoqsknsufIh9iJOBwtfMNGQw0olfbKjY4tKwihhETQ8gHyBTcgXehDx2b3FcSX05
	 tFmcM3Eagfl6YA/eJSDjHhBgHpMSLHKIm4Os09jXpPibk93EPwpb8OfKsuypq7stv2/bY
	 nwZpJx5Tw00m9zEr+BTkxr3yAydLijsp5VickkzBh18A6ECmSa7MolWwCp5t6ycZKCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
	b=mlZzgdD1lLefUrbSj75u6dKQdVU04eQYMQkF55u5TP5sMjc7VIZT/4imMc+F2xqd1Cop
	 E7FJ57ZAnqqnJH5PgigJFZyvxfu4Bt0dpMrZbiMSGwT8DPKEBhgeZUmJRY2iPOV7KCOra
	 4bEAQKc/Cvn2JRtAzMGyGRqf1IYevFX4nQ5BK2vZcPyE/F7v7B05fjN4fexvnAIRwXvfj
	 w4vjoooIPFKgLOq8bMNODgw2OMPQzpyxrdUqbYHHQnQkShkuciohq7Txx+vo3k9jXJnP7
	 blvrYMUsnofViMn/jSv5kCzsQ9n68ynNs7VJrIa7rpkk3iPdSor6LqPl8qRssoi39tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN;
	arc=fail smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D783606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D783606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce150734d53so693391a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996881; cv=none;
        d=google.com; s=arc-20260327;
        b=fbizdmGDOQ/me8XoWuEA7SsJkryhsw+2c1FrFI47pP3RmiZw6APNuBweuaHeXidq4s
         /szTqdE0VNqokOxTvvZkJheUOuU5jJH1pXobenc0JZhs3Mr1096Rz3PgtCib29W4cS7s
         tvZFD1oFllUrE0RfOd9/cwyZZcMvgzJkSpdy1YidHphB6utF0/J07N5ao1cmEpJTBmlM
         2vbhljVP91Gir0rRIhR1OhcJ7Ov1GfJZkohzPxVDZBaRmEaZ+hkO6/E4eIZxbg5jiqI1
         15jXMxy9Ygv/RY2zulPSLYHVJ68W0cgvd5YHv36rV9H/XJSR3GMi4ThdkSYX7c2uQadS
         zj6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        fh=GqoEVIwbyBjofbl5g0ecZk6lFEE71Vmq530PJkd0wCk=;
        b=md9vyz2sKYHqq25pv4cAbD/D+gnHEstEZCqVgxoeOaX7ug7jk/k/I6u4pQqCocmifN
         w90L7XJvrKqkCMA74H+UlyFF0FLp4SKObba4kD0xpEuA+9p/czEPey5wBi7lsgZyJmPk
         jJ+LSIsKaZGiCEYPRBfhQk3JQu5ImLUQEcSuPKY6PyhlR8HzKSySpVtqz/4Ym5fUt+WX
         mMaHMhUNmGB8tx0YP9cDk2VUW/Abb6HhjKTJAVjv204GR2+bEjddupTva2dQCuigF04h
         kxxoQHAn4XgYNTPc8Wm8a1VicUd9vQRO24ncDktUgFlbeKct54HjRaM+aVqi5TxwsRj0
         rRjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996881; x=1798601681; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=L4YneuyND9xY2ZwMIXjrgfkkdOOsi4vvtT09AR6LuN4W3qXGs4zT8fKAzz5U9tfW2m
         bmctxy+Y+jUjAVClqsTvrbBZSgySv1wVxvefuIrDL/KJAWhV1CewGxG7CndDcAWOQnoh
         SstyqhqnXoS4RUkkhIFDeEIQopukqMGk6nkazs4QjU4YtTPv8X4i+RxPmFoerOZJCf48
         EEhYgQFt0tCFb0v7BSVS46wWBELwR8LEU1V9BSjwYV4Ygq5KR5jAshOeELQAeSjlJQt+
         DXGnVn4fYlzlfRaKP93tDvz2UtL2dxsTccHzBstQTzOVUfcR4Stk3GFJIURZ4gtO/fUZ
         0QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996881; x=1798601681;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=0Tdapf0H92lI8QB5DdKODhiArhmKo79mH3pm+k19un0j7v2aeObt+aMjN2KZpq8Dln
         TYtb4eEYgikAK4P/xysSNyLZe1va88cfg+1vi6miu/CS+r9He1Pn9Qaap7LpskAuDLKR
         bxWMJxwKPmlsbDPYe6JxTGTsf6i2vOn1X5oa3R2UNGgMq1rUUDS4TIkAJW4scWRmnMCi
         xL842Qc0IKGyL2Wbfd1J7K6f2iKN5L+arLMbStJlx6Tdah6h8ImkrwdOhXn1862xbIFs
         +cDR2+g+egV3865CLb3rQxhSIaDi6rwZDl9AR/snQzx3JS+K5pH5NHFuSKOjFtMe/Oqi
         tdNQ==
X-Forwarded-Encrypted: i=1; AL+hErFTITL8nv8wyVWvvapstBSZz3lAdy8TUvAbA5UKE9N0aJ4EVQxEILVNOPNe+HPkKaW15VUUETdG1ZqRUeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqG9p8AS5gpSj/4iQB8aX0NRDPl0F+CKZPtXau9Nzeel/rcib3
	OQYxwJC1TotIU6YH2VdfOgvn/bhVfO//0rzwSTYIZjmTwq3AKdmsIYeKo6cqgYVRGgZPs0WdIzV
	johwYIptNf03ZBGgnPAfoYuzNUvXc8YOb9Q+1
X-Gm-Gg: AZFdTZe4Rf4QKa9BJDYWX7M1C57inYKvbpj463LazfmYAZLRdehICzPZAI1EncJ/4tR
	hAQabD+er/ljhtRd6BtGNJzVoV8chnpt9Rp6YYMo+v/Q/jWownfIqN4tBswgSoFT3zvEbz/98PP
	fbef8N9uwiZ1ZIgnqgkYkeac01k11NoMSAi9VsXq2+H58zX0XoX4b/LC+2bETsHNRxxaCKF3Db+
	uCuSiMONkuqmSIEcPiJ73Qf3M26DC86lvbw0A2fYKokSeJRuMp/dGJjR75d59Dfi8IlGvWoAgOu
	tQsrVTiVWpTJZG9s4PSwGaJhC4kGCoBbR3MiQ8loA7NQ4zT5wEEBdpQfwWnt7631p1UsKul4qRO
	+1c7yV0I/B1dtdZ350lyXe/o+7ocFE8Q6g6E2CsL3NjO4C9Xv/0ZCsydDDdt4m2mZ0hZ77UH7S1
	eo1A4b53xc+fn8LXYnla9urD7fTSFxk+vPohitWGH5iSg1kn7WYyMbVFiw8TQQ
X-Received: by 2002:a05:6a20:3c8d:b0:42a:1a1e:7ca0 with SMTP id
 adf61e73a8af0-430de8e4591mr3831480637.74.1797996880581; Tue, 22 Dec 2026
 19:34:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <20261223102019.SUy93zSk-lkp@intel.com>
In-Reply-To: <20261223102019.SUy93zSk-lkp@intel.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 12:34:31 +0900
X-Gm-Features: Aa3M54pFOE28nImt-aAro0VzLlTNEPKprsme7ru9jLWkx9rOkOI7xDccMvEyeLY
Message-ID: <CAHt6fQOM3Cawq5eVL1wNdO-OQ3M4oc4a-HMW1HySQdD=URvTTg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: kernel test robot <lkp@intel.com>
Cc: Christian Brauner <brauner@kernel.org>, oe-kbuild-all@lists.linux.dev, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Wed, Dec 23, 2026, kernel test robot wrote:
> kernel/nsproxy.c:413:14: error: implicit declaration of function
> 'pid_in_current_pidns'

This is a base mismatch rather than a problem in the patch. The robot
applied it on top of its linux-review branch for the pidfd_getfd() patch
from November. In that tree pid_in_current_pidns() is still a static
inline in fs/pidfs.c.

The patch is against mainline at c912c0c963de. Commit 4348bb983c0c
("pid: move pid_in_current_pidns() into kernel/pid.c") is in that tree,
so the helper is declared in include/linux/pid.h. With the patch applied
there, kernel/nsproxy.o builds with nios2 allmodconfig, W=1 and gcc
11.5.0.

4348bb983c0c is not in v7.4, so a stable backport needs it or an
equivalent first.

I did not add a base-commit line, sorry for the noise.

Thanks,
soovwv
