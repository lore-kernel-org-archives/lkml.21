Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798609866;
	b=3m75P1OMSvYAmwkkbgmSNDjlvxfRghk9I7Mjrhm2qLsFkPAxBUsQgCwsBCCbTpSxWvx2
	 ZAg2wPzGLWo7W0j/0mH7BLHeqteGR/1lia/zaqZUVk5pfFzcMnuEp29InET7cpGO7/6Mr
	 Tz5bqnU85tdCTg9j9GP/jBicqZEz1CJRCtqpx5ctyrS5wTiAs0IKOTBOPqN8b0ap67OtP
	 lVv33sYVKRi+1dKGG7jhxIRRxX3E5YNu59aFGXeCUluLCvlVR1j/OQV7AL0amay0cE0SQ
	 eu3DNrhQbRi3BDS0tadrkyx1Njg75KWfwN+PNk9sKz07TYidByElkxNPvXLmU9bL3JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
	b=oZKnt8pXdtkEezyJhyewBD9eoynkbEGocmn5X3DXQRVKwtp6bjAT/Iuo2wUqEAvJlUvB
	 /EvuaCXwgUQfdEjJFJ5dw2D1yh9KASQYighIpNlkUo27oIcyyqKZeLwPENns97+tzy1E+
	 FKPeeZ+hXa+G3r7NgceM0ePjd13kod47HsWt8Ezvb9MYfV0xrhJDYWPKkS62p3lk9TFMc
	 p4msQkunpPP9RVRN5VKdlCk6OtVvVQN+bn6Vw07xK8nw5fQ+t37MZzpVU9YTH6J7xe8OL
	 EQdeKU7bVvTHecZSkHZjAAYflcrLzunRvAGqbQwhChoSmu9NPG71mqNpy14YW+mtw9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC02606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59fa9b695aso968269766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798609865; cv=none;
        d=google.com; s=arc-20260327;
        b=GcsIAjpzhtw9NmgZWYlDVv2f2TK8WnjanGEqHpkXi7JExzJrNJjtenZFnkmDNygV/J
         848Sup1JD7Hq7Qyah1xuQTWskaVCq5bpxzHXeykIQNFCjs4GWhfo2qw0Ll69UqlA1Hh9
         7WBWxFNVXveZilqyHbXpTmVpiJwLMxhcOcdMy5YoOTmJJQrSb8nh0sRfXAzqNdokzf5N
         KJ5BHHshX5Rs1JhWu9Ms7Pbo6tf4zpiLzV1retAXY9cnK4mS+A/f6UmuTFBkSygx+Z8O
         N6/CnGXXMviR+55jAGtbDgspuub5gICqIjHaoTCwhwmiOoJFvqo1TWGhx59ZDXGwlFvt
         fbag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        fh=huhbi26UIj72bm0uvbAydpMW/6suTDAFBLO3eUBsXxE=;
        b=pioT6e+lwdv1Px3xJXR/FWvtYEihcXj/F6W8Z7KYWe3yR2zswGW9fg+uleFZbtkyij
         j+FVTirTklG/xWgTTyIeumhX5uDfJUgV5ytHGio/3E8hbskJxq8p/p8KibMbW1WH48Fw
         xG5pfNLdnbdBgmMdu8UUpcZZpa5qFfCeiBZ5KNBTEGQ8QgUsc8zW/KmjQ70YXFKOc23q
         BcpyY1U26lwWjXa7/3ONi7cT8PHeNO+48KBlDketRqHevpNV95RqcH2zeTpgz9dtUrQD
         dMf9+VjQvxp8dp8D4bBvJrRYJtC9Rl6QLNNmm6nPqTdBAcVgh17lvUn3PA4ywOWvjWXV
         lfjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609865; x=1799214665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=pStWK4zqbQo0B0OLAgaZ9eFWZZkiP3fXFKq2j03S2HUEdcI9Z9gDp6awrQO/VPLNxO
         kLudJjlqxhJu7jpjdkuUYyTxM7ZYm/XxH4RyZb1zg9xgS59K7Tynrtk/QQApUIUG8yb3
         qXyAC58vGElja3hWg18AyGz7i7fYvdP0tiWFdqJkkUBlY5H51VDsVXJhKlAtpTqezLZn
         y4cvBS+vgb2mYHVV88LrVWaH1seHw4ktPwVEdxivPvbMzrgW/OMEOfivKnXg0prHR26l
         xo/aTaBAuZ/2yeUEaCtDZNqoZ7YRbT/rc+I5NGrYGX6bige8hlkVkBKvk70eZikpe4au
         904w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609865; x=1799214665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=eVSvTI/+RJapeZprTSN9/KnRc4wkYvqanqwQ7wb1226THcJ2U1frweLgmexVnVvfHJ
         BfcTFAZSUIJUbvSRDWoO9gqTw1X9G07qWBzLzm7zDxly1mXcyKcI6LNHxpirIH+pFxDA
         JsKS17u7EsSeKoXLPlka6lD2NtTrgDsZY33MsyPRUvJRE0pKgI7CpeTEL5diIGT7WJvY
         lmeZ9WvZskCt5mMKs1B43B8zDh7ci9GZo+ZGE0R1n1RtXgXIFhQtepTfdjNzomJpl5eq
         DUvr5a3VxN4C5p7ByxWLamfKNfuE3Z1jk2ORFOngQyGBzwO4pjSRvJIcvLUghzJ4o8U3
         egkA==
