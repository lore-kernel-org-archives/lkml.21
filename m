Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974671;
	b=ErzoHMsG9YyEJFKormvwllv2z2tXiSCzhoH+9LrbVQ6X9DgUd6ZhoFLyPrssa4X9rGdF
	 mqgUcmfX5MM5+605dT4uxzYIgu7RGfFWSzjme2onkLRXYTF1SI4KOftEk07cDphK8G/+1
	 KCveDzEbSi11ydvB+SgrhbceQf5xyfEVuHF98ZKUwYrTYtq6yQ7+djyiqCJev0+EGaeJJ
	 qkhzCr5oP8iFypcHEE9YFPNVqAMijbTUy8OBcP/ycTbOz4D2OchGJJ6SE7mVr3YhqxQRy
	 P7XCouJvIedNMuvdPq2GY4ETMXO5BH4PK8MiNenkA/rtFcbZYdxx/+4VHot7V4xPkmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
	b=CXX+CjoxDgt0zZipz09MO91RNdDRkTHz6V/PNi4aHXefe0nnz8FDR3usP07vfpS8iN99
	 N9K+ksUlhGeAlG2cMb04zWiWT5XlHIYtYGYp8jFrrDUbzLSPrExO6wZN/Is3MEHECVNQe
	 xUz3zy0wo5eyQf8zALUGttcYiyDU61J3H/Ln3U9daa9MyyZ4oJdF0svs1JDxPgu024jsA
	 t9xKgin09rdt0h8zRXqpkx2Qm8W5PGXNs0q9kM1COaHaFAjl3pyIhTjdc8XDMND2ImQyf
	 aKcS7IxRkb07jPvdOQpF4acOlbBUd9HNfrAO2zsoCUmSIF1q+XKw+QfeIvL1+BVT6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEB3606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEB3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbo6uiBC
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95157d59e0cso127397085a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974670; x=1798579470; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=Gbo6uiBCPMfGTeit4qf+AftX5iGtoJcGtqJTfyn73oTe3MQ+VccVEoPD/T/oFhmxPd
         YDaP4Y7MUvxbFenBVIUh12ZmWDh9h7kYZat3j5c5dq5QQU97GTKBYdxsNB+Y8bWrBmB5
         AjpappowgtqLCESqJeRmHTwLePTXba1WYSNwtVTbOHBy3UvigtaIJLDL4t8VrtZR/Cb0
         Xslqx85ECMtOvcXDqr4yZfa12OxtZBMhyGhJtfun33lATSmHST/4vawX46VUljP9PU4b
         wJ8Gc9aCpEyDdCzc/REx+/aAh12DCAuHqO0qj8TAn75Og3FDyB7ZToRcvB9NxZeDdU3k
         TmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974670; x=1798579470;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
        b=QKLVqtGmtVtWC/v6MbuCTzXFktPcvAJ1/+R8cScMyNMXdFJOW0oAzYIEgARL5Fe6IU
         ibyC/OJmNRMpPKT8aa3whruLIHM58DNM8aqdtvmrICaU+2ABUsRofkSk9aLK5i6HIxwG
         o/ma6DvcmrZNhwEl/QeCgsOnXumOHKI2SuNSrZkTuqizqFNWajWOr8iDy5o3p8Xq7WVO
         GlD/dlS7hGkARgghypUva4Ij3jK2SBtGQtaRFVUvd+4elcD6TRQkvg07owJeabh2MLHr
         JDVgs8znDhIBsHeddWF492ixvY4HNoi5JJrtmqRqSy5HeVnSjuRDiwOi0uDMaDYLZilz
         wXAQ==
X-Forwarded-Encrypted: i=1; AL+hErE7da9Wb1zBIE0HWz9DyhuQqLn28Tc2u6MI6PtrNrM2xTb7fPdQdeDSNDpp8ytZOyZkUXpYDbH9bC1sens=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRrdwlQp+JXokbO+lNDvdDOC3Rn96j+UP85UvLd2ntCKv5DD0F
	MoPn19h5yYzDsJqPx7Yb6DZ1xWBhguY2RELt1+jssdmuvynQMx8ih2ZM
X-Gm-Gg: AZFdTZcilGXLx4UqplIVpWltoXnC6fFvzyuv43elPC88F8hPkSbphC8hjd88gtkrNCx
	R59XwMkmI1+tXD9NTsw4eWrwPOvuCCGSF/UuHv17+A08L2coZ1AdUpTuOE1QS4DsMh+j9aHsAnm
	TDmjJgSVnCeW1menL0j4kcm5eTeDa1TucfO+C3/5oQdEVrsex31QctsZHvPiS3Gt4pArsim+mrL
	80+chSk8hQy8CqFhZ1PwQyYmWM3b5+BfLd24lq8reJSSpO+VQP14eItDsM+xLGupMeMO5nTB6qY
	bmaJdJ7vKuvhDW2Q/CZyeoYkcNk7Y5+4rez89eCLGGuG1htw/i/IEbthdXt9v+M93HEJWZ2Phoc
	jmeAf525mrfy5vN93jLPnjLvs+ExC83fHoRwz1haF/dGFcfJ/a4o9nspVcW4PT/PePPiDAJOEyL
	4zpGxQViJqQZirq9wVxS+PnLYb3nvALC59iEIv26bAlxHK0eEizj13tWat6b0qyeQ+ZgJlP6ihj
	WaYZXr1XPrvZ+7YZQJSMNaLlY2ZXd00ZbWmnBQeuaofX2RKGIOZasWcPuZ2wSrFMkS7szvGZfC5
	0kn61bL86lYIN7BxHfRJF98w7JP+h4seePg2
X-Received: by 2002:a05:620a:3726:b0:953:f9bd:d7e3 with SMTP id af79cd13be357-9562b83ebbamr650887285a.40.1797974670011;
        Tue, 22 Dec 2026 13:24:30 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm888907385a.20.2026.12.22.13.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:24:29 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:24:28 -0500
Message-Id: <DNRKTRZCAZW6.2YZDHOICBTBQA@gmail.com>
Subject: Re: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key
 registration
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-15-stani@google.com>
In-Reply-To: <20261216102331.1525250-15-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add idpf_psp_queue_insert(), which queues a TX key for insertion:
> - The key reserves a SADB entry, released if the insertion fails, or
>   once its SA index was deleted. An SA index that couldn't be deleted
>   keeps its SADB entry, as does the SA index of a late insertion reply
>   until it is deleted.
> - New TX keys are refused with -ENOSPC once the SADB or the insert
>   queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
>   isn't refused then: an RX rekey needs no SADB entry.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
>  4 files changed, 65 insertions(+)
>
