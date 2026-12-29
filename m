Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515761;
	b=VYGprXWP7jTzJsGJTzYIr2zQFvqHEPgST0sA04wQhak5+ydoopBCwCwDB8XllxLePTCj
	 RLBQjBR5dac3wWgbWdgD8KwAyHJxNnKbiesuADS2NkHUbgJVu1l5yjn72RMABMGIxzi2t
	 e3A5qMbhlTtUeufYUIAX/xzRx6Hgw6vEwcZ+60Q+Swki4CIX4K4wa9kc+oNBO8RNN8XrC
	 HrpGLXirD4XbLM05csBdnR0Ck3khEvJUbYaIzLDVQFsM8XfyYdOv4thYYNh5poUlxiEC/
	 93PDPW7+22AD+cv6QM22lSRcHx4RWhHGN8uScSo/KIrbd1BMRzkRaYXadJXVeVhdazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
	b=5biLMIgNqtfOgs0VtfvMULSnwrrG4t/WjayC5aEMvr0PzzG+wD3N6jxOnpdgkYtmWFCa
	 beyXhluKH+M9GUkRvWTq7HQNTczPi7EKwa4TbpH/1TyvdQH2jUlmXqfEVT7+ui0uE6Oas
	 p4mt3TM6owkHnwhJ1eCVSqDjLzdDZbPHey8cM6Ui3ItgssZskK2IISUrWwssY/9tVJ+we
	 xJ3q1fAF6rPeDHqmEe0N9tL6b0yPsnSB4fDJnyFSvSDa5VdRL1SP0VaX4wBZiY6gpobxV
	 k76ypfjXTYx6mI90bEvVdLpb0b2FNsMTbtz67JEjffzN4gRFIbhkF2S8ZMRrMsqknPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F3D606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F3D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56070770cafso46154811cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798515759; x=1799120559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=cgWp1+MTTtY/EzX2+EibMwuEjxC2jHlNxlzA9M7e3OVlLOCUlEdVCeHSTdGuU+heOq
         i02xHQaKblg+sXbZKO2f5gkyTu7ok6pjT+4cq2hu8a36A+iUyWHf6iCR2jkQuRiDXaFZ
         mW5TSM7z70mzvoFwDQlcxtc4zQSPmNOtMUYDZj4XepAKdyeYe6xwnRZnVpffgLJm5k+/
         AeHsBnrTAf/xJK085Tu/sI4OKx0r8xoupP7yp8LvstlJxK/TEjfmkltC0fJvXMRazqBp
         ay4K4ea84PlWSL8Rv4smBJw2XvVS9PWL8VAB41OtL0E/xEtVuM6bOfCpaweLKyROiZOz
         chZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515759; x=1799120559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=REsw3x+BuEbxV7/wQxHkBC89zxxOy5izh9BflcSQ1zUx0rApNhCh7Bmr2l0oUN6rrC
         hU6Cn+fvq4SrE6mu7k5QMbtSITyC1z3SucyZ+2iPwWfUWlVf4uEqhbOje1JyW3P9NUZs
         c1fKA6aQL1ibtNvx0BrN+/Xl94ePJ36RhLzwAKFmPAS29l4nWatvT6qhrfdm/jlmzLFU
         hppmxeAljLNn+11f3w/IhO08NIMGnD+vDzRV7QRCk4019jkwUphQpijikc8Zs1DS10X/
         iTp/YDUEaglbQfctklJ2CKCRkTEe5ZXUVG4tNrLYqBYmGNNpHBwcDJcT3QaACVBmGoEu
         EZLA==
X-Forwarded-Encrypted: i=1; AL+hErEW+KhFmvWl58VqwoKyUsKA8aV99KaKpJdjnrVaMvc06KSpX4ForxAFWyJ1+KjIS9Eq4yMjDUDl8G1YVQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm6gDBwrPQLyBVTGjZuWV9skBv8sJAPGjM3Y9pNNPtuDUa31qk
	TAyWymRuTOjuBozhuW/iREkfiVBGCPxLA//O876tdiFhy/2z2Gddx+Wpb3Vbntn/OnpANJ0HEb0
	/B+yM7A==
