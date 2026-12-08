Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705802;
	b=JCAG70l0gsnBo0BTPmwChmI1eigPs5H7ooPJp8fFVXjfsFmnvQwXJK2+xbq7mzREOv9J
	 2oFmK1RTvZh9cNTZwBibjxy0qf9U2SdMzwOTf5SQXvy+L8p9gjsvgbgQlsKEak4LBfcFW
	 wV8gwt1GKJd2/l+dUM/AtPGJfOn+kXVnldHif65Bce+bKDfiNNxDWhHoSLa/ThgKR9ZK3
	 ma7YLAqDWno0ST0qXnJ4kMwYZfWVj7FxC7rWhofG/UbqZDayMLWWQwpOBh1/00HxX1tOZ
	 bxJVViCAQloIRwmcbVVcbMXaJH4Erb3MpqtC6/BX/iu832/yBGFH87UjpEomyRZXzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705802;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=8dEeP385eHJsWJI5ioWuOnvdn5wISJ76mWvh22EFPoE=;
	b=KWYl2ktJtrPv1KrN0m7C835Gpbi0SGJr9w58dbWr7I1NweWThR1KWQavoI5GPsll/YXN
	 Ns7ssfooVf8MbgwrzSccnCbshIAnTqdU41Bf4ilIZFElJv17IW2EjcawPm6FDSOhXN9rO
	 NSY4p1YXbfXkH6pgNLyboElJrNCfTuGc+MH4elmqQ9IMovCDLFKet8KmO6eAFvD8V8U6v
	 q7x49V1PKycPfbpZBj+d0q4gEuONdshEywFfitm2+zAvG7AMMZMsR9niYHENzv5vY0nyB
	 YGHOeKKXZ8X+fCdZQE4BeQoy5RuIP1YTIzVLhTKs38sCjy7VdLnBREGpvvAnknEoc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b="dD3UY/l/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mAFHIEyt;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63818606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63818606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=dD3UY/l/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mAFHIEyt
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A56337A02D8
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:56:41 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 23:56:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1796705801; x=1796792201; bh=8dEeP385eHJsWJI5ioWuOnvdn5wISJ76
	mWvh22EFPoE=; b=dD3UY/l/XoVtFF1SaF7JuVyk8/LdKIvNzWJKBl6htAWGNkdG
	ci4HY+EyHgRlzkI3FGhAPWJSQiI5eMJVzubOaKbzPF+QegWb+rSgTS0778IStBGo
	r7c5HXeMWuugxsSTP5EMGCTRkT2n3DbO7VLs9xpSt18ehEZo5TUTH99ZBuiJYSCN
	Nl0pnTHTPeDNR2r1HOd8caF21IaLMa1ZQuVS1FoOpkkIgIYC+c9QdUCGd0bee2uv
	PiSZcejR9aDuWStMCveNg7y9Fs67HccBLadGhrxRH3lU+orhYEKrjKgE/Sy9YTf6
	ULld/7YwmgV0tGmPd/20LPUAU8Yr2B/9gKdRgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796705801; x=
	1796792201; bh=8dEeP385eHJsWJI5ioWuOnvdn5wISJ76mWvh22EFPoE=; b=m
	AFHIEytxqQ3yz0urdM+Keu/9OtkIzFkrI1AxKk1ONHeKrkKhfjxvg0WosArxVhLV
	f+W/iLi+AjZbGeAoapp/6FHfb+0iOeAx5yLcM5xN7Riz6RybHPEjRbl9WkPFaPYo
	0v5ZYSmx0pHiwA1jL0Z1Wakx2GERJ9XUa6dgT5rMm5kiTzJnh6ZsE6PrnWIC6pTp
	hlbDKFjZO7CGvXxQVzlag00MLDKW2t7++FgePECeh0s9rG6+znfqwwI1L88//aHG
	lJR8uiMGK1tDir+gg03dQ/OLH+84Y6FITJ47s8ixAHyjH9ElUyuGmch+ZtEjiQvM
	qTa5lXESMQDExI+QT+wYQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796705801; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:K+k/1k0N1hxg+/0Rgy5fn8mzIyK0rEcMkSi3LeqmmuMLp+n
	3oypNHJnxLczNy9+145V276ZUBkNtYoaGUTcdkHKkvlwtAGXuWs2TJniV+Vvtf9L
	Mu36/pF9yaEsaAvrb8yUIF2ZA1hhyX1V55CqJxU0E3nZbCI6zG3godzO9b6ROtwp
	/ynLHWrFhVoYtDbY+mnSnxOjfZlfZYVDHsx+wlF+ypdc3xiMTuT5qs69DeWUU/rU
	mWhFNv/PdXuZ/nTGmb2c/KiEtcXZwBIFxpqbH8p13UXnWT09FnRlSw6U+VMycstQ
	hqVzMBvfCKDW9tQ57Gk9VrPRxjLKcy7KwZeGQGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dptJbXOKT8pJs8Rbu317z72845GH/5HHFsB4+moUrHY=:oUvtAXtwPyyix4RHYZOVOBt4x0IKZe7nvFIYHT2JFlc=;
