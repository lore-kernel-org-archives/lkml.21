Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818163;
	b=RTbMl322a4rbUIDlLvRXWexulLDQ1F8oS33JyKBzd0sJInZc1DiKW7WaWmHE0UdEAMEH
	 sv232ivsHPC0SRNwWcIYK65gvWuu0YjnaDsibxNbJ/CX0jekPkB3l37DiX2odR48xyaqa
	 yMzrA+WLsvTUETnXH+ouOSlWtc0Lm568h5POCxxG0NxPwPeuGS0+fU4HNA6V5wRg8J+rO
	 NWBru0M5v8RYPsJRxNtx6wvYIxQceWSH02zbncu9RBxDz1Of60ZFKCaOrQglTOdLoJT29
	 TKvPQUz1snWG1ifRv7lo8m93/4lzVQDuIsIfSTbPJISReA470LDzDTNSVclENV/FM5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818163;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=;
	b=ueLP1S0rpbyQJgbFQ+UbOvLMiqN8HIgD/SRgSoc4w196DFGdjVroE51ScW3++KtdcGuO
	 rHDYchfxoO89Qn2plDUkEBZM3bfeW94G49lDzuAeT1XAAekSi4JUyAFIcRnxR5TfuwChw
	 V5VMFCCHK9ZBfrKqNDdVjU/euiMIDDB5Lqh1BuZrExkPD5agUiwAEyZTYFZ3IC7Jx4oF4
	 iN8HV8Z+DuwNTErr3ccFYCPA2Q16jF0LZVx/y02ohHH+rH49LTxqAGj6xNJSKc426lHCA
	 B6tluq0zYN6IyjhR70gtjhjrIVO4b3lf9JINJTrtTm0la0PoCyTbfNWSwAC8zKfbaPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eqhESrl3;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B7606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eqhESrl3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797818160; x=1798077360;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eqhESrl32vIcdbx9N9CrhvX/RB8u4khxpBqA1w2uo5OFVtXmFXBcy2rcdAMXC48QB
	 coE3z4c+B0X1wdFtfBMUCHtjWeGYAFnXzpjdcOh3DEawaJ1mYCrAGodizSHH5CUhJg
	 Q1dAJHc5i3Pi5y2LWL9oJ9RGneC8MtZCTnSYfsaYYTCklZ+4Uy5W2MocsdBGn6FTk7
	 yQtk45XNowIYo+bsUO3fqW4W96NdemvlYLg2HY5HJ6w40RuvZUIXH4+OeqUJZ312YW
	 y523BhSMUTdOMgfS46f+vSWOHEqdBMmk7enI5b4zg1Zcn27yVn+eoU2WSbGztxHWi7
	 fi9M0StJzLDJA==
Date: Mon, 21 Dec 2026 01:55:56 +0000
To: "birk.skyum@pm.me" <birk.skyum@pm.me>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "baochen.qiang@oss.qualcomm.com" <baochen.qiang@oss.qualcomm.com>, "bjorn.andersson@oss.qualcomm.com" <bjorn.andersson@oss.qualcomm.com>, "jjohnson@kernel.org" <jjohnson@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started vdev
Message-ID: <X42MeivrI0-rOi6BlGdPry-1f2jbamkvo5hlnwdycoQFJDkr3pCvY-SrK66ZvQmC3HQ383NMcS9ME3ZoEFtLL_0tvVPGgRAfxLXfXW5XGXQ=@pm.me>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: f1b9dec867eda3b22bdda59005f10218e15c0cf6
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

This fixes the stall I reported in https://bugzilla.kernel.org/show_bug.cgi=
?id=3D222450

On WCN7850 with firmware WLAN.HMT.1.1.c7-00108, every DFS-triggered channel=
 switch from 160 MHz to 40 MHz (AP: Freebox Ultra) left the driver logging =
"time out while waiting for fw stats done" every 3 seconds, blocking Networ=
kManager and other rtnl_lock users until ath12k was reloaded (4 out of 4 sw=
itches).
With this patch applied to Ubuntu's 7.0.0-44 kernel, the same kind of switc=
h went through without a single timeout.

Tested-by: Fran=C3=A7ois Bouchet <fbouchet@pm.me>
