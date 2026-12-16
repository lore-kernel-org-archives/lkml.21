Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404310;
	b=CQ13C3+d5Erc3gbpXvMs50UIPleFtjfpR4XshcOPZw+XBq8RNV+EgaTeusZ0GCaTWbFs
	 RC7Mza4z+2XtrH07aes9ph/9GJC+FxPBr+DdD59hAogUFeRRMo22CdJ5ArB5qJFzZt8yB
	 2qY368x/zUMDIm8evwAzgwSWi2GKt5iJ1kAjfbYcnrYJ0cqXoBKUpakU3WyApL5fcgV/d
	 iwpTzhvqhMWUPAaKVSE+eRI1i0AV0a4EgX1gTrzf3okBd9gxGr82Si/cwO84yXlxP7M1P
	 3ZfuZ6IhUbAUBuuZ5GypVPBwdkrWM+qGmujtRRlze+IZuIqHhwG4Wi5lB9QsVpgGSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
	b=s5qQEDwoHazW9XSp8kTEcMenfFUiAvtg71THqstqkA7pDq1jfsgWPJf5amJklgfaJ9lg
	 9quZ73kdIUr64V6tX2OLZulkxsu78ztwu6av5o4GUP5f1ztEbudevZw0q67/C4unx1Cyw
	 RjnVGtZgjTohg9WVIGw7A0q+ZJYvLyiF9XyCssSbhguuo9i2LUoH57F7H4KUuuDPfTACi
	 o1c9nDcAmqO6x3T/JJHBYFdS9JYzqp2NPB1LqbS8tW3Nnqhi1G7sSVQIMpvA1CTjz704t
	 Q6hijY9Cxb7Bdr3G8mcP/C9GDCwwefkZQ2Afu8xxNORdcYgckYqBNHDdkSaPcrrXdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5enU3G7;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A4A606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A4A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5enU3G7
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso296067b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404309; x=1798009109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=e5enU3G7qpiv7N20l5DXR/CbfS/phcmlqbJqEfolcOcERtLiKYFi+rOI9z9Txh/vjV
         58iN6fameUa7rn/Fn5H667GYDTroK5hyV/lOAVw+aKAd4ob1l1qM507X67wijx/OVwbU
         Yc/X5jF8PfpZmNNL67iz73VwjTxjYT3Z5JKXtChTYDlcVsR2p6d3Fhe+vYO6s+50QgaU
         jktrq41t+uT/YEwh/xmPgsPOmi1yOOWR+eAEP2btWgagPg0wptcog2Uxr7WND/B/TlAX
         neA0DBTMfiPklRusiq159YD/Im2Y3+kQp8LEgdmxwLgwyOdSIOcemtImffHEdAog/O/f
         FlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404309; x=1798009109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=nMYJlvZ1LT6JM+QD+CEAG7NYpoEV/qaIvl8JUW/E79macyrqxGZyKjcgdJgjXjw6yr
         scpOyXofidFKf2q5KgHKydZwNc7reHftl95Z+7hiMwhli3Q8uRt6NtaxXZcpueXEpHzr
         dAQET9/3Eua17ovRRUPzdXOksygfKoWCCNGtdTyK7iVQh2bqNhkd5swOs92LGp/QES5W
         V8VES+CK1Se+gAhRZ++R2qA8IH+FQVQY86sx+Sfb9y2Jap1jqxVPFjeBz8PXOJb76tt2
         dSAM03DHODH8Wx7Fo8n7tqwbzb0vHcyiHuEZ/Be4HFlX1sTsBA3nYF0DCd0jUASXFzTw
         0uHg==
X-Forwarded-Encrypted: i=1; AL+hErEw600/rvkfbYYCZJlm5mPIb8xs0a4RgUKBnhd1jjr/DggHN6qOha9r2xPLQQGokWl1gvTyLMsLLC8hMD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaisveuWbrM3oCKut68IcpfQ3kDLI8V0HHfcxwgSotmACAZH1H
	960vysh1qUP+iwBRiiXzHpRt9VYUTFzvtxG9lPka7uwzNPf92B8LeppR
X-Gm-Gg: AZFdTZemvHbiYCJmw8VcMM8TGvqvhAw+XrqwX00z5DJhbyX81FvOIL75d4WY+Tp+0UG
	Gnj0uB1hUwTtEf8ayPuULPSoXoFF9HmCbra0dOmy+mh9OjC1+TMOVQw0jDBKXK3GBmH13JCsYjQ
	Rzcr2y6/kkVD9l+MhiM1sMiDjTz00VzZE39oVuzN9+SPhFuUzwVoB3iDLMybmhHLIGxDTkSzfN2
	dSReW/bhTAhjbTdV3Y39WnnpPqTELnFcQ/2nAE7eWG8VQOo61D4v1IrzdY2rfmFet3kmD38GUFo
	0bVILtA8exGyx6jnNwzfw2IqZKByT9ejIJ0x2y8xTZusx3oEBg7+zVUHVhal5qcY/VWF7gIjHF2
	bGAGO82zPP/9S8rMPauErvt6dFkiX72OOzvHVGP/gH0isgYQgMRvkX9+Yi/DBBuZQhcvizB1zqq
	lf5qK+hcF03BTyRdz7eLB+A4WrgU/plGwlpDH5J+5P0AQyaR/DZLsplytTIzY0zIdlUU93U/Yk0
	ZysJRbqXk0l5vqyuUgEZdsWw4VPVttyLcydpwdJpGvpRRbdG8EufaJiMj2LD+WLvs8F+5cMjB0u
	y/jfI1QNwlMTFRtCcO2m7OIVH7LwOaixGiuRcIw/OIhIlhHboJcU25RMjZHiBM0S+Yn5+sJn24P
	2
X-Received: by 2002:a05:6a00:8007:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8f0a3bed5fbmr1161920b3a.36.1797404309043;
        Tue, 15 Dec 2026 22:58:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm3978519b3a.51.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] MIPS: Fix genex.S build with LLVM before 21
Date: Wed, 16 Dec 2026 14:58:20 +0800
Message-Id: <20261216065820.1707267-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261123025645.2385330-1-shingekinocore@gmail.com>
References: <20261123025645.2385330-1-shingekinocore@gmail.com>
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

Hi Thomas,

Gentle ping on this build fix. Without it, LLVM=1 builds for MIPS fail
with LLVM 17 to 20. It still applies to mips-fixes and mips-next, and
Nick has acked it. Could you take a look?

Thanks,
Tzu-Ching
