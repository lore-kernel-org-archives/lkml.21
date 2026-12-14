Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272939;
	b=d67O6fAc8d0FdwmjZKI4TKhcx857lgl9kJF0tA09YDTqd+AZsOGSjbug8gAb2YCAs/77
	 Lp5XZXzZGP4/emtzhLf/9NqgQqVWHUjijiGeorwkXscv97qJx0OUJ1RmkhW/egXk2NNio
	 JhuxIIs8EiDuWofRdKJvOGqgeb5ARIHaeeEDnwuCd4eQ2lBP4HCgEN8oI8tbLCK5e5eXV
	 AJzOznrLAq0cLd7/JMaM6FWhHznbUaPPeViSPrT6qs0i8itoIurDCOI7b5NjDQoN/wxep
	 doL20cCV7HEtclFPdJ2O46LY/GQKtf40YuDK6H51Lu+/Z2/eBNLDBYyJ2sp/VEuIVjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
	b=eDhWWeNPoj5mzPEFo5hMC9fZvsqJLfP94l0vki0GQ6M4vffSxkswDQUgbJ6iVlNRvVcW
	 3DNwX7Gim5oSYyIFGsUg19F5qHb0gXzEqyTliI7NYBTkTBSC82BznRRTtjh8usPNo8Nch
	 tgLvHN2F6Hh0/JvAHH92oGzFtwh4xRINsBLqr39NfV0kLvEu7GIvvbKKhrnR/0ydTfTya
	 a9h2f9yyIyQKsW0cgmcKF7w8wSyIjZSrO176XRw3/vxKNoNwbquMb9zXxNIxALZeIED46
	 FOXiKOs36j9aF+0loNR0FCkFQEloJRJXI2NlimhESrNxJRnTJfKRrp1qaeapj1ojaJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE81606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE81606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso507499166b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:28:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272938; cv=none;
        d=google.com; s=arc-20260327;
        b=m1dOoXriVZqeIcyl5w2YL7HSPw8iZswiN+D/T4wo/iFK8qpTWHbikq/n8krAoC1QG6
         BxiuHL87cyA0wKQB6mNfk/jPNdkBEkxTaGTBx+Dq9mdKzPMnxrMa5t8MIsn19WdL4klL
         jScveigwIhybzKoSwB7iVoggJ07CCNz5Cpe0kANGk2RKh6AO2KReEyxgyNJuv3BverIp
         sPb46nIegQOY09d6ftIoWSCVaxsEDjibfUmFDtbiUozvG1J7z2zrrGh73jGo2ozFxqyg
         zT0OCL5e48T4889iopux0xd8Epc33Du5RPvMW9PlByLGmCo2IUIYuuln321HL6kyeCjU
         3Qiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        fh=/UBHzwiUFuNbd7sBs4Bdy553fhD79p1lnknwqLgIxLo=;
        b=I26+MJFOhc97YVuvvdcZmC7c92AZxSHxoGTDvRo9/Cq6OAEEGTJCIdt2TmHCujgh6N
         CiDLY8GfGGAFA2d7vgDG0sEGkr4kxf1m8uKtT2tE/Gh6mAeSFOc+LOy0E5qH8yJdrlMS
         uwgmstQad38QXKHLbh89GGzn2sB5lCCWWXA/Fh36KHMiSysPiuAqFDt9C0N/fm0kIrgT
         ik1rUq8w2lTgNCghms7ZIXQ6f7JP7UX4hswgcC2jACXiXhhoU6S59g+LEwr6CJwGZ77e
         2PZzELqcim5ugFYfyzFnZ3/q8VnBA7r4wOR43m34x92e8kFagQxoTNQJVGj7eVrae6MU
         FO4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272938; x=1797877738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=hE0xRDCHSm8IPKGByXwT2vXgx5X0eE0Ch4PdklN3ZEvJCjEmzsINOEib3W3a03eAu5
         hN5hxqmqc2iVH3dDKTe6rdM7s4yEJ98cODvSR226m76wcNwaDKLs67lbEmnYou81Dou2
         6FrPqEKTCr2VYPSl1ExvVTNrcVzzcKJQNF1kldmnfWkIbcHGTPb38JQht3HStlLeV/nt
         rjjT8oqA3tNj1+bCOSttDVJJIua3JjViOvqA+HFSPN5S69RTi2u+VJD9fQo9rElRO8+t
         AnI6iCzqHE3hweJBefxtDcPsX9+UPM57Ski/XOVf/qWfnbc860KBOJk5VXEDizhucnn9
         Cs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272938; x=1797877738;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=uOUAZTzyz1MO92Vnx1BipZIpYLPgRCgmL57pbXJzt9/QLUKR17yJK6YTaHw5sJCqgX
         AyReDBxAtspH9KrOqLc8ZSBYsbWwQdtkrmCBo7f1+Ki3OpmqvcYwalltrqRi74Z/aLrQ
         9rsPKF9KaLYoJYkmcHIcSol7ngR6RvyEMoyn7tmKjHubVCgO+F4TbwjsLdkuVaE/YDla
         qbC7bZqBXt+B1Uc7RwEnbzDno9HpPrh3crDbgsAhtRHamAyZiCoaSiecPB5veUfpW9MN
         ch4BVYZT/bmtyEQBXuU6BcFzFF3dJmIazPT/4V1QqEajzMS74SBle1d38cYIBAqGuTSL
         d59A==
