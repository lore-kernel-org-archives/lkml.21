Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351121;
	b=xay6YqOpr5zVwQACuRpWkHLtcpdKIrLT3bZ2EU2ki/e6HIcvnfTOl6qIcfSzJOJPRXGu
	 SROMeItrqIZpsDNAxM0OPLCR705s8BdpwI6T5KSABh2THeoWIzpBnnFkFxMkOmXXgSBCf
	 RdSgWKchJRq+nkhBhMNQOEUsVKn09DGNdxDbsekL7EReIhs7CWWhmrlGyvd43VjKYN7w4
	 DpDKtAE84dvZ8EKypvkI54p64XX7BeCHHna8b1cssqdv7chM7gjfBjzF6KN1MZvCBNii6
	 oPIDse64L7NCaViKQ4BXu3nNWD2Xl5PmrLkgabmfbq3h2z57NZ3P3UlSDFjX5cmzaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351121;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
	b=WvLpRD+5K3VBvK/wNSnRw9jHfOydD6r3bdvxudCtYry/9eJrkQedeg8QavT9oGHCBH3S
	 xxJDBbWweceBMapBySKicBLCUkzmi0LF8fDBnmB8OmqN1pjIKtJhkgUfXfzQ6pSJ9oPG2
	 g2lGHwnaUDg//wvPV5Hwivmn/c+bMbbHpnKfwg332tNQnUjEdgEXAvjjQgmcK+5fHLgh7
	 9YeE9XBXRZu4j/J667Ds1YuBg1hHcsfXuEDEJ8sYdv7Gty0+pOjKvp8PZup64CO4Kn96P
	 trw4Vz31F2ZrGOOEibJjl0IfeQk0ZtqGAPHe17JymT3AKvH2sio4yfy/UDvQFN10tOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=IHk26c+n;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pZj9oaxZ;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4EE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=IHk26c+n;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pZj9oaxZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796351120;
 bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
 b=IHk26c+nPcgMv+utPORowHFJJ9RwsBfkZOje6hkEYvqXko31IVlqklSBzvflEUJq9Q9/m/doo
 mtTELN6hdQ9x8hkf84ySOr/tte2gbK6Bn7KnpYiU9Ot66I0vEPYHDHRmDmiPw5FVNcSIeT5Y3VH
 XY1GF4k0aOTurCm24U5pPHc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796351120;
 bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
 b=pZj9oaxZlLpYZ0PYecW7goDp5HVQ2hSown7pgGtkCxTlBY2/rKt6ruheQTc/U1MjNpxBdaagd
 ZBeK3ULAp5tFv5EYGHKdkUiKjWIiB8Lde+9N9ZHrA++w004Ft6o4IPCiebfkYTyPfOvPVD1ruUx
 9kfcxOngAzv3kqgB0YbteHM=
CFBL-Feedback-ID: 6b12248cd6840ded548fe179:55efa50fc61df0c01fb12cf095aa6ece
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b12248cd6840ded548fe179
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <df416c87b5ccf1d4bb8c55d019de53a7bc9a3289.camel@maintainer.cc>
Subject: Re: [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Youssef Mahmoud <youssefma255681@gmail.com>, or.pajula@gmail.com
Cc: dakr@kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
Date: Thu, 03 Dec 2026 21:25:15 -0500
In-Reply-To: <8b360042593f7efa4f7891ba81c3735b4aabb329.camel@gmail.com>
References: <8b360042593f7efa4f7891ba81c3735b4aabb329.camel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for taking the time to test this properly :)

On Sat, 2026-11-14 at 10:40 +0200, Youssef Mahmoud wrote:
> I have tested the patch series on NVIDIA GK104 (Kepler) using a Linux
> 7.2 based
> drm-misc tree:
> =C2=A0 drm/nouveau/fifo/gk104: fix legacy video engine context mappings
> =C2=A0 drm/nouveau/fifo: use global nonstall event on legacy FIFO
>=20
> =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c | 14 +++++++++++++=
+
> =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c | 3 ++-
> =C2=A02 files changed, 16 insertions(+), 1 deletion(-)
>=20
> Tested with Mesa (including patches from
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/45340), mpv
> (with
> VA-API), and Clapper.
>=20
> With both patches applied:
> - H.264 1920x1080: PASS
>=20
> Tested-by: Youssef Mahmoud <youssefma255681@gmail.com>
>=20
> Thanks,
> Youssef
