Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159659;
	b=DA6V4nYWSRhQ3cY5f4rEhwYovf+3mk1uHJ64bmYU/CxX6oBk1p4gtPoRgY9xwvuBIN5N
	 xQ9wabte5FL6IkXjLLysJzHwUQr56+n2CnJ0eHYoPM20uFqFLc/rVSTeOygosLGOGHR2V
	 AUaQuRo4mDY7qQB4++7PrJAU7CZKFN82nKSG+HfWMXFvsY1xWgXBL74xi86SOYX5LZr4H
	 ewjSnp/ogSjdrF9sde+bJscLqWWBiwRoaMcF+VugdVNn57bsxCHL3Ayk5U7B93sdLitFk
	 k1HCN6mD/BZyjr9Bjs26dO0u0M0tk9vmZV+kGtSnHdEYXmfJyJgXG3a+DD5QHwgI3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	b=rizkYADQ9IJ0qp2F0r+IjcO1GLe5/8+ekpuTL+DfO6otq38ShHar/B0bjLEHjTXBJWmZ
	 YPVwwnNNJ4KT/6RVxwnuL8n2ikdaiyuN5qTbwFl0zkxJv5CICpTNzkjijERlox1e4OT66
	 Ed9ZB1FAEnPRjMbGiSktdno5iVM1olcRKbYthFLDCcq3OpBOdK6vFaFwsnreTne1C9YcI
	 3OUnSjs4wTdDpLBWRzG86uw4wk/wtfqZ9LOlasuGoc62Wg+GHs4yQSsXnWQDmphxc7NFD
	 JQnGH0gCvIaHUDjewG3liJWJ2JIRweTyPpRF+1cBKSAZH0dqPiJUMFpH4AAlSQPBbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F41606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20CA81F000E4
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798159659;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IcZ5ilXuR9Mi2Z4HqOOWCbmthy/TotDE8z6rFm5SvhLsXw0fAvkOyP8D17g6qRfhW
	 PWYw8ftN4iO2fyQKMbYoeMYW4uxVC8pPDtoONuI1k8Uo+XuJ2irjoC3PkU8dJwUdX8
	 nh+N+fan1/d3lxd62lf+K1ZddmAQB+mx+Kd3azb/+EDseVDDnFGerNw1fqxmVn7r1p
	 wv5I+b9tkTsMVVXi1yxLdnXIRG0UaGh8rV4Hx6pURKZKM/rPDLTV2WIj7rT5ChfFVD
	 8no3EPKCNuDlWt2I4LIYH9tzLnvKSh6tgu+7Pm8lhFBYSrqLouLhSmtTBFcRqefS/F
	 /D6Nsol7j/abg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59fa9b695aso367442466b.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:47:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGru2fiLMDj8aabXfUUPUV7ybLPDLr9uNY09R6AGakqUH2z76AO7FCL4k6Lz1r82ncku9fEPwk2xEgjEc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3L9wd/TKmqhYWf9n0UHo3mp/HdT6bnJXE3ScEiM+BqCdsm1Im
	65BWXCzng056ldEBPwB/1Ncdn+rOHgGIjvFaSBNCBQLR9WODq0hOcbeSAUh8/VOAi6mjszPXbV5
	wgN8ICmQyH2Kic1Ai1p2kuVMoay0d7MY=
X-Received: by 2002:a17:907:180a:b0:c55:4b52:67ac with SMTP id
 a640c23a62f3a-c59ea82575emr663144866b.42.1798159657752; Thu, 24 Dec 2026
 16:47:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224163013.3317969-1-liubaolin12138@163.com>
In-Reply-To: <20261224163013.3317969-1-liubaolin12138@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 09:47:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
X-Gm-Features: Aa3M54oyXas_hhy6qp1E2EdXNDzJX64nYYSlMqovEC9vbuHDNgsCRdTHUewlyf8
Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial cluster
To: Baolin Liu <liubaolin12138@163.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	d3nchk@outlook.com, regressions@lists.linux.dev, stable@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 1:30=E2=80=AFAM Baolin Liu <liubaolin12138@163.com>=
 wrote:
>
> Windows sizes $Bad to the volume in bytes, so on a volume that does not
> end on a cluster boundary $Bad covers one cluster more than nr_clusters,
> with its allocated size rounded up to that cluster.  Since commit
> 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
> a volume is mounted read-only.
>
> Accept this layout when the volume does end in a partial cluster, and
> let ntfs_validate_badclus() take the number of clusters $Bad has to
> cover.  Mapped runs are still limited to the volume when the runlist is
> decoded.
>
> Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A=
@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Applied it to #ntfs-next.
Thanks!
