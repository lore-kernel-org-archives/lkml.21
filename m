Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317153;
	b=wGbtopeOEfLLpqzgEc+RBEtAkiVLDO+wDDeFEQCY3M5tXrFNc8si8DzA1SvKyBWC9Dw7
	 gIyu32ZFQslYHwtgyB9u6qNuY/RipCimskEtDz3wbhcKJUrDkjCuTIlmADgRVw7+3Ludg
	 Fawsnp9CYJBQHp/zBfZ3/F9cpUbi1obWfQ8bBtJ6GDACL1bJvR8rrqyWfEhq4Sn7v8TMc
	 CHhyq94LCknaWHiYyACtU/t+nlJufKkpn16VfqLZVenqoy1EIrCU8/KU+Acx87LBx57vt
	 sdnbUfo/rGZuYZc/6kg7Mjeca4Q85/UJwBIhSLbDFSfFIwolSv6ltSZvVM+ubBNbb/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
	b=tGw0GVrDHxaLSWcbuFWrwL7/PsOSmSLlBVS9zMV/b22KsHdsIQzVMggJenNMNS1AOVZ+
	 bzjhJr1q9PD9Br0GMGsJoySiYa7MYpCiVbplNXyeN1tSWIL9zcKYPbAsc8o3jcDsNYfvG
	 t6AXifYm3USBZALkXBZQFDRbeYfIJ0LTuQHfrYMw7ci9kB5g6n3rs1LjzvQ8V4y/XzPRC
	 Xu7U4zt1vPRsIW66zSD4ILhfA62ROw2NArUvPW5JiA/a7LrZJV0xkBcyzRtDbqGb0jTST
	 1wuzCT5wHI2tJLyi++vG/IluEhfU/MMtfpb2KCbKwFh4/gCtnAo75pvTmhqquujoXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=REsxmYin;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C2D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=REsxmYin
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so674787166b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317151; x=1798921951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=REsxmYincdN//wfMPyWRLRQPzGnvFm9MoB5tipeHbs4Dd/LoVUQ/4//PgoTe0FEHGx
         eBqqiWIlYh+3vQXX8mZQWV+7TeriIfGei+HIl/8IejttZz5H88a9vEX+HyzYQj8cI3ns
         L+zm1vrpHbA0tMJjnM0/NxQnpN9Lus31wfqKyUjf2j+VoNUECCvPuNJa+GzFyhiuoJx0
         SdtJP4IixFW8NOuqF966WL2FKVwa21jZUp8DCqYgcVbeBscXOyTjfXsKlalVMN9IOgg+
         qlPVPeN77GYCm4FzdRCcgjKLnj3oexKdjC+xXsj9IhgicgYhgk0HudxbvaqpyZcS/Qsz
         3Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317151; x=1798921951;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=SL1HOtRbmQxhn0sDDUGKg1LFOQvcA/3R40KAxud66BGzetmjCeBasrmGkLbaaX+3Ss
         C4/hQPBIMJo2M9QavSJLnO6hXoNEsZcOuBhoOdviwW2yazcAGTgEQKLpBfUUiZM7izpA
         F3QXIETpaFGhHUDyfg1jd8iTca8sbExQguxKStn0DX2tuCVoZRTakx/OV7fZZxAAmKmb
         XlsVlvQQlkB3ezh4vRrqD8hXGwo369oDjMM1dyR6CfgaCEht1dooZ6OCkw5bDHcgSPnS
         +nwXNuBW6NeM4cm6clPxm8xD0nSnOaa68mB8CndI+Jb99Jot8z8Buw+bkzj5XboA/uQq
         PxSA==
X-Forwarded-Encrypted: i=1; AL+hErGLC/RCekzwCvqE0w+8HSWpllW3D+lYiEN6dl0LazwREECSLg4MnhNU/E0Y+O/ad3NLUXtZaJiCoLA//FY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYC58JUpFIVKsMJCrj1jb0hpnCtI4uMuhDuI+79DXzR7kdch8q
	5gfz0K73ojJKTy73v0CUQ+M/HGO/acJwrfkrC5it2ypZyuyfhoG5lS7NmUAlpvJtkw==
X-Gm-Gg: AZFdTZdrsc+G5IDmiZfBXc2GHctKnExuOHZa2epLPA6S0GRF6vEF52q1Y017dvNm5Ei
	Skj5MMAlcMrK3dmDp8ybxfYRlyhpL7gi1rnmw/+q+LK9i7qBbehF0iz7IBlYel+liAv1grDQ64F
	ji26eo2gXMekzEgCtGHirZpnCN23rcHpGXi//gj7HoSO45WhauQZST3zdK4YPOE5pAX3TZn7C/Z
	hE9Vv8CZIn8Q4PN+ZrqQ1T4WTfgnXr4pzP4sbtRGuX9SER9xOp416wLckIn7lNJBHc4ILnFYSNq
	HVfyyfZBC+juYQMQ8qwTJrYEhX1dBL+eq+W7Xxiv+ne2orXyD6A6C4fIopVuu4Xrytf4XwSuVhw
	EDJaTxM0BFNXF8/sraGvnkg0xNFdoZk/kPab4D+DIcNNvXtQQjE9J14rFKFcgwYsb0ziRMcIMYC
	vVnN0dCBVs7pprnSCSgN6J/R7tG41vuYvjlM/YSFAvYyEKLfuM8eaNZNCGsTwGJzTW9XEO1mzMC
	3cf2cjdyfNnEd4/N+Ok1dYk3DxRaELecccqbJ+rFT7wIQRN9dvGNhv3U4OlF0x3+5Azxbu979W3
	vMk9eUNTrfgA+basCz+AaOBdZNiIl18lJVXF8mfK7yqWA4gUud10sRtz9fSKjTbvmLiMlG1fq3Z
	F3+6WgU6gKbnfQNz22EvVjz1XhTo/0VZzv+RDCZE3ESMHZJCwXhhQFopLhahSa8Aydi6jwJ3/h3
	MEQkz3bhRyJUg/2gnXIEXLPD2wHDYDDNduCMZFQLI1liEcW92aOB5JC11qQRRhRrGU9t7nK6Zjl
	avsUIT4foUL/pwkzWqTiVu+Js3FO1ec7zjPrga48DFVCKERjrt+EIZdhGWJpEo9TNJhyGghn4PP
	0he8spigYFCnkkI3RxDmNodWMH0wUeBqUmmKqKe5eA1EoLtgQOYQUBmRi7vFQ26xXxtxdQ/kMes
	=
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr945230166b.13.1798317151072;
        Sat, 26 Dec 2026 12:32:31 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm626834166b.4.2026.12.26.12.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:32:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:32:30 +0100
Message-ID: <20261224-06-1218684-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sun, 22 Nov 2026 16:08:09 +0100, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
