Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006490;
	b=jhw9xqPDgdz6pfRGh9ls4ToPAft5azUPE/sthbXiYnqfmUwH4Dqp+TQkoLdVkxRX50RC
	 sUJYJVNJS32nBJt5MHwTL4hQ+YeWOp+CjwunE7jSgo5MvfMpdifcv4mKlSgIM3Kps4ipK
	 8nIJic3jjWyc/PaUBJzawdacYwfhk88d7sFZAlvNDNuCTokTVVqksz4h3A6YuxbGe1xKP
	 pKjgCU3ombBnE2BvVHIrc0zWzJ6U7wyB4AW60JbW5GCXf3vq7smu2ZTmmCt05K7aAdXRq
	 a7fba5pfc5hzVVMieENkBDdZUfCIsYB87mPAcSwsdbA43ii3jfXT3T40Yp84tJWBHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
	b=0b3+8DjtmM7XFH8Uy+YZhfGQsl4WRf8cvOYsEZK3UoD6InMEKIDd00ZUVIXr1sLHJHOj
	 VCf7yAjUV3+xuXwjFLStJbayuovKTShzifKd5ZvfKouuEipVAQ81tD4aVG+H2mmEJXv4e
	 UabZ34shI1imc51jKp+mfOsKmEAVvotkwtGwwk8NSQ8NXzfykb+MMt8enbrExUStAPboz
	 I0OQfB+DVBX7hbK6KUet3Z5AcunrsspTCTi6ZUv98w7YUy1HzT3sCglUQxAUAInIZyu7r
	 Yl4VRqWput5PBgS9HPxybJU+i98wOuwcLBfEfoZC3eJaIMJd09yLzUTm+fhM12/ATUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028BB606A6A0
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028BB606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so1585261eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006488; x=1797611288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=uCvKFPxQGPt14ihLGen4gaxGfc6URVesG/MFJ2dVmFRgLkvGD5fsu/zfelbNaiwkad
         hFeL/Or/weA86O2tHkM/rI8SoCFpWk8A4TGL6fMqh8cwPhreLgMqPFb7hIDqfLMqa9eb
         fRxvwXhTQJ6+zVE418lZgD+cSSgWL1OLylns29Zk5ryvjZjRFUxp2xPOdY8El9V2ADhG
         cbzb98ifvZlHid1jwjqhFB6G6XU6f3xzh5bctyO3fHXsSmcBxG3zwEW3wF/6T1Tx3+St
         nzBCqEgb6sweqWfoCDSHC3RnI4o2V1vWKeuJpjwmGM8yozXQ3jBIZ7Hx8OmKqBQ5+t4g
         3q6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006488; x=1797611288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=HsXkvgWFo8ABkql4vFFQeHkRbxcdXpP4bQYj+NwLhnC2YcWiW2LINJnSv0+zmU2VEE
         PfZFbmh6uSXZ8DvWkjDNd1IAJv/pSENsxjL6A8Rkt6ErewG23IlfClIH9XCm+JBDLnbu
         pOBh27OUpt1U+5/YDi7BxalXGuQaTuZn7/HWHby2ipx96hFBux5p5LYLXW7mWP9eEAP+
         Fe/BMpTgHIP5OFmiHNbQpZWHpbmrPF5vl3djPNK35ld9nNKbOn3XbNGSMUh+pJ3DcIb7
         lksZmxnJjzExxxp41qAdsIH988cPOKyvoV0GE00KuZbBAhkXiBjT0iLx8SBwsdn51ctz
         bIGw==
X-Forwarded-Encrypted: i=1; AL+hErEeRJGKiJjqXLQB2qHzuqVewLXClfE1/rE+2BNs+1plBTy9+h5xe4pc6TZzCk7Ke+KTnwqC/Qy+lQF1Vz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk1gsxOy28mzQPwnQp51z4bMnrDSJVVzzTYqbPUoz4UKVuGMHi
	4qirAKAtNT76RHZueewGX7m0DnAF82+ejEYKX9Zj0hEKW8BfUhrVP9Yl
X-Gm-Gg: AZFdTZeduxcQmc0ma7saUF/rzn/GGvgGpi4hrkqAjETmCBme4BHyUzWmRPDJAxQgrkH
	I8yPrxka2KwCzB7U0ejfFBolmM5LbZR4yst7keaEX3X/jVxzf90jiAGjbdu8vfGBCNUZpzHtx9G
	Kct0024n6AQqj83zyzkUGhlRN/tr8nxrGQc7MsGR088lzYa9/PAdlnXYhf4K7ZtT/SqZRDg8zF/
	etlHK7TRRacm7fBEclkcsdcq0Q1CRmIY3ezEL8AjgEdlACSCpi2DPGAyFrHcaQmjth1/n2LOjwk
	r6CSKT0hfZe7nsiDkJ8gGHtZFfHRaV0qEnWknXRnh+thpMjuxnFxmG7USUXUfBpU90igCJ6xBJZ
	K96MFz/tPzsT6rWhDP/MWAqDaCniLBnHBKsxklwWE7pgy2AQKr6INQlZEPQi5o/0ne0bJuPU3Fo
	4rHOgatnvV9Hf8S0mLTpez4mt76S3feBs2cIVKv79a61hSj6PV6P8WQHqvqDXJD7e8ABkCWvlbE
	cUjP9PZQzQeBAs5FHCXQTtWv8YS8NbpjIGIbiOrE4Zr7haLXZJBQ/G+dVpDpx1xlNWf382pXFRx
	tebPZC+qrU2aoOzNRb85FuU=
X-Received: by 2002:a05:7301:9f04:b0:389:a992:beeb with SMTP id 5a478bee46e88-389e3610331mr2849441eec.14.1797006488001;
        Fri, 11 Dec 2026 08:28:08 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:07 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 13:27:58 -0300
Message-ID: <20261211162758.2939006-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-3-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-3-tvlad744@gmail.com>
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

Disabling notifications after the connectors are torn down avoids
the timeout: connector work can still be waiting for a completion
that only the notify path signals.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
