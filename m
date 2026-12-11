Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002054;
	b=XQv9FWtPU7QIzWTCEp7OlpCHP+X30TwuWOuiy5CvvGDo5q8PCoGAB4gy+cHDKo2uhQbd
	 ogfz4M12gMmaKlP3Wm8s1nEylczF9wt8ESmmMgwU5hENAKDnjxzqdRaTUO6xiQo7APCku
	 T0j7kRu2sePNviotSzVgN+GrrY0XwflxfotNkoZJbowYkkO67UWHo4E4lxn2qkAEIs7Ir
	 sQtp8wcs8dFxrKsQ75AoCsdu1RFIcO4I2LduDYWzHKk6MFMOeaE7jrvC4KWxTcdGqHj8i
	 HlCVAnDGRbTnwRz70JinCyfCXaRQHrO+2Dsm+T5AKZnV10CTy/KfjdIfAsTb8YgZ0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7zGqtj58HsSv1I8NF+PyvwTsHPmOYRvn1OcMwrwJYME=;
	b=KS4h3p2hf6gHB+rJ1Wy1jM5CoL7c/VuAfZt2ofZ7KgZmjwwgPFYIr9p3WFzL7SccBUN2
	 hS0dqDSqqsV/GfJorp1ohG5O/UgIfmP9v9SGju46saz7m5jzHR/ML+5JoiverfDvXOJD3
	 0qmzv2ADdbj6BXTbgXiUZiiH8SD+kD3AQBCoWVcx0njNlFxw8FnzHRZNw3QtTHzEcHZiU
	 KJqL1ho9Mq5OHfj/NdSI4yD0rUwEjeNPXrSOpleG5UUHrTATkdzdoSmXqs6ptW2SO86OF
	 Y5V1glHIeDkKWgRC+k3BKFPtxeyuaOZ/qdJNwNxMjfXSpTJleFYva1o49fOB5X1ostw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVPy24k9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255B0606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVPy24k9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8148945e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002052; x=1797606852; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7zGqtj58HsSv1I8NF+PyvwTsHPmOYRvn1OcMwrwJYME=;
        b=OVPy24k9R8mlTZwnuR45qYYYNJfPZQbJHmcFYztlV34gdQFDynCjVjFFRBTu1AkIHL
         1TnKOlisl9nZoKyQXBJb8hAltsoCJ/IgTlQPxVKVbEhzucmhvixN/HucQBJmigTM/Ine
         vaxjjgXggJfYekpIDJz2xBf9Xr0xyIevy6x9wDK+6MR/QkHuMXuD45LUJam8sL97yDld
         plgjLzMS5Sha51BrMZEzKiqGflwxm7JUckENohvMXehU39DwbEHATtbY942ADSwfne2a
         NTpcMT2fo6Y23obL5kIUEHHiFAuZAp22SyJu9n/fdBbcAl2fKzqz+ANP24eSDkuIwX4G
         harg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002052; x=1797606852;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zGqtj58HsSv1I8NF+PyvwTsHPmOYRvn1OcMwrwJYME=;
        b=qyIR876mRExTSOAcH0DCqLQCVShGJyhS+suBWvv0WivEDrG0AWDt8AoRIpGuq9LJpX
         6Lq6ucWvHIvelzRPl7814SRGKQdHwyfN0t2j62Z+VNvCnTVnniYEG4MZJbnTURGCofB9
         KOylkJRkY2wa8aQEOhUFA3tt4mdfaaPW6BQJSpwAe47SHQwF/vseFQFi5Di9IpSWjtNV
         V7qNsyCGZn1CiEwMZRtdXdsAbrpj6y45uLMXX+RJjCqRQSNd5gVHTLTZXdjHrovRma5m
         3TpJrUpWRwOzcKBzPDFre9HRdujj30R/2P4dOI5DFEw80MABYrVJBqbMB8fH2AxM/cy2
         BWzA==
X-Forwarded-Encrypted: i=1; AL+hErFrjI3fcPjYVyKT/jI3BjFzM60B8RgVXY3WtH9usiCsyzNpPY9kJwgkgEfW4COT2k7UmvLqmh+9VqHQOEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0MEks85Qup5ptHgn8C8+uxmXdJu65dDE04jWyBOVjKUGBivry
	zlwZM3CxQNLv27aJZFfOhBaXr7rnytvKdGBNZwT2HezrH18vI4zdVWf5N0CpigLR
