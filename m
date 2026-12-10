Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866133;
	b=QkKNSElT/QtDYvPFaf4UwrVXUZwcLzmItCjx9eTHxTHBOafKQL1YKxmWK3jep+ZO8Nov
	 tr+JMZ+f15ABRjmHPZ2uMfix5MlhrObLdXJfjneS2Z1H9fNyxrgMRRtLb587maXaa9dcv
	 XbcfeRMYXO657jjc0QxSG9gxYdXzsMoXZXcFt/knXbAlMfC9YgXWqvGITcsIQRvTMmOFD
	 1eQPOdYHScEx6HnENjlRIEC86QL8VDUymN13uDpsf9KCKQagUhxlkeXeBzWaCVD02e2/t
	 rkffB59LebO87K4j+Axe1h4pBh8BGCDAsBB1gePQLabYvi6XQeAv5bP6BpDrxVhzGiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
	b=j+FlftyiSUMVy8fqS2UazHUwIhd8PAKmjx0614v/Zt+9AQRSzS/RB6z2hXGM8l1IY4KM
	 5kfsObTdBPF5pYnQaU0p/KAmMrui2pIn+UHqByWkZuRit+HTwJmODdTitLbjilhCuQhEX
	 1zTxvYnTWYdnXQsJDAdXW0qPCQwCj82ELCYDdmXYkvJITKzgnbEtPsfwLq37cSdxVSajg
	 s0mj+COXScXbxMf/pT4koLThuQWWBSPztM+SQoPgoVLTIv4iM7Kiw4swetZRGNi7KzfiI
	 7W6vFuVHma1h1dCOPS/RaPqTpGDiNf7JRqNfBEULtmoLSw5vNzIRcW+Z5Qmx1xqhZGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTs9i8Pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC64606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTs9i8Pu
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1214392f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866131; cv=none;
        d=google.com; s=arc-20260327;
        b=JEp0Ls8gibUbLtwaBViiogTCVDarYRcrOo69K4rMWyspyEHZOjvIfOSlMnt48gdG0e
         vrlOOEldLmmjku47cx7UHFwPeze8HHDXVsMjUu9xHJgXF6FQgGdp4bHSVKJS8cQV07TK
         M86PLQOLJ8nigay38SeLyyPqCk4F3Qdy0AVJQUtPgq6x7K3Aq1QBV2TUDEZ6TBfsGtUH
         IPeJ4vBHCQsupNPnp1HKJwNeXTtcoVjK/BAEl4nFSGx9V6z7YVD3gaSNdGkIAOIJSA76
         dFRfanNURDpy9KwL/keoaaEn5rLD/yoqL4tBT1X5tOLqdN+W6H9husdEoRKjetUt03mU
         oyiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        fh=7Pv5csSVYjU83uxZSX1dM7paYSptQRxFzpjYsdOla9A=;
        b=n3UKjMlEUHPmwTweor0n1WxIE6WFV52zyKCcjpAyZ3Glw405CA7yPj6mK81q5OVpsY
         UPAGDi7S0SWuY+eEpDWZogS0sBnJMDs4pZ5NM6vNV2cKcP38suIJdM5iFJuM471xaW/1
         LnO1OnZK6xGJJqw+GTdAFaBDgxJK9QfvxpeG1StPoUf7aiAeB6x++fhvPknvK1H3yB84
         HkXBYAns7HGd8vtlQBujA1SuOgbJ+T0TIDEUex8F16r4qh/67VePDJuQqXW2oyBvPYxX
         BS9I/vQgDZ1cL7h+yDk5WghOpJDwClkFqi96xRH/CZVHwmXyNq6oH6OKpbuYuR7cPtv7
         0QZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866131; x=1797470931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        b=hTs9i8PuN2rHXHdi1VfYPu3VWpAuq45aAYXf814OdO/na5pWO2ees47IxicArw/WFy
         ldekTWiZkgWU7a23BqJOrM6okim4UYzniGzSY+axDEfwCoX1gAHp771agAsEcPun0BSa
         yG2+5mFOINkeeGExt76Hems3MVq4qHMt+7w/ZEMK2NoPzK2nIjyCXuJHU3z6YAmOy36U
         Us8X9zx02mWuBdAeebHeP3eESM8d960xNxTSpaznm7+NwHXPLGaGO+l+tIQPywOKxwcM
         2nZoXXQ96y6L/DdDEhJe8riMzp8Ry6Zxd6fRTyK9L0owY51hu3vl1/eq9xrS56g9CknX
         ni8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866131; x=1797470931;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        b=rvGpFyCq1FILFDArN4F9FafqB1lr4K/D9zTmT2GbKUFgXu/1+6FrmpxyDBzyeTXO7J
         VMpf3xA8jSqn3dYHXsOUB3jYBWGdHn3kJAsOxOZGMvvnU/SGF5UwGbKz9toUx1pXhAdJ
         VRZ+XNXkcOF5p733LGQ1C0+3ivWnFxT+kK+9j2eWFAX35TN3bFCKbsu1vdLwXtxYjuzg
         ZoYD6o95yW9I5sN4Aof3faD2Ca56e391v2HeYDou+ctjN3dtXQPUp7cFt4qqo2jY8UPK
         MEqOHSsuqfEghomzNTQSZjYflJ7pR08nGM6CaiQExoYwVGZXaDM1ofvgvdne2SuhaxcH
         IyPg==
