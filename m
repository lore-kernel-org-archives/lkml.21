Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118326;
	b=OXYLKxx89BsQ2fIKZPSjZs+ppp6hogRcftvurJPkXdLMjGxaPdSLJkDHMbE4gVwXr843
	 ttJO23zvLEBx7A6YBOv0dfeNuQMTnmkIzIRJWX2e5A6pOuExc7jVcsSek2mHnLdK1Yt6j
	 CmJ5sDIqDq2t8UCADfHoIq7ITaRtgOsMSzIHzzM97GSm7by+zZX7RDffpCMFSzMgA1Wwl
	 5vFvKk9nRUSJRDyLpEGmxmsoxmPr2hdqRksXn60e7WFTUzi20MyF7wD4pGCvAADt7Go1h
	 io8tCSBvUKkjfZFJm/uCLl09ODoghIzGg85R18IEHwzjnBp4ZtIrZo9haQLjisnO8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118326;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=GzhrGiJFyDwu6KBJ3gCwVNGRn2I1V2PrUPn+0VzVj8g=;
	b=e0Nua8adll0TGS/Pl9R2FYOH4nrRIyRg6Rr+s8/zHJiWdk4IjKz02Zhsrr7RxUdPAHBT
	 9cqQ6O2DbfQ063vuHGM4EmeJ20vCpaiSQTAeze3PclT+oOSSCuVUuMNzNosZy5ugm4yPd
	 YW9BqhDP74w5XfUIlrujHTjERTBAASotPELLauvDaaI8VCzxtcHqFBknMDX16Bs9V7fu1
	 aCZh9g16/HceNGIbeGpU4QyHjZKqyDkGscQO4FLdllHT0MGtx8GCeFbwNV/++/+D/n7UH
	 OTxSHVHP2iv/RGNQY5jFe5gIfhCnbXCmrLof2wANZ5QbzJTp3X7EGY3pAGwq/jPeGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kij66E5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31B5606A31A;
	Thu, 24 Dec 2026 13:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kij66E5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107461F000DA;
	Thu, 24 Dec 2026 13:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118325;
	bh=GzhrGiJFyDwu6KBJ3gCwVNGRn2I1V2PrUPn+0VzVj8g=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Kij66E5dX/hUrZJyLB5wFBjfCm/a6EG2i5wI21xB22zLK+u/7keCT7abnOaLgIL28
	 g29r3VzUerVzdNFaUOgSy6h55Qhko71dcc2g5sH71NTTDJ2Ow81SZKzzGTYMORNRbz
	 leOpEVoRoFr5IFxmMvf0Gffw5itmz9XxlHx4cQhCAswa4O7XgyGSzmGiBKGrVPwkUQ
	 5ta7KiElnMtrd/NtjIkV5W++UGMfXrJoGd2wQwtZv+87N0IB5OlJm4TgWX/k/XY9RD
	 CBBurcl5a2L/CK2CJ60fLSPxaeCSC+E86ajWXhYHTpG7Nr0EeFSQSvlBzteqyLzbgR
	 3t7G+UMkF4Q7g==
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
Date: Thu, 24 Dec 2026 08:18:44 -0500
Message-Id: <DNSZQYKAH6H5.2FYIY4IF7VS9Y@kernel.org>
Cc: <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261223153030.2289743-1-tatashin@kernel.org>
 <ayz2OfFCVnN69LoM@kernel.org>
In-Reply-To: <ayz2OfFCVnN69LoM@kernel.org>

On Thu Dec 24, 2026 at 5:38 AM EST, Mike Rapoport wrote:
> Hi Pasha,
>
> On Wed, Dec 23, 2026 at 10:30:29AM -0500, Pasha Tatashin wrote:
>> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
>> KCSAN confirmed races with concurrent lseek() in both
>> memfd_luo_preserve() and memfd_luo_freeze().
>>=20
>> Drop the redundant snapshot in memfd_luo_preserve(), since
>> memfd_luo_freeze() always saves the position before handover.
>>=20
>> Userspace can still access the memfd during freeze. Taking f_pos_lock
>> would not exclude all position updates, as sendfile(), splice() and
>> copy_file_range() can update f_pos without taking that lock. Waiting
>> for the lock could also stall kexec behind an ongoing I/O operation.
>>=20
>> Use data_race(READ_ONCE()) to take a best-effort snapshot without
>> blocking or failing the update. Userspace must quiesce operations
>> that change the file position before freeze if it needs an exact
>> offset.
> =20
> I think it makes sense to add something along the lines of the last
> sentence to the docs.

Good idea,I will send v2 soon.

>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>> ---
>>  mm/memfd_luo.c | 9 +++------
>>  1 file changed, 3 insertions(+), 6 deletions(-)

--=20
Pasha