X-Gm-Gg: AZFdTZcOSK/gPcTxz+rtOyDbpfly745yyMR//rZRVW9dXZaHpwaeTnfZppetrPFB5CH
	2t1Fm2bQQt4TvmjoZ4rSesWFckOjb4wHmZNUDp0/lOCdyEv6GGdIurEvagh83pwTeu4ceLAFxJQ
	DnoE6G4nkZ/rSFuQl5kClPUIuUBzXuT69PWbuSNowAaNH93ZTFXDZAkY4BFqOsbOQfPD/alelzd
	Porb76whhPyeMaqvdmyv2o2OzgWvv/n0uIFC81u4By2Wqo+rXEI9/J1a1jloi+Q7IU8D028aTG3
	uu80ywcdDDEHh7TzwD/7EYbBd7JrW0MPaA7IbF0pKtso8gkmS9ybJC8pT9wOUVvV67eupURbpnk
	gRrNPos07Hc8pyKxfwTuY/jBFkn17HCYCAqbyiDsRrfpRLkZffo/R4jMkLdyeTgPFS9XiFmQLPo
	bjWzDEzbIGYc/Shc4O/Xb5XH/E9f75HbKS4M034mPBUkugCr55DECcVhTZIHoTyikL58fQeD/hu
	naa2TLTxSZE+7MoskPK70E+TG66Q1pRG0tirTFMAJ6oDr4jUPgKys4AopbZ7i46KKTG1AukDt6n
	paVHueXMICaTcVljrgl019PfNfhpSafzm4CZKrlOyL5Ft1bhT58=
X-Received: by 2002:ac8:5f51:0:b0:560:7951:384d with SMTP id d75a77b69052e-5608f478454mr356669341cf.33.1798515759411;
        Mon, 28 Dec 2026 19:42:39 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm243056861cf.2.2026.12.28.19.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:42:38 -0800 (PST)
Date: Mon, 28 Dec 2026 22:42:36 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Message-ID: <0ce843b4-5fba-4656-a481-8a6e0e26afc3@rowland.harvard.edu>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>

On Mon, Dec 28, 2026 at 08:32:53PM +0900, Jing Lin via B4 Relay wrote:
> This series fixes the ep0 request lifetime on unbind, setup_abort state
> races, lost completed control-OUT transfers and control-IN copy races,
> event counter underflow, and the const cast in gadgetfs_setup().
> 
> 1/5 tracks active ep0 requests with separate dev->req (data stages) and
>     dev->status_req (0-length transfers), removes dynamic ep0 request
>     buffer allocation and clean_req(), unlocks dev->lock around
>     usb_ep_set_halt() (guarding UDCs without ep0 set_halt), protects
>     dev->gadget_registered under dev->lock, and dequeues and waits (with
>     a 1-second timeout) before freeing ep0 requests in gadgetfs_unbind().

This patch is getting more and more complicated.  Not to mention that 
it's ridiculous to track 0-length ep0 requests specially just because 
some UDC drivers are deficient.

I think this entire series should be put on hold for the time being, and 
you should devote your efforts to fixing the following problems in the 
UDC drivers and the gadget core.

First, all UDC drivers should call the completion handlers for all ep0 
requests, with no exceptions.  Without this guarantee, it is completely 
impossible for gadget drivers to obey the restriction in the kerneldoc 
for usb_ep_free_request() that the request must not be queued.  (If the 
requests's length is 0 then it's not really necessary for the request to 
be complete when the completion handler runs, so long as the UDC driver 
won't try to access the request structure any more -- but it would be 
nice to wait until the transfer is complete.)

Another thing is that some UDC drivers may not implement the 
->set_halt() callback.  This is also unacceptable; all gadgets must be 
able to halt endpoints (ep0 at least). That's a requirement of the USB 
spec.

One more thing: all UDC drivers should allow ep0 requests to be 
cancelled.  This may be less feasible than the other changes, so I would 
not give it as high a priority as them.

Finally, we need to fix the race in the gadget API between queuing a 
delayed response to a SETUP packet and the SETUP being superseded by a 
newer one.  I have worked up an initial approach for how to do this, 
with implementations for dummy_hcd.c and inode.c.  Ultimately this 
approach will have to be implemented in every UDC driver and every 
gadget and function driver.  To a large extent this should be doable by 
an LLM, although the composite driver will prove more difficult -- it 
has many of the same races as gadgetfs and some others of its own, since 
it doesn't protect all of its key activities with a lock.

I will post the new approach in a separate email message (starting a new 
thread).

Once all these changes are in place, the patches in your series should 
become much simpler.

Alan Stern