X-ME-Sender: <xms:CI4Xa-v3h1ofXdvW7pi0W-tNJ5flK-nuV1GUGMJk_CMsraDsVIZMCA>
    <xme:CI4Xa-SE1Oby1Aa1CX_kExRRcpOkXPs4VspMxXkS65fAf5TRAGqgXzfissP6owyh7
    TwmKsy5eopfP1w3ukc2kVUDM-UrZ-2mK93dnTCqAT_r2-0h2wA4oFo>
X-ME-Proxy-Cause: dmFkZTEzXrQSsGLons6ZTcVfcGSld1kdTCebxDg9LXpPY5eQZBTUwUu98TlYmDA/Rqzto/
    EgEa/EpR4ASmpgCCRIFsKt3kvBqj08huqytoJR69H2c2I4gxxdpg2qm8zhAGJN8J70o+sY
    fmJMKfFOBRiyVEq9fMjof4GZiopZ7HzM5Q2GqU7vXyrWl2PmqVUEAzDc+MtqQPnEMGLVXv
    r/oRuoqXxhyYrYpfD6EdjWmbBOvC1scspUR1tyA18cKPWI/gVHpFYy3HYbRWPpMeTqbDTG
    nvRIZEmZQOZ8E9485DFrZ2tLV/ttLib1ch0tIXRhcaxptE7hDybNDwyTJ/xx3KdftQsmQd
    K8WmkzSbd23FUwAys8uqZkw7A1x0O0QmFPu31QVN30q/s+qmkIZA8V9cYaSYxak0+Z4Oc0
    qXJOyykBMK+WZwnv5sxNdZHuga1ST7mA4gQf735EVzkzwKYxu4Yjgd1NJ7PPnqrmfKvmRr
    bZK83+feht0IBgYuBZMSidUHNlTH2NQuSIy0hW48GOOZfniIukWKkTQYUWIoa+6+PVCf4t
    ftukzyRrK91mg1TmsUNFc7efHY27IvUsK4oA1YSXdl1JlSTACouL8IHSQQiIXbMYG+7LFS
    6KXn7ajXYDf7uHx1V8XutdxrClrRphCr0sbhafOJaAgp4Zgng/zy0w155ZwA
X-ME-Proxy: <xmx:CI4Xa02lzCEb_cZL18wqrY4TN_1M_cesKWYOZlQckGCQaYCPim2sZQ>
    <xmx:CI4Xa6jdN7iHqf_XHeW7VHRCcpqZ4deckun_PbqfWqcicmrd4Xu5HQ>
    <xmx:CI4XawZkuS_m2WtL1w02HU7YmmN-4VUps_ASDA9wpFKArrzJ3buRqg>
    <xmx:CI4XayThgWbdylYQe50m0aId3IUInX1jcMVgR3CkOh6PI7HF0OKk9Q>
    <xmx:CY4XazvZRLieKVZ8Jnk3TMeUBjTsbTCjFf4_FgOMhOskh0BncWZoCy0z>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C06572400098; Mon,  7 Dec 2026 23:56:40 -0500 (EST)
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
X-ThreadId: A6vm6oozXlsJ
Date: Tue, 08 Dec 2026 13:56:09 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: "Daniel von Mitschke" <hello@danielvonmitschke.com>,
 "Takashi Sakamoto" <takaswie@kernel.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Message-Id: <aad455ac-69aa-4077-a9cf-fc069cb73f71@app.fastmail.com>
