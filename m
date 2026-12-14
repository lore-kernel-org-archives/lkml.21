Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288224;
	b=zMR30D+7WIk4uW8iXB7PppFjxfx38BgNqb+SwHGCOHxE1MKwmxkvSnZQYg/KDtCoBeyx
	 cAgqxj9u2X9BTUzLkIg1gM4uPt6P81+s/NIX94N1KDr/0QOdyLplP/mx8vYhGlZmWoCH6
	 ezYkgaOKuHgXuZkGmbEr4O1Mye8EwdvzxEWerWO2Dx9BUuyvyTIrXOnmMRbhqJLhfOYUK
	 NgIJ4lg53HdJYspyd0zLUNwvQNLlFjKUbilEu5xWFoRS4VBq0DxYIB4td0O7Nh3E2W3ni
	 fixNojJO6/OWbeBt+emuIyIc9W3EQkNtI7Aqqjv6w3lpGopuKYgCITDM5tz9XCjimAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
	b=rzbjKUm/1BE7wEycpx1djfFQH0P/xA7W5MfMQgE9cjAgAU1zTF7Ijtr/pBWO5g6T+Fq7
	 xCZSjUvIKj1k0LkWE52Rc2CsO4PGCAE9frNCVImBTGeN58zrUNl742BhhUDFbby9wn9SO
	 VGhouCpF8gSHL+M5PzBOJJ2qmW4cRqkJw+qMqZtdKQVXJDpFWnlewbzvXYdV3Lh5pZFYv
	 SJtsTvaiMN5VRzDZHf9C3Cp9wfeKrHJFOxhfYJTbUttz0mt+96V6NuAxgulROfyxHOT83
	 PX94hCdyik/dY4AB4UYa7+ncfGUbPbO9WDT4mCbcQTGkM/ESxXMeIkCB20TjQ1wWAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RosKQ7MA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E22606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RosKQ7MA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so82209f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288222; x=1797893022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
        b=RosKQ7MA7dPS1JzVGMZBKQWQeXqqQxBBNJLTxj/khYNOGJOslelg61OeK/PA3vQnel
         O4IG+w1WMmMDcxB0B/9ctvFE3ijKJxbcUqf+NKbzbNKVA8N1EJoABWzfuOhnGbeHddsv
         5FjIQwgvmVRZ0Vd9W6PYDiukdPBb3COf2HILDNgBstGOAh8SHsX0Q+0ziCtflx/Rj39U
         mVYi+m2LVd46mqlsNNgHGgfPGwGdy80sTvVok9ujXyUygbOSUkT4mQ0DFkSygtO1JoKM
         oNx6MTBskSggzOxMCYGBoV04qlBUR2K2a2qRax5TyVOOEr8i2QQR63ZzSxzkXIb/UzxO
         eh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288222; x=1797893022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
        b=tcmoc7+bftheNgcPnQCOQpVT5ZcSMmIYAqVnbMB/PZ79mh+1xk9aS3+vGdm6WR/i9o
         UZQy8QoJDTnss0aO/Ge0MsO/aKk5rksP082EmggPcegGhI8hDV6B1bA8Z2pP54/TtMme
         ebYB2/ajf0TazHz0zkYj9a4ETeQWGhgm8+7Vh6x2kt//yPIq397uJ178kheBT8rmH8sJ
         w5GKf3NckKIjSkEK//ZKUWRgLYQg4Xx4pcSAT3+z9g5TPLogIWITVw65S7KL21qDa78k
         m6LZSrWEyuSmDDS6K55cJVC7CSspQGXQC+9ykflvolofSlIXNtjOsndkPuZyWMDZLJZf
         1XpQ==
X-Forwarded-Encrypted: i=1; AL+hErEMTREnNJMkNKxxd1qbG4SqX0omqhV326WGwSpy6CENARcQfCd4gRctSDBnoRfai0EzPFjxTARRMqtL3Yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnfJMOoe/x5ORP3vQ2TPtcWhB4JA6FdaSzFrYj1D/H98wSUhQk
	lE9NjHJTbO0Ylal0V+9FAhbyyCjaMSJntr0dK8q1FFR8bx5leFDuJY39
