Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116982;
	b=XyC4ohKAUhCpqcqJkp3SA2UafUkZO+ICirw4ovPrQs8nGavbvb/iMFNq7lG0fl/D/7H6
	 V9c/rqJXLxUNsQaqQU3a0/XEGB2FCvRqzQ1tXcWCXEk5j++oSMO1eTyvyVyRl88ob/WIl
	 qc8OQWYpi7OJnwCYRKhNWaZ4l4mQJSTbIENzmSBh0iByn3evFYOpwUywJkHEEJmoFJKib
	 tDYYZWKQPyHkPwuP9dYujqeQgUKeqAQjnci5h2DE0rrrLp9D/+C7iQHcQxYH+A8uUrp8/
	 qNh1OWLe3bVmP5zr4Jhqd8QcixMtaeJmEMBgRGcthfP7KcJndg8XyGI/qcG2lEu9mgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116982;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	b=t3RwYJNnGesg0ToBccD6MQ97p3R5MKSpXxxQ9iwq6i6Je5+a4sG70/gTTaZaD0g8cu5I
	 sd/qbqoCS4Gpov6QdtHZPA63KQUK2cHyg8gyYgVuR8wdiX2ZSAw/y23jY9vHEflFelhaf
	 Rm8PosIF+sbk0+6wyvw/2Ho379e2HUjStbcDbX+ZLIGakPyflC4gALIZeQb3wcclMAO6J
	 Z78R92lXfdzqGJAgJi03hGlBrs9uYkiTAAbbH0Mvec0sDi+oU82FfP94fGgOaHnwdk+0f
	 CWLJMuwbko7bZzTONZ3k6a5qE0uOJWsgUP3tKXX9/McxGCoEWnhQEoNnO8zK1QD1i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976BD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D6A1F000DD
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116982;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FZTzMse+7tk6V9n8X3svBOHYC/Cls5T2xTnyzBqzUlMD7K1xb3xjgqM0W45OxnFqg
	 n/XvpqOfyQVr95b8OA0oqcAEBVSRub1eIUXx4PbIXsdjYMY+t+Ixa371dhtw9NQuOa
	 kznQhuXbfPS7a4E83fO5R27E1sSWynWU3EVt1s0KuDr7NxtZvIt8m1evnaT7vV/DXJ
	 jVc78bZBJtoemhOIm/7BYtpMQ9SHrurQJ2qxL26u3upPgq4f0sRZAFWbQ2M2ax0vuc
	 AyVyWSDCYf086wt8gY3mn22omaqDHeJd21dvH+ocxwKUsGSKCww8gV88GyeOrGuDRO
	 ifNUIwBRJKzRw==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4220354a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:56:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsLQRPkNLeOgcC+1BfdugJn45zJESaPmoJGMpwJYvUT5YhQY9d+ApQ2B6h+NX4yzNJBk9VuW//64ZwXJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Eil8psYoJIqLBXNHHbxPpoxgzDGF1VaoLMtEOqgL+FXRIz1a
	bN8xOOSog3aKhGWEkGLqgAbiOhQmNJZaha/1elup5TwXUwsjqnbfNjtEdFTYlxfstcKHtcL3bdv
	MMXgSGR8rvB+N5POC9tq5zZjNWSMiMbg=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr680192166b.28.1798116981110; Thu, 24 Dec 2026
 04:56:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 21:56:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
X-Gm-Features: Aa3M54odzMrF5U1xfF5fAxhIr_HxmFbi2cfp7_uGDkcD1J6AIer7AsDiyQK6tbc
Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check attribute header length before reading length
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:59=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com>=
 wrote:
>
> The do_next_attr_loop label in ntfs_external_attr_find() only verifies
> that four bytes remain before reading a->type, then unconditionally
> reads a->length at offset 4.  A malformed attribute record with only
> four bytes left before bytes_in_use reaches past the end of the
> resident MFT record and triggers a slab-out-of-bounds read in
> ntfs_external_attr_find().
>
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
>
> Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find=
")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it to #ntfs-next.
Thanks!
