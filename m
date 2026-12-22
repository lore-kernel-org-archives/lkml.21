Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974569;
	b=BVG4U6o8cUz4K9e4VCmsbLOKefNx3KKQC0TOyMTMbMdTmV+0csCUIzGoD/GJu+zKpEBz
	 NQH7YhEfzue+XmrJleigsCXgnAGrJXqHMGsdzZYxevDPZV8d6RmaQZrFV51NA7TOEHu/v
	 SMNoWm5+1XdzqonTsXdULz3hCmS5HJ0BYNvfMpbs9vSa3VMzRwinVNQA/ThK7T/obwg53
	 I43RGJ7Nu5gyjb1gDcZCR4l3v8THJQ3wF7tNlP54Ybk9SItxdBLicfw24kegGJY9HmctN
	 bzxQ5j5XU1mLtM7cXu/pxcpkAQu8wRmMYHTb2a7Ia7C90Nuws7PHAcmh1phfQRR2Xaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
	b=GhGIv57YQ1mUv7LkuhPmPMQU/TXsKuptvwdX8fTRoREWrqTYHY4e4LJPxc69UoNDwBS3
	 TXkWgiCqVj4xv8N9zz4074Wiq6ZmJrLl5x+WxqAsV2keIsaFqI921N7j4cWM5ip4Ky6sF
	 Df1SWQHhe3P2brx4FY/DHCrPPwfcu2uwrX12oKKxX+ryMeDdIFUzZfUnZwuEjPluq8REu
	 YMLZN0Bte356HOlRPo6TgWHDqIRuNLUy0g8YrXBqmnJJp5z0bYfhGfF4UlS39xN7xoRCo
	 UBMVwsigCyaG1rL2WSGMsyKMXU1+JAK4gNSXNoFCBw1od0KWKhMHYlC780XwgerYxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="geIDD4/t";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88904606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88904606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geIDD4/t
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952863b7614so163456585a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974567; x=1798579367; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
        b=geIDD4/tqY0DOuVbxhLu/MKzfDoh+bK3AWPsj2Dm2UE/5fJivlbl9OHev3GkUDmQYa
         aT41QGMfmOrJT6Ot1nWr2rhkv4n/R83KBPFvVUpaogQgvlbNSB9fWO2hwK1Ye0kmWUnr
         aM8Ag+yKI+kXadVn4lPUhbIl4VsM/5pulI984jD4y8MTFWAiiVCacRukd2LMoSZ5ycoX
         lJLvfNx8+l8IipZ1I2ouR6kD+qBW4sglBDvP7X367An4NS4VwLhqRiueh5uVtboBJMn+
         knhZb1eln8jxDB6obWJ5s2BHHqucUfXgn+x2O/1j0P4J6uNvqluVInv2qOYvP7sYJ3m3
         9PZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974567; x=1798579367;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
        b=Z2eE447DssmqvGD3B1tzJLBjrO040Ku0M/bZGmmdGCKE5equmkdZcYeejCgk1S5diP
         VKyFBfm8D6Rg5ETJ2Q/d2lezmLSxEry63lDKpcf0puIoZAmkqza3Sf0vpEO9MMEpRu9a
         L2+48UeRKb9FF3tQEgZ6bgNZyomiZvFByJ9VjY/BmIao7a2CU3TA4ouQVeyegLUqrgV1
         wn9FecCW+zU6kk59ypl++emcz8uef7Tkyf6zk3sqgFzfna9pveKdFzAcsk85ZO8bwCRa
         NcJab9kwtDJ8iPbnPjLe6JdhPgWfsCjW/6nS1KFMOJWzJI2SHL3zzDhp1QNKV1360US8
         dDcA==
X-Forwarded-Encrypted: i=1; AL+hErHkyUuNHXagZCwGUgLDD3U3h/dlb107Pbl7xplZguvcKmZmp1PPIZZuCV8/oNnCZKPrnh/hkUpfeXcNLV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdE/54HUWSdDpJTrzLAixKzw64P86VpxvmItvgB9i/De7+I3cY
	vN2RoBTR7tLlQr6PCt2+M4DZayFUneh7kKCZ1V9Kfc8xgQGBZ9HHqlty
