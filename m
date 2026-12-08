Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754320;
	b=navAbAaTQZJy6yAbpGcA+P1ZUcwLhahuwk+Vwkf4qsVWTKYnSht//ivDdy2d2nfompNL
	 A8IXzbkiiElT/3ma7jIx+qHlt/mtVEKdG0MjYuwYC1lkN4u27YDDzcyr70/eEMqXplo5/
	 NbtD8RbYzUj2GgvhYwck5i0PncSrv4DVzXIKJhZzGRbAQAlQZlEqkuwxkV+vh1s3YpXTe
	 x4s1e1lDhNR7Z98C+eLjoTLI4jShoiSivi4UZk/uRvIJaEQZlhkg/G4Bo3i+lEdZozCNp
	 hVqd59AkJzluckh8RoGtjboqExQ9PejbtJlrVBs7pWHH7OA/KsS/A9nbKmODIY/6XSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754320;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=h5+vAmAl9j49tJM5WrzgDiJkh17S2p/pVnqLn9VJbkQ=;
	b=5l7tFJ8v7rPlhYdAX7B6zZJWj9Kaajj3NRR2bwgxUOFgcKN6izyaMmGB1D8kAFjya5rG
	 fWAzjzbj8KLAlVJdn96l7VHb6ge+XpqYyx09uAejmgMYB1CfY7JHatqUy7+migqTH016R
	 2DxNIIGEQbPBK/wQmMb05Jr656IgKMfatDAB99L39kduVJBewTUiGn+JUS4e86L3ODVtk
	 PCi7aiUTo0MaBGOMZp6XbFGGQyUGtLaU2NhySCmGs5NY0pvCICT3UFhye7VuJEEwpfm4u
	 MSrTRZNE/MVBTGPykNNNn+vXTMyF4dW1Z+V/+HiJmX5Tn9nrzL2om9TjTtGvDuLjwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Cdc73hjE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J4ocl4vg;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D926606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D926606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Cdc73hjE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J4ocl4vg
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 9BD7213818B2
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:25:18 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 13:25:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796754313;
	 x=1796757913; bh=h5+vAmAl9j49tJM5WrzgDiJkh17S2p/pVnqLn9VJbkQ=; b=
	Cdc73hjEWkglpO4VdlprbDMH5ta3h2wq47LzS83J1PMv3AFV54IFbRQFayUmM9wz
	gKK62UnGFRnDVC6PBdNrqdc0lG886agwBLf3b2fBNTcklGn3aAgIUCUw4fIvg1+E
	hSP4RVlqEg1HL3p9gPJKKRgJRCv0jv8rBMeU+iNeJnBG/0+XqF3gsNBdb0uvR028
	d/vw03f0Kf8wUODrL8l5ltlIudrsAFMTqD5nT5Yb3fA5CPszLRYJ8vRkey9TP3kY
	xccnmmvJXEKsQW9meurgM7utUFvHdcacK1MD/4Lj0RuiqtnUi2Z8omZ/th8ELdY7
	lKEitg3V7mLk8bznVzmjQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796754313; x=
	1796757913; bh=h5+vAmAl9j49tJM5WrzgDiJkh17S2p/pVnqLn9VJbkQ=; b=J
	4ocl4vgfiUf9TVKi+QbwIYdTMbcTj+30oVRrx8Zy951MN2nGUr67jefXL5B7gj29
	VYYDzSA5eBllqKB9Ovb7nUiBs6Abn/GScefxCxVPzu0raRX6i3qNiOZkOPSN5Vz2
	6Qp4tGUd5a96nI0djsh915WQ6iRKQkhPmx3ThuTZGD2t2xm/qqALNRLkiu/u0JRa
	EOf4mdf2w14YG6NQdYz1VaXmQ9SIzOf+FLuOJhfpFPEdjMCJxSp5m4CpBt8vYZEF
	ClFDHgNqeXnROuomjXkiIZAKkkO/+1CfEA6ibYEaXEXjt1UoZJJUnD6zkczQCyiD
	YaaCGc6tysBQMH4K3U5UA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796754313; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VbHOMc82FP1FazRqh9TGCqIwKOt887Pu4u34yvoshJoieYN
	7OQ0qWtZQRyvnbaqeDLMGQ7f25emWH6SglhBkvp5Grdo5VrUHCuRa+rPzdTghJrk
	sOPvTFD9HNRNGRBh8dJ5VSNcp9rIKgr8TUu/qMM6CMfgEOnXEjPXeI4htekW/A/m
	/GmNr3XVUo6WG+GtyxOktQXSSzXcH6yswA9A5XA1MEmf9s85I9s/R+iA5cmR5Qdb
	73h0hzRoJqGAWVhHap4KiAglAiYt3amLXkM7j3W6dqBAzUP5Pp7p2n9qtrvqHmfB
	am06bq/WEwVadT7FLemM0rUWvI50gqVOP0OvCxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pqEiHp6xyRYpqSBuGLETNsljlRWn954yEckNFpo0I7s=:RF0WhJl+LLJN7Xp/mRMI8uFgHrtgGacFSmWeRqkwpgA=;
