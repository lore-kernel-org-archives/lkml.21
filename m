Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172423;
	b=OsHhDbbWpWg7yTLPAsVc451boS8IF0ZVEGqhc+t1CwKoYn5iNd2PBEaYp7/7tQJ1kwW+
	 6L62wtfvugraUPwExyB8QdcCGHae7fVQffVon5yoQjPbpNWwz5MUJf73AG85SR28/6CYx
	 E/FILTpSbMEgIBM3OqpZzTcyqVGBtUHoPLhEsVBp+MsLoetdMxySwjM3K07iAinB9lfVu
	 nvpcy0iTmWRg13KpKSJHHkcYlr2C1tfkFdZmyl83r3L9v+HnV3f34M2fRIVgveLKEsL9+
	 XN2ztmaLgaQ0V4WL6vaNcCZsgEoDLUu7DTx9/htVKU/YONaa2a63rvJMCZ1+PnMBLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172423;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=T2/mHTc74h39VwiyJ0Wz+sFhUcgTOoFsh6sQI3PIPm0=;
	b=PR2hlTTIJW4ssY419IrK9sZFj0GAqfcnm8L9N5WiS04EP2TieYNjKHuMAnwYkG54bzaE
	 JXUIu8FL5wrXPL53m3GLRhhVKPBZDyz6mdIEDd9MJ6krQn+WJxfYRKLk/AVswY+09Gsx6
	 CvCaYl2l9hjRgNEzXTYZALPi85a9pc4eonod4cC7IFGj8AWxzrH32/A/Eajj+HXzaUD8t
	 r8dZIUHHbvQLGjTT/fgUkIWLLI6s0Z9Mh6vSLVI/nW/MvLUemLIaPLMD/ZIIWEMiqz2G6
	 Z4KDRrsekGlwm/6UudT5gXof7apa2VGjr3RpZqjGjFavotSmv8xEcmE1B/tjiQU5VHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmUqcMyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54F4606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmUqcMyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6BF1F00893;
	Wed,  2 Dec 2026 00:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172423;
	bh=T2/mHTc74h39VwiyJ0Wz+sFhUcgTOoFsh6sQI3PIPm0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AmUqcMyVOvuukl1+9SBs7VpqDZll+r6jCCg6ddFXnOe/gLkKP7793TCtESgnRSTM6
	 wfYDFVWT7gqufgK709VfXhX2kBDxuEJoU+zeQHL/OAVK3ml8BSvHQojsneTMtzZ/1S
	 nJZiueCM2/dxZcTEbssPtO4kBqFiV0igneYoATMDbswwL39Wr4PgEMBP+Q8l84YwXI
	 Du6unWQSYBGM3RwGU3IQDSXEpULVdYVKRXwDvG17LbCeS46XirK02nJBb1kkExWo0I
	 JwTjFMnvtqss2/PYZzkQ17XceWOD7LhowNnn7leLtDzdNIefXpuTllI5dVuKGmtyx/
	 e94J2HF0qZBZw==
Date: Tue, 1 Dec 2026 17:47:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
cc: Anup Patel <anup@brainfault.org>, 
    Samuel Holland <samuel.holland@sifive.com>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 3/3] RISC-V: KVM: Decouple vector prctl state from VM
 ISA
In-Reply-To: <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
Message-ID: <9620b652-aea2-9e07-878b-b47fcc746380@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-4-samuel.holland@sifive.com> <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 1 Dec 2026, Paul Walmsley wrote:

> On Wed, 7 Oct 2026, Samuel Holland wrote:
> 
> > The ability to prevent userspace from executing vector instructions was
> > provided as a escape hatch for software that was broken by adding vector
> > state to the signal context. This was hooked up to KVM so a process that
> > could not use V in userspace also could not create a KVM VM with V in
> > the ISA.
> > 
> > Remove this connection as it does not really help with any compatibility
> > concerns. A VMM that does not understand V will not include it in the
> > virtual machine's ISA.
> > 
> > Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
> 
> I'd like to queue this one up for v7.5 along with the rest of the series.  
> Please let me know if you have any objections -

For the reasons described by Radim, I'm going to drop this one until 
Samuel or someone else has the chance to update the series.


- Paul
