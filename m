Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242049;
	b=lb8sIgYHf0wrnNA93elxe8wOGJfr4ZM11+3/5e2hUBQyg85fBpyzF7cIZe/3iI8h8uuO
	 BD2jbfHYa5py9zj0eM93Ju/DkJoSv1Hj5+mKNmlvC7GqJ2rloufK+/LuRA88ZdDM7KAfV
	 muNawU1JYKaoiGTYkAoGeaW82mQ/XtHSZCON9p7U0gZ/m/NcBPBwK/nrLm9PupJGIvxFk
	 DX4rJZ4l+xUvhNbhcWR9OOtuzWvA0sl1J0ot+UwudxF3e+4rbtwgQ7J5LdBdTRZ5r5cD1
	 SG8Wasm5zQJAFERemL0MActrJEFkKqP8lPCdg5TUoWnvxPZwKV7bGcj9icJ3QL8K0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242049;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LGlFpB8MzD6H3CgHK86zXZjTYWxqpv7UXP3y11+cVDo=;
	b=YI1p1VIi91fYlOG9Q0kHQw1toZIaWYydZg/j9ELxFvqoxq7Beb2KGjo6SoU3DWAegI17
	 d8Ntrin3Dq4Ewsl/Ok5qiHpauYy5WWWtiv4wfUoaBp9btvyO94o/bRSD4DdUoc/EKtB1s
	 t02qmOfgZMmw5bBVOt4cx9euIJgGM2TmBQYPluAO2X8p2qNOClT/hkOscmRg6XO2z0eRZ
	 FYOlmUQy2tXvz22LuN5VGoZLXV5V6ZyNzl+9iiiTMyZnEBG4Ja8CXrEAx0CFZS1TQQmg3
	 1L4Qu9LtRb6a7KHKXGBmyKNvi/EkkOcAzD/70H7JNKeqwuKK99hmFQwE7drDpRpgDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="jJVj/gqK";
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E49606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jJVj/gqK
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A042413801B0;
	Mon, 14 Dec 2026 04:54:07 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:54:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797242047; x=
	1797245647; bh=LGlFpB8MzD6H3CgHK86zXZjTYWxqpv7UXP3y11+cVDo=; b=j
	JVj/gqK4Pj+yU/dEM3s0lG3M17hOa0mMfQ2yRJPrdWDu9ZLU6e/TDa4MFRm89LIs
	rNQ7WqcrkJhxrEEMS8R1s1Ta3roLIZattDz20b4tptQnkh9G5N0tHIhP2fRXDlxk
	h+j+VGwkj0jGkpHrgos3PQblAazMM4HEcpLZpPbp9d1XNTSdgYjed+k1D2QCqa9t
	xBi2QG8USJ11aj5xQlPLD7uVnQc3fzbW2Mw+CVHl5auXtlU7LG8PGQAsbiBou5vl
	rCHQlDUw3dBa0OcNMlDvJmlTlDccS0tSZKH8QPSygZMdJcCZ0KDyhFAnlCbCIQCd
	9W6HZzx/Ya/tqZuRVfkMg==
X-ME-Sender: <xms:vLwfa0u6n_UMIpiBXy2tHo7sVAEbY14UPEDHNcP9zHh-AMV0ypt3nQ>
    <xme:vLwfa8SHFLmTIAKRNRFP3nYcf3eAB5Eww178jgULZmSgyOMvOpviTfzCWztWEh7tv
    LTgyKWPu2cMyIHs86br-8m6mg470gb7q4ABaSIIjHNAjT8lRVOI80SQ>
X-ME-Proxy-Cause: dmFkZTGEYjJFOH8EmmlpHsJw+d40lY64tICOk4T2+jUlo7dlBb8t936VoG2+jDMLYat7rS
    RJC3YX28p6c8F7zyNzFdK10PYuOeDxKzTnpIrxbicWisiIGJPDRDSsPvCQmlGWUQfen/Mu
    ANMrVfktNQuPhGJV9sG0/rEiaMt144iLhAM4fms6zCF/UpjBUzcQVUedSiJ1ZKaZMA53BI
    uhN6QCtB3AQqpqBJgNvH2ISMe6B58pq45xsAHLJBQrAS0GJfSEBbpOEj+KjRiQ5n+O4Y/R
    DdVEduSTeTlAGQshQoPnzLCbqI27hJXjrNrZju5ORCXljGJ7H2BMgRQtup7QpmZMK67ATb
    /S5UCjUGOiDq+JFMmPskGpaI1nVc1OXBNEoSHSgbCz4VImLWbYwzczdvOkFwl+R4fGf8Br
    ANme3fBSURgo3OjgTFJfxwlbstR5Vv1DmrKM9gRtKenwxbaMO9+qaoLafoSsgCMQ0kSR71
    ZzKM1RRCDAke3D+f1U9YhJTp9LTTfb0Q2ivRdynliDcBmiMHBfzjQSagA+UJLbKlkb6c2Q
    lios6+Qo+SB4rOsOn94Xne/XNeOttMjtq4FtCHITfR4PNp9iNCJOnc8IBcMpYmVhzlg/fG
    8VNSjDFbZNcqTUL1lGKswlO09OxE8jfNrppP7NmEfTGZlGnM3ckARChGKsaw
X-ME-Proxy: <xmx:vbwfa-4uIkTc5ArqkDxsPwbTdCMpaK0OKoTnQs7EAlR9DjntVDI8CQ>
    <xmx:vbwfaw0pHGSCP4Tu4cUDuWp3h43-wMypIuo1jV7zZajqRXKkNRWf9Q>
    <xmx:vbwfa5BwFGE9BTPnMAO9C4Q-Mk_n7AkEFilnqzYlxtgKwMsG8-4Z6Q>
    <xmx:vbwfa7OOBk8R4voeTX12SfRowNafmpTKxp7e68zP_JK34ZXG-n-c1Q>
    <xmx:v7wfa4H_bhkWkJV2JWeeu1p8Zgyho3ytsxElPJUStKTEL5qQqFbi6Lbj>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4C3F6F8009C; Mon, 14 Dec 2026 04:54:04 -0500 (EST)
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
X-ThreadId: Aojavbayi9ZV
Date: Mon, 14 Dec 2026 10:53:44 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: "Greg Ungerer" <gerg@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Paolo Pisati" <p.pisati@gmail.com>
Message-Id: <f5fb5e59-896c-42ad-b33e-e6736b97c47f@app.fastmail.com>
In-Reply-To: <20261210102644.3643649-4-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
 <20261210102644.3643649-4-daniel@0x0f.com>
Subject: Re: [PATCH v2 3/4] m68k: Add helpers to read and write the 68060's PCR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 11:26, Daniel Palmer wrote:
> We access the PCR in a few places and the next commit will
> add another so refactor the PCR accesses into a little helper.
>
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Tested-by: Paolo Pisati <p.pisati@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks, will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
