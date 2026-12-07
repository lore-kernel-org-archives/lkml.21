Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683694;
	b=cYNcpLdChJZa8OgsGZ8NyQQHvoRoMVI+cPrtYcN00Y2mOFM+++qX2VisxJS/KMmjn1aF
	 Y0Ti9lAnfisyL3RRY6QlC0h8cX9raf7ObQGt97FdWBpq/nyszbiH0nsx9e65W1sNIreC+
	 HcSr1Hot2Vgk1XC6YejkOHje8u109tX8N/L9yt/kDtwScNrg/AL9sqHNI2BwMbPdK4/4u
	 Wn5GFFMn4Ggxh4Imba5yl08b35T7sA9OwE/SlPPfpZlCEttHvPtCyKFYZ52Rryg9TR3CX
	 pEayGqwamgr9Wh1KmxndyyhFnifhKFOCjZLb5ZpsjCbNQ4UDOK5tjALUhpBaYh45Oog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683694;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=;
	b=RdKBqTmjYK2Ypiv7XVx8uFR7Bm/imn5BfyHA6zWxxzST7G2sKxOvflCNLVayRjAgfxTa
	 4FxCk+zdv4gnG6E5mNuLSsNkIqbcHWhphPCaFauEr5B5++IxB7/5wdrWorSetQA7zqBil
	 aMNdRie+KVCivN14rqz399OYXaS9Y4rzzsGguwOwR7JgYr0VNXqKF571H8QA0kTfvJabf
	 ngscW32twAzcBHfU1CQuidOzAkY/NhCMjH3a4Iyk9S4zabX74aPY9xvnBiMqWPkVrhmI3
	 0T9nQHumiDDXAhZzk7xgzw/HU1AnrqwXG7hD5cJC9xQhjcxlWeOxIACiiGUHzwaPQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bvLULaKa;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=guIDM1dp;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FC8606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FC8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bvLULaKa;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=guIDM1dp
DKIM2-Signature: i=1; m=1; t=1796683693; d=talkjune.com; mf=PGIxYXVqMm9j
	NzY3czViZXFnam5kbHR3amdreWd0bGlhZXZ0YzI0dDV0N2RiNnBwZTNkcnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:UT9ataKxN66aGFhDtEdGv9E/k9iVNryBtTgDpM2S+WDti2tIgtRk
	xLekJjR7ayXORufEhPxjT8q8RzEamvZ/RuUg02UOCzItEfRVoucGLiH6EiVKfzgu06joz7sG
	PixIrm+6yu6MSM6uumTL9iDNcY1tdSj61SDyQIiQrDOOhl11l1bn7Zr3o1s/P+vvFphoSAPj
	pBHJh64jsvgbyiM2JDh86mQYnerEK1jTkOOa0NmZPMpmr+FGmWflW68xYOB9vutmkiQGRwcZ
	UEHLc12rkPqwRZlsdd7smWyd4PBcJHiENwoX4O3lrCVEgmOl1G5YEA0Sfq0IR5YmkD/c+8iI
	Hw==;
Message-Instance: m=1; h=sha256:5pNptclV5nJKXIQTm2q/fwVRZ3HZM/K8EWy961wf
	UcA=:TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683693; x=1797288493; bh=
	TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=; b=bvLULaKay2TMqM8YkBcQOi2mXMw
	PLxXzJCXPNxsJsCsnziW2y+KqAh2DLa+T9S7OXhI3smgoY8p7/Zy/kj3YAcoXiDrPcvaB7fk4yY
	VslhcKfjsWXPi/Du8C/ip3G9W7F1dVdAjPjBEmldzYub1kNfQ7T6OYCzHPwZLY3aBzWesuUOTal
	6/lNWokf7jFOoZlDbiAsrcN39yRPUTiONzhsz8Vg0UwRp2ZrSJJ6nZwJ/Sa5LUI56SsiSLZLZfZ
	6wXyxLbfONAyzEY6f54ApItRC4ekkFTO/71bmLOmYBX2L//mWR84Kov8mNPqF697X6oRdrwnV1g
	l/WL1j5Wpno721Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683693; x=1797288493; bh=
	TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=; b=guIDM1dp/HNRZpnRTXepqrDaXUF
	8UqYiKLWVsAUHtDZYix/NJfGEsGcY1lVfySRqZyXlpmV6OlmkanRIKjWULRQT1XsxLRaw7j1Dbh
	4SUcyzcgt5zqHX1tYPY6NDvIdAKdpSwAXz0fICUaHqv+N7NKUJ6mvf+ouCw2vwTOShaUgHZ/qdC
	ZHEcmWIgw3X6ATPxsD7wJoGRivGF+WXSaAslh+ljT6qc9+j0ZPmITZogWs15kIX+5DKt4YzySyU
	75tBnng6XkdLSZTsFYf1jSbCXqbrkKGjXevU5UJv8nDaVbi/PcAGnNR2PjVEjOYl7sMK6WdVg22
	IT75z8P1epBZzjA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <tdqO83TDReErlX7PddbBoZdX6DyKS0HR7VIB@talkjune.com>
Date: Mon, 07 Dec 2026 22:48:11 +0000
Subject: Re: [PATCH] hfs: add KUnit tests for 512-byte b-tree node
 operations
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <1c190a8b3a9ec4a22b4871ed4cb8979257e89ccd.camel@dubeyko.com>
References: <tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRtP@talkjune.com>
 <1c190a8b3a9ec4a22b4871ed4cb8979257e89ccd.camel@dubeyko.com>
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

On Mon, 2026-12-07 at 22:39 +0000, Viacheslav Dubeyko wrote:
> Could you name it hfs_bnode_test.c? That matches hfs_time_test.o and
> the hfsplus_*_test.o tests, and the module name would not clash if HFS+
> adds its own bnode test later.
...
> I think that its comment only for one particular test-case. But we can
> add more in the future. So, we need to remove this comment or move it
> from file's comment.
...
> When the node size patch is applied, include/linux/hfs_common.h will
> have HFS_BTREE_NODE_SIZE. The test could use it instead of its own
> constant.

Thanks for the review. I've updated all three points (renamed to
hfs_bnode_test.c, trimmed the file header comment, and switched to
HFS_BTREE_NODE_SIZE on top of the v3 node-size patch) and sent v2:

https://lore.kernel.org/linux-fsdevel/SQ0YV5B1ImbWEu7em5UuJu8XqNUvyvEANxTD@=
talkjune.com/

Thanks,
Mar

