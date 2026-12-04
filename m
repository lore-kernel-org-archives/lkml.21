Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351521;
	b=chXYTCBPE4NfMEAwGbtgvVJS88TvsFJAv1VGLrDjFwQ7OqLbfplb7OEw++ghnn8mZvSL
	 SkCx+btyuDtMJTaAXJYrMu/hogp+qjRjhfmpqzPNwGi41hB+ICT685lxzs6BxpfsGBhrD
	 eAKjUYdgKwCXfljpmrznTlwXr/L85efbFus7IcR0l6bfxWPXRQDyla4uByP+zw0VMfAvK
	 EDY7nKBDFURAPdMvT4qB9c38+hwlxR+xNp9Acn6LYeEgrMk1nKsLjrT1HtBosujR7gCWI
	 HoyTnfiiol0j0KiI/LfHKr28/KJk8aSLE9vHdtpd5GlL8EUXwSbxCPAl8cRbodE4+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351521;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:Cc:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=iKdOKKOKPx7d1UmTjuIuCvJIQoESHj5QRlRNPwfNu2M=;
	b=4NV3WXALD/HRzS/WJbxxolLrSDTOtZk3Z0ok6Jxv8eMkXZWFZDsbP/vqHpiFuDVlJ0+a
	 dmqeEc0RrdoNlz4tLJk8nrAYZ6ydl7olDkel5yZS7fqlmHPYkT7tRxTH23Y+M8FzM21Ov
	 bmWQ27nLKfB0nL+w9xssKYonohSwI1xzOyUGrkVFDnl/vEhA70AZuheDZdCDixqO4YJSZ
	 NTmwY5cJ69JqQw/arIFLCdG/1K1npQ8BP78RjptJRneFA6aaQZdaTaatMU+6GfLjZKTrw
	 KC0pOQnnwWfCtDmz6EDk5P/YhNxtpUjVKQbyq1B+/6l8awO+tz1WWqVnX9lTdZ7A7TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnAQOalI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086BD606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnAQOalI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B38E1F000C2;
	Fri,  4 Dec 2026 02:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351520;
	bh=iKdOKKOKPx7d1UmTjuIuCvJIQoESHj5QRlRNPwfNu2M=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=MnAQOalIBe2aQzC4WFYHvzTCwZfPsuqOtXqZ7Z1glgqWk9sE1hC4grd2VxOu+DUzA
	 fnL81zfHvqHxgYwX3DjQqwL1UdU2lCviZp2St9dn6+OYPwnum7vG6uLA1we5QDUeIn
	 f6d/sdeRFx2WMXk/KLuuZoEHVBqeAceqU/olbkEC5RmMpgma7EejAzQJeweaMXqbi9
	 5Ra0Mn1nBbaadItDFsIRBjp0+2xYeq2fG5jSNPcWJD+XQ5tYBRJQ7ugg2ExMJ9MXoG
	 R4tC1hYY9pDDlFPS1rEMD9SAT5Bxz0RNSjLNvuoHLB2H4JOG7kE228zemhhTCtNm4c
	 /8yZFC+buu6Gw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 02:31:56 +0000
Message-Id: <DNBLGUDSBXWY.3V6UK9J98CUVV@kernel.org>
Cc: "Xionggui Chen" <chenxionggui@lanxincomputing.com>, "Paul Walmsley"
 <pjw@kernel.org>, "Albert Ou" <aou@eecs.berkeley.edu>, "Mike Rapoport
 (Microsoft)" <rppt@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jisheng Zhang" <jszhang@kernel.org>, "David
 Hildenbrand (Arm)" <david@kernel.org>, "Vivian Wang"
 <wangruikang@iscas.ac.cn>, "Muchun Song" <muchun.song@linux.dev>, "Guo Ren
 (Alibaba DAMO Academy)" <guoren@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.dev>, "Nam Cao" <namcao@linutronix.de>,
 <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
From: "Troy Mitchell" <troy@kernel.org>
To: "Xionggui Chen" <evers_chen@163.com>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Alexandre Ghiti" <alex@ghiti.fr>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261119050049.174124-1-evers_chen@163.com>
In-Reply-To: <20261119050049.174124-1-evers_chen@163.com>

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu, 19 Nov 2026 05:00:41 +0000, Xionggui Chen wrote:
[...]
> Without this change, QEMU fails during early boot. With this
> change, the kernel reaches root filesystem mounting.

The temporary identity mapping dates back to e8a62cc26ddf, so please add:

Fixes: e8a62cc26ddf ("riscv: Implement sv48 support")

With this change:

Reviewed-by: Troy Mitchell <troy@kernel.org>

--=20
Troy Mitchell

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIYEABYKAC4WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxImHBAcdHJveUBrZXJu
ZWwub3JnAAoJEJgJ74D5MzQvZM8BAJs0/mRkU3Mani7W6s9lGHGeXT6iD9aVO/TX
B6nUx9NfAP9O82wUE7nhuVLpqkhJgTmT+VrMFrIC+VfpvNMapZR8DQ==
=yBm9
-----END PGP SIGNATURE-----

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4--
