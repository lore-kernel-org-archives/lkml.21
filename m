Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672873;
	b=vKxR+2wKgQcvGeU+WOP46lWaM8GHzH04RYpGBvqyWSRSJhQlBFDK9eWAg+qICIy36QRS
	 W34KtEhMnXveTBmpQ4ifciHKpPc85OzYErWZiDEM5DLOGjJCk+1te8OczKYiBmoEBUqLi
	 dmPatiYP+Vk4UuxlOCD7cufiHtBCJrcmRzsTjanXuM/9M4m0wwYFKnvw1fuJVodORW/4C
	 29l/pQI7K4Q+Pv1HpyVcXm/KbWPrjizVB1AxcvNiGkIvlTLyoHY+uZT9QrxilMYjWrjYN
	 fx4u+hd4oJZQkBUaNkNP9/KJGfMGnrG5XVbOTqBzXL3XGfCcDxQ6h2GplnQBFvRK3HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
	b=VqdGteLDTDrD7o4RC5YTrbfgtcM3Nff0w4oT6fKfu+vVdv2s1pyy4vy6vzSjIIOKq3nX
	 HslG0DWnEmYOOj7mudzbRXE2KVt/ylpb1eN2SEzviZ5aTGFXYv6a8i6OVyPJzoQW43yTw
	 j/jxpxyDdAM6sD94MLD+JfpKy/vUNBbQLoJBcACVW8ajh1weomi4riFYnxFMKPVake74e
	 MhSbtfyt0Xw5bjHrBJkZYDZp0bDi0+IffARYoaZ9V3MqJC2ffh9XVIlO2Casyg0evjqqM
	 gpDC4WYqqs46Z1BjC1PzecaJbYqHhkxSS0nzOgfE/QNsfvKmu6fh7+1Futjlo20JPeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmK7mtzo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5278606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5278606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmK7mtzo
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d4d38913so41665186d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:47:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672872; cv=none;
        d=google.com; s=arc-20260327;
        b=i0cUY9UTtkw7gFOZrjaWjTzMhNrCHGpCXDTz+cVqapINFUj8itp8AU3U6l053u3n6s
         zWgJNC+ATQdrJiMbgP51xkSeSt8YDHmJS01dyXNllQis0J5KXHnYheLCPEyV0vt1rc+J
         0a4KN3FHmvGc7l5/yp8DsloRQhlxvX5m68XTOiYEiZxHfwrn3DAXEg9/ujGW1755KBst
         mzOh3Zxn4XmAVKF0ZCSbAS+fXTAKbY0jKVQVnyYzP+xkBAECqNLe2SLjmbTtBcYerqOT
         GoueRCGI3AYwGp5K1FOK4/2KCjUs0kkp80yKyRd8qKokKaH055qoOQlSdM8m72JaJri4
         bEMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        fh=D20oB8I7WSVbRJ1gJpCKDHA+avbz00q+wmbEmZ/nUVs=;
        b=S5zgigrqdR+4N2QMwAlYweZjt4RTgsib5fJJee6wLZ12vW7ljvM8Ir1IlKlc97HnP2
         0v4+IUrQ8fW9nXb4knUChcswButs2Te1GOSGlV/VHkxVJbHow5rNRzJvq/XyTa1neAyS
         Ygd+EWyYqLKArPV0rEUMMQR/3G4vnsFW7ItVv9mh6Fv1nHoRZAjV5Yq/F0hr4++Kdx5F
         dK0MV9LqEhZbkBL9in0uWsmDOheTC/IJIDPqz2M4DcCkbhcsTHfHi1JZEe9ojE4YnOwH
         rfDcJXESWFgCom8u6ziFuigdCwy3KN2muOSrnkb0AqiS+2SUcGfvUIZ7sNJK4REENsEL
         cIaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672872; x=1797277672; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=QmK7mtzo8NYqWCA6POpK/OBuXOhSAUmA4WzlJ1Z8aqcYFjv82HJnTHDy136QYKbH7i
         CeM0hVnqC4Cg5es/TCJ3AoJL7A/7i1cRwV9xhvzEHFogfXQ0qe+UARUeOdNUQ7rCkbh9
         +VLxljQan19/e6bEkja7P0d+CYf0woaY16DIqW8+xlTsT5FGpkzqbHyeXuxAYO4l3h2/
         HyekCJoqVjGVTC1h7QHpDSRIJvMmO1tkKDQ8lIOjovXJRiFEg/ptZl3QBTG9Vwk+Pnj4
         3seOpoXSs5ecfZ/EZHdpYmno6+sQLD6PNgFUAY+PvjaphBID3Bowg40AUIYYZ8VnslxE
         xz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672872; x=1797277672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=mHJ1oXwTQHWUpoWDE2WUDH5nM/cx8pixAMdpcsd7x0v33VaD6O8PPN35xG0NrFWDA+
         GEnzAVEolwEWFwkFU1Zrq0yVBNLCSmSnh1w96Dr+/iZWunrmLGpS0IjOt42WdF8jcpD2
         XsGRKj1aUuPhFzlWOKcF0/bpAQ96oxnqETfnNWg92m8hThTTMPpnYBQcgJ4QVVZ4LB5t
         zIs+/KTDGoqzjeOuSdXNYyCo/d6rvSdkYWm6EF8TrndGlHh+HR+2297ygawsdVikHmYd
         d7Lmjy4Y8ge7sWSNUc8TXRLk4dZ2KxCJv3e5gU4efEeGCieGO7ejwBo14R4pwwKg4SgT
         cubQ==
