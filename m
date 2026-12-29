Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798572264;
	b=1M58qNkk2vYTqyxkiH2Kji4MQA1pimn0JRPJyWfSQfWHCkCQkL4znryPoS7lv/7jVNNW
	 L58XlKAuXrH38vMjCqurcSB6AmtaiPJ+4wl4ddwkUkBGschNU7GimvjWcsY8eWgy+PR9U
	 od84q8Gew9Hsj0n8gcsw3CDa9AYGmlsfXl5ze4k1VJq6Nq6wtiMTcPXfh6JSP9f1GSsy4
	 EwJjNutKGu/uXysRODIbAyH0rMe5Gz69YuHmB/eI8mQVW9X9Z8jD0ViDjUoQwg83Z9POl
	 IXStiLjQ1BI1+9htCKBzBCEdWKlM0zoS4t7VnOP80Y2/uy+frZXO4WmgNBuGXw8AboA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
	b=zRoheffFML1UFKAbLe/RwJRDoHcIfCe0NEVFRuyjqakkpK6k4a1QrKKpBCCB1DDbMbpM
	 v+KsWEL0GgXhj2dGunk6sRnnWkOVrdySKrtMqfhLsuadt8SVawYM+YDH781INr5tKdLVz
	 rWDiFP2yzAhcjBNvfUtCYv+CMZjUi/tlft2uHX80DRQLhDeWGroV+E1ZVMEuLMwwiPFay
	 1mBC6t6lRGZbVdG5UDdn4wja6+yI7e2sopfLTwok/KozDMuX175o6JkrFWbvdyqGPVYSs
	 gwVkXM06HC1zJ3l4VGZetIqJUTuCw3FyXk0DlD7U0r1HMawc+pEtsAyiuKAhal8Mv/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A7Vlmnr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B893F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B893F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A7Vlmnr7
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48ed188ee81so3710680fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798572263; cv=none;
        d=google.com; s=arc-20260327;
        b=gidnfbXwhC33JTqC7ecZmGcPjEA/XMI5gd2ej1I6S7k4HQW3X2sI2i4CA1Gjt46GTY
         apg8pnkZY2i0tGrUw63R3on+dWNJfwr6nfdDHtpFZNkhdaW6CQ4+cxBViD/vWH/kKef9
         PYtuFshl5gvKV01sL60D3lmT8dUbfyyaGkEmzvb92OOGG34Z6pQesmZeiwyX9zc0jLHS
         ZOwVRHjuoZA7MEy4yD8FXhywjAyjjAmHQ7/XbatH9nAYv/Gxv/rghpN284H9px8I3Un4
         pZgtOHojrdTaspoeCUCIlH2wMBewloTJk+TYS9hnE0cbaSV8SUaaGfOEUxJfzr4oPlGv
         PsZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        fh=lNWtjnaZGRS317XS/kw3UGx9XwBtgBmCzXBiyN40PDo=;
        b=lSvbTdfpfVeS29MuHjr9vaWi58o4W/cPXE3Pej3FXnTuIvR7Rrfx6KjJVGr97Vzz9s
         tEM2iqlA5FcG4b1EUGmShkf/A1Rwgp2iUG7II9z8ABDmXxnoVX4ySkzxquPC9DpezpSr
         pHJWJX+q1rLgeU6Rqm7Tk5pMc2euGI9uRVd7/hLi4PzIZJRYIBHIzSJb4HsIfnbDWcPr
         K+Z0wSihGWcC+svnxn7QAk0kmkxLtvC+5kbOTBgyYIYoDXSu5taRAeuPKD5DjwiW2sgv
         k+XgEMnMtd19Agln8gNL3TL0uWWHWTRokHb275R4VGDM88aW+ul96V57Rd95LL27txOU
         tYXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798572263; x=1799177063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        b=A7Vlmnr7+QjW31hWn2bi9mdQECRmijtQXk/x5H3iWmldfGMaWZw5UEjxYdQzPuChd2
         OJ6cJt2z7A3OojhwOD5gw0r1rX4OVXdBvXR/bYZqgyp28bDBOVcBPEPQ29oSMZehgm9+
         UdUNZzvzFjjoO2zC9A4aQcMi1wmMb2jqwjkcMGPiXBoZEL7ySnXVeGhb5e0GZZWa/MCI
         c4Fz23m2Ax+4+MidaXtJLP6pBhpV011qSoiupZsSKw/+r7pfmN98at6sSiga/R1ouaWi
         D0wc8hDBs+juZU40GURey71T+YKrxf2gwNBewllQ+WCmFL1zcDgoCp107d630eODT5/v
         o1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572263; x=1799177063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        b=L6u4JMVKMJnjz/8KPe5MKxw76v3LHLt17A/RVfwjz2uBi1mZITCi8Za+Ys+Ni+bD56
         +9MbLA5ojog9nZlWvOMrtviKRqIt35WcmY7l7IMR8wlN5KCnKJ27CwSpuk1CgGtyN4m8
         +hEOvNdXI2V4ofcWux7ReT1OPP0An+fL4hS1decAIZvHMTCxj5O9x2nqO3lIOm7DYezW
         lDUrklp/ZkWc5UF3Yh5m9dpH7DT9nf4yL5Rv4E9eCstTreV3Aq3ij5rGHFZi1D3rD8Sd
         ZoKWnA0tIvYet3TdlsC0ekAZ3JNtpJYvSeswtTzVZdOcEXefBb7QFSLVfVdRgeY2MkE4
         xrfA==
