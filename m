Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322986;
	b=ZMblrAIyqZVzMJzKvHB7rNHkeDan3DktI2HjXc3DwAo4k/n5uHXqVisxbL2gMvFpHhiK
	 x82CP0/sm9/ejrfysmRFQIwE0gfwBo/sDSfoDYDV9kaQgsQ4u/TPKW8Jc/GJxGWQSU5VB
	 YFKRdXyjFT+6HkZbteinY/4mPL0Rratr1+PLjOeSuxisRLYX2F5fQqcYvHDXOjHIkzLtI
	 S3T8CtvaTwz6MMzvz57i+AwEJ3gDuyN2SpbBLPcmP1ISQEQasknE80jJHwr+Ar6dChMBT
	 UomxH12aCvtwNAB/X3D6Jq/qjfA71xEslxDZL9/IfjRrGnbkA2qRvZ5WvIilUfFd3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
	b=nPLs9t9jUxYQnibNHQ8v8Ouk+G0pSYT5oUe/YBN+ClyZOF8EM8Rdo56A1+xbSn9ze3L1
	 eUMuI4hEnIq8WEc7gEttdW4iQ7nlavkKUPs0c04jMK8S9kab/7y4H9cfVy1oFi5XAdnFO
	 ui35hnpPWzxUytmZI8GyTv8HauvmQVRhbWrdtdh26cjZaxSvqhUbJhO3L5XAOK66Ujgvp
	 1ooTXELZ6GqOpuN7lGmjaYfmQu3m07NlfLnd/rdSpEqmxOBhtoAg4A6Ux2UHHemOJ4sl0
	 EG252q+AGE0WtSCXegCisar7aOdz6k3itWWSLVhppiM5U1wPy4NakXFJFW+sVIBTi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A981606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A981606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so525015e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322984; x=1796927784; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=jcQNfE+85E98fSq8cER6Oh7Z7T1wJa6wqxQ5XeXVsjgpNc12GANW7Mb6pktnUpdIcc
         ohsKrwO5wLUy4+3993jr+p/Qq6pe+8/Ghmukhpm9/TNOZ9gvvAcwr0uI7utyX65Jfwuj
         J73KOjnCplgJ165Gq3QXCY2QxTNy5m+/foJL77aGykPhk9vELJ8vureo/B929NdH1Cfb
         5Bzhuw7AIaeJgBfdZlD81LbfI2IKe2Qo6vBsk6JUsq/nHtMADw6IewuptJ+Ixlr5z2Jv
         UpMUlDp/0/KSJtGde9Pvs7Ng0vEGDa3QC0kiSm8CfMonwSg8FdJ452ZlZueYiufNbRYG
         BM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322984; x=1796927784;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=q+ZoWvt1A5eXBUo8wLR9WrrlWTZs3sEH0hRbBeNXoX+geFyemMShFWUCPfai96RTID
         J7fEoytcPWI26IKAohLiFM7KkM5HSNgmElyjJobzW4vBRQJA3jZeMCxOtOG2DyzaSbxz
         HOvNa1/e+4Zaqj1+iLnr/ElfFPLLjTXKFSjr/5FY3csBXDJ/xPSnXoxEh1R4ykt0vXaX
         k8Bu8otnwpe5/1KzL+6QpuHKrLv3MW7d3JEf2zEz0/jqh6hb7zNX09EqYG/3a1EMMJJa
         KB83QmnJ8CjtykDxdJI0q03fPn9BKLeQ3twxacHZaIhEm50f9SRq9rFYBvMvXwryzZMi
         dyyQ==
X-Forwarded-Encrypted: i=1; AL+hErHFSFNjTVe4UA6XzJDwY7cc0phFZJqitKAq0eNGeZZPJ/z9KG2LOim762sG7AztEMFRq7er/CZtj4Ua0h8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tj/TTvmGBK0mlKb44UBSeJpum3wHwwByYpF6a5Etq6WlovqLC
	93sH6I82enzTc8d5JGU/1TGkdEz3poduRgIPxbNfe8P6u+kVSzZUOrKgVeZw33vL23E=
X-Gm-Gg: AZFdTZcGu3pbYqzIDru7T3zH3tS28705eKDh0Tuhf0/+am6U/deT8cuuktTOxJ/02G5
	hXDBgUkL67dh3fouGzHztIT2RMMJOIKbQgCtgLHZofbkeQN8CnkXs9VMy7yT/Xbgb4NktEJAl+x
	ZvSe78VO4jLErLD1M1ZVeAy4LeGJH+tq8hc9ifZbIgD/5a99u095cHfUoOK8btZSrTB9o8GDZbv
	snrql6jh5ReJzOJaRW+eIWg9naJRVm9hM8io/QgOl8Fvvc62H7FnDAMnuk8eo8CFFRUE0LjhEgk
	Cbgc2FGOYgKKiNKizOVU29PLRNXpk+bBf5R4yzIjY3UOiOYM0jplbV5ZQ/EHtqctAiFPfC/RCMj
	WTqM9kRyL+SMLUs2XHScLngQHqwtRGOd2e1MntJ5yLK/5C6R1sO49FjVqE4JYxMEIr6bCalfBO7
	Ipr70LzrqCiVTypF4hZ34znG140Rsm4UNoEyhU+PMaJyPS+7EeYrza32s8cVrYCoBCOw2EIhsUo
	tlqRJsiYKm27N/yBQBk04St5NpOui4Pv81/ja6vbvPLtCqR+D+PZWmH30KjPr5oj6DekrSMuISz
	HX0b8RBThhSJg8TnVB/3Isav6xbAZVw05FZRXqpbMrIDbd0L
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr951648215e9.24.1796322984547;
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm104178245e9.14.2026.12.03.10.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de, 
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
 <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 03 Dec 2026 19:36:22 +0100
Message-Id: <179632298296.3916230.15362587284010091131.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ylRiWRrgmj4b2QWk89c6aA2Kae0kOy706/nZWeIAyuk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC25abJa1wPqCnfukIB9ObW7svLPILWrvn6+S2d09m7
 S01/6rxs6OUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQATCZnEyLBQZM5G6ykOr7sa
 LzAuYvhlxSUztUa43Vij9kD/U+HESYEM/x1qpgeVnvn53d7pb9bksqBFbOIGv/4vOvJY6R1rGcv
 5LEYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:29 -0600, Alex Elder wrote:
> On 12/3/26 10:15 AM, Jerome Brunet wrote:
> >> In response to patch 3 in that series, you asked:
> >>
> >>     Could you explain why clock PCIe and I2C that where critical
> >>     in the previous version have been left out ? they are not critical
> >>     anymore ?
> > That question was about clocks. I honestly have no idea what a critical
> > reset might be. I can only tell that providing an ID just to error out
> > on it is odd.
> > 
> >> I explained (as I did above) that I omitted unused clocks, but agreed
> >> to add these back again based on your comment.
> >>
> > The ID I commented on above is not a clock
> 
> OK.  So certainly on the resets, I will simply not
> define the PCIE and I2C reset IDs, which means they
> cannot ever get asserted.
> 
> On the clocks, I think I'd like to omit their definition
> as well, rather than mark them CLK_IS_CRITICAL.  But
> you suggested indicating they were critical might be
> better.
> 
> Either way is fine with me, but omitting them ends up
> being simpler.  Which do you prefer?
> 

Declare them critical

-- 
Jerome

