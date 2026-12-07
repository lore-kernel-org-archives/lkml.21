Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610100;
	b=xonZwwGeahEGoYvb4Yas1N2RYWbp6f3Vip+3KxOATDmP/yolMGh9GlAxLf1DpqWDYH6d
	 PVSoA5kJBTvJiS71DHXrC7kkFEF4ypLCjgCWIzr4yr6XqJNmHYMUmOIw9XEXvwIUfWHFc
	 3mst8GIY4E9GMnmqnGg6O2iOme0KAAhzg/g5n7Ndh/u9r2I8SCDxwCowJYxGzXfr09+yu
	 TdEwdLFL2A2s8L8w5amwfChUBuIVYFsF1yWOXGIolbAaW8U6po8e+0JE0e4Q7kGQQy+y5
	 c2NV13KdQONkNjLIWQITedJcvPdWuhu3g9/qqpZniIOyoMgt8E21ZWvKiPAGMjUsKcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
	b=dcPzL4nu912PgLVW98FPiOe1ScXZm6bbRIfuGCrY249t3EM2Hxzoj4Z1Kj9ORufv2E5q
	 Mw4Qwg93vCliGdpPzOlz8jf7aMQQ8Foe8ooRqf7ZmBtEhBDmdCqQU/csM9BTPI9Ja4Dd7
	 KXM6i8X4a5tUkAvvfWZvzV92oxSQUCPqpX25aPxtsnSsCFBGggZI/P4tT4R7sfHQ6uQla
	 KvfJ1FgaL+LvUHwo23tGHdeaBZT3w5/dW8yVSjPHdMTunY9TG6TKsNsKGt4L6IrF9Ypd4
	 TgHnG/ZL5qtyJWj5NhPzGT8Bv70sV2di3vpXQpHA3DUGmDecEHlVp+1TeCDYoqtNS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L405GaEd;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2379606A68A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2379606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L405GaEd
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b32daac9d7so18405067b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610099; x=1797214899; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
        b=L405GaEd8cM5sTmjInagwEu9AYh9IMXFsu8tbTUBngOppJ5zrat5obpZEyFhCvA/Ue
         sfWd6LcTuh0utwdPdHkUBa2Q1uNvDlmd57DboVSt+ei92yELvlhuoSG9oFfNfVSKv870
         vg8oJ+IdGFAebfQm9T3IAuWkMtk+jd+cLm1bQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610099; x=1797214899;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
        b=h1jbWqXea+eI7T2SZ9heOiOFNZWKcbq9jgzD8rmkTpJ0/CITgVF8jJIF2kR2T4zQjP
         Qgor5RFi00llJ2yZhB3BcohYGxvA2KmJ+V4DbyZ8sEBL6qb8N4Km/YYB+fY8LqiFDkbR
         HhZTCzEX/4iVrAAFqPk68L0GwATrRq7aeyFNEx6aJEg4idjl0sVOcu7d1JlKK3zFf7JK
         QXgnzGqwif5k7i0lg4aM7n2FqLi4zRA+EFCnhWogfVA3NbJfHdmgbjEJV/heTE4QUxss
         Q+U1TA1qsEmdasYkYVdLfMS9kLb5kLRB/2uz5YZiAn8zWAEDUqCEkgg8+ok0teUxfQGy
         oAzw==
X-Forwarded-Encrypted: i=1; AL+hErEG5XFes7H4l7kL9rZXZhvFWEn4XhFB4L0Gby6ziy0ZQZrKmWekKbLF1ZdFYkbd9qCIIZsY5CP/5ZCqZec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpo55o7PZndiqvxDGaIoOdwWDoX7JY8Eet6a4mlDdlcDctCPqX
	Rqm+qbqOqas57I3P5nX1ycuXxjGQjFMwkeof6y9PQg8nouO9sq0os5lKLIboHrg7+E8=
X-Gm-Gg: AZFdTZeM7U9nnjH3m8v+Ts8ML7oZ1UfYe/17v+eaJ+qGvpShudVFCLTuN9BBkk9wHqL
	uXuTrCasfEuvkc/AABzDIrtUdd3pVgDVrk/favil/Gzha9RFiAxDa0nfmxwN9c0b1XyMCFo1IgS
	aRj+Gz0FDnOT1PLN9B6BmfTZl5Jn3bs4wS9byG8KVlBJw3SVYTvKqXfpgYrSJCS7yJV+PsmXAXW
	04QbD1OIC8UEplyRoOyV0yYZbYnpNtWo/I3kU4lFzsfrjGDz3AtuhlxWQXR7SLInoipKJMqb2sK
	Gz1eb8e1HOfFtQGnQdqkoFwjPjfF+/yL4pZ99PeNsTUO8whgdv4alST9pCompj6F55JlqcAwcnT
	wLLCftJdUNy3z40QXZy5+xQDoNE0Etzkcps8fOT1qWNo/vT22FIkm5Ae3wjv8ol2CcynIcBN593
	j710ELV7Hu5Rq1kuomMJBXVS+wtwqH2/l6/TDUlPtlZmKMZmLSiCYAEyZ6xZ+LS2rMLbfHdF+z3
	zazeMorExUjXdSg6yOppaFa+ixzmi4Fa4uwtyXZqs7nMrAD8nSD5uXsnqmpTkoaC9C+LAz+pcWx
	5RcrZi4zn56L4TWBbcfOgADqn6iTipkW3o2O4eqt04/MXje2kEDz6xivSQJeyx/0HJxARU2zNg9
	5oddW03bUVY71UmXJBymdyOoq6IA3VtvwoZEd3Y/tYTmc7gBWAIu0KbAPmE29buEpI9ttBbKSoA
	SQczhf6XfMzUGV3YK1QN+YkWH7umfCGaETpRhSQYnra+W+Ba6UHvUIxt3dEes1duS1uw849rL+K
	Qn8C/ddFaE39uqRGdHe1QA=
X-Received: by 2002:a05:690c:6e86:b0:8b3:4b5d:b29e with SMTP id 00721157ae682-8b5f614988dmr50635627b3.25.1796610098744;
        Sun, 06 Dec 2026 18:21:38 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c084800sm4020309d50.6.2026.12.06.18.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:38 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:36 -0800
From: Chris Down <chris@chrisdown.name>
To: Christoph Hellwig <hch@lst.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	discards
In-Reply-To: <20261130091858.GC12202@lst.de>
References: <cover.1795967558.git.chris@chrisdown.name>
	<c4b1dd375268c744b4d72ca40c1150b145669c01.1795967558.git.chris@chrisdown.name>
	<20261130091858.GC12202@lst.de>
Message-ID: <axYYMFnmoihP0Y-r@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Christoph,

Christoph Hellwig writes:
>This commit log seems totally disconnect from that the patch does.

Oh sorry, that's still the opening paragraph from v1, when this patch
failed each discard that didn't fit. I must have forgotten to update it
when changing the approach in v2.

>And this comment looks more than weird to.

Yes, this should have been dropped. Apologies for the sloppy version,
I'll check more carefully in future.

Chris