X-Forwarded-Encrypted: i=1; AL+hErHJlqC4Q7w/Rt0bmrv4SXZirtvt56cWZ0DKTRGTOX+qEginMrYeTKGH6MEcxnth3m0Jz85z69WE96QS5Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnbyDZCc3E0MEYEm+bE42W3sEXxOitptUksJmN0ziXEhj6P0iZ
	p4t7lKAgdP3w4fQ4SqB38aSQLsJ65c3sRhNnGfQ21zpIL0LgBUsu7LSGJ7Ceizaohy92Z27/W1K
	FibBzouDrOrmW9fL5xjMFBPXPEeTEcvA=
X-Gm-Gg: AZFdTZdIDlSE8tFWrhHQTidPJG3m2Kd7OOpi76COIRIxhTYNmExx4MFeNff1RFPSEG8
	GurRw7QY8jr+8tdYyPvr4ZqhZRC7oCz/hqjF19seltPidLy2nt9eCgjQYXLXIwYBH7EHmBlhKbM
	NEVxwSTrLA8uOH+wbA9rIohPLVoO4O3mPLogBd1fo8xdXLyKdk4th/uCgiIG3LmD9pPoGor1LZk
	X4wJVaaLQG+LcN50eCUtwr78qmNfJwszMBOJ7HoJUytgxuKx5DnI0tuH+/GDRJTzZGBYUvW//dE
	c4hj7ssTbuwRtyuOFoXVTNirBNjiLqXqXoMLLpRdVlRlZ4ld5Ep8pDMUHVzHuAKGVUOZS94Q1Ex
	nICaKpoVuA9cnmj7rgKR1wzOhTOZfxS0r23oH6onQUEZYD9CFANtHtsNwtFBvhNcabQhQy0/t8z
	4Bk/ZbxseJ8BPLHHtA7QMb0beSyoAJCNcRipHJdeka4dfA7Gn/BPe0rosllmVnwUD89lsx+szeU
	aLCXaQ7sZg8NpeIgfeegbwoSvSG7SBJR+9NTOkkoOXQqBQrT+ihfsRnzyPfkE7wWJFhJ+bnPgIE
	ljzntjXHLORE4ZxyaO/J3AgjO4HIckgrDT3XkhbpdO0=
X-Received: by 2002:a17:907:940f:b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c59ea80ccd2mr1497249166b.29.1798609864556; Tue, 29 Dec 2026
 21:51:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 23:51:03 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 05:49:28 +0000
In-Reply-To: <20261229042348.2413-1-nckcvckforwork@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com> <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ammar Muhammed <ammarnegm2023@gmail.com>
Date: Tue, 29 Dec 2026 23:51:03 -0600
X-Gm-Features: Aa3M54oTGCaBnrt-g1Xv1tB29WpPnhVLuZjinovasBD6-_xyf3_bjtJTs5B5GiA
Message-ID: <CAJR9_XS39F0S2oVXUU4bHk9E-GbE4T4hsiU=1oUYc0G1DZtnNQ@mail.gmail.com>
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering
 input device
To: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>, ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com, 
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Thanks for testing!
