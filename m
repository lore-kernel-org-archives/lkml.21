Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929294;
	b=jTbhbFEzSEk7tv3pHf2wQQ2e++ND6PatJg+oET1KejS+94tnQtPEKoWtv1XohvDvjhd/
	 ug37ERsM/1TrczpciwsGTsQfkfZMNnTAdPFkwGdVav4IKLzEY77z8604o5Lz93uyFKxPK
	 Vo6W7rV446OA//jWRRk1XOuWyhvEeqKNxfF6CKaIKKSR8FwmCnjIAd9WmYByTNNK8nhfo
	 N2aAHapRmwLiBBXQLA/xl6g44dFFUZF2GSaLj6GfzrGLQirnhj0X7oVcy80Is0/h0eSqa
	 uJEhgGKXdenOaIg5pSTSsO4SG4PX5dotfyY9ZrRRvwoywThLh7YVX4gAiRR9hFXbYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
	b=W4MD8X1RKqhkFU/nd+ID/JgEXabeDeLhLMuEVA+PGZpBmaP5hoPbSDyD+LVexBbYmDPe
	 um0TokSS1bnkefnPlw2l9AD2Cc+ltZ2yy1acmblsFVv6zpqvJX7hBxcGVQHi8sluYcMo0
	 5A2o24IIr3+k4P2gNjseurpcOsnbxacGn2XCyv8BEVI0hiP6ZtOazWl3nyTiYOez0CtuG
	 7ZNgNjTw2J2JnQJkEUcUUj/7vjO2HAM0tKptiKXFm2iFmcKFCcjmzEejQ0n/NXrKMcwb4
	 MjvY58nQ0HPFWcrkFdUo8kC7lSRbfWsQAq+iyaUhJu6C4fdjpu4Aga55ZN4gm8V/zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2180606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2180606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc751eddf25so374880a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929293; x=1798534093; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=wvRaZ2m8CeRTeXF3zs5YW5OoQQLrnwqDlzNGmOtjKT12y77NdvKyATbqvUmQ3F4tem
         IqbMfiFjwGAKIURq7pzQXt8ahYWM/SpYTz3Cdbln6YJeVOtlCYxcAAvAlAErszfV0773
         dXyN+peKf5UmOVQ6GlECxuPhZ46FhvKkh4D0Gq5TTtGI44SacqTuKueUCrY9ldeCSMPo
         J6yc9kOHnpuUARkkqaqVEy1+cyJ2W+NkPZTXHFBVXs6zipCVN8W0FEM3yBAFhfbRm+SM
         xRJbZ6WcIA9Avxefw9iwwen+JEDBfLj51qZasvxqyV6wAXIVIuJkcBlsoSeTHYERvCuY
         JLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929293; x=1798534093;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=rTy2tsm8UiOMO7e569pBrA25K0vaayEzGb18lS36TINYf8PyZrd8E2QprbCz+Xmnxn
         WCv3thNcjEppvjcjzIHbEWs1ZW2v9WXgoQGFkSxJ14p2+zecBaFe+YvyU02I2KYSfmGf
         PXEamCyu69HBjwwy4HJ1mLG5yaNzPoEQaXk6DHC0GUi44UWsBqlx6GCGo4g4NOgL1S7n
         imxY9UR9XldxaDzupMntzly9qU7xz7eYaTaRi/v//5j8w49piKRrLOO+675Phdjsze8r
         QHi3UWfzlp6tP5BHeZl+280rdUpg4WEoQ68ldQPQQIpHNUkWxvNrLPv1D9BXmsENQclS
         o1ig==
X-Forwarded-Encrypted: i=1; AL+hErExLCLYk0/hpJdLcTYYLUmSj+xwDtjq7WZ+Xj4hyQrj5HRkWEJ3A8cDvoTX5+i4PCTBwbWmCDBLz/nw9Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6VLap8IjEQKlal6qlA3BQHTqM23QCgHjkREgO4SZLW085WYpB
	B3W42zx/7trjbzE+YZLX+1AoukkFcXAy2VDx0uA2Vixf/rBGsTi2Gpd1
