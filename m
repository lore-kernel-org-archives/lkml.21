Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176883;
	b=0yjr2LJha1vR1Cv13FFla1YfsCJ29NUKbA2XnKOxmfTOzCAmu8Rw2DfnIAnu5N6tgtLA
	 lqL8lsTRzIjDaSyJYFn4VCAadyH4kbjOkKSxvtpR+c1+Ai+rFt1LVHmiD0QFv69wzUxfi
	 YgYjPGXzsOMEkgcLYepuMhcRihOUBkdji4YmJW7/HjNLmdLt+8YLEWbS8VMJAn81k3szU
	 3/zqZDcs0y5ohwEhkOoikc8riC3XKmFc3ytHObpsos8WBagynfWV3s0XpQW3TbNAW1GF6
	 f1wN2qd03h7JMki16R0R2Lm21xeIbIWlxlcxayxr4anooZPdv0hWNG8EbEeTQpFCwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
	b=UBHSeKso7XRjNCGMhwGv3nlk5rKIVROiAQw6MyAy7YzidJbxlRjcxTUU3VfpRfLAyd84
	 DZ4OSdwPNa0v3LwozEGtNJuzIh6BrLdA44YiBg2mamf0/PUrBchGbPGxDelAiqoHalBFa
	 FY4RKwz1iXlKcp0StPTFLWtjDy8wielulRsajn/RiuUt3qKInyUyhEOubZuE+DM0R0ft9
	 arPo5QkkdPsHP8TobrjDvL9Owd+FumxSj2+pxLlQCXPqxE20/5GuR57SKtCCToDGMMqzP
	 aW0+WcENUNAt0GpPaZczf93Y7kd56pGLimB+08OrF5TPdmvPjnr6kF4cZIE/gipBZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VorvzccH;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09495606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09495606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VorvzccH
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5855277b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176882; x=1796781682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
        b=VorvzccH2EOoxpCQn/FT04YO5vd9/JhIjMrtfDG8dtwUqoM/O9TB7N3927z9WQuCLE
         uk21VfREHm7BpurrWXiRm8Bipo4T/vlo2NU/HObOdgOieBpqR8HeJqC9ouIRUVX7/vqr
         I0bTKu7ofndHmoIZ4mbg1gfUPzuZhx+U+emGooFoXP73ef+3K5PcsboeIgtlWcFSclYJ
         pKzOzMxWSTG2fcUBWY2QPpQC1mch4ZBOHED8qAQvvpLN9tbnnV8gcrHpwX/9p0IB3VCl
         80ObvmOBdzxfBifzKsZVGCVhYdHccrqFGdhpaN67pd6/fb9UyxUfKI3BqsN2KE+ub/Te
         C6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176882; x=1796781682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
        b=j/QlJIGMZo1zFp0l8CvaQwcCUs9ZLPswZd6ATCd6jlTt2KXqDa1zF++tdogRFlt8KQ
         1PVPJHY+dVsOnrthwWzr1OSCH0opZxVKohTCOCWeTHS9tSNgPzcWG6IIFYIw95ei3x9u
         nTgx7F8WY4yqABWNbk9cGqUIjlUsB8B/Z6h6nZ40Q8Y9eNvPXwXZhoXXpeXd8bEMJrsK
         /GZMkRVwqUdF/rME0YKzSLt9BSqCQr3xOfB9bkDtYHgSS7QJ6gzg+JifZ4d7pI/HcBeM
         ZlSktCuw6VtMd6OX/NBfSX6tgiC5vQDyBpx8CkcOIXLhda+QY9AMkVFCJiOFg3+y2f12
         +NkQ==
X-Forwarded-Encrypted: i=1; AL+hErFti/K/jsdP704otYgaBy9K25gYSMXVMKU5quX7LtinFYOtQa/C5bNSrMzAvm1HUY8XdtZQ0uiYax7wNXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z88yjof/KQAPaZjq+Wjm3WD+mdYGcbqTe4OwRI/1aY9CE+aDHq6
	Q9zU6FqGGf8XcF8LbCubxDT2CAGbcVp7Xmf0x5cs6BCfZ0q6Cx0foVws
X-Gm-Gg: AZFdTZfaExYl6fGXVBvRxTmiRInDKxy5HqS/F8Pv4d9vVcSktTM1GcqPB2MOPHfyscW
	vIPmKxSpOfZFlqjtsTtM5tlTKJfyVQuYGKgwja1jLwfD3BRXogtSvErejR0rKUocsYgZyKOdu9R
	zpvBCCTPGmcQuNMnHpZp0iw58zUoyAoyKqXlZDuWOBEnySMPXhrqqtlTLZJX8DQ2tbn0jf8/mUI
	8EJzEq5e4GoG4iXqKUdkuxqtSQb1B4vMOlwC87CyIfllK3P+HBSPpFjR6v6AalECOm2SNYJcXKl
	ZRpCxLNb8lhfFAQ2xDvURqt7v8NiCqbRNFBl52NEvV4pnqCg4ySKB0KeT7FWoXCO3LT2WkrupLc
	p+dQW8M/iERDRMYZe5FBaICzcvpggTrKkHVBHt3atY59qKo4rdmcy7/8cI9SGJBEOXdlTZtzQ+w
	gAhg6cQ9pjsn9NhpAvhBDtaIxMqvUjrpL7RKyu9phEPHlObwHB6dagA3tdJbjYP8c55/jhh5HvE
	0H2zQWGtaZi066V45qmqr3E2eS/Xk2zgRidDyaJABZd6zpSgC5Xges4gr6MzvSGBWPUdz4bgxIW
	a8DmW5aUEs4vQdEcbgLZ1SkGQZxpbKc0rdjg09JXvz12adQ8kv6TZCe/bg==
X-Received: by 2002:a05:6a00:21d6:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8c87bcb7b35mr26831669b3a.8.1796176882119;
        Tue, 01 Dec 2026 18:01:22 -0800 (PST)
Received: from localhost.localdomain ([161.142.150.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm20818055b3a.51.2026.12.01.18.01.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:01:21 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: julianbraha@gmail.com
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with --state
Date: Wed,  2 Dec 2026 10:01:12 +0800
Message-ID: <20261202020112.43567-2-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com> <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com> <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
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

Hi Julian,

> I don't think improvements in input validation warrants a Fixes tag.

Thanks for testing this one too. I included Fixes because
CONFIG_LOCALVERSION="-n" is a valid string. With that value already in
.config, --state LOCALVERSION exits successfully and writes zero bytes.
That drops a whole line when several queries are chained. I traced the
zero-byte output to d6686da814c8 ("scripts/config: properly report and
set string options").

Thanks,
Daniel
