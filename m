Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000485;
	b=h2DrvXlVsw2Fy7S5DWOzT90rLbNLhL8fWwcAMqHzd4WXeTMhcOwQMmvAkmgmp0agk9cT
	 Y2ktPi4eEKxehxqZMzHP6BQGwgC/667DYWg60JVCUHjh2GXvczwVuJ2oeGTsbyASTCps4
	 UQKOlio730UGn/pJN4Y04eXbXT1aZe9TCnZkl79jlxG5SZTulQosrdYixhzuFJLbzd5a7
	 mvifVK7oZPjibddXLCvxHFGwouH3SNg0PyNDwVtylKW218GK581iDLY/Qb5CFRWj5Kbaf
	 TuZRAJ4YQXYZGejP7KCN5onGWJBY5b001gFXv4+t4L73TH87TRvf21Os3mWLtIX+voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=y9AdOjsxbX/qpoyX4iE5G9HgCQ3Sbmtv0Lxsrj0P+D4=;
	b=jAWrKlNoILCujTOkG9sXa5lnnsAIBdeBcLsNKC6z35Q0XR2gSus9AkR/pBsyZRZDCbVJ
	 PhRJ4AqIi+buZ6RRrTwcV+9EKe6jy1jCB6wVaREDFFgoNmlrx0C1Rs6ykbxn6zOVbYThr
	 IbYzgPdvlnx/Bcl2QkMuFMARZjIVKTt5LKl2CHBVcuCRfocE5VqFr42NWTqHbTWMLcPre
	 Iwt/xRc45OyQhoHEloKbheQhNUA/rbHSqDWbO71r46kDWTcvzrKH7b9D2Sq6dLrL7QGK8
	 pi4qc2nuiPT4wwzmJ9a2MH98/j1/vHrlT7M63eBD6lnEPmDv/wv+I3RvWrqskzOSerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=Vl7qDufs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=najdugGb;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7FC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=Vl7qDufs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=najdugGb
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id CC70213013E7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:48:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 09:48:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797000482; x=
	1797004082; bh=y9AdOjsxbX/qpoyX4iE5G9HgCQ3Sbmtv0Lxsrj0P+D4=; b=V
	l7qDufsm7c1GOtzU3HOjYk9RzdmCiSMC4JWfkK/DfYmMUv+MvmBos8dqbD/a/mJC
	78i4vDy6j3xcFWyPWw49Cga9E4Z7blBmTcWbkgcfbDOTodahB/UIxgW9c9YeR30J
	Lg8Dyf8RHEqaSw54QbYdtshmCcNrPmJWozKqYTRRymedIzaHN1WQ+bbOZkQtQwjz
	citVDgV63QdFpl/8cg1MlJDjucRYxNnsN3bLrcotmRxY/LniJ/Tc14KYIXaz+1G8
	sZJxTqA5x9d8Gw3JoZGSvD5d6GzLad7awZCjVTR2m1dcJUvqIQ3YOclk3uCk9oYk
	smg5klzFtBV/T1W08/tLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797000482; x=1797004082; bh=y
	9AdOjsxbX/qpoyX4iE5G9HgCQ3Sbmtv0Lxsrj0P+D4=; b=najdugGb3PM9+G3Jy
	gkK5Cmf7YMD/B9i71s86lrOCnjz7TLbzGdqQqeYQoxYww9LC6noZV3HGc2k23HWT
	KVSBq+Dh6yEErwJgiap2RVAlQTqBbzoTUwiMJZmb64w08M0dSkKA0Z6t5YWcJk2F
	/c6loss2HCtT66esXx0iirt9xgGpFHrkxZBrObnKMOXI2QthIeQMDipXY7NweiB0
	55GF/jEvw7etEsJ5gAl6HujFL7eY6eGkzJz7mWOEjvCclVC1MS/o6DU2kBcJ4C59
	hASuLp0EXZb3Jn9o4LtcQVHIQdIrqbP999r4mx11e8QwHn4rXNg9Bq5M1bKLYMbS
	sQR7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797000482; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Mn0HRtAPC4N6snZbFghB21koOFG/NXBtw0NHmBqiHFueA6Z
	7uuz08YEVSe+Ghs9KTMsm07tQ/ktxI4kwfwrMO8v1MlwC94pdeLpWIBYoY81fz2l
	2a3B3E91Vy5Kx0nzgFbh6garEZ1PF5/hPrMgr4aYfIXoxzxmkwGA5TYse92R3eul
	ZYZG9B9ZYKpIKNXfj2c3RGwZfjeUTMtCsXi6feTG1DNBJq+OZ9tERV6PdxVQS5P0
	m8Q7JIKQkkv2cTfJyyIU/oI5VsgnWBMQoiIkZeShw4P/cf+WbzNvt64VLJlC2acf
	jgJvzsoTtbF3dV1E0cTZF/60WuYEjjMrmrKgbEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kmayloiK+vm/dz+iwg48IraLWuciwjP1mpoLa5h+Jbw=:y9AdOjsxbX/qpoyX4iE5G9HgCQ3Sbmtv0Lxsrj0P+D4=;
