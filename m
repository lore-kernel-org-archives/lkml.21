Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189450;
	b=LvdOr8S5esddEbUX1FNKMYRuYf/g8h46QrKTbwDSjHzBa5xRoxK/LwQcP5Nn3GeT1Rd2
	 A6gNd4c5vzMF/c/eAsfX2efXs+vn3H/IGx8Jgfu+WiHr3P9ZFE186sez+Obk1Oo7hjfJe
	 zWopOul0DcnOATxc2CWJFLvaEKTSOfkY99urXonzqi5omYxlP+JP66FxTCEeZ1o0oBnBf
	 chhuuc1k4D+10V6jX0Ck0tkz1wNcDUzTxdmL3k0UsnxWEyTxNjZuV4l7WALNpdKlzVWUv
	 l+bJHHOGJ7nxy9y6AqW1JvFDWKUPPEyVsquTza0NLcldnRBLfcufqL6eAAytKUMl6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189450;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=SNg+xqo8nzCjn3wbQhT7M1sld+fV+Lfv85dNa1xxWEk=;
	b=obe9gFKLATctm9YilTtcMZPzORNmiVpHclZHR22AO9ak/QXVw7YNrN7qnF5WXbT4uKjy
	 XgVgHAxyWHvDXcZ/XZjfONctNnOD1vg5Z42pMdXt+y+cpkAKgJ56WwVj8laqaxuRfWlS4
	 BiVoQLcsIgeHO5Vnq4QqOspyd4lJTs1yG+UqPnvxiiimoNUBzA4qsOZ2xxyxZZTZaae50
	 1zi2T8bbDkeS0vjXScDmX77Znio8J8B91fl/tASqoADzFQApbcWm81bVOCAiJiLE2u1fL
	 vtLJRmRSebQJV2S8CpM1v8b8lnWvz8/UEy8N9QQ8HqkzNAyIBkO0osUJNKy8bp882ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Ckxz3l1R;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39364606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39364606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Ckxz3l1R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798189448; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=SNg+xqo8nzCjn3wbQhT7M1sld+fV+Lfv85dNa1xxWEk=;
 b=Ckxz3l1Rx5QYAXPk6nu0+8L0AScqbV8ApqB6i7ITHdU14gc+iqe7vn7piEvxdxzNpKpn/
 b6Zqy/gws4XBsyZGOE2Inew7PAgomxaHODI9aTXHgHrsD0niWUgCPNTx6vFyi32OM/6AAtr
 LdVeHCRtUd+2TwzmZX3S+DYWFwA8fk80BaFSfbNQqsdBUt4Bx7rUFYPxaE6LIrPVGaOjsyf
 Mbm9QqfXYCWTwRBoz7NtQSx5mM9ch0gZuWc+LB9Il23rMPMZTyfPO9ZIAbMsvqSJhnydLrb
 9qvmGUkxFG/VH2z6y/vPDc2s3UFqO1rvJtKv4jNXF1YjSGZk8FhrecfmlgtA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1DX-AIkwcC8sIWc-ZvsN;
	Fri, 25 Dec 2026 09:04:03 +0000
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
Date: Fri, 25 Dec 2026 06:03:59 -0300
Message-Id: <DNTOYGD5KFJC.1C2D3W1YJ0L5H@schn.dev>
Cc: "Stefan Ghetu" <stefanghetu9@gmail.com>, <stefan.ghetu@nxp.com>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/4] HID: hp: Request the charging status before the
 battery level
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-2-brian@bmak.me>
In-Reply-To: <20261224033418.3235929-2-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s-UJGmSJs9
X-smtpcorp-track: VT_vPMG7QQ3i.zp1_4BWEdB9F.SeW9pQoL5yB

Tested on the HyperX Cloud III Wireless, thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
Tested-by: Sofia Schneider <sofia@schn.dev>