In-Reply-To: <20261207194510.2318-1-hello@danielvonmitschke.com>
References: <20261207194510.2318-1-hello@danielvonmitschke.com>
Subject: Re: [PATCH] firewire: sbp2: use coherent DMA for the management ORB login
 response
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

Thank you for catching the issue.

On Tue, Dec 8, 2026, at 04:45, Daniel von Mitschke wrote:
> On systems where DMA is not cache-coherent, logging in to an SBP-2 device
> over a PCIe FireWire controller (observed on the Raspberry Pi 5, BCM2712)
> fails: the management ORB for the login completes, but the login response
> read back by the driver is corrupted. The response carries the command
> block agent base address and the login ID, so with a bad response no
> further ORBs can be sent and the device never becomes usable.
>
> sbp2_send_management_orb() obtains the response buffer by calling
> dma_map_single() on &orb->response, a field embedded in the larger
> kmalloc()'d struct sbp2_management_orb that the CPU accesses while the
> DMA is in flight. On a non-coherent platform this is unsafe:
> &orb->response is not a cache-line exclusive buffer, so the required
> cache maintenance can corrupt the DMA'd-in response.
>
> Allocate the response buffer with dma_alloc_coherent() instead, copy it
> into orb->response once the ORB has completed, and free it. This makes
> login reliable on non-coherent platforms; on cache-coherent platforms
> the behaviour is unchanged.
>
> Signed-off-by: Daniel von Mitschke <hello@danielvonmitschke.com>
> ---
>  drivers/firewire/sbp2.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
> index 1a19828114cf76..4b163b356063ce 100644
> --- a/drivers/firewire/sbp2.c
> +++ b/drivers/firewire/sbp2.c
> @@ -554,6 +554,7 @@ static int sbp2_send_management_orb(struct 
> sbp2_logical_unit *lu, int node_id,
>  	struct sbp2_management_orb *orb;
>  	unsigned int timeout;
>  	int retval = -ENOMEM;
> +	__be32 *resp_coh = NULL;
> 
>  	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
>  		return 0;
> @@ -563,10 +564,9 @@ static int sbp2_send_management_orb(struct 
> sbp2_logical_unit *lu, int node_id,
>  		return -ENOMEM;
> 
>  	kref_init(&orb->base.kref);
> -	orb->response_bus =
> -		dma_map_single(device->card->device, &orb->response,
> -			       sizeof(orb->response), DMA_FROM_DEVICE);
> -	if (dma_mapping_error(device->card->device, orb->response_bus))
> +	resp_coh = dma_alloc_coherent(device->card->device,
> +				      sizeof(orb->response), &orb->response_bus, GFP_NOIO);

The GFP_NOIO flag is not strictly required in this function, since the call is
made from kernel threads without holding any spinlock.

sbp2_send_management_orb()
<-sbp2_login()
  <-workqueue
<-sbp2_reconnect()
  <-workqueue
<-sbp2_remove()
  = fw_driver.remove()

Could I ask you to investigate and test whether the flag is appropriate here?

> +	if (!resp_coh)
>  		goto fail_mapping_response;
> 
>  	orb->request.response.high = 0;
> @@ -634,8 +634,9 @@ static int sbp2_send_management_orb(struct 
> sbp2_logical_unit *lu, int node_id,
>  	dma_unmap_single(device->card->device, orb->base.request_bus,
>  			 sizeof(orb->request), DMA_TO_DEVICE);
>   fail_mapping_request:
> -	dma_unmap_single(device->card->device, orb->response_bus,
> -			 sizeof(orb->response), DMA_FROM_DEVICE);
> +	memcpy(orb->response, resp_coh, sizeof(orb->response));
> +	dma_free_coherent(device->card->device, sizeof(orb->response),
> +			  resp_coh, orb->response_bus);
>   fail_mapping_response:
>  	if (response)
>  		memcpy(response, orb->response, sizeof(orb->response));
> -- 
> 2.54.0

Anyway, I'm traveling until next Monday, so sending any proposed change
will be delayed until then.


Thanks

Takashi Sakamoto