X-ME-Sender: <xms:IQ0ca864Ro9fIysQ6vCVjS514Cpj9xpbnQv1Wc2LswISft_XFZPgiA>
    <xme:IQ0cawekwb_R684rZF468APfy0eAdJ11cnI3aS7UigVSpFGjW0sh3ouEZw2ID1Zwd
    EHDK2hm3uCA9v0fiPQpY0IiFfqmxzZcb8i1WF_4pC3e3_HZumGX8ilQ4Q>
X-ME-Received: <xmr:IQ0ca_H1Ym62_wVIE2RwF8w_L-KFgK4UpeKNItUa5WHTaRMCeLF4K2p9URJd2OcUhVxIfGJkb7VZEfDFKZbsCIQrln_p1jIoFw>
X-ME-Proxy-Cause: dmFkZTGFrMlDllPkuIQFzWIBhoTtvcG7LjoV25o+jwn+Q+NCe9z59C5jl/QTY5S7l9czKi
    HLjL2Wy3Mbo1Rt2Wob08xYdvH0OHkU4yNJCTIzVEKsaFfIe9wogMF0ndeNsiMeqV3MXAzk
    UkjvH/lfBeddLx7cNN2wPC/Je1gqZCZmI1grQ/5TL4Su84fj5MJ7h3r/RVz07LZ9YWruKy
    AEF5bE+ejf/eq7qoOU9rdN48eOA13IW5OG/VwN72yQZJy1oTX6LByHYVfA0yp90ROZcVQy
    u+DOBO5kbsEYIprLPTRzNLG1xkgtHxlqMgW7eiJaonNum536NJYXvwVwzgcnJyxfuDs5ft
    BHdao8sAdxTeBA2NHe6k+mnqS618uWeh7GM+otsHtrXEoXU5nNonB3+xyGz+m3vdmm0n1V
    CMnet4OhWY0au7Ppv+n0a2oma76+C14I3UCwpxfXfeXnt4s6yd95GdD+9pu06QPT113chY
    nyd0jmqcHcJWfrETU6OpP6vO3TXm6KYxoR3vRDOh58fvWhieenygAk7oXMhQR0hlGQQQBg
    l0eqxpjNVNI0ypbbonqW52aBf3IhWpE/T8Xy7jWuHAhpZpOVQ3HZ1HGVMd2cMg61hWRTs1
    5Nyk4vhMvcIOOFR63vwpMEPcMO9Lvo2c/M3Y7aTkn9d8v/Zx1rbs8RBh5OAg
X-ME-Proxy: <xmx:IQ0caxTz0a58jOf_nlRBiFKkyC2kTL_ysIojIIvIHflbY5--OtoCRA>
    <xmx:IQ0ca1anuP93pw2GgZ2AgnQ7pzVudgvEt1WNoXP855kIx39WnXVhsg>
    <xmx:IQ0ca8054LBfg5u0be82ya9c_8Yh5cwiPs1BG_2Bj_u8bGWyBzy0gQ>
    <xmx:IQ0ca4rGaZt4xz-D8B3a3x8DlP3VUACvrn3hqBZTeg46viveKms_xA>
    <xmx:Ig0cazx_8tTdaN_XDnws61WVAOuvHXs1MBuKDW1flffUn-ESaPn_-vSJ>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 09:47:59 -0500 (EST)
From: =?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
To: cw00.choi@samsung.com
Cc: chanwoo@kernel.org,
	cwchoi00@gmail.com,
	myungjoo.ham@samsung.com,
	kauschluss@disroot.org,
	linux-kernel@vger.kernel.org,
	umer.uddin@mentallysanemainliners.org,
	y.oudjana@protonmail.com,
	henri@ommer.net
Subject: Re: [PATCH v11] extcon: add support for Samsung S2M series PMIC extcon devices
Date: Fri, 11 Dec 2026 15:47:48 +0100
Message-ID: <20261211144748.16839-1-kernel@lvkasz.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-s2m-extcon-v11-1-5a92cab9a3f7@lvkasz.us>
References: <20261210-s2m-extcon-v11-1-5a92cab9a3f7@lvkasz.us>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Adding Chanwoo's other addresses, in case the samsung.com one is not being read.
No changes from my side. The driver is the same as v10 except for the mutex comment.