X-Forwarded-Encrypted: i=1; AL+hErGvdX0AKFYNMPbOt1dbBddGGbYw7oydxSU0hxgjK/VDZvcadhecyfdu8I42bLCYY0QGSvAHko+Eq/3YRPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyeoKl/0Bcw3Q/92hzcBRpyihZVCfNw4ZlABDnXqlcPvfr7B0W
	vmg4Q6pFsR9Wh7SFi9a0l3iBsJ3WwltmkuWgLD8bLCEpNE6VDpFtEAvsTX6pH85juxMXoPWG+Ji
	Q7GZl1II7BC0IvfouH53NqHk5a9xu9MzpG0M6S59c
X-Gm-Gg: AZFdTZdwsXPc+TOUsuZR2f/ba11FGmxUp0m85BSohCNuADlryRzIkdv2IZjnLds4UQ9
	fxOvt5Se/GCuOelwg/t+Jnl1dri2nh+Buqw14tZkIjOCvWQVQ3+9WRoxf+XM4fansB7z7yyhr5K
	92Zy8YlhNx9gRMYdJaF7J5gAPCEH0KmENZySyciupCD880heH0aRf+lx6c18wi5jP8lVRaNINX7
	XkAmWyvgMSSTMew7YoaET2N9wa4SLD7EGsM79CDbqp3YQJhyoay7hKZLvyRkooqLBsjOuhVhHL4
	jMaIQMyegw3SQETu/XXEOdof7YTUTSVWIPu5dUbjrrOzIMlsPzQnPJpp7p18ya+AmEFl4FSYErn
	g5JlOhEzYo60SOUs9qdgZYRQfYqB8kiPhkCX3B+cEMEhVDzrsGjuB2WF2zTuuplXfoxhUqoCC8x
	j0oymSi4us+1Y2pbBcmIUcYdkPqtPAk8cB6sdJfTrva/NBUyzvHVTSpHzVh3cR
X-Received: by 2002:a05:6870:678d:b0:514:ed1c:2880 with SMTP id
 586e51a60fabf-51a7703487amr22099127fac.37.1798572262198; Tue, 29 Dec 2026
 11:24:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
 <20261217225428.2470806-3-rathodpriyank@google.com> <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
 <20261229192116.148884-rathodpriyank@google.com>
In-Reply-To: <20261229192116.148884-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 14:24:09 -0500
X-Gm-Features: Aa3M54r1A0BstxizNmVpU9R2KtBRQx5pOwhoYzmyqq-B2UqbjtsPfKysUuJ7Oxc
Message-ID: <CAHYDg1R5sNsR9C0q8wF5s-xaLmfWZcnoT=PS1_hk-XFxFkeCFA@mail.gmail.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sounds good, thanks!

- Jake
