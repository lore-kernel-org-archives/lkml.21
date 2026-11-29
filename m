Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950617;
	b=JsvcsLDlX1jIqoXCtECouo6OH4IzEr+6Qt5lDdnH1XlwggSkxMj5eaBjm8JCacJ8BDC3
	 tuvGKf5VPSySfoR/X+hGcD+iFng6ZVN74Uc75s9iKhbu+hlZhZ/h5VpNvqQDgV7GAxe2c
	 9EkvaksZQ7wIpCzHXpN971znxikiQoWJOtCmu0u43PpjaQkpit9vr7okvo4Qpua8EajXr
	 5cTC/kvG6xZuWMNJUsvwG1G2as418hFwnlCtrvr3p9WJX4fG5bjIzOBOR8nJaRBVxTsgl
	 zSH391qGz6EUDXlITBjjNJdvGjaUZczCA8F85wv34ssZwYXkmv6DCktAemSKYve9CMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
	b=PR5Avj2MjZKh9oho1FFORo49+tfTdry1v1DIeckdnSVTxWaG7+3HvXfQ6YQx44ZpYaTb
	 Ey+4FrJANhjqgckXCtRNYfRDTK2c28P/5TvQybW3EtVeJoXMtey2BSXhPs5pPWKa343va
	 niP7ZppEujdtpy4rM/9fVZYU992S8bx/gRwFEouXPcNo8QoOLoxzmTj+5+/MdwMwdLkub
	 wrwYnSBzwkqy4KL6ZhiD6zSQc+qnsUKI3Y/DKAuBYllWdHye1+sE5xXvLCKc72nG2oPs8
	 Ah09ZeVt3YJoRGZ7zCKhZjnDwcYe/bysYgHwas81IveoIxU/mhLI9sd5Shf/i0oQfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMdxYRPC;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB806606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB806606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMdxYRPC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0621eec70so68141275ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950616; x=1796555416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
        b=dMdxYRPCG1wP+vX02qXbNJe9/DCEuo9ZWcxWvm3j+u8bVHdhN5u9AwxGXAqLKDowMB
         JqiA++FhpB02+3TJ8bE+j5OX0palxa+ay+hFQ7f1RssnghdoP3E/lZOri0KW7fOjG/Yv
         UTFHKj5g7sl/M0C1j6mRPBeVDsNq5lkmwGaPQL4jY6fxUMlqCKIrBe/xkttOLmirlxE3
         U9YFJGl8Smxvqndm+RuZF4+WZPNwUaVLdK1s5L6/HIZS0rWPsmlfOiXvDJGFraF7n3Mt
         s/p3zqZI8MIUIoNXt5h0H4DH+ujfsbHCSuZ0LZ4MQi2rsU/bP0nXI4Tg/5LRKOhA7d7w
         PKkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950616; x=1796555416;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
        b=tDwiimukSrN/PnxTg6j6E61rQHuWTcUWlVSzHmNgJpOyffpnhf4xQYomfZ5sjdtQu3
         wl9M3V/AgG6nz4gOm5BEg+8Etm5iUV4P+yrmvCSXU3hcUIw1aJx8lWLS8WdDJfuDLwoI
         4/3OiyQNH6Mc7mK078bwD9OKvJNP0FTJWpSuLJqrSHTczh16ZKj9Rs8F6tH7iDgnJTKb
         GqCdLY6g0gL2m+3+WjKvhdRwpwaM9wxHNp64FNrmzzQXkHkhlQZdZUIjEiKJ0rnAosK1
         0gNZ1lwdGh4EZBX5V6hmkNChM6rgOXAZDdehgNdYZkoV0uOGIqQNwRWUK8Mhv/IYTzd2
         LcZg==
X-Forwarded-Encrypted: i=1; AL+hErEGShwLieWU46D4pPIBdiUgSIDK54Jtvo0ONaaTsygSnMjJmwDPCllxn9/2zgn/a9+fAmm1htntNsU9aIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SV1kwgttKVmoSnJyJpfalrfHqs/qzFp1hgarbHi8isqhtIRuB
	Qdrs/SBqFuc+wW2FIhZGT+TojVK5266rKE2ncL8pQNG1IXUG6A7/pBSO
X-Gm-Gg: AZFdTZfCQ+O9CRzW9Mz0+lk8oZVYlFz3BG9ONB6p7S1B07/4ppLXtW4anP5lz6vkAil
	xVGvyDiU09NOjdcpoacfBh0PsuqPUcZycwQ4fK4HSdzQsw08zJXgjY5wlmYSrjKXTd7g8ELYyEZ
	+HBYdLDH5XFR9xrUc43+vNZDjfghTiL6oIiJGJgP1q69meptWIFx+YF3O35m/TWoy9ApJauwtON
	bdAC1t9HIZ+8pcsv/vhY7fUBjx6F/kYlLLfdTYwDYLReQBS7fVdBVYSA2YF2C4HAdLrZ/3QAImp
	ugVBIrh53+HmdSOD7pDpRfD7B/QnAPR9DFYVqppJr145VvMkF4km9t4n9OPg4MN4Gjhv56n3TFF
	cQRI66+4MFPgxboDXjk0KSh32GOBZF8aYSUE8drn3zhj4cb8eRyngDj3UdKrirShK0M64u6CSSi
	T7FXC0ylggMmmNOxwf2mqI919pQtICyqpJkj/gb6ADPTQqVR2Cw+pksfFan6kgZoDrjbJ3VE2D4
	1SXdbN82xs9BkJ+K2Ki47KcQQVXyTF305knM+5WK/fhWZ4Ve0lXzsWoJaQI/AH3I9STqGvILEq1
	H5A0hw2RYQ==
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr313953025ad.18.1795950616109;
        Sun, 29 Nov 2026 03:10:16 -0800 (PST)
Received: from [169.254.42.106] ([2602:f919:106::b8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84027sm147760755ad.7.2026.11.29.03.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:10:15 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Sun, 29 Nov 2026 19:10:10 +0800
Message-ID: <179595061046.37480.5045016623478814131@gmail.com>
In-Reply-To:
 <CAK5gB1hxOLss3im7bdPrBZxBzPG14fA0yx7_stB2TXR-YX8z8w@mail.gmail.com>
References: <20261016085536.591-1-viennaoffh@gmail.com>
 <atL8bTDPVGlpZ0LB@nidhogg.toxiclabs.cc>
 <1793882752.followup@viennaoffh.gmail.com>
 <auyV6giI3jljW4QX@nidhogg.toxiclabs.cc>
 <CAK5gB1hxOLss3im7bdPrBZxBzPG14fA0yx7_stB2TXR-YX8z8w@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Carlos,

I was held up by the Gmail app, so please disregard that message. I have just=
 sent the v2 patch.

Thanks,
Zheng
