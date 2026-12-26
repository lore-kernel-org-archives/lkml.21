Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318144;
	b=vHgr5juQ/LuOZmP7II8g5BtBCO0le+HJxFVXqxDmfy5tzGhhvwJQ+zdNE8yhodlH5wMn
	 0oiom0yQBK2hmevRdcgL65tQWMOTLZYIeetZiAsygBd5IH/5DR4mNQbsE7gXyWVY8TsAR
	 uRteukeKy236VBG5iFPyoQcn8FOsndjudJHDJOR+hFZ6NsEnXSBzIj1BBjfjFeAJihRuu
	 /fQNDgOVt6efY8zOWrM/jzJv3h1U21duRcskk340U9G7a6OPRZNj8yrdDTRGbdvV/Qdwo
	 JAhfYX5qhwA19AVvwkH0QnczOIu4eaXen8Cna6Oiu0osYx3biFv6oBGEIwGBjX9yy7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318144;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=T+9qLywrZv2ilmm42tHby10ecNauZR5qZD1Qm9U/5a4=;
	b=IVEJy9Xq81GfeZ3iA99vm6xdluEsYvfuauFsjr4IVUViMdDBQRvQ8ciTq5b5yA6iq/hs
	 hLaHy/oFdc1iB6Dw3/Ii2g2tAY9GoatVVqfjg6AeJMxSMkeeZIJDWuRHayhW++XbUN1cN
	 /CsHaDttIqemfcWcJDvnnRM4xWa+aT3x5Nlwzb63T3NpdBGe3mjdIccqJac52ObK1qVBD
	 sq4C8jp86fUI2m9E5QzvBG1GN1p1rnfQ+erxdL3o/4bMxLvPT2Ompr29JU3YvbKf7hH54
	 gFttUNRPo30hF3JMbaavQWOP486sWxE9Nf/GfBiRtfM1Xv43+WnnFP17CNTnKZLhS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=i3QCxNLU;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BC9606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=i3QCxNLU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798318140; x=1798577340;
	bh=T+9qLywrZv2ilmm42tHby10ecNauZR5qZD1Qm9U/5a4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=i3QCxNLUqFc2cyeddZFj0ACVVMV0LyPVO+qtbf1EFIP7Unh6G80JwshfgAxuFlLXj
	 hPM8cszajqmcTU7x07gzIk+YgxgtWIbTqaK8asV+cm1rveYJGiOVo90nyg9UjZazR7
	 JMQnmXF+ZQ9Kls7GwJ1jLb6tE/JbH+fQd5Mo9UwHjWwsJpQpeq/Pw69qygEsojdT82
	 Z4nyh5mxY/fpM2/zdq3Pe+ub2bkr8qOh7WRPlTD61GosHEvCforEvpRK6UejBmEJuA
	 HMcEocTFG1KTJ2ogm5NI34AGbTdZuy3oxksw9xQfHLvAbobpdrWtB8ZWdkETVw/jKv
	 MEGBP1GpMV2Gg==
Date: Sat, 26 Dec 2026 20:48:57 +0000
To: "leitao@debian.org" <leitao@debian.org>
From: Severin Ludwig <severinludwig@proton.me>
Cc: "a.hindborg@kernel.org" <a.hindborg@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] configfs: restore zero-length writes to text attributes
Message-ID: <nmer9tRaBVX5_bLWzmKAKSfip6T6O6zoqUXRBrknydLwYSdOwrvbyRagNWdAowz0IOW8KcT2kBIcur_M691yEAPoeMUl26Gd7wZ64eZdCMo=@proton.me>
In-Reply-To: <gRwheS4eIadQOlqLyF-mGFw5qIoKvf-22PNhrpeO5TgcGKa5ub8_IeL2nX8_ZxgZEjQayMDlb2b6pJhGA7s3p3ygO1r_g-7ecLyd1xH8V70=@proton.me>
References: <gRwheS4eIadQOlqLyF-mGFw5qIoKvf-22PNhrpeO5TgcGKa5ub8_IeL2nX8_ZxgZEjQayMDlb2b6pJhGA7s3p3ygO1r_g-7ecLyd1xH8V70=@proton.me>
Feedback-ID: 237399685:user:proton
X-Pm-Message-ID: 01a512dc4396ede19b058c96d69c1af8f9c3c0b9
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
Content-Transfer-Encoding: quoted-printable

Hi Breno,

I just noticed that my mail client only used my first name.
If you decide to apply the patch, could you please use my
full name, Severin Ludwig, as the author?

Thanks!
Severin
