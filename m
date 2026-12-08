Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796753044;
	b=VmPe62E+XcSX9XF3dU/GJhTh46I51GRHEEB8kOh2RYi1TbsfJ6io2/W5GM4c4sFc4nuU
	 0dktL3Z+Zsw6cuF561EWyxYM4nhnMqVPEfQb6dDNwxdTkNzW3nQFPvs8gQRou/Ph+KLIe
	 xwlb9jg1/hV70kvnuv7XQVzCr0COfafoBz1ga/9zHuCazeAxdGd8+FyGRuKtg3so/MV+b
	 GHTwtuiHD9fYeyAaYrYq/CXM4wdf5zjKfjNJajc2e7jHpQ/uy1oWZpV/Z1sgq443G8ub1
	 UMbOIV3SIVzVkVa86Tn/pEuQfImrvT1btO5+oVzMSykLo4GTtWL5tVEB+bOC1gP6IgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
	b=BbrY4lOlm3fQdpK5SntsllB8hUa1J13sImiiD2cdZrK9iX7a+zenan7OtCrFhilGAwQX
	 uYkWkmMN9zsD6evvW2TRsmphZEyh8VePGzXj2HeUMC4nji/9fWFJt48LKK8qZVXiEO+yy
	 soi/Oco9McSRgiYIV8LeMpCJlioIdRKJ0FqxX0NDZNSHgCAyxH+lfRqUtZd2j75Az9MN8
	 ipGinFmyzF7iWbLZgA30N8QDNZE33OsY//GAdF3qRofdxTFksxHS1U76IaaUHfcU1h1ik
	 ahrI8HdIggvNHVtQutNUcX2QefsFMUmap5uMoDZgNM0NRY4BJP4fCwiRjhW/yREPDaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VtMo/nnA";
	arc=fail smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8572D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8572D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtMo/nnA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so79693a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796753043; cv=none;
        d=google.com; s=arc-20260327;
        b=Fgn1znRss2aY+YOmMmWD4/aBVwpkYBsgLBby5XCSpttnWbs3kVi6AfgXqZODOSvszV
         +CuCA6pa80p+PY/d8C0UeKrdGB1yShJpD+iLpjKqytJAGJFx2Zd8wut7AslZ8exdYS3I
         vCSrH038aV/lc8SfdNi2t1f74vIP3iCrOQpvesq3tx03Kk9ZznbhK6Ofb+imkybURKrO
         8j8DdMkkW4kXxkQeyDKW+DhwQQOr6IcqW8+spKST2S0zfr7Nqoamq2UvSlhBomGBURGR
         KjnEEmN8T8d6FcmXtboW6Yb7xWCKTufP6NSMEnDedpHKxxSc2IYEUefchbzXXn//LfvM
         sgAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        fh=IIusTxAzjKuDF4xHIH9//TRDru/YYesB99cb6/CzBUY=;
        b=TcQax5/sJIzttMrWQ5vKa162cAvyT0qbkvh78PJrXKBwz7C3zXRDTBqGIQzeW/sqWw
         /kOv5G5O3AbHnqLypDmDEtdTaUGW09u3TZAHfcdBpVGx1Prx+9HYOm5ehDcSmuGEZVe/
         mfYFql4RiolOtZAEBM1N/NgSRlNzz1mMVqwr+Cfr0f9dhk6VuChfozgE1xYsOd2uaGfj
         PsLrzIAKV/izIVvRIM2HbPpYRREXpUDLE8izHkoX2L5wsbsv/O+YdWGtXK6tk6noIQNV
         OSwQVnAu/Bwikrl27N1FhYWkGnHTatsrFS6lQhBBkYoQsrgY6JusyrtbXSEuS3n7FNS4
         BaoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753043; x=1797357843; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        b=VtMo/nnAvSEIQw4FhF9UuHgIsU1yS2fGwblMvhEd1PSvPGBfBais59U9LGAEuDNAkk
         Wu/3Z7jnc05gZ9DEOIu+PvHEsN/lGQOgxQKUmGtbTmPCI+W4JUMzfFpRVZaWLKYHJVIT
         zb7BFqx328tOS7yp7wk/KIu4DRYsm9WoIqyf5aqWosVsKCJgyWGK3u+Wv5y/uReohev6
         cc9NZ4IMyGp+iVUh2oUX9qc/l9MDIfhDIOmJ2JvNGb5u++zIxrT8PcWL6Jen5GsXaSLw
         FaKC4jrr26JdL9ogFwiKKHImeLazW8xw98QqMR/oAMf7pwSVpjpzANFhtAqsMz9sn0mo
         thqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753043; x=1797357843;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        b=0BcLiuTxBNM2fMcY5DbFnk4yoldXSjawlALMZMTubuQ7HqyuMN1vvI5NE3dLDsunoG
         8Bch8Au+Qd4AzVhgHGxnhr8D5bEmlNEb/9sAkB+EEFeWCzHNTRfMoEBAWn39z3OtSfy9
         jm7s/hNAQABXVm2hvcTUC6tZy7moaPMy3iBgpr4bvAWcVdYRfXzOFYm8U1zjbO3KCUJY
         WQGWE+AGyLEmV26hX2VOMGhTnBM9SXUgv3+cC6DGByLmAMJNj0ma95rT//BU2s0PyIQc
         f3pWsIC6aFlc9jtHsvqJGas8ZsB+Rcpz4sGAG4+5DU2Pgc8AEnhJ2mQeQHH1kpby7wVi
         8DlA==