X-Forwarded-Encrypted: i=1; AL+hErEQmKmECUa6IRgND6fncR5n694f0cacWGyUCCU/QUyTezU3DwyDHjLMoMWBqGsa0gHezH26SVHcOas1Sek=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZBkfrdIOlh/yjy4D3OnzdwJ3DVe10B4TV/Z4zApNlGpl605ei
	l+i7VhHOzpyLV72O3YVHo8WRHpSyhvZUfObmpi7QkmlcGgi0F8VDAYwJe0JVCAma4+3MBtLNRPv
	ROmmTnf4JyIGtrdZ5Qq/GU71keEjTwGMh4Snmpm8Z4Q==
X-Gm-Gg: AZFdTZdUFuLUDkUxhIpCOBPwfGBSS5yFFoJuEZcaY/foGAO5H9IQYawYztuBfI6Q/kh
	PA/EYH7MAxgfGRdzujrPq7jjoRozPham+MnCJL8CJaycTwKXzuXASv0MrOTs/NKkWneuTNTO99d
	fy0EAwUWtLmp88KdK6iNnd4UDNm4vu2czQVPMiTPCjP1HXajn2JljPOhCQxAEWt01YPjgrvZi2c
	UdWZ7s9RVbcWY+bu4klqqlZu8k964iEmwwtfZ8rNMF46COh3UtSiGqvCq+cGACcIdY5k8djZ29v
	nZpEZhsRffxcZ5cDEFJcpro8F0c9pROc19+31VaE39JKLIaBgvQTN17B6nZ2FIvL7Ax3+NGuB2L
	U+2ikZhmifwLDn+LUJTUYN7h6y9F2WFcKTleByoCwKK+Kz8g6911AKsCDIQ3sjWpwNshG0eUpts
	FRN4OwfnojgF0GhgjkWQnm0kR11ns/AeL75kKH+oVYYtcqmPA8WYpyLRS+nC2/QPe8zjk4JSE/Y
	dGNygQLnvRn1Wby3HbS86GSUAbKh3NtgkPHnUv7/T0lY8WLI5sVmsE7Xw==
X-Received: by 2002:a05:6214:29ee:b0:921:e198:ed46 with SMTP id
 6a1803df08f44-921e2471038mr153374446d6.34.1796672871787; Mon, 07 Dec 2026
 11:47:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 20:47:40 +0100
X-Gm-Features: Aa3M54o0EDFdBVK5bnC5-gZa7MxZw4s04xAJcQQLF-_Vwue-sSnLd6H8Jb0AUPY
Message-ID: <CAJVRaEV36sPg866ji3icwVZCzwruOB6GOGzw=+AHKenk-NHy5A@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 11:23, Mateusz Sikora wrote:
> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there.

Done, on an Allwinner A20 board. With 32 urbs close took 14 ms (27 ms
max) on EHCI and 32 ms on OHCI, where each urb waits for a 1 ms frame.
v2 unlinks the read urbs before killing or poisoning them, which brings
it back to 3.3 and 1.1 ms, about what the stock driver takes:
https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/

Mateusz