X-Forwarded-Encrypted: i=1; AL+hErGkdCNcLw0qrp5+As74e+LmdVcMSCB7K9/nVe/AJIpYO8PcEy9o1icOw+AMX1CgxM9ftsxlBO+F5W2UJgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCPXNCA0+T6uwP0drT2GpqxruO4bmEt1yuKRoXKj7lct3JQQIt
	+PvRRXkze0NhDcBZHtBvE7YzLCdypYkSgj6R0Zz6UvEKONSuVJ70JA2M2nbj/uOz5cevl2GJ6DH
	ixJL4Ft5TZA9BuMfs/k3pRYt3jd8rpYOLph/MQLxK
X-Gm-Gg: AZFdTZfQjUyzkGzVvair/1CWCNdbibMJGt+vJDeXrI/V8fmTe9HKYIe9NzOLyB8Lo3e
	FdhWBlp1uMmaydmRUZERlgJtlCW8z1ao0c8IwIBIuCA4odCMhafixwTRWp4jZ1rTJiGTzSzbDZN
	cdkonM7WkU3QVYsutl0r8w20hyvX7B/Xxz4AE1hO+IzV1mpe65NwmnMgN2N3UQypbzmJDSCxNoI
	av235+6p7l50M8dV3yIY3JK2Lo869n6Omcf3EG1WhBe6bkx8/Bedt1P6gq9Cl85jRFalY0HGfhq
	mNpRZs7aCTuLWFRM4z3iQQQa/FPxWMtb2O2MbhKKHh3+Jnn9EgJPB5FLGEyUKoyunS3KDOq43yM
	MhGkR2PZfsUaKhvc14oAbk6zDbUpvHaY6T/YTdPyTggarD4AphHOCEG/DEy2wgKXFsmdy2207Bd
	WZqkCr
X-Received: by 2002:a17:907:3f88:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c55f3a7bc76mr475532666b.10.1797272937197; Mon, 14 Dec 2026
 10:28:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com> <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org> <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
In-Reply-To: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Mon, 14 Dec 2026 10:28:30 -0800
X-Gm-Features: Aa3M54q45W1dsi0-iASfzYqN6WFKiK1NoYHmL3F3E5fXVJKUMoIozjxARgrSlcs
Message-ID: <CALzav=cYKs3_zBTMnWJrsFLhP_uXJGhYbTL7wuj_Ls=mTZtudA@mail.gmail.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>, kexec <kexec-bounces@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:33=E2=80=AFAM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> > On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> >> it, since that's how drivers like vfio-pci are expected to preserve
> >> >
> >> > The main concert is adding it without a real user, which is a comple=
te
> >> > no-go.  But even with a user like vfio-pci (which should have been p=
art
> >> > of the series) this looks dangerous enough to not be exported global=
ly.
> >>
> >> Why do you say it is dangerous? What's so bad with modules being able =
to
> >> register with live update?
> >
> > That you can now persist arbitrary state for every piece of loadable
> > code.  This includes every bit of malware.
>
> As David said, dropping this export from this selftest series and
> landing it together with users vfio-pci or iommufd makes sense to me.

Based on your reply on patch 7 and our discussion at the Live Update
bi-weekly meeting, I will keep this patch in v2.

In v2 I have added a note to the patch under the --- that explains
this patch is also needed by iommufd and vfio-pci with links to their
series so that reviewers have the full context.
