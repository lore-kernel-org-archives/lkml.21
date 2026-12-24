Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148055;
	b=Ds5aBWik5Q4P5nDftWHQpQsyp92lzaFhT1zNm8wzaWRWa/9Qo8RdcVqOwwbnetuefEB8
	 jSgVHOJToHOBmbclcwm7VGetiZCafb6/vtbxL4wFntNzUjGmh5kg3KA0T9sFKLH0Qt7MP
	 xg/D+LK3gqXrSSA/ed85B27r0Rj/ZfxDAx67NnLZaKcJDVjJUyv23xBNMj9TwfAFiq5cZ
	 Wv/30KpvnaIzF/HvSjj/SCz5wh+XnD2tSkhPZEwYxyX38WxxoB+z3INcwHymMbtGWbUWH
	 pmsrJCXTrqUu18Wu5lvh+vuFN7SOqIfJDw3sWUd1daP9LIlmM9HNObjFhahq0y+4v7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
	b=AzlVF4IfPkQIBoAmIc8/rTWRItCqm34/bwfnTzg30kvrgMPLa88cQt83TKu+0E53ebnH
	 vgia38TD+gU+1exwSoYxp/2YNgwWdaTUGED2/F5lvNg0e3xswRkjMzvAFHi0eaUpHqsZy
	 8C9/q8HcrNaEI6Fq+guKZk9FAdPzTeZ1o+5CMItvYBflqtjTVD6e5fixh4qA6H+wiW9BQ
	 6KHuCK46SHrFOlv9Ps3SAwlzKPLfOzS3NC9Gw1PpALKDGSgpR59bsYl7KPwAt2ThJDLqb
	 1EKsCIOzVWRKy2ZS25Sy6ac384AqB8ytkxCvcM1X8XZ154zBa2cOg4CH65NDJgjqQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70612606A684
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70612606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1219265f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148054; x=1798752854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=Vmz21qn24Cmuh7QUa3uh01JQbRmtEIaddD7gtlPCk/CKQ0ompjGdZN/46JD/+BSZzc
         yW4u4aSM1kbUvAW1UPocB4BQgIkjqvZLlKfsh37zCOVvXIJbRDrKtE21g7azZ+QvRG0k
         1PQbk7KBLxAP0fEpF8T9J9sOuxs+o+zmMrq6Cc7s2xx85MCrSlILhxKN6GtD6DkWychi
         o6XtWx+k5ahR+n79aZhpt5zQScK14VvckP+ApdL99cZVKCDK4fq0/06F1xRZlO9XGta+
         pYHBrGHJ16I3ydPEVV4LAijtVWNPxmP5HXO4SdVbt32TMpbFoVcbH28/q5qOKpAuD003
         t/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148054; x=1798752854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=YwWQRWee9sf4QN1RL55/Hy6+XaOXIElatA9xL0hcrW+x/0KznuJ9RVaUBD7Qj6wU0W
         1WSfL5JEbaGuDK+osyuC5fEQuaWY6S7mfSTx++p8i1otFDAdfPqTN8IuDkQGwG/L/qvR
         R4edLNaBpp78jQE8kcozrryuDmxRKiUiUn9OZNoY42XDPRQ3KrV7nBVrHmxYGWJdCEOq
         y1wuXzEXKnLBYcsQsAdzaM4LlydrZy9NoZ5r0XsMujmpsda9+ZD8N5NoWCnM0jW+tGzf
         thaWcewn6xPP4AhNWpaHQ+/Yw/JO1YZCXcghUp6XgSRmNd0cCvgOGyiUcqFQNqBQACA9
         39Zw==
X-Forwarded-Encrypted: i=1; AL+hErF8oCLBNm9ErTKhgDRuCtrru8ESBtykuF1Ndb670pk3we6icWdCXF0+k5jrWAYksgQecQYsKaylssGtpPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT3boUDQG5E2yGjTWSMvh2Ui0V2oZZKBxQH/zQB6GLDsiiUEc4
	tAsUHhy5Q9SpfzO18cbrhAW1XRKS1gR+jLuoboeEZfxoRIPxVSvw8rNRzBCuzdtg
X-Gm-Gg: AZFdTZfcIiWB0ocozm21Y88VBvvOLAoVibSM+dp1jniedREZZxgR6elCRtnaCq9Jz+T
	Ims/t+XYxQoqOmKO4/zgb9n10fX+dkodoi6NUoPiPTiDfRRKcgbVe7isP+aNS9I7+mP6uZ9A5l4
	u2QFabA1IOAjSA9kpEmXvoSLnA4jYDzFSlWM+B/BhX5UP+W+ts045tvZd/S4+l3LeEO49Kjn36+
	nhvBzP6bexpY9R5aj1bhfCZu4lmLKT8NZSYGsJBV/h8eIhLk2JFBg0S2nsuYEBnGzHebjZJ289r
	TMoRe+bnKTxV6uxfGmnNdpZZ7PMgLh2wr+c5J8I2ySfksnYFtSkc53GCUYkeYZZLNmyUZooWmpT
	/cuetFK5g1U/9IZ2IeV587Ba+7RQC43RkqFpMxfUi2oVOAdFqTvesVtMFsrCi5uJTguS5O8MQe8
	kF4o/RptRV6zA2oaUhSF4rR/qYKolAWSWj+hMr2cNs00Trg8AV5aVaOoU/IpBfjvGzatI/q4ViO
	5X47lsUB9su9u3+8N6cpMi9VjHJY8XccPhIkZvq+rtXHcTt+J5Y8mxx/gjCq9hO8CJuVeBBINBS
	knVkYn71hCGQRUEDlYwQ74/5RTAIHa2bTRwasTl2+d25ty+tPBlQdzwMd50mzlwDECXskRDq6h8
	cqIG6x809MlNbav0Qxblq6xLId+WTmGH5gtk=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr3865646f8f.2.1798148053678;
        Thu, 24 Dec 2026 13:34:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm32158359f8f.25.2026.12.24.13.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:12 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator properties at probe
Date: Thu, 24 Dec 2026 22:34:07 +0100
Message-ID: <20261224213407.404758-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com> <ayys1-Mdc1o_huii@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

> I would prefer not putting system level quirks in the driver and rather
> contain them in the platform/board code.

Agreed. I'm withdrawing this drv260x patch.

I've moved the missing actuator properties into the Yoga Book
platform code locally. With the default voltage settings I felt
both Shift keys vibrate, but both DRV2604L devices reported a
calibration failure.

With the rated voltage set in the board code, both devices
calibrated successfully on my YB1-X91L with the unmodified
drv260x driver. Both retained their calibration through s2idle,
and I verified force-feedback playback on each side before and
after suspend. I also felt vibration on both Shift keys.

I'll include the change in the next platform/x86 revision.

With Best Regards,
Maurizio Casciano