X-Gm-Gg: AZFdTZcameHxvOCcASzSa0X57NtGdpWHRh2XcDafn1Y8D0zHShicER2gyJ1f1Mgv7Dl
	ReM1kosbsg/uxVt3u7WQ/pl24a212DxMvTttAbcaNUnwJgjtR/5lcnXIE4xCQPFe2aASx7lQV0U
	BboJXIngzq1/xbADU0JaCoUww+MehGVJXhsCd4KgEnFwcwCR16I4hCNFhFp8aPmHCOF9tj16+tH
	bMKDErpBXhdt8SNR9uvrB6uGGw7mYjxCLEYu3Sh2s0QsDr5rTk3mvsBqsifXqZca0koUZfUZgh9
	ReF1ZK6aQKvaMBBqUCZYhEFri6GfEDFvIObNfNKyf5OcGUgJ8Jj39EdmnBwGH7FFcLSBBZiho6H
	QNw4+U4devDZvKkoPGtGoY/k2kmoyHwYmAgCUA+rZ8FnyUZSmtyq9ris1+xn3skSASVnpidxblD
	CRiZnAgSokaCYhjDSNPXnhAIkzFt6Z+NSK/ts9rLsonsuQMwT7tSmU+77FcFBCKDINih/WcKByj
	gG5fi5XsoFpkhp5IqnMXN5oOPoJXqXfMiJ2+Mu5BJPT21viVdi7Pcb7SM4I+K0SL27aEV9q0aTZ
	wRAvbrzwgjiWa5vMDQ18ak8bboHaYyupuS8O
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr705349285a.66.1797974567014;
        Tue, 22 Dec 2026 13:22:47 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm885063985a.6.2026.12.22.13.22.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:22:46 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:22:45 -0500
Message-Id: <DNRKSGGGC92G.JFR3M6ABMLZN@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 12/14] idpf: psp: add psp work and tx key
 insertion completion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-13-stani@google.com>
In-Reply-To: <20261216102331.1525250-13-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP work and the completion of the asynchronous TX key
> insertion requests:
> - Add the PSP work on the PSP workqueue, allocated the first time PSP
>   is negotiated and destroyed by idpf_psp_free() on remove, which sends
>   the queued deletion requests. A request that couldn't be sent, e.g.
>   because no mailbox transaction was free, is sent again after
>   IDPF_PSP_RETRY_MSEC: the PSP work is a delayed work. It is cancelled
>   during a reset.
> - Introduce VIRTCHNL2_OP_PSP_INSERT_KEYS (561) and
>   struct virtchnl2_psp_insert_keys_response.
> - Add struct idpf_psp_insert_req, the context of an insertion request,
>   which holds a reference on its keys: it binds the response callback
>   to the keys the request was sent for. At most one request is in
>   flight.
> - Implement idpf_psp_tx_key_inserted(), which publishes the SA index
>   of an inserted key, and idpf_psp_tx_key_failed(). A key deleted
>   while its insertion was pending gets its SA index deleted.
> - libie calls the response callback of a request once, after the
>   reply or the timeout, except on shutdown: idpf_psp_quiesce(), called
>   after libie_ctlq_xn_shutdown() in idpf_vc_core_deinit(), fails the
>   request in flight and drops the delete queue. It also stops queueing
>   deletions until the next core init, under del_lock: the mailbox task
>   still runs, e.g. for late replies, and a deletion queued after the
>   SADB flush of the reset could delete the SA index of a new key. libie
>   only checks the timeouts in the mailbox task: a timer runs it once the
>   request timed out, so that a lost reply in mailbox interrupt mode
>   doesn't block the insertions.
> - The SA indexes of late replies, passed by libie to
>   idpf_recv_event_msg(), are queued for deletion, unless a reset or
>   remove is in progress, which flushes the SADB.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |   4 +
>  drivers/net/ethernet/intel/idpf/idpf_main.c   |   2 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 238 +++++++++++++++++-
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  39 ++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  57 ++++-
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   3 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
>  include/linux/net/intel/virtchnl2.h           |  16 ++
>  9 files changed, 372 insertions(+), 6 deletions(-)
>
