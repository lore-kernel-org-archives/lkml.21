Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475222;
	b=NA7Dn7UYKq2KdmdkVGa0Mh6Wvi0+/pTt2Ty3mC8mcSBYw1JiKyBB//eOqJW52WtiA5+5
	 nQCBp+Kwk9/awKlcpWvxr++7U614UI5tf7+gaDId4UXGTOtnYHLXOp/hTD4n5spF11/Eq
	 w5bPNjj0ljPTulxP5YBXzcykpeHOKFNG4Bvk7n7/TdC5dHToh8/UBD8pvaNae5sTHwmq9
	 mRYBmL+7guPrU5oop1+ErxJBB9v1ElOykRcv/s3yxXbYY1pbOfztWdomLI/R+goRXHyPg
	 5b3p7bOF7V4b3jHAFY2E08K6gMZvm6rbcNDzzPC0QRpziwhartjmfdEthdl7RKurCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qt3F1ETvI08q+AnAuZiwaLBo+ZCto+4dt6fHcBPKV1E=;
	b=Z1Om26Q3Uyk7EFMu925Tvwm6z33mf/0VjaOvjf8APzolz1TUps2LrZ+6hfg85AJ3V5H1
	 VwG6HQsVXUrFkKVK4llb5SzCwfazM8LGHji63K9eCrdGVcZlfFv75vEQLEn3qez4X3Xs2
	 QfTkbd5vkNrslP6ViuU7DkePRbdxB27JQWdJ/p2w4be/8glUYAjzgZH/+CmX9m5hH1lZS
	 iZbahA4OJ8UggwCbitwfFFeCRNdocnVveWDqogPhF0//qNqLW2u3b/c9+bx1J35WrKDCL
	 kZ4oRN5U3cttPpHkvs7Ny7gq28MaSa3qBaFaZWbkKg57ZlONjH+c3eOqROvZZ1abkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKvd9KYV;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F40606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKvd9KYV
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so71900685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797475221; x=1798080021; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt3F1ETvI08q+AnAuZiwaLBo+ZCto+4dt6fHcBPKV1E=;
        b=VKvd9KYVJ/aSNg0Ssrzk+BiwK/JJpKMqPu70wM4hPR0jmJ5PfENMjq9Ofxf20E6sok
         YIA6K89jJaG1a8SJ5Tv6YseN+uUpTgu90P4+pmMQE68lVSnlwl6T0vBF5W5Zh84eqIKh
         FJrnALdAdU/E1p6MFOIazNc34+VOO4gAmQrSfwpXPidgJ2FSPivEivLOBeUAcF90AZ2I
         1iUwobwytzxbz1wmxcJj/NNukVa7NC9vgOt89/ZU7lbYjYcACcXOb20KLeVl7b5iwSGl
         bCF1rCDuueK5dSFpeK/VAwSzhzsEv+ycfeJTgUW6tuIPH+Yud13rdjHwcsUcocy5pV3a
         bNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475221; x=1798080021;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt3F1ETvI08q+AnAuZiwaLBo+ZCto+4dt6fHcBPKV1E=;
        b=PeHjoBEBtVCnpS9w7CcWqCdlnq84yvX1VcckUBioN6rVHALPteFf8UR3hdWDKNN5DG
         LBRRiGilA04+dcbTuBgiKiVYuSLPq3xo191Lz0ebhimoioiYsmaBcjVQUzZX/zFxEO0o
         DrbVmNBpLnqiVtrQp5VPhfQUyLvYZcFS+Uf8xYGFyvJ5skCq0oHdyikwsPfLDI6J/b4n
         mWlZL+kAUFTuwTnKMeE1UHaV6elnGyPwcXZ1UtvCGt/1DDgr3X9+ABpHmic5P2WFSj3/
         SG2+jEGOpRDHt15TVoLcy6A4pkUhWVVzL0Uo1GDqiMCws1HOTBBUsN4nUUQvTj8tJ7gU
         cOlQ==
X-Forwarded-Encrypted: i=1; AL+hErE31sYQqEws/yyuWeiU0V5VfrKDxAFzWe2B0UtJ4GnzKyDnnobQMuSG6WqW+OQPqdKBu7pUyYGnSkJ0S9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpsgXvyzPUtS12WlinEfDUWBGB2QJgQqZiXRYA1CwfIZMVYiyX
	yARcdAudEFICplxWgyafYStPHuFdI7IykS53v1Crrgup6GfL/QkYkC0qCiDUsEScRFNJmR7HN1k
	Fb/XkjQ554w==
