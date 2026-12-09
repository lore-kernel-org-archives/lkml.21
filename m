Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813426;
	b=nuKM6T5DGJHY0EDQsVZHyXA/6FGV38wGWA/7HMajr4Sk3PL5T01YnsF6/ziodx7S3Bbg
	 1GQS19iUBG3mWPEpl9+fbfZ3iVgsvhDppiXVjdGFm6cJ7WM/kfEbU/XH8w7oYWdAmqVS7
	 6oC/jF/ou3NlffFZoh2QckFwvb/mVzxBbxsAiz4trfkrgtDBNDleMGcvwP5pXPJVnfygs
	 In+SfUxrGrIJjh11eA+fdjQfoux8yMSXuwQWY9AJ3l6tKpZStSur5y2GDka6T9rPjrOS+
	 WoPvHjqh/oXiT/+p/koLZIO9znzYnN5LkNxdHWXJW1+pRKyhdl5Ei/SBNR+TvJEej2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
	b=Ku7EXmQleVrhlYQgUpaswqOKnA4Q4CsF/6ClFg9Mp+Qll6hJa4Sl4fxnAMGdvbtSJIDG
	 z6JbDnnJFqFFEkT63ND9Ma/e3IbYVEHgd4ADvbcMkH6doXYf3hBqkUzFINQJ/xi1oY8wl
	 D/UH4dNmUdhnLTAcYSrq39PncxsAvf8uIeb7hxn62qqTzU08j+YUfRhQijLh3XvVTqyxt
	 j2GHS0VlE0kx7v5asUG8vAKfywEGBXFK4o3ILkotftN636IM5hPfRiO3u9BzNb4x7b67k
	 Imb0QSoMfjkRSeGt+C3h+RQctUyEgBcWB54sz1TycFs/exrHZMQGKPLRxq8JJlLEvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71999606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71999606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so980356a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813425; x=1797418225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=dLj0Lxd7veRzn0n+ipFo6Mi4y5gHXJX7TNqGz9BmRZQ6l9IDfwfpGdJahBXHoFx/dx
         Q0h2dwz63riZwz1CtN1/aHiAVt5EM9/VYzLLI6H4Pm62YrYzP4upByskoEEA4lOT7Ha9
         SqpB0sN4R1eXAc6bGIikXsG6HkEdu9HEAAJPG+xGWuOMEuL0c5DVV7RxXMi2OfRFZzLa
         F/5n+OIOUb+sDnPIyJX6cUhrKUKXNei08xG/I+BGTSSo3hd4eMeolay1+3CVNzcoXY1F
         WFyYNFGIFgWgDYBRyMTDFtjoHHJsH8WDmaTkQl7muSRn9GnIOXSeZ5GcEAkHrXJCGwd0
         QjyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813425; x=1797418225;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=b8Qcu2GaJ8F758NLO3AOWJ6lvNi9Q6m2vUgq3zA9PK6skXxYyntSFpPVHpvN7JWEae
         phJ12wRIO/Y0xU4tgweGGE5cn3F+gL1mkphgZOdiw9SEjkXdl611ZqHturHz4XJNBC5/
         rPeIz8NM/Xm4N/GLSlp63CN034Zol/NpAL+EXK3Q+qT9Hb/cuUhZ0cEoOpsg4xXR7Svs
         TnHA5G28oubAXxoKzIztTAoClFF7cR/YIOrxC6LNTIT7mF+mj/Xo9WWlLJFmTtMUyjA3
         0LIflQzScHxO7Ov8Xc5dzd9SXfcgNv+Zfeu3zVf8x1UeLWEvsGf6DLBDCF5Uoysj41LU
         wYbQ==
X-Forwarded-Encrypted: i=1; AL+hErE8FgVKHzmr3Z46hfH5x2HHoVOggcCKWTcy1s9UQckZapRlYS+gjAwVe+431Gqxi37mON6TBaZDeDwaKBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhe/5e0iQNgLgU9XbvMW21aXvo71pQvt3rbnbAbqjbN52siZsP
	ehukN1Apb6Q/DgIxSUU0peHzbwgFwLV1llwGFTAE6ktF++WHSDwb27RD
X-Gm-Gg: AZFdTZfdgH1kLGlVd5r00OXrAC4/wkucAgc1V1DIphTLBvZEKI7SC3mDkbSO6xMHOEQ
	q/RV2OfdlNcO2t61Eqwf7XGDQmlRgOAbo6VYwAn0HrodgysMgfM4Y6ZZlJN4fcsEawz56E1luVQ
	5IeIlDqb+P9mv5BJmCX9S1MC0jXYlJKxXopjLEu5kBIJCl1zZAapJHp28+Aqua7H6qBowNVPQVt
	HMSiaZFJEuYwrlzzrBaj5WdahIgB65ful0gkOzcsdsf9KRhXBUtNwlVo1dtlwgWDoOjAIkv2ncC
	KXUFzXvMf7eg90JfsLjK5JGnWweN3NY+pKoRJUHHS2TJf38nBNE9wh3XZl0uqvWtoQBDsvcGgsB
	XWzUdYPgLNYFFxnB/sUv+9Zs7CvZ6uGq9uVKlWx/9sEkdQUvNSOWZBdezuaMGvC2nloS1/no48d
	MfNpigxkphdg5ao9njsQdDq8wbS85PTTf2Kcd6PCeftuUgTr/S8oHEQkk8HDgYSjgvNzHFSP5j/
	QrYJvx3xGkX08FjXY2lxeYL+d6EPip5SgooQTCiGCT94b1soVV4KfQz5t6g6XEjTnT3H1lh40Xu
	9CbWf6dK9XU=
X-Received: by 2002:a05:6402:c4da:10b0:6b8:a236:2eaf with SMTP id 4fb4d7f45d1cf-6be5d693dc6mr940694a12.1.1796813424622;
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ec2esm626644a12.8.2026.12.09.02.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Message-ID: <6b193270.af959874.153afe.7563@mx.google.com>
Date: Wed, 09 Dec 2026 02:50:24 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Jianping Li <jianping.li@oss.qualcomm.com>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
In-Reply-To: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
References: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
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

Konrad pointed out on v1 that Jianping's series already fixes this in
linux-next (c5e78d1c30a5 for sm8250, plus kodiak, glymur, sm8750, talos
and agatti). I missed it. Please drop this patch.

Thanks,
Vladislav
