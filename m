Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492678;
	b=u9U4eJ93ZW3mhgSj13v4iFPp/1GMvOXdQhtyFnqtlPYkZWWX275B7dwaQ/LzuenFsh3v
	 tAImtp+ieRCBuGbcl45IWYqmm9lfRlLd49mpPkdXuRGbpSOUjREUKuL7W2JirN2c3NEja
	 n7MC0f+YmQY6+TyhssAGj0deo0cjOA4LyBYi3ntue+TIgtAdfYzfCgulIx0BDpoXezyYG
	 x5H863/k2GeYvd8Wn7Fcak2JeDpwpbPeL60t6bOenxwndxVb8SwiKBA0oWteCK2v1xos/
	 +1ERKEa1ZJFO61N6zozT/4cQGmDb/yvOsuKfWdr3pigykQGbP1LAScRWThC8qERxATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
	b=bPXby7Ai2ec/9jFZ75IP7VuWOHzUKH49tqv51z/fs+QjOfuCZCrliYRH7MgjoCKyu7ss
	 3IdtnyIyvTplVjNtQdRn4olbhcmB4vO50L1+N4AT1V6YDtXzJaVkUY69xXdjS828Vd3A8
	 VL3iRE8epFmbngCmPaMVQePXzOJNEr8/yOuleKNi436Xq1WVTcXQpquI+ui1J7RZZ6Yyg
	 rK9MrbP+wWQSi4oDrzT6r3JbxqA/o8wKI/f9cz8z9PUDaRH7sA0oz3ywyh6xcomJZoIh6
	 gAlo7J3VFQ+lkj5i8QwHntNthTac9rbG3F7Zs3d+NRnyn4UXBxVipqifzkIzNqHhXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xciSLAfQ;
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82D8606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82D8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xciSLAfQ
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4efa420fb0fso2514446f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492676; x=1799097476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
        b=xciSLAfQpkVProAqabVLM64ZXFJ3vDE4ooZlxza9x1rDkAFNIMEiMVAWQMlfk2jyPy
         zUpHVe7UCIZq+0JQaAGBxoVAq/S3Bi5BZKBvoPhOO4cg9uTdLvVuq0QNJibr+WZQb1s+
         TdzESLf1PGNOlfsaBcmDfy95dGehAVo9UWLSaiwLbt81Rm9DmCytcdiXlDzrkXL7VAxd
         6cOTW/0KIch6TedGbz8lkQuzC2iOsCqxsos81Q3wONuS7RgntOt8i/OQXcmfB76AysZn
         fJ+EwBs/gWbQJHUVXRLHy/S0D0V1jHZ0IRb4fDUBeZTktVrVcyqXctDWGb2neJFjToDr
         jXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492676; x=1799097476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
        b=nwUXpXOUzxSsGaJYxdWqTddwwYVojaLUvl8sM54Ntjd/hyBt06K3f1S2tSrH0SViz2
         906XnI/kdMfjsFVN0MPe1myrCWBH/GEhhZ2SzvxQazthy0JIhV3fL6EbBgUNv/3UF2lm
         gvR3YkZ2A9Ra7darl0s6xRVWPEyq+NtbC/fgfvjml+fAwL79cY+om1eCdhRjF88BgfKx
         l+7tXadynuB97cR5ABiqNba2j18MjGSAcm2Tl/fpHvS6I4SbAi6lzqGmVLsxXgKx1xtt
         odDrCTD77x7lu4WUrfiar095Y1HuaaFOo5oqe86vmPDvNAUozWYJ2Igt+vh9kshc+cvs
         c7RQ==
X-Forwarded-Encrypted: i=1; AL+hErHhDhkZyzJxXLoHMSHOUstUmeL8prbXSDBbwOwx9RJzcV48IVUxyEn09lREROmgGnRUbVBiJgnUswzlsjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg1KGm/rnsrN/rGwqvQCYT8eXCJay2zRCESJmz9spLsZiCEynh
	xW4cs3zWuU1UTtJTZsbT5Vp+FVfHhyi2QSP89f7AXERWcyw4pLNDIX7d
X-Gm-Gg: AZFdTZcMqlPV+L9ijYjoNgDQgw3juuR60qzHRAueH+nme5B8megdSl62MI3i7aLNPgV
	XIkF0vxxzPinpeHbPQslNauEa/PnIVWeaya72AaV5fgUsrwGCC+egyLaUYgdaGts8Lv1jWlVv9X
	VxEj5MjdP3ppIHzi0W5TuKsQQzyN2Nuuf88eY8sfwgDJ7ZwYuvw2bjwfI05bxnR/CBWHEYrQQZg
	XVAzCYltT+vrOeLFJM11qCQtOJcbnZshMEExIHKuB2Xl+y7YG57kqMZjmNyNSA8N2MzayyZZm4f
	EVlpogS5pdYjHJJSmZVKwd4DG8UuYIBRsBnBqkTJOBfwhKFkgRyEilnz1n6ws1HyUnmtUwcJT/t
	U0K65VygCuttesDgaoi9zqjCPhqlrEt3cmi8r4ToD1DwD8mSVrGTyINa0htR307PxgeTqH6O56D
	tflctmdSnqHevRjRe2JHCe1ewuEsXMcWq62oYK76qSF29uVKRhklvsCWyKWFzuMogCFzyinHQNW
	zArz/pYQS2DOYnGp85ZLYDqeLuvpyrH/MSlFc6IQZblovGD8KPbe3TMxUMA9dfsMNa3lajHAOfe
	XbzHgNW9TgsFEEp1MtSmPp7adIXIHoJYo1TF56DUs4NQFug1Qs601/cSgwhJOpSyEyQLR023IPl
	pWgCr0RsySyqqR88UANQvrxoK/7qc5wJF
X-Received: by 2002:a05:6000:240b:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4f005e12b04mr35370360f8f.17.1798492675853;
        Mon, 28 Dec 2026 13:17:55 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm48644131f8f.54.2026.12.28.13.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:54 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: liguangshuo@mail.sdu.edu.cn,
	alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: hym8563: Fix potential stale clock after device removal
Date: Mon, 28 Dec 2026 23:17:53 +0200
Message-ID: <20261228211753.467490-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
References: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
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

Hi,

I ran into the same bug on an Orange Pi 4 Pro and was about to send a fix when
I found yours, so I tested it instead.

I built the driver from next-20261218 as a module, renamed it and gave the
clock its own name, so it wouldn't clash with the built-in driver, then loaded
and unloaded it twice. Without your patch the clock stays behind after unload
and the second load says:

  error -EEXIST: failed to register clk

With it the clock is gone after each unload and the second load is clean.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
