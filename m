Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413687;
	b=B2pEFZW9pipa1THMscZfGSUc88ef45LdfxgPQ4GnAM0HgvhtHvLyG8wkunmzx7eci8Mx
	 5v1RGor9zuY73yTaCL0+SIfDTsIyKRR8TBMXPaFcEDR5QTuuheiCYh9czcKeCNvIeH+C9
	 L+BYw6sPGUjjiyjYxwM8BlMzlQuaJbrNGHgY+TLHiuQunfb4FyZVkimpX5jEvXrZxRgIo
	 QGy2rmyLHqeO0bhA5mX65JeeDyRWLXPbf/RaH+Q9pJwXDP7C+alzJZd7M5ikL396BKaV0
	 ge+689CHlqEGRpYlnBbYwMCwAA7DA7a1DhiYw6ZwNymz93AH2CFjS3mYMIYtRQJxEXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
	b=xed4pw+KROdn5JpPYYYlH+HbsGxfzM9CsFBE3YAFlB/RnZyA1sdC06EafC/KDRVr2s/4
	 F39FpRiogfOFr8Ay1X7n4yPWE+uhOtNxlvA8gBQX/a/IEmnwpaMgPwmEyeP9CFmVs25HP
	 UbSXi5DL9H8umVLbHct2lVW8a5z3bHmCLsTbW+LFwj5xLobcYsaWsqkSpe0nUFawGiKQy
	 2+IcmEZm2h4qcOrKD2pXgqQ3LJ8Fsv/uSPCm99h6pqtc3su60/R7z+vfc8EN+YzrbDn3c
	 cRE4znwxzVBYZqTwA5QAbZvWJ7JtVujnp0url+WXubCqEU4LUGnvXJU2hGRmXF3jATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848B5606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0426a65e0so8539185ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413686; x=1797018486; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=q5IGlpoc2xFLE5ZHS85k5rmm6Z2OfWKYt7Jj4NCPAaIs37SOM8Q8KpZdorpnBBWta5
         SKXGasEbnh1NAbrKoSdpCxIjY99QZNzz9K/R95fXG5MmXBu3ZVd/1l74HlbV7mxDfKUT
         2SlJRnjRnCJ4zwV1ZMAz8lBKbP3/qmN6jXKM/lqFMyCKtHXIBBe5okfIFXSCWH3pi79s
         2VFAXGQlhLcEUtTfHmT8pf1kKn/6Wv5mnFw4nGQL8Re+3pszK7muSMpn8HRlOoDBXkqV
         eox0PT+KUtdqonEHFy4EgR1cVLJ+ZV5xqBIc0wdDvld4hGJ1b7BVutjSMmZeAcX20LHb
         RWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413686; x=1797018486;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=PPZH+wn4t6DCamoUozGDkhWfQlEFWF9rynU4OCuofIlzBa7xglSpdq9g2RDoc/Sm3D
         I9EzO+w4quqxHerTZ30vBkEYNawfjniaRZ+T2R0Pg5duJfql0OSILiNTujYpj/N63b3x
         I27YJegvoRLI3xsGyvXtLNex/NzPxhL4IIBtrzFCBwUVOv65Tpsxv/f3aFlddrO4z042
         bPq7tZQT+maxCg+1q7eSdomNoN79aiW51DCseOOPfjiBIjYRbbn+Y1NTR2ZTwHlRx2Ty
         d1bNoX2kKN3ZNnL8Vrw3WqtE/XDeNtnHlt+mP2E9yff3ny/j1AbNWhBbqoEy+tlVHa56
         uvAQ==
X-Forwarded-Encrypted: i=1; AL+hErEAyXhwcMOAcO11WKu1cTJiJur0wdAK348HXZSy7nIE8Yh6VUgUMbDnLbx6UFbq6MQtWlfJ4kWZHlVFnqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhS5MznxqhySbZ3PD4gKouYZY5QRPpbbheW7aKFpmjCZcf6amy
	XBbcETNZy2gIsfde8HKgz58Uz0tTesxcO1ZmhJhcbLa2fNCFLzopUhrJepHW8A==
X-Gm-Gg: AZFdTZe+ZBinvc9Diq0cBxlNUGYwiLoWkbSQkSiCVWD9jZoXlQiEkNn4FqbD8hV3Sym
	WAu5llpaQ3YVvuOIQXMS+JZquCBmHgYIaIu6ZVR1qtbTwieaRdUZThi2TNUNGxVIK/vmRh1218Z
	yDVEimWF1ipiP7d/j8onpkuUnNnQQKT9EJSl3BsIj7+pV5XvYh7jqZSCA7YpYnubxoFg95R1PIj
	tibhrQe5CRAXFfkcTvbK5z6Ei9GUD42VMNBHxMhzZNhH3Ud6w2MnPBjGbi9qlRYpqNNbqc8krUg
	PtYOHFkUQ65RV6f+WPdgNbfNAZxkNdSgeCwOj+mqrzsMxHR27UscySSZGi5215AkoKZGHHOnlIT
	gdBN34AvEMPKUBlJuFu2Hu/hqssDjPHtakMMgvnhCygjECmmAd/aA8OHhGP1X3+db0svBkRwofL
	uWFe39F/DB8acUVdxFBUTp0lxPMKqW5UeyQ4njOH4f8EkWussc1/3Bb1nfkulpfDuGyJdIIHysV
	1G/nvYzraR/6zXYUOlpWKMlu2Ek7xEwP179h7TmbE8FQ/MPbtCgA6rVpNBaVa4Zqh0LFFPyWVSB
	D053wyUQLQWk1O8FYNISPzElsC/O1rAqjqbIyN9SV0akJWFnBXGVY8Pd2W5bPvvRxg5nuF5Dvm3
	r2haaKdSVaSg/lo45E0Y/A1pqNk7TezuBOn/c/apoAC0OppkHfxHD8OM=
X-Received: by 2002:a17:902:ce08:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f1ba0fe22emr23607945ad.26.1796413685409;
        Fri, 04 Dec 2026 11:48:05 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm17689685ad.9.2026.12.04.11.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:48:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:48:04 +0000
Message-Id: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "KP Singh" <kpsingh@kernel.org>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, <bpf@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>

On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
>  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-

Pls do not respin due to bot findings until you get an ok from Christian.

pw-bot: cr