X-Forwarded-Encrypted: i=1; AL+hErGmT1IuBmvBZy6VWjHtfNZf3vj5nwJYYd7G4JG6WyEgZ12NIWrURdS6gv4ZKEpfPm5UByvnzduT+Kyn41U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhoG3R66Tnek7Tdm6x+xjk8JjoSYEcvPpZUi4Yh72rDmcieyA
	aO1rw5K4rPlHNANgPqAPjMbS1ZdU8AVnNvn7yEWIiPwIlCDHSUcLlh852Q5EcSwgHQDkIGe8nAe
	aXEH4uA/Nh8FQPt2uyD1mj7CTL/RH2zqnD0j/Gx5a
X-Gm-Gg: AZFdTZf15MC4GfXu4snr7rs2J46I/FV0xzTdMvnWomhjq1TfQlWioJiPTTsKUNZqkv8
	tWLB+tyrNgNfMkiT5G7zvjT71f+4D+6VTnJd5BtY9IJ4mQ2lNAwvd1Nd4Lss5wdVvUZmBO+lCKk
	INE2RXZg4o5A+h3j4AQ2bQN1YrpFlKXPQwgYpPq81fh1WdJnLErQ6IBXhoftfe45Vz4+LfEUkoX
	7HFjlWioW0G/TkVF73+y0Oad7IYQNWXVEHFsncy4HOZ3wSzWnC0Fd0+8/i25m63h9bpN0FuPRAd
	wC8KMcs/UUJ7inNCIoITX2b1gfQwxhsjAKjfLSkYQWY5l+RnmvSgmQVa9lcf4qqJsiwD6EzVrTD
	oMZTIojYxIbwf7bnTmdSIR1b7bZQpl+rT9e93ZcZnIUpCGTvfeh+Vham9m8iLKLm1Zyxb1GFpk6
	lmQ9chTYKS+/ZjP+vn8Q==
X-Received: by 2002:a05:6000:1848:b0:48e:412:3813 with SMTP id
 ffacd0b85a97d-4e048b6df6amr8466424f8f.20.1796866131058; Wed, 09 Dec 2026
 17:28:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
In-Reply-To: <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Wed, 9 Dec 2026 17:28:38 -0800
X-Gm-Features: Aa3M54oGfofxLgs_EApsM0kRynHETEveZWS3xQTWKiwov7U5dnAmOQFJreZOl0Q
Message-ID: <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andrei,
thanks for taking a look.

> But it seems to me that here we can simply assign to ucsi->connector
> without using any additional memory barriers.

I think we may get into an ordering issue there.
ucsi_connector_change() reads ucsi->connector from the notifier path
without taking any lock, then schedules con->work. A weakly ordered
CPU could see the new pointer before the connector setup in
ucsi_register_port() is visible.

Responding to the Sashiko AI review [1]:

- UAF on re-registration: this is pre-existing, since
ucsi_unregister() never cleared ucsi->connector or ucsi->ntfy. [2]
sets ucsi->connector to NULL in ucsi_unregister(), which closes it
with this change. I've left that out of this patch to avoid a merge
conflict.
- Gaokun EC IRQ stalls: [3] moves the two-second wait in
gaokun_ucsi_notify() to delayed work, which should avoid this.
- smp_mb() before read_cci(): this ordering hasn't changed recently
and a full fix needs barriers in the glue drivers too, so I'd rather
keep it out of this patch.

[1] https://sashiko.dev/#/patchset/20261204012637.2469388-1-jthies@google.com
[2] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com/
[3] https://lore.kernel.org/r/20261205002923.1370-1-getfeus@gmail.com/

- Jameson
