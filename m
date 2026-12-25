Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189674;
	b=dOJ/HNkq2r+0xV/kDTm7rXB+/NEkLp/lVZ2GK4JSI4FjEASjy9cdm5I2fRIfDo4GLRcC
	 OJPNfDiph1THW57mZ22eFGASskISvfi1Xf5v0w9CwfcEyLyDoou7ccPWO0F+XeJhRnZK5
	 S+SkDeAqWWTs1Km3nT0rW3Kk/oR5Y0PI3QPyvrnChIbomRh8TZDJONQhsGEGdCKq78DyE
	 WhFf23Pugpn0FWer5Z792NDMR48v+v/YLoS1Tz5k7pnxLAvyfN1sDGA0x4YaSIqgUwR17
	 7kmOjsf2BWLOvTsi/NNGAEiQ7BKCpPsovUDm5rQnWicWmihaoz/UXzzbymPe7CGEU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189674;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=40Zjzxd5QliCTU2LQunEze8E4aOv/BHPyPnJbK2IQoc=;
	b=MM9Xw9VouinJgawzlUD3FZEGO22tDsqEMf2jnlWzd4b9OyEb/dF5+fTcIJRVBzIHmtIQ
	 oTlfi+8dUk9Jb87dwcMfrPSSyXDorLtmVlysBFv2uGenD3Q5p2S8hpxyEEJgfl0bCNAAB
	 qZcRRWPFTY0rGUGJV2yARmkNOT2g+buBWDPZlCxHmvKKOrETDyRDJuNSFmqAam8RTOQmD
	 XWn75DTYmYVb2tplggUe5oDM1wfgXinPydxmHn4fFeyVzqHmsVoNsdvrgzDcpMrnejpWc
	 149YTbdX/KCqjMZE2w06pSba7w4Am9cJuXJp1vYOPX7aXMqATxwPJ/q3Lsjdfi/7WaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="iL/KufXc";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE6F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=iL/KufXc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798189673; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=40Zjzxd5QliCTU2LQunEze8E4aOv/BHPyPnJbK2IQoc=;
 b=iL/KufXc0ROfdERpX9fXX6MTNDXY217uhlAXfR/8pjGC+siha4S/TEfkTTtGESh/BokrP
 ixGCihOYaFr4dKiJiWat2ovWKzI3wmqjSQNcmG2vDODnq/aWe/VsD1DelyyenZg00dXhTyg
 CLLvA4ixVuU1mS0NZUz4qSoC2wj+9C40E06XVBVHxkxN5K6W4HFZDCqos7auBtH+d3umD6O
 bwOmFCMinvKrW5bhfK2gTuOC9fjiUMJey80WU/l+UiuIFhK+EAEOmX5eZgTbaKL/65E4ha5
 5BEJiCv8p0ODrXZOxb31MZfsDgMpTjMicaeaDSWq4N0eMeFw7FveYa3JDIxA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1HC-4o5NDgrnu39-l1PR;
	Fri, 25 Dec 2026 09:07:50 +0000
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
Date: Fri, 25 Dec 2026 06:07:46 -0300
Message-Id: <DNTP1CLM6OX6.GPEYN7O848X0@schn.dev>
Cc: "Stefan Ghetu" <stefanghetu9@gmail.com>, <stefan.ghetu@nxp.com>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me>
In-Reply-To: <20261224033418.3235929-5-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540siY2KX0d_W
X-smtpcorp-track: fMkF2a_veGOq.WRSTMEv77gpd.jXDhHgBFiy-

Verified no regressions on the HyperX Cloud III Wireless. Thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
