Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620405;
	b=Ha4w8Ar4tZOHWU48edYvFrzMpPxQpdHkz6UW5UcZNi28Ev/KhnzeM4FX5eCpsVBhn/N9
	 2ZhAMCyT2c2qjoInviPapEwrX2A8eUX8mCR2izu4W5LdU4pqNbyk1CTMxaGl8RG7WX84Y
	 K5JQfD9mOHa52ESWM81+gXhi30NQ+4Xr3+/RxAYx0NFxk6A3Qekqh2zwqlcJ6eQhv4Nn/
	 kAEes3qwbAjNTIprspuaap4l1wFKcp9FU3rv7w6in628n6dQlV8eAbJouytreg2P64OhY
	 +VLk2VMVJMXsjjBOv/zLOzFt3dYl0uKhKVzQrdZo2aLL2L98vnwU09dA+A1tnkvHNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620405;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ahzJGTxtV0zSPGUZ30IOc3piyzzVwZKZwa+4Y0RN1/s=;
	b=SeusuG9d5977jSn9MzloN/jwlvd4FZKAt6F5qHQ2o9cXbA66yuG+JxagYI3I27pcoNoR
	 ViQGCbzcEDhANa/4/guoEQERHxZcDdzt888MHurgeNUi++Ofu+OP+XsGV0EJzlEtHvJF5
	 AjqHEZ0hol9Swmy/IMm+KGYnFJiDUdnvrHp7vE81y+D78UBv0Bg2cFC19VedlcEPCJk4f
	 jCPARB+LOp43gtnOlHnMTdidUMmdzAm7GynaRgohGa9iZCjJRbR0ZAwoL9IdO1+3zE8o0
	 AeWCKU0KNq8Aa0ku7jWxvLHHX82zVtkeLrfzkqBUF5Olxc722hhSTMzTfIPdct8XQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b="gE+Z/Dw5";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YbiH52Jf;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB678606A695
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB678606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=gE+Z/Dw5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YbiH52Jf
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id C6336EC064B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:46:42 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 30 Dec 2026 03:46:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798620399;
	 x=1798706799; bh=ahzJGTxtV0zSPGUZ30IOc3piyzzVwZKZwa+4Y0RN1/s=; b=
	gE+Z/Dw5GUs6v4Q2+yYaVemPqFum2lejdc7RyGKkQtKNbV181qJK/FDOMCku8W4S
	kvdxwr8CFxPAnxVFijGN8zwwFTjbRHMT/ZOKFn/97T96wnnTweNg5C4JCr5Tknap
	JYUZz8AxL8aS/zLYisllEYmL9GVgOhtNRqko4UAIpzKbHIxhzoYrxQg0n7e/yXDb
	vYgQtA+MuA1HUx/jQ3hbVkv9f00Vp+tWSb161VnCQ/OmHjUUp01ewy8/q9Q62TSV
	L3f9EUS8uJw9J5aVFH93jyr1Es/3GFPW+gH9PN0bCw+cKbB/LwMvOQXzOdQqYGDU
	FLlaCLFpBdHFF1l546yNCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798620399; x=
	1798706799; bh=ahzJGTxtV0zSPGUZ30IOc3piyzzVwZKZwa+4Y0RN1/s=; b=Y
	biH52JfMmW52hNB2m+cvpUY2qWqOS0YVbk2F2bM59E9bX3GkKhNC2YPkvLLBoowp
	QxFSuOjMHh4KEqLMyMKptyCT8GNAIACqcuesB/lhp1XAqoez9drC5yOmqdwYkaC5
	pKMocGdqvzlGPbSbpqmh8yWde8ZihH0Kv1nr7yDZOdKXPj5OU46NpbtEBuYeqtC2
	c/lC2ozfnCA6l0Bu4B40GmkOHdRrnUv+WMCR+rFz24cMY6emrmmmjmrDcknj/SOh
	ayth4m5r0QiRTEhz2INb5OXadJ+7MXsbVSzX7TdO6QHzYXaOpZg9nclVubYeYaOR
	a+QnVrub7pJiGNpjgfPBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798620399; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OLL5F7sE2L7ILIla57FQ2Aj3AT0PEq6IbWstgpeajYHOU7K
	s8Gmk6hSCJSMrf/zHEwSEooBL5azLncYrtqbU3xOFjicaV/MDNXYIL2FYUycjp2v
	9bExiXhjQNtkgcsm9LcxsHJR0SuVHsW5O88XjBDgcq7THpTvIM5GAUuiGeBKFBMY
	UTwy1KibsW8fmy2vKCM7ECeIbUtjvZ9hYMdNe5NEuzkk3gUcoR1NbqoijQJ+AYXn
	nUjCfJr00XsPQcOArNp7RjUmjrtSylEDS9W2glz6RxvBK0aEIQjxo4IXffDaENHB
	/ypPGTdV2uSLBExrNGfKKcrCVhe3zWgxEHBqRUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0rLHaDmUfLTHoHf9bkwCnoeqRVhFycde0X+M0uJjMyU=:Mm2yIDOrZ05L9GyMW3OVo07i3ytE8kUqjSufH9I+424=;