X-Gm-Gg: AZFdTZfmQcBrjQyUlf4lzKWhZm5h4glh6gAJmDhp+HGKy+Vl1+0HA2FAE1oKYcfVueT
	DdNx/i1tPD3N5cpYj9N2tj3lVgJvCCE474a4uJFLa7gzoWEmS4NOEuP6PDnSlDgrmc61MwT/bkI
	sl3Ed4BbTXDh6DiDLYjOuu2ULFNY1vbRDytoKWlP8EMuJz7/TBC3ZTgYzsf8XfdGdTc/Oq8vSmY
	CKP6M+U/39U/giWxsQDWg11lHE820XE4+mO4/tmWFSBKdhsxhQ8+HGv4P85Nd+5EdkO1nBDGRuQ
	6c+bD3bPdHe5OaWn4w+OXHRS+O2UvLqpLIieaiGWYZOID3/jx2qPU5PJwAX6swCc2x516Xx38Qd
	KBHWRew54FUqQRk5wmR0GklHORbrch4BQCBWQV9S0y0THKotzlomU3PpufV3NsUSpWYrKQbHANC
	HWsagMg5gnyzk5anWBwMDwAXUy9dYjgvSPsZQgM8BU+2rdfFQzNNJqcJnRi1oaIPuBNbt8X16+4
	TMejAxzeP6HxUW6yGZOZ56Y1zxjZ0xeaQ2z4irXgYZu9V4x/AWLiLfpgtRc6AjDu4GeC7iI/uB8
	S3SB4kQ9DDhd1iGbArwaQODphe6bnbAu5drVVQ==
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr14836502f8f.51.1797288221692;
        Mon, 14 Dec 2026 14:43:41 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487ca90sm806336f8f.50.2026.12.14.14.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:43:41 -0800 (PST)
Message-ID: <8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
Date: Tue, 15 Dec 2026 00:43:39 +0200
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
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, hns@goldelico.com, pkshih@realtek.com
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
 <86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
 <20261214223048.73385bef@kemnade.info>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261214223048.73385bef@kemnade.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 23:30, Andreas Kemnade wrote:
> On Mon, 14 Dec 2026 20:06:51 +0200
> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> 
>> On 14/12/2026 18:04, Andreas Kemnade wrote:
>>> Most of the code can be reused to support SDIO cards with the same
>>> chip but having s in the end to indicate SDIO instead of u for USB.
>>> There are several SDIO chips which are only supported by out-of-tree
>>> drivers. This driver seems to be the most promising place to add them.
>>>  
>>> As an information source was
>>> https://github.com/jwrdegoede/rtl8189ES_linux.git
>>> used. Testing was done with the Kobo Clara HD. containing
>>> a 8189F. In the the above-mentioned driver it is treated as equal
>>> to the 8188F. Tested was association with a WPA3 accesspoint and an
>>> unencrypted access point, iperf in both directions, system upgrade,
>>> pings with differnt payloads.
>>>
>>> A RTL8188EU stick was used for regression testing, Performance
>>> was comparable.
>>>
>>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
>>> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
>>> on USB vs SDIO variants was found in the above-mentioned source.
>>>
>>> Development process:
>>> Initial implementation was done using ChatGPT under the author's
>>> supervision, pointing it to the above-mentioned driver, the commits
>>> reviewed, After that some manual bugfixing and rework was done. Final
>>> commit messages were written without such assistance.
>>>
>>> This is RFC, before any further cleanup I would like to know whether I
>>> am on the right track and SDIO is generally accepted in this driver.  
>>
>> rtw88 is a better driver and RTL8188F is pretty similar to other chips
>> it already supports (RTL8703B, RTL8723B).
>>
> I had my head into 8188f.c, so I am practically producing derived work
> of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
> requiring that for new files there?

I don't remember, but all the files contributed by community members
have the same dual license as the other files.

> Or will I just run into a massive backend and the only
> solution would be to duplicate that driver and strip off BSD licensing
> in that copy?

I'm not sure what this means. Why would you duplicate rtw88?

> 
> Regards,
> Andreas