X-Gm-Gg: AZFdTZe8DThYI8h6tniUv0cvremBkJSseX9EQLbPys4F6KH09vlQqEzz4FILVoo684l
	hS+0vp4VNsitqqwQ6q7/w+E5hZIBXWzywnpgKCTWNHjhNdyVtCXJ9RztefJu6JtDZCxLGv02u7Z
	HJ6Zj4J5of/E6cy6eyj6Idusbm0QghvOPRsEB76pZAtp7JDkqrdoURGCYj/RlL20mYlYP9aMsxw
	n3nIvUMPOk7LHbVwfQz+R/Uv3PyRs3ybrfEoUDLsfsZBFSFIbeAo0Vn4K77O1vNwJg4N1lOeVEH
	yzp4Ml5/h+hesGSiuHPeJK3doob2hV+nfrQTO94y0nzIermmlqW6Sx/C8N4DR2womodOqo+fpCT
	5oomzuykduKk3Bu/ND7yZIDOPTDEp9kOEFlGp1VpS+YlLUrJjAkKUM6K03oZRoH6NQWgbP0pDD1
	f78XDw/3ECWbcciYOBV6qS4I9X1GN4D88Im4IXH0OC5W1GbAMogX/vcPKkO5YRo9/k39Ms0AUWK
	AfCBF75RHOavCEyTgFHsERuZB4p1b94kFvhcZqcjs3WN+BNdh9tHZ1MmZZHueIVGZwA+g875m7S
	TWw3pa13GG0CK7VRP8qpk/+DiMB+owPg+wEwFjDnxlP2hv2P3PqxrMZFnlEVYMxKnWXxAOqrycX
	Zua7K5wrrTp8txxLhGJLRLf0CROi42bWh8nwXEAs6X+iBREjq91M8dAkL4NMRmF9igg==
X-Received: by 2002:a05:600c:310d:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc27a4d935mr54744585e9.33.1797002052333;
        Fri, 11 Dec 2026 07:14:12 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm42994395e9.6.2026.12.11.07.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:14:11 -0800 (PST)
Message-ID: <02efb319a4c6a96f1109b2ba65ba7e54c8521e0f.camel@gmail.com>
Subject: Re: [RFC PATCH v6 0/2] Bluetooth: Load LE connection event length
 hints
From: Andrea Mastellone <artu72@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper
	 <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 16:14:10 +0100
In-Reply-To: <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
References: <20261210215230.929887-1-cochcoder@proton.me>
	 <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luiz,

On Thu, 10 Dec 2026 17:14:13 -0500, Luiz Augusto von Dentz wrote:

> It is not only a portability concern; users may have other devices
> connected alongside ASHA headsets, so we can't just assume a fixed
> topology.
[...]
> Otherwise, we avoid collisions within the ASHA set but
> when combined with other devices (or a scan) it may still be
> deprioritized, causing audio hiccups.

You are right that it breaks, so I tried it. Same setup as before
(Intel AX210, N7 + N8 at 20 ms, 2M PHY), plus a Logitech MX Keys S
keyboard and an MX Master 3S mouse connected over LE to the same
controller. No userspace helper was running (nothing re-applied the
ASHA parameters during the runs), and the processors were reconnected
at the start of each run. Numbers are delivered packets/s for N7 / N8,
50 is the full rate:

  ASHA pair only, CE 3.75 ms                           50 / 50
  + mouse (7.5 ms, lat 44) + keyboard (22.5 ms, lat 20) 15 / 46
  + keyboard only (22.5 ms), CE 3.75 ms                 24 / 37
  + keyboard only (22.5 ms), CE 0                       23 / 37
  + keyboard moved to 20 ms (host update), CE 3.75 ms   50 / 50
  + keyboard moved to 40 ms (host update), CE 3.75 ms   50 / 50

So the third device does break the pair, but dropping the CE length
does not help (as expected: without it the two ASHA links already
collide with each other). What decides it is the keyboard's interval:
22.5 ms is not commensurate with 20 ms. With the keyboard at 20 or
40 ms, both sides went back to 50 packets/s within a second and stayed
there, with the keyboard still connected and usable.

It did not last, though. About 30 s after the 40 ms update the
keyboard sent an L2CAP Connection Parameter Update Request (20-25 ms,
latency 20, 2.1 s timeout). The kernel accepted it and passed the
20-25 ms range to the controller, the AX210 picked 22.5 ms although
20 ms was in the range, and within a second the pair was back at
24 / 38.

So in this case "affinity" may not need anything from the controller:
it would be enough for the host to keep the other LE links on intervals
that are multiples of the ASHA interval while a set is streaming, for
example by narrowing a peripheral's requested range to a multiple of
20 ms when the range contains one (20-25 -> 20 here). That is a policy
question I can't answer: where would you want it, if anywhere? The
kernel accepts the peripheral's request on its own today, so userspace
can only correct it afterwards.

What I have not tested: the mouse at a commensurate interval (7.5 ms
does not divide 20 ms; 5 or 10 ms would, at some cost for the mouse),
scanning on its own (it was only mixed with the devices above), and
BR/EDR traffic. Priority may still be needed for those; I can't test
vendor priority commands here. I can run the scan cases next if that
helps, and share the captures.

Thanks,

Andrea
