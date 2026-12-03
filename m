Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315120;
	b=tN7Bwl2SvBCcAfmWElYYL58tf1lwC6RcDaXkUzNZC8g5rjIC6dkWiInIZyIMyVNMW3CD
	 8HO3G9wi9YfxUkP0vVT22hXHNINQGFgnnalsG2b1UCN0NMUYA0HdGvSsU3iiAGx8s5gSj
	 4pW6UdAzVe+Oprmqf9o7oSzmaAebQUE57f9GViktFFPnaoI9G8Pi7QHQSy9/G28RooLsL
	 MGGIQ2XkxlXVIleswvhOWq8e8JokpO9D+P9Y84X5l6KrU4+v60xjkzzOSHqQeb1HvOgc/
	 gKRQpCK1tXIUsVY4EXEsG7EwX/uuMjWViRLCpGeQizg9Xpu0xv3YRE2xM0prL+HTf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
	b=HJObAS1fIe8cQXrG9sag2TDe5qtsERacFv9yUVNPnSrsPgcLqpMPys9EDniBKSBxRqlD
	 9rP5WJyZk/vVqXz18WH0jFBTiIzizkOER4HFqhPwbebCIJdO08pIahWe2Si7Wmo2ihSm3
	 fzhVoLyNIkIe6QMm85wig0ZLRO8DSer649LBXsKTf7Mblg7+4xQ3jhGY9FENc+Ylw6jUB
	 5+ug1n0R1BruvyFB1CI02gP4mDsLjHIxr9tJsrhbqTHDjy/YvBVCL64KsSHZxSzU18wOz
	 N528gNF2oBIRg+XaZ8/duHx773yeji2iO5RM/ayem2ko6Wj5jAu3Dme4Y6hsz/IrNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C63606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C63606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so115172485e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315118; x=1796919918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=QtczeHNWTKrmQUob5DHL2QsAfet22orA6Lwp+8Sx+1T/NqnhLZruA9wrSfEtHhiTl9
         SVLF7DA04o5stIdENBlFoTR+puNBZx6l2yeCTqvLkIBFF/+f0JR+DN32Py3hbUs8yg7T
         /5g27OkOPBEFtfDcoY9OWg/GOZKrIhqit6gNHDRaYdD1B4mhWVF/D8TxdzXldLy6rV3d
         V2itsR0Uy60gJX82u84JaiSNDRtsP04ymTIZ+W7XDbN8Sgv5qddWy6vp6oW6AOGfiNus
         jK5gUAJF7C5L/nOnFbtrQTFNPe8begq0KjI7GF0N05kd+LaqMFtjOg7w03Nbh67KsNuf
         N+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315118; x=1796919918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=KuLvvm54mYOqKSYWbUcidr/Luh0B+mx/qAISCjW8driGP4dsdtAkps7YsdLB07ajRR
         O+rF5DTsSfzotYYeFRgevEKBbPfPYNUQWGvme0/wqgPDo+jDYaCvlaz5HZoUhqeukHlJ
         87zzuT1za/mBJTM2s8sv2WySTsOUB4S8UKO0SZbPvQB1aguXZCf/UVMfOakzBl9nMOs8
         +/MTPAvBzB3rGlsxSKAa0uzO3bxRkrnjUXyjGwbKlXh9HxWS4z+sQESR+S2Ov+ht5c/W
         dXHEjYbN/Annt3d7pYEKT7KLnODg6c/oCEw/ti20anH4b2vsS1P2nNUFdmYZYdJhVfG9
         zgPA==
X-Forwarded-Encrypted: i=1; AL+hErGYyBMY/IQYOloM7vzqgpNlmpA/nzd9pLQL3DlcJXzg5HsN0yC9cZV4xXoD7hxEOc4akqS4g7jXuotekHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MdDHB7O/A3TCqayC77pIq8UgvBQ9qW38G3Q9W5thyXnO9NTIE
	YcKhdWIjUCOiW7c2R93neqovf2QEnjutQYL7vwys70GmtxUw4tab8P7T
X-Gm-Gg: AZFdTZf0G7Jdluzu1rKwXaUo6zp+WNI1WtfpNzUO3K5Xn+GXRG/nFlkNrTc0MaFAD+J
	zMFxbYbNsiKZBQKfcBecVB4PaeEllMlSAxW2CkEWxtOEa/zHiWOBwNTJCiEQJbhNDceN8RfVu5T
	aD9XgYtZAqjTmUM+pd+oU6pLpF5J64HKe7mNO2OexqevuveNm21Epwpzf8l90tITVAoelPUvIvU
	Ovd0XnlgLwWoiz+iPCA/8/750eCxx+itJUMKtXtEXe2sZhypTQUxZ6N9X6kXpb0UR6DaC32UAYL
	McWSf2u10EXwmg5zy4+KC6bmS8fSYUQxsJR2mJ1SRIQGtXW5ipid3fXN6DK+p3Lm2yyBNdz5pf8
	GJY7w14IQSkF5SZEYnK6VRzh2XSTjKVbDRfgTuWsMkG7iklkkFly5ptuiMHvBTgqVze8Y/q/h3Y
	L+4Y52L+GszYtjU9HjMyc5BddKM8G724ob2Vkm+ebRTC4Koo5Tuk4jF0KYTRs/CBSTf38P7VRzE
	rJ2LiXbbA5vf35y3A5f3XwyQeKic38ha2A06JQKrHRuYxseQ2sszQCK+dUjOmdrSqXeRU02gGlO
	5ulRv+zr5oBzR73HUmmt
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr869836965e9.5.1796315117969;
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm88666695e9.5.2026.12.03.08.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 17:25:15 +0100
Message-ID: <20261203162515.2867030-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247808@kernel.org>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Should compatible and reg come before #sound-dai-cells in this example
> node?

Yes, v2 lists compatible and reg first.

Mehmet