X-Forwarded-Encrypted: i=1; AL+hErFErMbLhaq1K953TOB8uygxH6coc4vRwuPHmt5Lv47TRkwL6tTjZCHgwGWbi7HoYbSpsSLVbRIS+46p4T0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbSX9KslGW7GYOLbYig09i3BIrB00tYKWxjQ8BkxbcGsRDo2N2
	Nk1BgVffFejYoH6IB8nmyROyrWCtIuAVP746qyWa86ZAlVinkXWO1LYclyS6WgKzUBZpqNqipWo
	7Wp4UfiuV1tlx06L1z1lAAVz3GL73D7A=
X-Gm-Gg: AZFdTZfd5KhqIslLoKjNzroqTG8QruO/gNHNi5TPUcbfMTmOXIK7ZPXk65jqXM5kfe0
	vd7SkOmbdHLmCEDkxI4vazVKhrkdpSxUNutXoC7jM8DsuForcnGmEeZoCnomq9hbpKmoW6QGrDJ
	VOHY6AkkeQVufgUEHxOR2gqNLveCQrbbEMECmjbOu0JowU6h7BFkhNZDXJvDnB2gFQmzwkg22D3
	t8w43SLDmMNL6qRRabCWYk/4Q72omUOPU32iJBtmQa2pqlhQ2m9qSPbDuZ1EUfDkV2s2dmfHIGH
	vAKKBRX89/s45s6QULXOhRVVKArHhdh8BAtG1AJLVA1qS5mjEDUsfMSMRhiZfUnzZnbyz0Hay77
	tUfIXiylEUmb0nDgrIO/342qnknykeBpzdvrHJ9tYos8sLoPBRH2Jh/VckMfa4Nu25qJ/oQ==
X-Received: by 2002:a05:6402:3645:b0:6ba:4a8b:96ca with SMTP id
 4fb4d7f45d1cf-6bcc1356b40mr9168769a12.8.1796753042769; Tue, 08 Dec 2026
 10:04:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
In-Reply-To: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Wed, 9 Dec 2026 02:03:52 +0800
X-Gm-Features: Aa3M54oJnxPxXWCftWWD9o1VBI3C3E62mnGLwYW-i0V-OqQDktE18KqIkEgID6s
Message-ID: <CAD_b051YJ-sMxNm+mCbD0j8==3ph=WHqwNzS5a3SujA528cnEA@mail.gmail.com>
Subject: Re: [PATCH v2] softirq: Limit the BH count warning to RT BH lock users
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@kernel.org>, Xin Zhao <jackzxcui1989@163.com>, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Yiyang Chen <cyyzero16@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Sebastian,

Friendly ping on this v2 patch. Please let me know if anything else is needed :)

Thanks,
Yiyang
