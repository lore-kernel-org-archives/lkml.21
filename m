Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052746;
	b=vi28wkVnm18SbIevgwBSZYOF4jfpD6iwHSFuPFbtU/lQWxKPc28XSvpzHuK5BjJOXb/x
	 gs3ctHfFG+OCwDBn0aSyx19Law5QOSs5pDPTfiVYkrgy8qTI/skz7FcRJGgkGKMYWtIGS
	 gL3m09Er0lzZG5GfHscKrgdXbSm7m7DkFTdFge8tMFI9++k2q/cnM/N03a01GaQkhhJvU
	 dzall4drAkSAZp2yNF+yQ93qboz64YFKPtw4mGjySpiAuAUOEIeTP5V9W/OeWXw0EqcvW
	 K/I6xLDwLy0pyFjCZe1veh9G3jmcp7K+z0WqxlisvlGYasZ9cd1GTDXww/bXw6XGtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date;
	bh=ZjHgcUEkh+lSgfD5nwqBbw0HDUAQQCnpk6E3DgKRfY8=;
	b=czKMQfUkk3oM1CKYr7D9eTe6DwrU8VvdqXCShcqHjYe9HqAueodtCvM6KYXJ7Fz1Q6Y9
	 zFXG4msmOoFWGumT37WsPzTlsxoKxv0YyjxbYiuR2BjmjuO5RVBSjb0lxUjY1n7whhtgt
	 5QtuAdc0Y50KlbLZfgv8n1E98YZdoIgBjNPTsY+QrvN5D3eDzdcWspxOC7l26qZC10RK8
	 EwWv0nV6B84EbgNbh2urwuEll0NfK221P16qQsBJiX/cPNLo+OIHO+AjjugoZKSAb0I8s
	 HpThx+6MxBLwSdNpu/P4XfSPnmR3hTR7H/WJd3R6uUr1035nyMlLYzS2HhwNtHJzFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="HR9S6/c7";
	arc=none smtp.remote-ip=91.218.175.68
Received: from out-68.mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32326606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32326606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HR9S6/c7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=15HOpKOEcKeTbGRsGjshBKqnLHIyLmBZ93F96uZFdHw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798052743; v=1; x=1798657543;
 b=HR9S6/c7IScoH+tbw6vngl32nnor8bw4IamNdk3+1VcSy0yjowDjVjhjjMxUuDIUH9dxN+Kg
 jUreL2/8cnRjmzKZlc9/ASSL2MhQBEx2Az6Q4BfmCT3Mkp5tBeJRnD1DUl/eRLePcp8fWWVOLAp
 RNxiSA+FVrWSb5GWsBHmp+jQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 30fe8835a14aa4fd;
	Wed, 23 Dec 2026 19:05:27 +0000
X-Mizu-Trace-ID: 30fe8835a14aa4fd
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>,
 Andrew Davis <afd@ti.com>, Priya Bala Govindasamy <pgovind2@uci.edu>,
 Nicolás Antinori <nico.antinori.7@gmail.com>
Subject: [GIT PULL] rust-i2c-next for 7.5
Message-ID: <1798052726366.513dea7f90274605b77907918f0a1b6f@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:05:27 +0000

Hi Andi,

Two fixes for this window:

- Removes the last Rust use of bindings::i2c_match_id(), which is
  being removed kernel-wide; switches to i2c_get_match_data() like
  every C driver already does.
- Fixes a refcount underflow / UAF in I2cAdapter::inc_ref() when
  i2c_get_adapter() races a concurrent i2c_del_adapter() and returns
  NULL (found via static analysis, confirmed with a KASAN reproducer).

Merry Christmas and happy new year, if you're taking time off over
the holidays -- no rush on this either way.

Thanks
Igor

The following changes since commit d72f2068d52e58cb0f74326e53c05a5d2f1fa023:

  i2c: piix4: don't register SPDs on the AUX adapter (2026-12-23 13:41:43 +01=
00)

are available in the Git repository at:

  https://github.com/ikrtn/linux.git tags/rust-i2c-for-7.5

for you to fetch changes up to 21a792f2689543ccf766a31c7396c721a99df3a3:

  rust: i2c: fix adapter refcounting during unregistration (2026-12-23 18:51:=
07 +0000)

----------------------------------------------------------------
Andrew Davis (1):
      rust: i2c: Remove use of bindings::i2c_match_id

Priya Bala Govindasamy (1):
      rust: i2c: fix adapter refcounting during unregistration

 rust/kernel/i2c.rs | 57 ++++++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 34 deletions(-)
