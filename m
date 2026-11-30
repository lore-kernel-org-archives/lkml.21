Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051895;
	b=eJh4++bibjvAIB5eIpSOS5TPQl/3L4NIfxUZMgr0ewv03lsZwSlzf8YUzqegCTZmxCpR
	 +7Dd3xtBZzcsI3Cekn1Li3ScSqBkP8bv1Q5bEjHDMbe7INyJIqlSk/uRwZIXrhmb+v5QW
	 zsenLJuBY2eaQOYYU8o/2BJjGvgCu4tufrsvGvBEK7elB3GGIopJ6Y4o6NDOoNHE8gVGk
	 foB9n9toy3gXOZHovbAdMDoYrM8EdsmpCPaGGXLfTERh8Y07C2NQGR3wEbU0MNL+hvoOw
	 NwBRctHEmE6VIU1nJMnXLUjaM11JLrW7XliZ1D08fkxN4LfWALKamhbcxqd1JaAJs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
	b=Wt4In/J1dqJECnQsVOsoGyE55UdRP4viO50+ZYlOslItqG4akc+ClXAA1+saKlWRU6Ey
	 7MJJAzmKFPCazRGHhV9Ee2U6OAeXAQMYEuMG85CB1NQ7lqhkwjf+ZXsq+D7mODsZWyn6M
	 T5p0Nh4xFPmMuhM9VVtociebcI23N4LbgFTW23sJiwVTc/YEH/t0xfrMx0cD9p3KFl2e2
	 cCoMAzC935smMaquJaJT/KSA4bfVhUJCSnew5AH1RzHKm2Z5YwHx/uD0w+k80p7/SGhM2
	 +Ggo54ctHN3xrgS921HozPF7EHLYWTHco4x0wIBMZoi7zGfGMbk8VmCR+jU1NFseHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JCfu/QvK";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC53606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCfu/QvK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4309146a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051894; x=1796656694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=JCfu/QvKTEMkapZxyH1mUzjznzs2ooJpTJUG1ICOO66DzN7wkpbhL36dOkUJj2R15b
         iRn+2FtNoxmo1G4qCSvLqy19gW4IYxj11ANSHJ/6xtk1aUN7EIP2h4ZLRh1WbNdATUJc
         Zw3HgdWYnGdL7CBmb/zwSu/OZv9qtCoWmmZr9gQcy9ONi/XdC93x2vvTa+bk2bh7Fyof
         GYe5J/N5mV+ZWJ33bqJgtl6tk938eXBZmGTxHS6BQk/pYcRGBf8G4xGDNsONz39qMvxh
         aBY1wMxyJ+f4/LtW7wzHBOophI0bBzjLpC4aTzQGIzLPdQvZDS8GIbOrSONsLMRs7e4C
         zhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051894; x=1796656694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=Uj/Zj41NzkLJgcQ60CWomdUG8okw5jnmh44rS/VNJAz0tWLdoUEIrwGd6frdBzjdYv
         0lWI1sBXL5WOeO0FnsZnd3SHfiBJU/bt/GTRQDo13WdLvAlTTAqK1eUAVvUzZh1mlFfW
         BKZZN0GxnQh6wCfFIZqX7tc+QNVrrI/jwrIMN0XOHwhpfuYZTaJ3vQEeJ4wJF1DNXM7/
         pdhq6V2TnZWXoqZRA6vz2KaCkipTNOJHhQF1eiwq8X9XB0BnD3EppkmaZEGfKyuhMwww
         yzC00n6aBRszwxm6Js2gMF+g5KUs/sRqRa/lJ18ByVDmlDer0SWzIFx3nnDzbnzMlFej
         r1Pg==
X-Forwarded-Encrypted: i=1; AL+hErE5ggxfVeBl9dwIx0uRBWfXdYhPdoKwMxKxJufak1O1LKlF0x8tYxGSBiKhucEFPEzGVsUYNhMz/r7GFFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nJaby3d9BfazR1RNylqWozifwSdt8oY4BDcy5JyKh0LCVIqaN
	/59Amincq4nmPlcbhGIZWDSECrTogGCkbc+BtiHNEcbosXJV3yS+erX/
X-Gm-Gg: AZFdTZcrlTBPmXyx5rpwwJ6P46Z2+hIaDb6yGNbAv4tTuRnWztakHqLLopLGBJ3VCbL
	z2x01pCsStcpfATiDr6c4tXFZQLnyVa/XeJw7IBpPKYU19fmtny6GGywUvpGddv9LLDVJSmz8sL
	vzvntf0D2KVF6aH4aESP8G/4sLvFGDLOxSmgmQEQtLFGb8tusErmpsG9ltU4z81RMxCg9FaTVHw
	ssKTiPtPC69WjniuseVoj25wgAybvsTJVn6Ldh1DiyL6NQfcgDBKZ+FwSG66O7s/9jQWZXH5Pen
	xprfoKomGiC2lxgSSgHbnLAdoAOvhKNcwsC+RMD1AXIlLHqncwqGJfQ5EaQsY7MTTRF+Yffc6zw
	VB17XrBp81aSJjV/NQqUJ5qYKDIjfKm2NYf0SMDtHoRwCSgGsEiHFoZ1qL1qvYhJLPJehYLEzIp
	LNZh5uWW+k4/ptZ0E/FBiNxcWDZ3Pys3TDoQlMZywihhKQldvBrZW1/7qG/qiykFEpGmVDEkZpn
	8uY8U3wwqEzieXjnzOSCCKunNvxbkJWwf7tO+2Za01zs6j6zMMmyeQD/Utu4QsEmgrh+8z8/rxS
	ly5NbXWILv1K2uzDL97WsUYwD94kcO5ZID8vfZ2njIxY57YM2vr9HuPC2xvXnODB/qgW/Hs=
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr30372029a91.4.1796051894211;
        Mon, 30 Nov 2026 07:18:14 -0800 (PST)
Received: from localhost (218-35-178-218.cm.dynamic.apol.com.tw. [218.35.178.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm54833941a91.13.2026.11.30.07.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:13 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Serge Hallyn <serge@hallyn.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Jann Horn <jannh@google.com>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/capabilities: test_execve: drop supplementary groups
Date: Mon, 30 Nov 2026 23:18:05 +0800
Message-ID: <20261130151806.4145762-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111164645.260593-1-lylin1023@gmail.com>
References: <20261111164645.260593-1-lylin1023@gmail.com>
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

Hi Shuah,

Gentle ping on this one. It still applies cleanly to current mainline.

Thanks,
Kurt