X-ME-Sender: <xms:68Q0a0GYv7VNlOHn-vT1DUbQzkc8mnWbOw8QKvPJubQm-xKaLCPL9Q>
    <xme:68Q0a4IN2RpBhgt9Z9HOUtr1lmV2Jpk2EqO3vf67zusP9uEe2ipZ0ALZSyhMomFCg
    7vcZpO872EgNLQNSXpZI8z2d3kRa_rTNz9u6NrDGk_oiW4zX3W-babE>
X-ME-Proxy-Cause: dmFkZTFOyZ7IcLstXkhVaqFAvd6WmDiAYCeIlS/yucHAiqKgGX57jMeowlXALZkzYFYdQL
    JXgADAr1/WloUqF1KmkU5PeM+W/HBRZKHA7gu3qgikhcNEiB2Mpb3NZzRVSN6V+1pkXF26
    HB0AznzPLu6QSxm5dPlZY4umm6Pnb3jB2gTNBSMFUs1LZv6Sh+3c/BTgPtUu0YRl6z1yMU
    LNWl5U5+rC26TisAnt9MhUB1H5hHS6ruR41gWnn17FA5Ua/fpPaxT3kqGdnk59ks4qlAzs
    6EA3w5N0zxpiduN7Wk5Hf5GMZzEZ2rfbexlDEB7y52oncLLdilBQi2qOTKKPIdv6xdytB+
    w0DkGr5knjDoZUvON7ncUVbIzqHkTEHboeAAeHbMgVr1sghPiAEoSSPMcxd/frpNI1Ab5D
    6Y2nWQ0aaBAQ39B2ugEiQJ0IONb9CKAKiBsTKmJzosJfsAUxL2ApRr+zJAwGdDMU9AI9Vg
    gOhXyV7Nzjwy+ic63nkWnIyyS+xxv6TNUxkCK94Yq3ITJUr9m+JPJVuqS/KhYfbG+v59VD
    bTDHcwdsNkCKwmefXv6NpEDJ4wmDtdvB8TCIs9aLTKq/EE4CpHOnnpgcXjMQSHKYQK2eLM
    SD75yg0noUhYA5mWS8s6IR8Nsx871NzFq/yMJlkP1uf/XbtmjmQj9XPF6H6w
X-ME-Proxy: <xmx:7cQ0a2enr4ah3V9ZbTnq6zljlfvE1wpC614xDcKbDZBllFLv6U8Gow>
    <xmx:7cQ0aw4_1FxURc6vaqZ0PN-g_p9Z8xaiGeBlyRlzZz6olIGACc4wTQ>
    <xmx:7cQ0a1tBosOUnphh9UX00KZ_DTshcuna5l4L6b_bNiDCzmuFzIemdw>
    <xmx:7cQ0a4j1_o5JUQ6WD1Sa8-ViSOyJM_xTALI58cl7866_drxIer6ojA>
    <xmx:78Q0a4hztRSYQ9Zab-IxHSOJcIDkgMqrGnJEno3KyK-JTlZAWCufs8o3>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9256832A009C; Wed, 30 Dec 2026 03:46:35 -0500 (EST)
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
X-ThreadId: A-u9N7686BlN
Date: Wed, 30 Dec 2026 09:42:50 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Ashutosh Desai" <ashutoshdesai993@gmail.com>,
 "John Stultz" <jstultz@google.com>, "Thomas Gleixner" <tglx@kernel.org>
Cc: "Stephen Boyd" <sboyd@kernel.org>,
 "Miroslav Lichvar" <mlichvar@redhat.com>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-kernel@vger.kernel.org
Message-Id: <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
In-Reply-To: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 30, 2026, at 03:24, Ashutosh Desai wrote:
> diff --git a/kernel/time/time.c b/kernel/time/time.c
> index 9d179ba93111..7047d575dbaf 100644
> --- a/kernel/time/time.c
> +++ b/kernel/time/time.c
> +	 * With a remainder of at most one, truncating the multiplier
> +	 * loses less than 1 / HZ_TO_MSEC_DEN for any 32-bit j. This
> +	 * cannot change the result when rounding up to milliseconds.
> +	 */
> +	if (BITS_PER_LONG == 32 && scaled % HZ_TO_MSEC_DEN <= 1)
> +		return (j * (scaled / HZ_TO_MSEC_DEN) + U32_MAX) >> 32;
> +
> +	return DIV_ROUND_UP_ULL((u64)j * HZ_TO_MSEC_NUM, HZ_TO_MSEC_DEN);
>  #endif

DIV_ROUND_UP_ULL seems way too expensive on 32-bit systems. What even
uses HZ_300 these days? The last Arm defconfig that referenced this was
removed in 2021, so maybe we can just remove the special case
entirely?

Do you see the same problem for HZ=128?

     Arnd
