Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890152;
	b=C7l63Z7TR7GvwyNMsPDR5M2Ndn247FD5y8JPokmBSNz569CAHGEkkmtyDXqTzgl2wpPP
	 b7UO+U2o411fJSAxhskzDiCNjxustTkl8TSwJlsZZsFhSaF5izyMUk+zrQtw6le/1IsBy
	 lGa2eHu91fmNlC6dIOoS8InPdIkwq2h1e22N0w9AERaFFHEXUPfpug8lFrlZa1RZDyhxN
	 cKiAWN4SgMu5cMdaz1LwzjP8zqZulmgamQyBUbEGVVOfTTdDGrOX/R/Xby0jtF8J0Z1Io
	 GIHen6ubidvKOO0TF0WEJ+9Es2l1c0QjVwWhd2cogdefWseD+Y6shpoFihJiq7oJCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
	b=YTg750DJ+WzQ/08r/IJDfYpzYf7NDy7xiKAXFXyXtQ+gpBLqDKaC21Qj1KxH+Scuewlp
	 yT9Rtz1Li7pO3uNzO5+RQvtTdymanLxj0R6XHnBM4U16gdI2a/BuM9gaI+ETS+sbe83Iq
	 sM837ePIcqhfnJOB6UFrKwfLBqFObNzu1OE5/bo2I1AgdvtECL+B/8V+CL6tsSFQmCXo2
	 zFK1b9FLJbuxFpj9Oi1hKyfLf3mnST+Qs8coGl+CyTI7OBaiA32fmLy24jnAdZ8oK/xKi
	 QOYfV92znatYWrUZeD1v5gfWlyXXOnxfV1W9O6JRMdxXoianCGcbt+thK6/4AZfmkuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0460A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0460A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso135833a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890150; x=1798494950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=kUV693PTG9WiHP4893NYh+2iOsowQKXjUYkAVJGdebPUvUeZCyqJaFyw/y9DIcHZTB
         TbZcxSROD10W8hKtdwQzRwKqBmAO/sIHiGAr/B38N5Yg8LscryTJhFetELLp9n96yMIr
         ccFh82H1updj5UQVruxesirxVOFoIRVahqxRYzo8jBvIeekM5QEBP+Vp8w86LZIsyGAZ
         Rpz1vvoHOQeVV8yof1RPs/O714ivj6GjP/xzJD6W1u0gXW10H17m0lYWN76UdrpMlyW6
         LIK+mVYKQ/ufoJ+rTQt38RbJzvVxHSOkiwwTKIMKq7dsZRGrwBjE1cIdDX2tIGRf5c6c
         3orA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890150; x=1798494950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=KsRM6t34JxuE668oySZpVC8JYDtPQMINwI7ngKsxUgejcbgNsM19qG9+/7NIAuhMMJ
         N+DJK14Be2b6CmCxn+Z0rDZ7QsnQS8FPptWWUYjLYK4zXt2Q3Eb3qTdiAbXr15M2Omv9
         JtYBl653sLqaoRZdnGzEYCzVyTipfsUVcUChv+PZVzwYttJHTeeirt0zfcK8NKh+IsWF
         JX2cCOX5RGNJBpLiUAXI6NIsLXA9weAXrORCl9u3VI3nJ+K3cJuW9wUg3EJYPO15mLbv
         FV7eAllK6fPfq+9/ottNy8+AkvTnGXd+8DmsZYOsXVnziigFTNa+VsosY+oVjRFQkXR2
         DgbA==
X-Forwarded-Encrypted: i=1; AL+hErFFQgz3ZOxLqOue8OnNiFettCpPl1Ir34NKeQY6Pc67LCj/IYcyNDx6TrRFcov01ISbhWS1fP50E3Ksazk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJrRWYzmwxpS1zPoYBZuI1KbGBk3Fb5Q7ZL81Eg1c50Mb5gX5Q
	3WYQqN4ngzVwRyuS5CW5Y12AG1uXSS7pbzG69F73Y29pQSWtOYI/RI4=
X-Gm-Gg: AZFdTZfI0iad0wrvXSqjoW4ESp3B6+dFpUw5LbG7v+86B/qHihmg0CDFiAEFLCqEQJq
	Ord3HCNBG/dq7na9X/J/53Ncm6tJBJYEKI9SwAbiTn8Z8B65jAOIr7c4fs0K/xtZzChGOWSuwjp
	Mt4KPxLjQcqpdEDSGZXPsnzZVJWIufeGMRiuyYncKSPU29KV9qdmpgUKLgHG40yNVvxnKhtLzXd
	3lwwuKEppFh6SE3BNmE6YiYpMdNgvvEVml67d9ssIIql6w4MNgOVf4jD+4IhQk1gMc/X2G0avxO
	9selX2LQRvBqWd0Avnyw+2m+UxxxrDY4fhZJ9/QhSfNoe64S7TeoeqCwjh2z4rXpQOduDrYA6DF
	Vw0e4rg/dqLuuclg2/jCcqJotz4nEGBZJd8BF7eG+GuNEXnBQMRCOrZh1RhxvuhQ+IDd9LmRpa+
	HNDtzRwyeDE437LhpOkzoMipKYv/+wXqASml/uCiksWkNODASEIjkCkjNxi3HXwggJG2aIN/WJZ
	bBymAOvfCCoXm0sp0ZByeBBy7GMNbCxX05XbQ3u9NiI5VGVFlOrRDCre2dyuyBIiFN/w8MANGvk
	d9JQXVKjPX/P4OeZm7jUqZLWVHtbV5rWaFE1J5Gj9+xk51iuQmgO9Fdqtqpl+Lhlnua8pwlJGG3
	Sf9bH3g4enQBCK6xcA/pZtSBwQoocrMc6IbTLxl7BFygIcPaOdDUUKKW52pjeqaXmIp4KZmHQLi
	6zCCmfi4u37NK4YxSIRsCzpxAD3TCgF6nj+sPW0CiJ25LYLxmTyPKJl4OYUxo=
X-Received: by 2002:a05:6402:13c3:b0:6d0:81be:a72c with SMTP id 4fb4d7f45d1cf-6d081bea853mr3414504a12.6.1797890149905;
        Mon, 21 Dec 2026 13:55:49 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm21704a12.31.2026.12.21.13.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:48 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	barnabas.czeman@mainlining.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Mon, 21 Dec 2026 22:55:47 +0100
Message-ID: <20261221215547.7726-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
References: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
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

Hi Konrad,

On Mon, 21 Dec 2026 12:08:56 +0100, Konrad Dybcio wrote:
> SM6115 and agatti are an unrelated and misguiding mention,
> they're different SoCs.

Thanks for the review. I'll drop the references to SM6115 and agatti
and remove the testing paragraph from the commit message.

> This is theoretically good, but it's implicit that you tested this
> unless you said otherwise and it doesn't help that you tested on a
> kernel that's much older than linux-next (which is now tracking
> what will be v7.5)

I've also retested on next-20261221 with the Mi A3, confirming both
cluster idle states and successful suspend/resume.

Will send v2.

Thanks,
Majid
