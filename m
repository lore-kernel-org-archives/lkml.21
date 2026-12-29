Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560502;
	b=Uwa2kL34r4paxrddsZEGla2d+IJg1l5x+Eg9z1Y1CnJ0g3JuPo3nBNk2dPRf/qPP6aCS
	 NmDRQYaZVEd9d/yVoWeGMbUJ5z/DgB46t4OAjoFEVsGCrXWcSxiK/QDkhb0KZAOjulYrk
	 Mr1xmyxdq/wn8PGbvlgOys9NMpLp6mZPTS9T+mPDpYqnZyzk01ikiElYnjkQAKUtFC8JJ
	 vuP+aN0KeH2ls6Qx0jIuhW/Vf9UzXbEDjszb/Bm6kbSAnMr19ClP6b43jOZsge8Wg22P5
	 CV3ienoIcd3qx2e6+0CWQnrNzjckQrzmbrLbTVUlbQH7o+Ph39j+FszOF4NN92C0gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560502;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=s+augPvPABzkXN3nHCXFTrSE+rKdEZFr20onU4Z7YCs=;
	b=BWakL1f14MoNkJCpkOw1xExt41k0dbahfDVJSy0P8JwaWASKm+QaSkTlFtFB+Aa2LzN8
	 ktGcM/3Mk6ZgxsYilCo8T8Wv040MDSqrNiX46R8iSZ+wzdbyBjTLuu4gvokLsDlDV8i+C
	 dtxOk2LPgXyftayZQoeGh7751RHGjL3t24KVJE/JfRWVY7Iw2a3SBZni0scKxi7XjhyUF
	 7awedklapIdKU2178utAAH3lmC/qb6g64GoxqI0hARyW1GZN+/4iyDFSju38VDwieLSg5
	 UrM03j44YB3iArYH1Rj1ED7xvXpc18jN3XCWLEBYyRg0LEkB7n2zT8aoIYiPc/Zsfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dSI0kabt;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89804606A335;
	Tue, 29 Dec 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89804606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dSI0kabt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798560499; x=1798819699;
	bh=s+augPvPABzkXN3nHCXFTrSE+rKdEZFr20onU4Z7YCs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dSI0kabtRkFVrtxX+29YAGUgxvAIq1sROsFQjLFHG0kKaY+2gbPMhYvqe5zSpkpXZ
	 iA8r5+qhsFcEJWleVeRZvXS7FjQt17MadborsePpsHiXk1g5Z9R8OOz1G53sS4TP4u
	 PIKcMkzGU75EV8WnaTgnQ1HELPXXLsD50PKMOBcVrFbDzWhJFpYCKEDxM3P7paHiQX
	 FMe9INZ9oRmUSw7iISaVVK4cgry7eA4OP6HhsjeAMO9n0v6diS/UAwRNfHVTvBAkKD
	 bajiSjCrR9crmSRpoZC22jvrFOic0/wM7mCql9Mpue0Tf6ZADSvk008pnEIVtjh1lr
	 9aBM6ZBgjb0yw==
Date: Tue, 29 Dec 2026 16:08:15 +0000
To: yanli.yang@bedmex.com
From: Tom <NomDeTom@protonmail.com>
Cc: chunqiuliu@aicsemi.com, cindywang@aicsemi.com, conor+dt@kernel.org, devicetree@vger.kernel.org, dijiaxu@aicsemi.com, johannes@sipsolutions.net, krzk+dt@kernel.org, liheng.wei@bedmex.com, linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, robh@kernel.org, zhirunliu@aicsemi.com, zilinwang@aicsemi.com
Subject: Re: [PATCH wireless-next v6 0/3] wifi: aic: Add AIC8800D80 and D80N SDIO FullMAC driver
Message-ID: <myEaLyZfsWShLE8f4uzicNnuNhq7Cd4T9_vBtyHL6FSOtW54b5UpZA_vRwTTbqjKO1WTCWfa382JCgqlQ7cjEJIf2gv9GcIs1F3Mt6AD_H0=@protonmail.com>
In-Reply-To: <3pQZ0uFTDO-5QhLVNPEmpcZyZCc9xBYw2KUSm4PJW2EPCcpx0RwUrND7VIYgGXXw_YaZ2NTwB_Uzovk7vfHmF7HnlhSvD6aMBQ6jpAHVDgQ=@protonmail.com>
References: <3pQZ0uFTDO-5QhLVNPEmpcZyZCc9xBYw2KUSm4PJW2EPCcpx0RwUrND7VIYgGXXw_YaZ2NTwB_Uzovk7vfHmF7HnlhSvD6aMBQ6jpAHVDgQ=@protonmail.com>
Feedback-ID: 131780160:user:proton
X-Pm-Message-ID: d27e8af351d216a0ab294d52ea77a3aa944daaa3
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



Hi Yanli,

Thank you for your work on this series. Do you have a public git branch wit=
h the current version? It would make it easier to build, test and follow be=
tween versions. If not, would you consider linking one in the next cover le=
tter?

I use the AIC8800 USB parts, and we have been trying to improve the reliabi=
lity of the Radxa and community (shenmintao/aic8800d80) versions of the ven=
dor driver, so I was keen to see how this one handles the same problems. I =
don't have SDIO hardware, so I haven't run v6 on a chip, but I have been th=
rough the code. The main points are:

1. When a command times out, the command queue is marked as crashed and sta=
ys that way until the driver is bound again. If it was a disconnect, the in=
terface also stays in "disconnecting" and cfg80211 is not told. We see unan=
swered commands regularly with the vendor driver on USB, so some form of re=
covery would help.
2. There is no time limit on a scan if the firmware never reports the end o=
f it.
3. If reading the flow control register fails while data is queued, the tra=
nsmit thread retries without a pause or a limit.
4. Several firmware message handlers use the interface or station index, or=
 read the message, before checking the index or length.

Would it help if I sent these as detailed comments on the individual patche=
s? I would also be glad to test USB support if you add it later.

These points come from reading the code with the help of AI tools, not from=
 testing.

Thanks,
Tom

P.S. Apologies for the double emails - plaintext is hard.
