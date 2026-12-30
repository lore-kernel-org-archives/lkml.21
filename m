Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636922;
	b=H9XfFkd8OAxkmVs0VRlzxV2fnpUVBU8WUc1kmma2Os1dCi9TH9RsvLzDE9Q2vljHFMhb
	 3x0srrb/hIcDtzhFYMHXBOnWKdVg+IE+lTRBB/N/v8K+Mwaqe67V8rB0sWKiTXFPY23nq
	 mdFyFZRqEnNr3M3vcK0ETkapzm9rHJS+4po3a0qoGfDP6X5fQjYE8m70X0Ry73f3NPTa2
	 YU253nTQUQAwKoeppcd9SA5PQqf+u4b1KTsXW7VIkQd9QBzHDP8kTuMNqH2LeyoYg5cez
	 AsnpM8II1rqTwByFv+u5jz3FsooM6m6z8IoxGNyPgrk3NjiiCr2foin7yZYlEGnsloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
	b=qdNSZeO9YHRTWthQNjyICetvkiU/JHDahA9qrELC2nz+dIPyzL5G/ArIIR9xVASQo9f3
	 54blZqem9GfQmMeB/RI+HcjKGSkPOmfyK0982SRwcYhZW/6PSIfvAv6HwGmrfMN4TaKpc
	 A7RJkdxp3ziLL2czQM/wquhFAjJ2DJkkj/lOWk5yZsLUPOljCjbdO0cGAhEYG2/hUX8aF
	 jq5GnLgKrZhTAl/ORU+R9tzuuWBRnekDhWPw/AskwJ3Ncs7CBLbqB+T5b/HjiMG8rbcVk
	 6TFoVmT28FszSLKRyKy+ZiuzMSvQHO6XOhiKXx7IYopAIP4Js4VELyXWS3DYgUHm8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B347C606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B347C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12987908eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636921; x=1799241721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=I8ywN2hWXlA8jXh8NcRrMylURPhuwQedT8/eLvzfvQAFICS9YrMbD0rRK5RQz+Tk9m
         nYP+nKDt9/kZRjEojWM5Nde+wPVV5HwkVgl7fy9ieLEidIoPnlONXaAlgW5CTRQa2W20
         iTJrLOIMUjwr3sfMBKYlnK/dP5G/pd2x+xZyThVJpah8msUdSDFkvgpchNL3PlpyodhU
         37pwV8vePpCJtFU/l3auGdugGxqpSG9vQ4ypcGQaCZkoFy/2yeOYrEd3iYhkq/WJH8kR
         uiADKTfyRxOpsIzsc/fy2bWNLxk695kq/F4hiKx1kh1nzpvo2aMZJkIm8jdDsHacnD3g
         dUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636921; x=1799241721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=ARam/VTfFhPTEkCW3ijfNAZfpcrxjwjNl7jjROYAmsUleQTds/Ex8w0t/4YdcHu2Ao
         2EYpUpuSAN7/hy6YTdNjxQ/DQY0H98Qj41oXAfcVrVQyOs/NGE7AVsh7BtBTn0MWmpeK
         +zJYMWGl8VcIcNP6zONEOaTlT1ll4zDwmRDlK83NsfuaBsLNzobG0tJ7O8/3TBmnT/KL
         i6mVx8XxA+NmMdktLi43nMwiG7CnpC0wu/jx/3oM6MV2cPsvhg9CpxVvxBz5IT360F8G
         im/nFDzXO1yEUFxfW3UL6GSdPaiZb4qhemD+CPgz6Xo28hVz/4dpQ+g9qSNG+6mzqmqD
         8oyg==
X-Forwarded-Encrypted: i=1; AL+hErHE0QmVg5YFSq7uz3x8ezhRaOPEXzwCny7A5AeOJ9BbwQAgLGXM8Q9qu4hElHt7VtLZZI2XPmgxcCwaM3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqoWq3ofxY0c6CPouTsnRmrayF7KFA84vlBG9HG8+qP2/qRy61
	k57sh9Vl5BzsfzAa9iOci45tAmr6zKaZyRHNa1iz82SwNwfhsMcy649c
X-Gm-Gg: AZFdTZdXkrfYm5zWEUPwHD7DMDruyuxN7+qWhHTogaOITyFrESn935AKHhHZeADaY66
	Lbhl5CoTwZDo/8I2/N8zU1NVs5/XASRm6TMuyVJiL60yK0PisTsXzHXl/YQNV3DWgWkU6zOsmLn
	bZ5f2cP0iT3UiRY1Ye7v43NEcebVrv+m4sExa2Y8ij34DtyEK3+awmNFCixm/l07GBeXIMflqC1
	Z7zKrvfYz2JAbMrqsPQxbzm3cbQiOIayVQGEZoV7BQdX97ovNyNC7Dc1Hx4qorm4D1a3QsYQM6L
	bfwS7GSiqGxA9L+h6KkNqw7WIvsSY4nDyfLx1ugVzSm3Njm0yuWtCYT/nU4UgI3QXEAJB82GMVk
	IvDHayKgOcGIf1gsQ3emviBzvu/EXEqygilWuiuoha3VTcsqXTFjkTUn26DO6XJykYMw0GM2RKI
	VouqOyr9YXuxs8ThrJNOIo8RdR+RcqAvITeT+Y5ilMNYqttxFNDMw/tz8e+26e/Y8h+zIqtI68i
	mHZlNj8vlOfZ/mFg26rGqbtSDpcVKDZTLbxBnVSNNF13I45A/NHmz2thB0Oqxw76lsJ4SgtvhjX
	+vTKmrnUbfKqIjRALnCasL2efTkcq2QXSXxoNsfIObU7xldCZZ06W5OzttaHWTKIjzOYdXOO6yu
	MqMeHieOU2fgfHP6TiBsz3UAPanssBApSIQHAUQZEnOZhn2U+9AQ6oM62Apy3uQVByDRCdCfQkK
	bHNjZIW30DrK99azlrSoU=
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr35452155eec.2.1798636920530;
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm52963279eec.9.2026.12.30.05.21.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
Date: Wed, 30 Dec 2026 10:21:55 -0300
Message-ID: <20261230132156.14823-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
References: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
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

On Sun, Dec 27, 2026, Ignat Korchagin wrote:
> Instead of this description it would be better to include the bash
> script with exact commands directly in the commit message or even
> better - add a kernel selftest.

I wrote a KUnit test for pkcs7_get_digest() with three detached messages
generated by OpenSSL 4.1 and ran it on v7.4 (arm64, QEMU):

                                       without     with this patch
  ML-DSA-44, with authenticatedAttrs   len == 107  sha256 of the content
  ML-DSA-44, -noattr                   -EINVAL     -EINVAL
  ECDSA P-256, -noattr                 sha256 of the content in both

So for this patch:

Tested-by: Gabriel Rondon <grondon@gmail.com>

I have not tested patch 2.

Ryan, if you are not already writing a test, I can post mine on top of
this, or you can take it into your next version.

Gabriel