X-Received: from qknow38.prod.google.com ([2002:a05:620a:8226:b0:94d:fe13:dba4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2414:10b0:93f:362a:a893
 with SMTP id af79cd13be357-94f12e8d103mr37266385a.50.1797475220609; Wed, 16
 Dec 2026 18:40:20 -0800 (PST)
Date: Wed, 16 Dec 2026 21:40:20 -0500
In-Reply-To: <20261210020715.590-1-javen_xu@realsil.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210020715.590-1-javen_xu@realsil.com.cn>
Message-ID: <willemb.87010b8d5f8@google.com>
Subject: Re: [PATCH net v1] r8169: fix LTR latency values for RTL8127A
From: Willem de Bruijn <willemb@google.com>
To: javen <javen_xu@realsil.com.cn>, hkallweit1@gmail.com, nic_swsd@realtek.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Javen Xu <javen_xu@realsil.com.cn>
Content-Type: text/plain; charset="utf-8"

javen wrote:
> From: Javen Xu <javen_xu@realsil.com.cn>
> 
> With ASPM enabled, RTL8127A may hang the system under iperf3 load.
> 
> Fixes: 9ab94a32af70 ("r8169: enable LTR support")
> Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>

Please resubmit with a bit more information in the commit message.
For instance, something like

"
When PCIe Latency Tolerance Reporting (LTR) support was added to the r8169
driver, the latency register table for RTL8127A was copied verbatim from
the older 5G RTL8126A controller, with only the 10G entry appended at the
end.

That left all five sub-10G latency entries configured with RTL8126A's
significantly tighter tolerances -- to the point where the 5G latency
tolerance ended up shorter than the 10G tolerance. With ASPM enabled,
RTL8127A systems can hang under heavy network load such as iperf3.

Update those five sub-10G LTR latency register values in the
RTL8127A branch to roughly 2.0x to 2.56x their copied RTL8126A values,
while keeping the 10G entry and the 3.15 ms capped entries unchanged.
"

Patch self makes sense.

pw-bot: cr

> ---
>  drivers/net/ethernet/realtek/r8169_main.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index b9068957ffa4..df531d1848ff 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -3343,19 +3343,19 @@ static void rtl_enable_ltr(struct rtl8169_private *tp)
>  		r8168_mac_ocp_write(tp, 0xcdd0, 0x9003);
>  		r8168_mac_ocp_modify(tp, LTR_SNOOP, 0x0000, LTR_SNOOP_EN);
>  		r8168_mac_ocp_modify(tp, ALDPS_LTR, 0x0000, ALDPS_LTR_EN);
> -		r8168_mac_ocp_write(tp, 0xcdd2, 0x8c09);
> +		r8168_mac_ocp_write(tp, 0xcdd2, 0x8c17);
>  		r8168_mac_ocp_write(tp, 0xcdd8, 0x9003);
>  		r8168_mac_ocp_write(tp, 0xcdd4, 0x9003);
>  		r8168_mac_ocp_write(tp, 0xcdda, 0x9003);
>  		r8168_mac_ocp_write(tp, 0xcdd6, 0x9003);
>  		r8168_mac_ocp_write(tp, 0xcddc, 0x9003);
> -		r8168_mac_ocp_write(tp, 0xcde8, 0x887a);
> +		r8168_mac_ocp_write(tp, 0xcde8, 0x8c08);
>  		r8168_mac_ocp_write(tp, 0xcdea, 0x9003);
> -		r8168_mac_ocp_write(tp, 0xcdec, 0x8c09);
> +		r8168_mac_ocp_write(tp, 0xcdec, 0x8c12);
>  		r8168_mac_ocp_write(tp, 0xcdee, 0x9003);
> -		r8168_mac_ocp_write(tp, 0xcdf0, 0x8a62);
> +		r8168_mac_ocp_write(tp, 0xcdf0, 0x8c2e);
>  		r8168_mac_ocp_write(tp, 0xcdf2, 0x9003);
> -		r8168_mac_ocp_write(tp, 0xcdf4, 0x883e);
> +		r8168_mac_ocp_write(tp, 0xcdf4, 0x8892);
>  		r8168_mac_ocp_write(tp, 0xcdf6, 0x9003);
>  		r8168_mac_ocp_write(tp, 0xcdf8, 0x8849);
>  		r8168_mac_ocp_write(tp, 0xcdfa, 0x9003);
> -- 
> 2.43.0
> 