X-ME-Sender: <xms:hUsYa8vVFdUA3TrZhS7Nf-gZSj04kPWXo7zdalKL-lDZtfPXAvdSKQ>
    <xme:hUsYa0Q9E1Wmj76liLdTvQICwXLKHWMFOYLzuiKXbWDhmJfU1d_ibLq8QRXkunO_v
    CTbV3e0m79dE0MPcm3luiN7uz6Byffhp4E4iUfFKHFkmjBgd4zEPyU7>
X-ME-Proxy-Cause: dmFkZTGAI0FDCbetYEysp2rTuqMPXDRpo94Q6AoFW304HWgHPS2BRICcrmFX1sJWPJq3PQ
    5ljcT4DVbmmcxh6DX8IOogn/LnE/ZihydoZx8A1uDZOEOzqU24lQcZOt7WYpokExbq7NoG
    YOsYiM6uSoibyj9IbPXqpaJf+vIBmSJ0mzl3ZgZt5H4s/0DfdwnPq0GFFzKld5MXdCk4uc
    ZjyVKs8fUjOzHQa3Rqi+Dvu+7AkKnOBpSPGlHu5388V5CkXRY/ugqmVItOXfOuxtQDgHVc
    qbC5AwxRGizaH4K9+KX4WtXGooZwR0Nyp1JwEE5jRq5Gumv+bsWCgANWUjM6tD9A6yOek8
    CSh3FaZQ4XMuBYdB4tluoS2x5lDBjZGIpCLB/st21VT14wBpQUSXD/yndq21LMbI32C4Qt
    sepj87qDe3fruAxn7bJV0YfzsVcox9Yzz7Rz2Sm1zuY9KCFPH5JXO7czqiASXBQPRyTbkK
    mVGDeoUVQdLoDK19gshsO3+lNApJReLTStF2VVqe6WDgu5BxUmGvsinJaNfsDZ3icKW0dE
    lhc8QxXDX7f3zBJcqLLQPnHZIsmy5yFZnGpjxZmZ9fcoqO9xv5GHc0LvwNJ6TdnVCmrOXW
    3YsocVWd7xUngmHppEYE/ppug1l1vjBTLBe0JNez44iZtztMkoYWGof2uHNw
X-ME-Proxy: <xmx:h0sYa7Hp7LtRaKBkflf6fOh8lkWGzwgTySwBpbjY7Alr8pmbIkeP5g>
    <xmx:h0sYawdY__W0hLd9DdAcnVAApQCADGFJnjoVKs4EoB_c1pGvopPu7A>
    <xmx:h0sYa8rS2yiNGO1eEv7tF2Vh1arnuAe7B-r_sTUKgG3jazzkZulIHQ>
    <xmx:h0sYa5C6nLUDj0ktuhXdHJOObF8zzkDg16beYfFca5LJA7Z1fzBJNQ>
    <xmx:iUsYa-70zrczodvqYc_qc5I2EIKzymjT_bPLeNDsDDiMJJtcjUMILbCJ>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 69CA5F8009C; Tue,  8 Dec 2026 13:25:09 -0500 (EST)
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
Date: Tue, 08 Dec 2026 19:24:54 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
Cc: "Geert Uytterhoeven" <geert@kernel.org>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "Danilo Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 driver-core@lists.linux.dev
Message-Id: <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
In-Reply-To: 
 <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
 <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
 <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending
 sync_state
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Ulf,

On Tue, Dec 8, 2026, at 18:51, Ulf Hansson wrote:
> On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
> <geert+renesas@glider.be> wrote:
>> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
>> > The message that is printed when a supplier is waiting for a pending
>> > consumer may in some cases be misleading. More precisely, when a su=
pplier
>> > represents multiple providers that share the same OF node, one expe=
cts that
>> > it's the provider's device name that is printed, rather than the su=
pplier's
>>
>> ... the actual provider's device name ...?
>>
>> > device name.
>>
>> ... than the first provider's device name?
>
> It doesn't necessarily need to be the "first provider" that becomes
> the supplier, as that depends on how the framework decides to assign
> the corresponding fwnode that is used for sync_state tracking.

Before this patch, it always printed the first provider, didn't it?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
