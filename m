Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826710;
	b=13dp33ezcVFs1Uf+vr0KKCrozbGFeN6N4PLEa5Z4Q7b817X2+HYwZwcRuMH7LYE7UNP5
	 KmMHs2O4cJtCRAZagkiU4jZxP5qID7xPkwWbKjLy5Rw5sPPUN/p9oBK2iCpodAKkJ4FaF
	 Jx6rKnNE6z/qaXfG//xkDNrCPR8DN9s/fKKWaq4FCfnfAtg07xoA4oyyJIj4eAJ5Ly34o
	 LasGoJhUjny5jxV103jDuZs2LKviLRcvFghjy4yj+vYBdKTtTK4IYr+zsXVmwKx2RW90I
	 pfX7vRez7ANX3Hj0DzMehGtWtAtCB9+Uyv+ChoohPeTIkFcQNP51XMXSvxpmB345xFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826710;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lklEos6QYzM0STNG8o6ZOflSTnZNH7sq0wN6acG44eY=;
	b=kI8gEG43tyEWSgBssCb/H6aoosZKmGtN1e9goM9XCyc/RxUqLWEsOHpNWB5rLRnFaTER
	 AmHMLCNYrmcwWUYb0GSR5OQsbuleVryKJjtbY7MxR63bADirEPtlbcm5Exc7TARu+FuuE
	 gEs6Loy8DOczT/6B69EA82413T2OLwmdWX95Uvz2h65k3m/YmXnm2GlXbOcc+wTR+xATy
	 EwbhDG4xpFN3/yw7QIfv3eUInN2vMWFldtKIhc/3yNFPokISD/XgJIH7WbaIL23opPbzK
	 vQwL/974k175f4xFd95vjj6rZiQ5F+tP+w+szYVrnGn3bEZUQ7hUNAF0JhzzZMcjskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=CY6+pOpO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SBTPMXUF;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622F4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=CY6+pOpO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SBTPMXUF
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 7044F1D0027B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:31:49 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 09:31:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796826696;
	 x=1796913096; bh=lklEos6QYzM0STNG8o6ZOflSTnZNH7sq0wN6acG44eY=; b=
	CY6+pOpOY3+Zp67UCoiGOxVQ0Px+KkJDVFJ6zgfOa5+GNkdqFpRGQftrN+e+2c1s
	ywjese+4jayF7Zw6o3I0JDvtibxvkSJjdisB68JLagh26AxhuC4qEskNqBNNGgeF
	/bgQ29ndBiO9m4AvCCIt/Mtmj9lmbfrySTKjc2MB6cLAvxCQmw47ezRcyWj4wkvx
	z+AiwV6LXwcZ3AOvib2g7wrns+vUIHogAZUko2Ook5EJLXyipmZOON5G8epQAuKE
	hCTMCQnIIaS35vWfbEjJGwEdGUmnsS+ntIC+FTzlAUe+0f75nOuHPyfbn52vQYJP
	20DWXAEWqXf8pXAv6Ll4WQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796826696; x=
	1796913096; bh=lklEos6QYzM0STNG8o6ZOflSTnZNH7sq0wN6acG44eY=; b=S
	BTPMXUFZ2b3r1PycdkwqRa1NNfIZyxz1Cys5PsCLv/87et51xFfk0NBOnwn8VHnQ
	vFT3jYn9wD5lb4+koKxITw9/b6EFGdbqk8pgfX9tHVboznpHCnJB/h2+WkDcHRf9
	ALgR1IL5Em2+aFNU1vJVcic+5ZpM0/Lp8PC30QxCioAAQzKorJhX87NtmIyFdGdw
	ATE35sE8V4xQ4rbnmz8QTr4Wu5IvQZ41TBC0DUYHGCzS1o/ixI6hYzgiQHttdyrk
	5+yiliWedDkcAHCtfD7EU5usiM7vnYD/Ln5iziNfsFWnrciB5TlP5Ye69zPz30E1
	dURg8S/RWPL8/+X9izgKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796826696; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hBCvFUokZHgTTqCcQ0hAINVnRijDGV+fPHJ5VJWTeRMpjIB
	rAERwcgc9SZMl9/tRIbWJYCBEn0ox1RoNsyRvg8OL8CixeRo+Melqiv6BTlHxd0y
	K4PvwGcgpZ2e7GO8fR81ik/tudNZl0yTb2yXVE7DfKKxNZxU8agYU3/VhtJsel6+
	GYxsHQ8RVmPMv9pAjFQABLYFgbI4+DLI+SmEw4+RN6EDrXR9+Xs06hjcv444gZqp
	n4Fcnfwl9WX+WQu0PuhKQ8b08cZsLwGbzGimfiTho6Fml5i2iSsHDCyI0MiiDm0D
	ZT/aIpoilVaBuv6QBwS7UvLN3dlylyBGCps9Dkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Cq8PWWRGj9k8x5OdxW6Lyu0/TnLHIDrGpkjTcRWhCVY=:Rx8im1J/t4G6A4uTvTU8QQd8bD8FQx/fNHWl7MyIBJU=;
X-ME-Sender: <xms:PWYZa7l7CkoUzBMB-4XscUsTlXjCQMtcODuR1RHRqzlgPlqseERwhA>
    <xme:PWYZa5q3uUmqfgVJ1FSuKxNVOgY_1vQIKuAui_xi7QJ8JEQygEM9EXtmJ3dJwrek7
    xuv10E9oORR28SEP78oA06_4TU237mSn2P5qJThUqRWOWVgFize47SQ>
