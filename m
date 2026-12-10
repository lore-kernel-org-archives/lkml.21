Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936876;
	b=QOKL4axfZfoPJOhVtIGB0EyfS4Gpw56vFG8TXwBfYjJVgIZufUOHN6k5FLWNOXPBhUZs
	 QXDrGaSwzIQ98yTOMRymMOffw/hZtuuDeRz4IEseStxG/HS93ZMAsNET0sg5Chp1dAhxa
	 wCiQs58jxCSods6tkjen0AdKGf08CvWBakEF4pDCCSAWpMkb4ZU4hpX09Y5L49MrNkYY6
	 20R/KEYJdZJeem/G5S7HskdKWcXDyvnMYJMipp91zR5MSzy9aCLpHD9JJfVHV62JDZlCY
	 0H+2CSFdFeBk5GTp1+ll+Rw/rupd1fCcQwX97mU6bbB/SZg56ivQcpg4Joy0JCZfRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936876;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sa6EGDxuCm1lepeaD4niM4P4JlUwp52iZUxohc26AWw=;
	b=0T45y32gg3icxwnxUgf3oCmWrb4Dxj9y3MdPoekQ14ooSXBbRwbDjhNHPSW6UQrFQTe5
	 TfvVIVHaYg3nNYfSyjmICAvwVjYpyRU71+Cpo4y8sXWDVZPVJvcNUbM7gSzhkC2dtxCXJ
	 +bXqyKqjaVtI1HSZAP2g3S8xWA0vXfZ/6w5LTIv0sE3XG52Hvvl4PiXwkTSbqRpoJB0Ui
	 MRX2VzRMiL+34eh/cKvyOllpSQv5h50CgAvzkx/0JtldVK02sG38Emy0WjyxHHJxz+thS
	 S/hGbsY9kI5XyVePkJIbxvoxDWFWGXqTz1rqLPMgcqSCYL0o8vSWmGc4ZQE9xwympdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTxPFhMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4751606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTxPFhMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986931F00A07
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936875;
	bh=Sa6EGDxuCm1lepeaD4niM4P4JlUwp52iZUxohc26AWw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iTxPFhMQ3/qVpb4D6pmlRzpUzz88m+FlriJATM8TJ9sM0IT2Q/Do19FdCo3u78Ps3
	 EASjS7wGUMIYwo6IJJlwhfhkG0RW/K0yahwdxv6zoT32ankCOVHWN9UKwUSBClmleI
	 ebMJbDQGgHgjecbjdFSTRa+FO0Q5FlZ1HkcwEgki8sBot8xl8zop392idRbTUePYjg
	 LvfAczcNGBfYgUKgSCNOP9D/EmswNcObItTFt3Ij8kFdjkeLtgGJcULWGCK8jAi3Ky
	 wGgxnLkotpGPW6/GA4rQUwnxyE57mUdwe/p+/JLU+lACcLi29CgnAOX7EmegEEzvNt
	 sFIPK7X7F67Rw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso117308e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFLf8NQhZPXrcKQP4+U96W2BdubPDMb5G/tXVMOYU1ryd5qUlvYQFFFnEbAE+B7HRZY7olr1NvVBgwk6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uETqJO5m3NiKJFOfEEUvf6hicpKtd9kqDE0K12twA+n+xchDH6r
	uJE/sF2WbpeL2buoUC2spJeokVITAPjh9AVlSYftuiCTid4TH9ekM7lSBmFlYUgpZE66nmk6o0a
	gvgUvuKrOkErOJUOAlSBoLhEwfS3rxnM=
X-Received: by 2002:a05:6512:3da5:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c505535db5mr106382e87.54.1796936874413; Thu, 10 Dec 2026
 13:07:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
In-Reply-To: <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:07:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
X-Gm-Features: Aa3M54roYtal1yBClUpuIH3iB98PDamRnUJVO4WuhSVfgy0UEZmjDoKbafaVvE4
Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
Subject: Re: [PATCH 3/4] mtd: afs: don't count hidden SIB entries as partitions
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:33=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> afs_parse_v1_partition() returns 0 without filling the partition for
> footers it hides on purpose: the System Information Block (type 2) and
> images whose information block or data pointer lies outside the erase
> block.  The caller still advances the partition index for every block
> that carries a v1 footer, so such an entry stays in the returned array
> with a NULL name.
>
> allocate_partition() then calls kstrdup() with that NULL name, gets NULL
> back and aborts the whole registration with -ENOMEM, leaving the device
> without any partition.  Only advance the index when the parser filled in
> a name, and handle a v2 image without regions the same way.
>
> Fixes: ff827b4e8d36 ("mtd: afs: factor footer parsing into the v1 part pa=
rsing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Ooops my fault.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