X-Gm-Gg: AZFdTZccr3G5er+wZW9Gb7vnv+6mn+EM96fmOIopfl4nN93D2fHC6ZhGcjeVFq9NDka
	ksl4pN5hRizcrFsAONLh5s2Xw4SUaM6I2JLuZJoZDxwzRKeEiwhZ0e9tNSEn3cgQVY9rc6/ytuz
	lj0JuwlV7qaaXBzlpf0G5OPNQeymzs08R0Vtfq50IaYG/g52inbQ9tf0bc5PvwiLMsK/ATn8DH4
	zxKGG3tEmgqUsNfobqXt23CDDB8S80jY/VZbh9t5CAlQpSJLWhGR8iMZCx6grvOhfblMZklGXQX
	ZPUxr37V9qBx3xlMoM5FBjtkSChIWUUzwGwWcSJ3QVd1YiAKuUqZU2KoEx0cJU9FbMnyF+EOOCV
	x1inWQhiv4B/I0DOtKwRRTR+Nma9jFaMUdbuCiRDbQ4clhKHNr3t666oXCspiAQ1vyPc5J/daui
	Jc0L3aeVZaS5+CFlKLo/Xo4mNxTTM7XI2NvTG5z7KFrW7eh9fgQClDIuLUoneEr+QV7il0U0Xv8
	BUq3uIHwCPONViSX3LU0cqs4I6P2ze8kr6kRVShYTXTUcmY227n5w6VPS0GZ3B21e8PnhXjfhuK
	kgGQUANnUO7ImnTPtyyhX7keRednHAgD8/hQSYg9KMYziYRX9e6ukiCZjXwawnp2L5DVloO3/1d
	HifDuKbXM4MSFJcMfYaH8RU6uya89lYlosF2oQi28D/Ks
X-Received: by 2002:a05:6a20:7f92:b0:423:eb8c:fd37 with SMTP id adf61e73a8af0-430e04d5b36mr1388592637.59.1797929292806;
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm7915804a12.11.2026.12.22.00.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-283691@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <sashiko-outbox-283691@kernel.org>
Date: Tue, 22 Dec 2026 16:48:07 +0800
Message-ID: <179792928728.1993600.7698799992105152156@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, Dec 22, 2026 at 03:22:37AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this trigger a BUG_ON() in dql_completed() when a FLAG_AVOID_UNLINK_URBS
> device (such as aqc111) is brought down and later disconnected?
>
> When a FLAG_AVOID_UNLINK_URBS interface is closed without unplugging,
> usbnet_stop() skips usbnet_terminate_urbs() and cancels dev->bh_work,
> leaving in-flight TX URBs on dev->txq or completed tx_done skbs on dev->done
> while unconditionally calling netdev_reset_queue() to zero BQL counters.
>
> On a later disconnect of that down interface, usbnet_terminate_urbs()
> unlinks any remaining TX URBs onto dev->done and kicks dev->bh_work.
> usbnet_bh() then passes the accumulated tx_done byte count to
> netdev_completed_queue() -> dql_completed(), hitting
> BUG_ON(count > num_queued - dql->num_completed) and panicking the kernel.

Yes, this is a real bug.  I reproduced the exact
BUG_ON(count > num_queued - dql->num_completed) panic in dql_completed()
on v2 in QEMU over dummy_hcd with CONFIG_BQL=y (holding bulk-OUT so real
TX URBs remain on dev->txq across usbnet_stop(), followed by a down-state
disconnect).

Follow-up inspection also showed the matching unconditional
netdev_reset_queue() call in usbnet_open() hits the same dql_completed()
BUG_ON() on an ifdown -> ifup reopen while FLAG_AVOID_UNLINK_URBS TX URBs
remain in flight.

I am respinning as a bisectable 3-patch v3 series (also incorporating the
Low feedback from the delayed v1 review):
1. Avoid resetting the BQL queue in usbnet_stop() (when URBs were not
   terminated) and usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers.
2. Preserve EVENT_UNPLUG across usbnet_stop() and gate open/xmit/status/
   throttle paths when going away.
3. Terminate URBs and drain work/timers before ->unbind() on disconnect,
   and update the FLAG_AVOID_UNLINK_URBS comment in usbnet.h.

(Adding netdev and the original v2 recipients so patchwork tracks the
respin.)

Best regards,
Yaohan Li

pw-bot: cr
