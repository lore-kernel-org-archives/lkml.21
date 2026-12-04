Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413643;
	b=JsWP0zQZB197j24aExaUGVy9O8EjW7r5pF8IokMZ8S4oXLZBhDNiim5Q4LECPTBJHR0o
	 JXhqId3WyI+6ywnDZ92Faz6tOcjA5MO2mqBKB4XFdD7o4HaRiEh1ZX1bl0zffOds5ElaB
	 VtpLCe2Ee5YRuQtUfJHwIQD1Fy7Rj/He2alSl0DQuuWXHDLNFpxwDYD/IIvjzBW1N81Sv
	 q3ob7KrTDOdHgeB4YzKlPPKxSTrxJrSoH5H8leRGGgu3M10a2OE0Kh43yBKi+HMwhLiHO
	 tcHm3dkdl0rMRvH2cQ7CDCjDrn0sYMOYRqTQ2SSy4xyAbG2BrWh+kJsZZZETK2APEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
	b=0GxrMQkKSvhA1t35E42DAFlNvbZs0U0BEX5NmzPmkkcr32392gNGl2GQHnSTYMU0mIiP
	 /09IXu5l7nM2abL8O+2b0SUAgoOBqttSycumTQX8QviLb2l1KJhL+rtvNMoPRJ792MyUY
	 Mnal7MmjhzJduPqmaYXF5DXZWnmzMQTaLgaGm8nAGEF+n832bC6ntPWQyJqglGJJx7ZHm
	 4F5r03L6fW6JK4dteQOR+Nqmj2e7n98jUIGKzsNPwokGr18DQ8NAn4Mk8DElJymc32QIa
	 jTd1qDo9XA4vb1ofm2fF12qpdgw5MkN3ULxq9uQamzP9WDChG085u3Hd7Iiztd+bAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/eI6QvC";
	arc=none smtp.remote-ip=209.85.160.194
Received: from mail-qt1-f194.google.com (mail-qt1-f194.google.com [209.85.160.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79716606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79716606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/eI6QvC
Received: by mail-qt1-f194.google.com with SMTP id d75a77b69052e-55db674106fso13215391cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413642; x=1797018442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=K/eI6QvCyunVPNnfqJpynJah9A9W/QsCuZMXSt2hVpZx0wFv88QVSP42Z80synhM2r
         /bch55Dmz7ImLTJh4jys6sXaQuyoYRISlEVUj4pcNZHNHrvzSrkTs2bYbwcy3/r6BxQi
         lQf8wzTfz3aJACyFVyQsNLb1EVdDNqd8loBut15d+ScagWZZ4Lp1erH5IvdafDFK+//A
         aYEh7NVBns5zQTqb46NwVFdd3zsut8YlrbyLYuyyjtMZiS0z5nto7BYPpReSXdcKu34J
         6+7K/S+hsGNClkRTSYIwtuYJnFf+oEAOOtQ1t0CMs6cXmWaDe3+pIdwBNu8LVFO6MqZq
         QzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413642; x=1797018442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=BC+bRzAwCimnZILEIvqM6T6q6Vi/rb/jijThQFBpr9ezWPZyLLPh4VxEY6i8mCXG9K
         Kmwtp+03H3ZeCEcweUatiEQzvEE0wMhN2u+nSFYEWm7jJ8SwiKKCC8MBaNYiHseNEfcw
         JhfKVNweY4EPAg0oyDbdGsRyY0kED5pPqsvVC5colmuoTMyNlp41ah/LVuNRJg2egd3d
         nH6Pr9teVEAL8dQvyQzU+O8CMJJMKu5OpMKVvZ4fDF242lc/A5Q4tdX6MOCCAsc0jMGW
         SpggSUC0r3dSx6aT1cW504ME8tcgviHS2GhnSXJHEshWjrZ7JPwlc4wNyJE92ewlxK8Z
         YlaQ==
X-Forwarded-Encrypted: i=1; AL+hErERk17HveMMcSq4TEftqNIcF5OWWcJa5NK6uMGCseGxd+JutwFSwGbipz8CmOnZn3PNWGvA2zYppHLsNFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z81beKmJv/+YPikyCoHcnppXCSF1NAJbZfntkfaDDUrbmfk4oC0
	pNOuvQ1AUR9ULOs/buEWS2cDTbb88v+0KVP+A1QB142p8ZPYF/kHA35u
X-Gm-Gg: AZFdTZc5es+RqCGdnUTKJFApciJy4amA89rKkDKhG/wuLccrH0oBhuzOIH/z7N601j8
	gdVvYqPW23jbU43KfvNLG4Twvpb+q2KFCWi8yuwi9fPP8/fRSea9MAngfaoi20ua9dlTyqsgPOG
	vslvYX7WoU1tCqKhwZ2vO7gO3NazKE0btaZkthubmUt/NWyigVidyzB5UcAB+yt2ou629aRiw5P
	B8Ag/HOzWvZuT+rh7OxJkeI8DoJArfEpfyXHijZjo1ZMsJk6CUqSa1YVUZ3M9+7X/ZTMKVAj7f0
	K/g5QyI87JAF0INDS6NpmpS12sNcV1XZTQ3zN2CRKWctZLemzixbrQfM1f50Du0Wx0oj3IWBDNY
	jBckU6fZgoKpgtrR/K8Lnup+Rj5V5wn1xdkmxLXNS4IXxTdq6jB8+2VccYbHe5OuRxwgtALN8+q
	+FwsOvwY7fV0Gl9ce5HVVsch4K++LfGP990/xXHMDc1+HWyaji6XD6Oq0U8/FIuStVxznmQTVkI
	pCcA5ftAs+XVatc+E18o9yu/nEkFOeMDvqYA99Umgphd79EsqxvsXVqseIJhe0jInk2u5zy2bTq
	XnDOTk0+lkbt19hpSq+o6gjmM9ES7caNEFA=
X-Received: by 2002:a05:622a:c01:b0:547:9b43:b1b1 with SMTP id d75a77b69052e-55e28256518mr101596481cf.12.1796413642257;
        Fri, 04 Dec 2026 11:47:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm27347851cf.21.2026.12.04.11.47.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:47:21 -0800 (PST)
Message-ID: <53800e01-0902-4dd2-b609-12e797734c55@gmail.com>
Date: Fri, 4 Dec 2026 14:47:20 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org, Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com> <axL2iyuw7WxHz3Zp@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2iyuw7WxHz3Zp@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

On 12/4/26 12:21, Sabrina Dubroca wrote:
> This is in (slow) progress, and includes KeyUpdate support, which is
> quite complex:
>
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/
>
> Since TLS offload is currently transparent to users, we want it to
> also be transparent for 1.3.

Thank you, I had missed this series. It corrects what I wrote to
Chuck: the device path does not need a new driver op. In v17 the
rekey goes through the TLS_TX/TLS_RX setsockopt update, and the
device code installs the key.

The in-kernel KeyUpdate will install its keys through the same path
as that update, instead of calling tls_set_sw_offload() directly.
Then an offloaded socket gets KeyUpdate without extra code, and
offload stays transparent.

> If you have time, you could run some tests using those patches.

I do not have a NIC with TLS offload at the moment. If I get access
to one, I will test the series.

Martin
