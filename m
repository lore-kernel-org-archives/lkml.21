Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153979;
	b=yHYi6426DjOIQnpSTQFO1XvP9+T55OaU/qgwqmIbZ4/m7Fs+Yi4xGXA1gaKqERWQNmjK
	 39QKUNquwhZ+DiHn+e4WJ9+C5+dxq5s0xUpwUKZsOUUBU4Om+cjCBHhNiGyUvbwdWXKFe
	 NVHo1UZcXi5O526qiP5J617CxgGrWKm1KFvsSOXdWIsjb0Ev0bHvn8Nr6ASAzi2fKLqoh
	 0lgukdJOyrpkxIIrBhBrB5AeipYV9PZ/N0pCWV1+W2Sz/bQ+313baHIeQWqmHeFHD0HmS
	 fCgIC4kX6P3xRehDwYN8ql41PYE+dz27o5uBWf2k6zQVA1dGvIQ0imkn2rFVCPSJYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
	b=jDPy45Eja7FB8OAAx335La6qb6gNFZ1eXnQDsBcaGdGISxsfr6MF6aVrUQtlk4JJ0+XB
	 9si0IJ7XHkHC240d5/AXEdph9zgKZv7y3xxtoMB9arZ0m90pC825uj0R/bWEOMqLuYasW
	 uXDvahZgFnAGEQ1iyTkVB7HQOB61wC6o2Tjkiw3aZy6yik3oIqZ4i3aUehJHoFGcC3taG
	 FkVItv9O6pD643fV2WTjSuDN5xZ4jV721/7oLo9IvQWReHxmN8SovtNPIL/AiTLwoUyHy
	 sZCQSxVrMLiIArNUfcPG91hX19kvcmmEuLV6aDR7pHs1PBKdiTD1vFKj9AEGcZVnbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIgYeTM+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4CF606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4CF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIgYeTM+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so10286695e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153977; x=1796758777; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
        b=KIgYeTM+cTd30YuQBQIbO0TThRtOhgHfdN1emMrQafcNKa0oWWyMO5Lyzjc0meXzBc
         a/arsC96nsTb69YHJ/dDoJiLNvq10nPGw7sjyePzoQyJp+pMPtKIN11UbJJtErgt1LqY
         N1nEbg3zDmsB58z2eN2f4Ncah1fwI/cSqg2bDnzFkzu3S0JwCFbYqRjx2lu/ni2As8SN
         O6ZSvnCRTbx7I1ZquM2/Kdcn4QdTga+PC2WUkNcuKqdjvgud4TLDJMehISteP+Xkqd4k
         q0chnBAWiuEi6V9yuSOex9mn2MXSYDF9vbgSQiwSbTKZ5CseB7KJc2m2CY83YouY6fVQ
         rGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153977; x=1796758777;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
        b=Hr2Q4kQ/5Orjeur2YqyOkv4L9ZDVsdVvMKWsnfb6BKBnor7UeqHOPiU2HXX0yCPZTC
         3SYxQIw1LU4u/ZdjoyRgAaQCIFoFGFyLd3X+iUFawhYZerBcs/F2eP5Ou08DxOp9KPTW
         fe/anmA85DJUruQv1mhOhmRLdrxDuy5g6AnDrU3N7yZcs6zNmHiAQyzdaRApWiRow+uC
         E9hvuBGVT4HHmrK4ER8zRS9WNzY3MEWC2pgx6UZhjZkW4DX2opLhA7ptOJ0WjxlZ6rDW
         IZ48X8HnpP9pgJPy60iFYMBFeKovppE4lyZSUNZyaP33yGMBgH+JQ4EVIIzpgYmnqxgH
         uFiw==
X-Forwarded-Encrypted: i=1; AL+hErEFmJ7PB1tDYveHZXNDGYS0zplE6s2CeR5Rben4YaTfW6sLpornIPmlOhAlDe1fx40OC4ETvG1WNSwYa50=@vger.kernel.org
X-Gm-Message-State: APuU4Z/O5b35A/In9oysMG4lteU51XH7rpC9bUDMXDgXp/VXl9Mm8rO3
	1O2XPGVel3+aHpOZ8qLjPNq5Fze5iMfPwT9FxOiWUIAyedB2Z3rjDFPKJRiPnQ==
X-Gm-Gg: AZFdTZdENlWZD1SwL1hiAKogViJnrhCDQxuQ86aRuuO5dXtLX2LxV84FUR2+A1n6/uM
	DY9vQn07jN/qwWpW8OPuFoMiMeL5QpI1sjKedEXDvErarT8321jBUR1viDAAyE9SOS1Xzi0hST9
	y1r+elg7d91hXVhHGvRvX9kOCJc+XwR7uJnTo6R+W20B1gfZROL/zKRTEj0YWuIH/bDFnRuqfY1
	GnCFp08x9+lj2UfXLhVGHTRGJFCamgEhLlG7FV4KAVgUiWt2gndIzbTiAn7UbIVbOwz0jeVebQ+
	hZ3p5HY8NrSat6n0tstIB4Ozc27f/Pdzu1zupaxRMiZI6QC6eCxwGxDniOQ3uQUWtHL4BPWR9yW
	jjqOo3+CFbwRzfT1RQAePY9CKoHYUaJDx3ysh/OPlwfWu27xdLYnx6Xq9xaBNNTzatvWvC+bi7p
	Rxt6dpHA73U2Nm3BK9eASKNUcEwlX9P+qU9zZAK5nSf5x7bh5/DpfNkyy+c1sM9WhkB3rJfvqU1
	yV+G78hlDMkwzsOCWnRXRwsAlnOF7kQ+bPoBJgHUwQNgnQixu+7pIkeR5mP7TRqfuaDUYLDTEpi
	FqLCvvx1fnBliwABxAd+h4S6PAvnlg1ctFdjzIymamdGdhb3yhzQ66I=
X-Received: by 2002:a05:6000:2c05:b0:48c:698b:502c with SMTP id ffacd0b85a97d-4abaaf365d2mr70307597f8f.1.1796153977303;
        Tue, 01 Dec 2026 11:39:37 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm72932421f8f.44.2026.12.01.11.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:39:36 -0800 (PST)
Date: Tue, 1 Dec 2026 22:39:33 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: corbet@lwn.net, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/docs: Rewrite sched-eevdf.rst
Message-ID: <aw8gKE2wbs2GD1cu@scheduler.schedules>
References: <20261114183618.56111-1-kayracizmeci@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261114183618.56111-1-kayracizmeci@gmail.com>

Gentle ping. Peter / Corbet or anyone that is willing to answer.
Ugh, even pinging makes me feel bad. If I did something wrong on the
patch please let me know :-).

Thanks,

Kayra