X-ME-Proxy-Cause: dmFkZTGK6jW91jPWwyUS8Kinb1FAGeAraZprUcd5ZOr8k1SdvT4YoZu6DVOBKN71k+zE8q
    w4O+YHspWAK+HMqrd3ywdqHPd2tRUfCIImrfJouNo66mUV/OzghfWvrjbeSors/KZuSy7t
    InPjGYrUWvLgEGIb0oLlRadMRSlPkf/B5GBleWegt2KZImJDHnQLrBAkqd9VU4hk2yIPRb
    h0sTQepoxgh0MA9NhvG2a358rKN9jQsaaQo9GFukrK8ct24K/g8h2qkT/g/wEBEtsTNnMZ
    34CDWkk+DkTl9RXBGKrSjUJJiGSGb6Fz5SAv2CumLcX//58HQexGDxeVnPrR2ApGA9nTSR
    Brdn39Z3bgAPiC+Yg4zoTqGGM1P4f0vyBWOO2SWq/yg2KLbwbD1Hr836OlipzjKqdlX6Br
    RKVF0yNexVe+i08GspJIg5q15OAQkj9r0tQa/acghfjdUClmm8y8F8QsiAYrnUkTP3ZiQV
    VvxUPYSKm5PPFkP9ZovnoeqL6ClmGq4dR7okonxyZAfbdh/dL5djFWC3xi4BZ9NvfbaRpo
    OLWCt09A4Oh3KAqmn4c+o1aFmhq17jSMn/aXxRvsMVrCq0MM0EPUlhLWHEgXjuLYpfmLsU
    8LPYTIDLZRWwPFOzebFnFXyOHnT/cCBwMY9lfFPLTkv4TyD4idZl4ISiGlbw
X-ME-Proxy: <xmx:QWYZa1VYOOmlpiXPN46KeoWvbQWK0M157TOK-BDsn0a4VNSO7vhTxg>
    <xmx:QWYZawGicbvadyt1H3Vea_cXLvAsWdHDo5bUrat6d76Tjm6pVvokGQ>
    <xmx:QWYZa-V9AGSujX-XoTTMvs1pTYUPfn1dpXNUXcQof2ZFeQMZ75kk_A>
    <xmx:QWYZa7Af2sUSeBC8zx2bNAN-D27iCWypC1kdNZW0H_qAK0R8SykmGA>
    <xmx:SGYZawCmZzTMxcGEfeetXV8Sy_U8PAUbCdb2yBzFnSN0fZ8-4TP7rXYo>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9A23932A009C; Wed,  9 Dec 2026 09:31:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ai0TAaHjllh7
Date: Wed, 09 Dec 2026 15:28:53 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "Russell King" <rmk+kernel@armlinux.org.uk>,
 "Vladimir Zapolskiy" <vz@mleia.com>, "Aaro Koskinen" <aaro.koskinen@iki.fi>,
 "Andreas Kemnade" <andreas@kemnade.info>,
 "Kevin Hilman" <khilman@baylibre.com>, "Roger Quadros" <rogerq@kernel.org>,
 "Tony Lindgren" <tony@atomide.com>, "Andrew Lunn" <andrew@lunn.ch>,
 "Sebastian Hesselbarth" <sebastian.hesselbarth@gmail.com>,
 "Gregory Clement" <gregory.clement@bootlin.com>,
 "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,
 "Alexandre Torgue" <alexandre.torgue@foss.st.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>,
 "Daniel Mack" <daniel@zonque.org>,
 "Haojian Zhuang" <haojian.zhuang@gmail.com>,
 "Robert Jarzmik" <robert.jarzmik@free.fr>
Message-Id: <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
In-Reply-To: <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
 <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 01:04, Ethan Nelson-Moore wrote:
> On 12/5/26 15:48, Ethan Nelson-Moore wrote:
>>> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/ 
>>> log/?h=board-remove-7.4
>
> I noticed that this patch set removes mach-rpc and the Risc PC drivers. 
> I submitted patches to the ARM patch tracker several months ago to start 
> cleaning up mach-rpc and removing special cases for it, but I have not 
> received any acknowledgement of them, and they are all still listed as 
> incoming. They can be seen at [1].
>
> I also have other related patches that I have not yet submitted because 
> I don't want to submit even more patches until the ones I have already 
> submitted are handled. Crucially, they include a change to detect GCC 
> support for -march=armv3m instead of checking the GCC version, which is 
> necessary to build the kernel with my lightly patched version of GCC 16 
> which restores ARMv3M support [2].

Hi Ethan,

I moved the riscpc patches to the end of my series when you sent your
patches originally, with the plan to upstream the other patches first
before restarting the discussion on riscpc.

I personally don't think there is any point in keeping riscpc alive
when gcc-8 drops out of the list of supported toolchains even if
you have a patched gcc-16, as those patches are unlikely to get
upstreamed. The lack of atomic stores to 16-bit integers breaks
assumptions that both kernel and userspace depend on these days,
which is also the main reason we don't support Alpha EV5 or
earlier any more.

Paul McKenney was particularly keen on phasing out riscpc from
the kernel in order to get to a more consistent memory model that
applies to all CPUs and have the ability to rely on 16-bit atomic
stores in architecture-independent code. The SCSI maintainers
in turn want to drop the acorn specific drivers because these
keep getting in the way of treewide cleanups.

I was also hoping we could remove riscpc along with sa1100 and
footbridge because that frees up a number of features that are
only used by either the CPU or the platforms (OABI, nwfpe, ISA
DMA, Acorn SCSI/network drivers -- the total is 30k lines of code).
If you actually use yours, I'm happy to wait with sending
my removal patches until the next gcc update forces it out.

Maciej Rozycki maintains a couple of out-of-tree patches [1]
for kernel and toolchain to kind-of make it work anyway on pre-BWX
Alphas, and you can probably use that approach to give your
riscpc a few more years after it is gone from the kernel.

      Arnd

[1] https://alphalinux.org/wiki/documentation:porting:byte_word_access
